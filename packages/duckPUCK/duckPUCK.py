from __future__ import annotations

import html
import os
import re
import sys
import urllib.parse

from PySide6.QtCore import QProcess, QTimer, Qt
from PySide6.QtGui import QFont, QPainter, QPixmap
from PySide6.QtSvg import QSvgRenderer
from PySide6.QtWidgets import (
    QApplication, QFrame, QHBoxLayout, QLabel, QMainWindow,
    QPushButton, QPlainTextEdit, QScrollArea, QTabWidget,
    QVBoxLayout, QWidget, QSizePolicy
)


TEAM_META = {
    "Färjestad BK": ("FBK", "#16834a"),
    "Frölunda HC": ("FHC", "#c62828"),
    "Skellefteå AIK": ("SAIK", "#e4b92f"),
    "Örebro HK": ("ÖHK", "#111827"),
    "Brynäs IF": ("BIF", "#c62828"),
    "Malmö Redhawks": ("MIF", "#c62828"),
    "Växjö Lakers": ("VLH", "#16834a"),
    "Rögle BK": ("RBK", "#16834a"),
    "Timrå IK": ("TIK", "#c62828"),
    "Luleå HF": ("LHF", "#c62828"),
    "Djurgårdens IF": ("DIF", "#1d4ed8"),
    "IF Björklöven": ("IFB", "#16834a"),
    "Linköping HC": ("LHC", "#1d4ed8"),
    "HV71": ("HV71", "#e4b92f"),
}


def clean_text(value: str) -> str:
    value = re.sub(r"\x1b\[[0-?]*[ -/]*[@-~]", "", value)
    return value.replace("\r", "")


def load_pixmap(path: str, max_w: int, max_h: int) -> QPixmap | None:
    if not path or not os.path.exists(path):
        return None

    if path.lower().endswith(".svg"):
        renderer = QSvgRenderer(path)
        if not renderer.isValid():
            return None
        src = renderer.defaultSize()
        if src.width() <= 0 or src.height() <= 0:
            src.setWidth(64)
            src.setHeight(64)
        scale = min(max_w / src.width(), max_h / src.height())
        w = max(1, int(src.width() * scale))
        h = max(1, int(src.height() * scale))
        out = QPixmap(w, h)
        out.fill(Qt.transparent)
        painter = QPainter(out)
        painter.setRenderHint(QPainter.Antialiasing, True)
        renderer.render(painter)
        painter.end()
        return out if not out.isNull() else None

    pm = QPixmap(path)
    if pm.isNull():
        return None
    return pm.scaled(
        max_w, max_h,
        Qt.KeepAspectRatio,
        Qt.SmoothTransformation,
    )


def parse_cli(text: str):
    lines = clean_text(text).splitlines()

    league = "HockeyAllsvenskan" if re.search(
        r"HockeyAllsvenskan|ALLSVENSKAN", text, re.I
    ) else "SHL"

    standings = []
    in_table = False

    for line in lines:
        if re.match(r"\s*Pos\s*\|\s*Lag", line):
            in_table = True
            continue

        if in_table:
            if not re.match(r"\s*\d+\s*\|", line):
                if standings:
                    break
                continue

            cells = [
                c.strip()
                for c in line.strip().strip("|").split("|")
            ]

            if len(cells) >= 13 and cells[0].isdigit():
                cells = cells[:13]

                standings.append({
                    "pos": cells[0],
                    "team": cells[1],
                    "m": cells[2],
                    "v": cells[3],
                    "x": cells[4],
                    "f": cells[5],
                    "ov": cells[6],
                    "of": cells[7],
                    "gf": cells[8],
                    "ga": cells[9],
                    "diff": cells[10],
                    "pts": cells[11],
                    "pp": cells[12],
                })

    news = []
    news_mode = False

    for line in lines:
        if "NYHETER" in line.upper():
            news_mode = True
            continue

        if news_mode:
            s = line.strip().strip("- ")

            if not s:
                continue

            if (
                s.startswith("#")
                or re.match(r"Pos\s*\|", s)
                or re.match(r"\d+\s*\|", s)
            ):
                news_mode = False
                continue

            if len(s) > 5 and not s.startswith(("[🦆", "INFO")):
                news.append(s)

            if len(news) >= 8:
                news_mode = False

    games = []
    date_label = "Kommande matcher"

    for line in lines:
        m = re.search(r"(?:🗓️|🗓)\s*(.*?):\s*$", line)

        if m:
            date_label = m.group(1).strip()
            continue

        m = re.match(
            r"\s*[•·]\s*(\d{1,2}:\d{2})\s+(.+?)\s+-\s+(.+?)\s*$",
            line
        )

        if m:
            games.append((
                m.group(1),
                m.group(2).strip(),
                m.group(3).strip()
            ))

    return league, standings, news, games, date_label


class HockeyWindow(QMainWindow):

    SORT_COLUMNS = [
        ("#", "pos"),
        ("LAG", "team"),
        ("M", "m"),
        ("V", "v"),
        ("X", "x"),
        ("F", "f"),
        ("ÖV", "ov"),
        ("ÖF", "of"),
        ("+", "gf"),
        ("−", "ga"),
        ("+/−", "diff"),
        ("P", "pts"),
        ("PP", "pp"),
    ]

    COLUMN_WIDTHS = [
        25, 0, 25, 25, 25, 25, 27,
        27, 27, 27, 36, 29, 29
    ]

    def __init__(self):
        super().__init__()

        self.setWindowTitle("duckPUCK")
        self.resize(1180, 900)
        self.setMinimumSize(520, 620)

        self.league = "shl"
        self.process: QProcess | None = None
        self.raw = ""
        self._icon_cache: dict[str, str] = {}

        self.current_rows = []
        self.sort_key = "pos"
        self.sort_reverse = False

        root = QWidget()
        root.setObjectName("root")

        outer = QVBoxLayout(root)
        outer.setContentsMargins(18, 14, 18, 16)
        outer.setSpacing(12)

        header = QHBoxLayout()
        header.setSpacing(7)

        self.shl_button = QPushButton("SHL")
        self.shl_button.setObjectName("leagueTab")
        self.shl_button.setCheckable(True)
        self.shl_button.setChecked(True)

        self.ha_button = QPushButton("HA")
        self.ha_button.setObjectName("leagueTab")
        self.ha_button.setCheckable(True)

        self.shl_button.clicked.connect(
            lambda: self.choose("shl")
        )

        self.ha_button.clicked.connect(
            lambda: self.choose("ha")
        )

        header.addWidget(self.shl_button)
        header.addWidget(self.ha_button)

        header.addStretch()

        self.overview_button = QPushButton("ÖVERSIKT")
        self.overview_button.setObjectName("topTab")
        self.overview_button.setCheckable(True)
        self.overview_button.setChecked(True)

        self.log_button = QPushButton("CLI-LOGG")
        self.log_button.setObjectName("topTab")
        self.log_button.setCheckable(True)

        self.refresh = QPushButton("↻")
        self.refresh.setObjectName("refresh")
        self.refresh.setToolTip("Uppdatera")

        header.addWidget(self.overview_button)
        header.addWidget(self.log_button)
        header.addWidget(self.refresh)

        self.overview_button.clicked.connect(
            lambda: self.switch_tab(0)
        )

        self.log_button.clicked.connect(
            lambda: self.switch_tab(1)
        )

        self.refresh.clicked.connect(self.run_cli)

        outer.addLayout(header)

        self.tabs = QTabWidget()
        self.tabs.setObjectName("tabs")
        self.tabs.tabBar().hide()

        overview = QWidget()
        v = QVBoxLayout(overview)
        v.setContentsMargins(0, 0, 0, 0)
        v.setSpacing(12)

        self.table_card = self.card("TABELL")
        self.standings_content = QVBoxLayout()
        self.standings_content.setContentsMargins(0, 0, 0, 0)
        self.standings_content.setSpacing(0)
        self.table_card.layout().addLayout(self.standings_content)
        v.addWidget(self.table_card)

        self.games_card = self.card("MATCHER")
        self.games_content = QVBoxLayout()
        self.games_content.setSpacing(7)
        self.games_card.layout().addLayout(self.games_content)
        v.addWidget(self.games_card)

        self.news_card = self.card("SENASTE NYTT")
        self.news_content = QVBoxLayout()
        self.news_content.setContentsMargins(0, 0, 0, 0)
        self.news_content.setSpacing(0)
        self.news_card.layout().addLayout(self.news_content)
        v.addWidget(self.news_card)

        v.addStretch(1)

        self.tabs.addTab(overview, "ÖVERSIKT")

        log_page = QWidget()
        log_layout = QVBoxLayout(log_page)
        log_layout.setContentsMargins(0, 0, 0, 0)

        self.log = QPlainTextEdit()
        self.log.setObjectName("log")
        self.log.setReadOnly(True)
        self.log.setFont(QFont("monospace", 9))
        self.log.setVerticalScrollBarPolicy(Qt.ScrollBarAlwaysOff)
        self.log.setHorizontalScrollBarPolicy(Qt.ScrollBarAlwaysOff)

        log_layout.addWidget(self.log)
        self.tabs.addTab(log_page, "CLI-LOGG")

        outer.addWidget(self.tabs)

        foot = QHBoxLayout()

        self.status = QLabel("Startar …")
        self.status.setObjectName("status")
        foot.addWidget(self.status)
        foot.addStretch()

        self.exit_label = QLabel("")
        self.exit_label.setObjectName("status")
        foot.addWidget(self.exit_label)

        outer.addLayout(foot)

        self.scroll = QScrollArea()
        self.scroll.setObjectName("mainScroll")
        self.scroll.setWidgetResizable(True)
        self.scroll.setFrameShape(QFrame.NoFrame)
        self.scroll.setHorizontalScrollBarPolicy(Qt.ScrollBarAlwaysOff)
        self.scroll.setVerticalScrollBarPolicy(Qt.ScrollBarAsNeeded)
        self.scroll.setWidget(root)

        self.setCentralWidget(self.scroll)
        self.setStyleSheet(STYLE)

        self.sync_buttons()
        self.show_empty("Hämtar hockeydata från duckPUCK …")

        QTimer.singleShot(200, self.run_cli)

    def switch_tab(self, index):
        self.tabs.setCurrentIndex(index)
        self.overview_button.setChecked(index == 0)
        self.log_button.setChecked(index == 1)

    def card(self, heading):
        frame = QFrame()
        frame.setObjectName("card")

        layout = QVBoxLayout(frame)
        layout.setContentsMargins(14, 12, 14, 14)
        layout.setSpacing(9)

        label = QLabel(heading)
        label.setObjectName("section")
        layout.addWidget(label)

        return frame

    def clear_layout(self, layout):
        while layout.count():
            item = layout.takeAt(0)
            widget = item.widget()

            if widget:
                widget.deleteLater()
            elif item.layout():
                self.clear_layout(item.layout())

    def muted_label(self, text):
        label = QLabel(text)
        label.setObjectName("muted")
        label.setWordWrap(True)
        return label

    def sync_buttons(self):
        self.shl_button.setChecked(self.league == "shl")
        self.ha_button.setChecked(self.league == "ha")

    def choose(self, league):
        if self.league != league:
            self.league = league
            self.sync_buttons()
            self.run_cli()

    def normalize_name(self, name: str) -> str:
        table = str.maketrans({
            "å": "a", "ä": "a", "ö": "o",
            "Å": "a", "Ä": "a", "Ö": "o",
            "é": "e", "è": "e", "É": "e",
            "ü": "u", "ø": "o",
        })
        name = str(name).translate(table).lower()
        return re.sub(r"[^a-z0-9]+", "_", name).strip("_")

    def icon_dir(self) -> str:
        base = os.path.expanduser("~/.config/yo")
        sub = "hockey" if self.league == "ha" else "hockey-shl"
        return os.path.join(base, sub, "icons")

    def _build_icon_cache(self) -> dict[str, str]:
        cache: dict[str, str] = {}
        icon_dir = self.icon_dir()
        if os.path.isdir(icon_dir):
            try:
                for fn in os.listdir(icon_dir):
                    base, _ = os.path.splitext(fn)
                    cache[self.normalize_name(base)] = os.path.join(
                        icon_dir, fn
                    )
            except OSError:
                pass
        return cache

    def _match_icon(self, team_norm: str) -> str | None:
        if not team_norm:
            return None

        if team_norm in self._icon_cache:
            return self._icon_cache[team_norm]

        for key, path in self._icon_cache.items():
            if key and (
                key.startswith(team_norm)
                or team_norm.startswith(key)
            ):
                return path

        for key, path in self._icon_cache.items():
            if key and (
                team_norm in key or key in team_norm
            ):
                return path

        team_first = team_norm.split("_")[0]
        if len(team_first) >= 3:
            for key, path in self._icon_cache.items():
                if key and key.split("_")[0] == team_first:
                    return path

        if len(team_norm) >= 4:
            for key, path in self._icon_cache.items():
                if len(key) >= 4 and key[:4] == team_norm[:4]:
                    return path

        return None

    def find_icon(self, team: str) -> str | None:
        if not self._icon_cache:
            return None
        candidates = [team]
        short, _ = TEAM_META.get(team, (None, None))
        if short:
            candidates.append(short)
        for cand in candidates:
            hit = self._match_icon(self.normalize_name(cand))
            if hit:
                return hit
        return None

    def make_team_icon(self, team: str, height: int = 22,
                       max_width: int = 30) -> QLabel:
        badge = QLabel()
        badge.setAlignment(Qt.AlignCenter)

        path = self.find_icon(team)
        if path:
            pixmap = load_pixmap(path, max_width, height)
            if pixmap is not None and not pixmap.isNull():
                badge.setPixmap(pixmap)
                badge.setFixedSize(pixmap.width() + 4, height + 2)
                badge.setStyleSheet("background: transparent;")
                return badge

        short, color = TEAM_META.get(team, ("🏒", "#52657c"))
        badge.setText(short)
        badge.setFixedSize(max_width + 2, height + 2)
        badge.setStyleSheet(
            f"background:{color};color:#fff;border-radius:6px;"
            "font-size:8px;font-weight:900;"
        )
        return badge

    def show_empty(self, message):
        self.clear_layout(self.games_content)
        self.clear_layout(self.standings_content)
        self.clear_layout(self.news_content)

        self.standings_content.addWidget(self.muted_label(message))
        self.games_content.addWidget(
            self.muted_label("Matcher visas när kommandot är klart.")
        )
        self.news_content.addWidget(
            self.muted_label("Nyheter visas här när kommandot är klart.")
        )

    def run_cli(self):
        if self.process and self.process.state() != QProcess.NotRunning:
            self.process.kill()
            self.process.waitForFinished(1000)

        self.raw = ""
        self.log.clear()

        self.show_empty(f"Hämtar {self.league.upper()}-data …")

        command = (
            "duckPUCK-ha"
            if self.league == "ha"
            else "duckPUCK-shl"
        )

        self.status.setText(f"Kör yo {command} …")
        self.exit_label.setText("")

        for button in (
            self.shl_button,
            self.ha_button,
            self.refresh,
            self.overview_button,
            self.log_button
        ):
            button.setEnabled(False)

        p = QProcess(self)
        self.process = p

        p.setProcessChannelMode(QProcess.MergedChannels)

        p.readyReadStandardOutput.connect(
            lambda proc=p: self.read_output(proc)
        )

        p.finished.connect(
            lambda code, status, proc=p: self.finished(
                proc, code, status
            )
        )

        p.errorOccurred.connect(
            lambda error, proc=p: self.process_error(proc, error)
        )

        p.start("yo", [command])

    def read_output(self, proc):
        data = bytes(proc.readAllStandardOutput())

        if data:
            self.raw += data.decode("utf-8", errors="replace")
            self.log.setPlainText(clean_text(self.raw))
            self.log.moveCursor(self.log.textCursor().End)

            doc_height = self.log.document().size().height()
            self.log.setFixedHeight(max(180, int(doc_height + 35)))

    def process_error(self, proc, error):
        if proc != self.process:
            return

        if error == QProcess.FailedToStart:
            command = (
                "duckPUCK-ha"
                if self.league == "ha"
                else "duckPUCK-shl"
            )

            proc.start("bash", ["-lc", f"yo {command}"])
            return

        self.status.setText(
            "Kunde inte starta CLI — se CLI-logg"
        )

    def finished(self, proc, code, _status):
        if proc != self.process:
            return

        self.read_output(proc)

        self._icon_cache = self._build_icon_cache()

        self.render_output(self.raw)

        self.status.setText(
            "Uppdaterad"
            if code == 0
            else "CLI avslutades med fel — se CLI-logg"
        )

        self.exit_label.setText(f"Exit code: {code}")

        for button in (
            self.shl_button,
            self.ha_button,
            self.refresh,
            self.overview_button,
            self.log_button
        ):
            button.setEnabled(True)

        self.sync_buttons()

    @staticmethod
    def numeric_value(value):
        try:
            return float(str(value).replace(",", "."))
        except (ValueError, TypeError):
            return float("-inf")

    def sort_standings(self, key):
        if self.sort_key == key:
            self.sort_reverse = not self.sort_reverse
        else:
            self.sort_key = key
            self.sort_reverse = key != "pos"

        if key == "team":
            self.current_rows.sort(
                key=lambda row: row["team"].casefold(),
                reverse=self.sort_reverse
            )
        else:
            self.current_rows.sort(
                key=lambda row: self.numeric_value(row[key]),
                reverse=self.sort_reverse
            )

        self.render_standings()

    def make_standings_header(self):
        header = QWidget()
        header.setObjectName("standingsHeader")

        layout = QHBoxLayout(header)
        layout.setContentsMargins(5, 5, 5, 5)
        layout.setSpacing(2)

        for index, (title, key) in enumerate(self.SORT_COLUMNS):
            button = QPushButton(title)

            button.setObjectName("columnHeader")
            button.setCursor(Qt.PointingHandCursor)
            button.setFixedHeight(27)

            width = self.COLUMN_WIDTHS[index]

            if width:
                button.setFixedWidth(width)
            else:
                button.setSizePolicy(
                    QSizePolicy.Expanding,
                    QSizePolicy.Preferred
                )

            if key == self.sort_key:
                button.setText(
                    title + (" ▼" if self.sort_reverse else " ▲")
                )
                button.setObjectName("columnHeaderActive")

            button.clicked.connect(
                lambda checked=False, selected=key:
                self.sort_standings(selected)
            )

            layout.addWidget(
                button,
                1 if width == 0 else 0
            )

        return header

    def make_standings_row(self, row, index):
        team = row["team"]

        short, color = TEAM_META.get(
            team,
            ("🏒", "#52657c")
        )

        container = QFrame()
        container.setObjectName(
            "standingsRow" if index % 2 == 0 else "standingsRowAlt"
        )

        layout = QHBoxLayout(container)
        layout.setContentsMargins(5, 6, 5, 6)
        layout.setSpacing(2)

        position = QLabel(row["pos"])
        position.setObjectName("position")
        position.setAlignment(Qt.AlignCenter)
        position.setFixedWidth(25)

        team_widget = QWidget()
        team_layout = QHBoxLayout(team_widget)
        team_layout.setContentsMargins(0, 0, 0, 0)
        team_layout.setSpacing(5)

        badge = self.make_team_icon(team, height=22, max_width=30)

        domain = (
            "hockeyallsvenskan.se"
            if self.league == "ha"
            else "shl.se"
        )

        query = urllib.parse.quote(
            f"{team} site:{domain}"
        )

        name = QLabel(
            f'<a href="https://www.google.com/search?q={query}">'
            f'{html.escape(team)}</a>'
        )
        name.setObjectName("teamName")
        name.setOpenExternalLinks(True)
        name.setWordWrap(True)
        name.setSizePolicy(
            QSizePolicy.Expanding,
            QSizePolicy.Preferred
        )

        team_layout.addWidget(badge)
        team_layout.addWidget(name, 1)

        layout.addWidget(position)
        layout.addWidget(team_widget, 1)

        values = [
            row["m"],
            row["v"],
            row["x"],
            row["f"],
            row["ov"],
            row["of"],
            row["gf"],
            row["ga"],
            row["diff"],
            row["pts"],
            row["pp"],
        ]

        widths = [
            25, 25, 25, 25, 27, 27,
            27, 27, 36, 29, 29
        ]

        for col_index, (value, width) in enumerate(
            zip(values, widths)
        ):
            label = QLabel(str(value))
            label.setAlignment(Qt.AlignCenter)
            label.setFixedWidth(width)

            if col_index == 9:
                label.setObjectName("points")
            else:
                label.setObjectName("statValue")

            layout.addWidget(label)

        return container

    def render_standings(self):
        self.clear_layout(self.standings_content)

        self.standings_content.addWidget(
            self.make_standings_header()
        )

        for i, row in enumerate(self.current_rows):
            self.standings_content.addWidget(
                self.make_standings_row(row, i)
            )

    def make_game_row(self, time, home, away, league_domain):
        row = QFrame()
        row.setObjectName("gameRow")

        layout = QHBoxLayout(row)
        layout.setContentsMargins(12, 10, 12, 10)
        layout.setSpacing(10)

        time_label = QLabel(time)
        time_label.setObjectName("gameTime")
        time_label.setFixedWidth(48)

        home_icon = self.make_team_icon(home, height=22, max_width=28)
        away_icon = self.make_team_icon(away, height=22, max_width=28)

        home_label = QLabel(home)
        home_label.setObjectName("gameTeam")
        home_label.setAlignment(Qt.AlignRight | Qt.AlignVCenter)
        home_label.setWordWrap(True)

        away_label = QLabel(away)
        away_label.setObjectName("gameTeam")
        away_label.setWordWrap(True)

        home_box = QWidget()
        hb = QHBoxLayout(home_box)
        hb.setContentsMargins(0, 0, 0, 0)
        hb.setSpacing(6)
        hb.addStretch(1)
        hb.addWidget(home_label)
        hb.addWidget(home_icon)

        away_box = QWidget()
        ab = QHBoxLayout(away_box)
        ab.setContentsMargins(0, 0, 0, 0)
        ab.setSpacing(6)
        ab.addWidget(away_icon)
        ab.addWidget(away_label)
        ab.addStretch(1)

        versus = QLabel("—")
        versus.setObjectName("versus")
        versus.setFixedWidth(22)
        versus.setAlignment(Qt.AlignCenter)

        query = urllib.parse.quote(
            f"{home} {away} {league_domain} hockey"
        )

        link = QLabel(
            f'<a href="https://www.google.com/search?q={query}">↗</a>'
        )
        link.setObjectName("rowLink")
        link.setOpenExternalLinks(True)
        link.setFixedWidth(20)

        layout.addWidget(time_label)
        layout.addWidget(home_box, 1)
        layout.addWidget(versus)
        layout.addWidget(away_box, 1)
        layout.addWidget(link)

        return row

    def make_news_row(self, headline, league_domain):
        row = QFrame()
        row.setObjectName("newsRow")

        layout = QHBoxLayout(row)
        layout.setContentsMargins(10, 9, 10, 9)
        layout.setSpacing(10)

        dot = QLabel("●")
        dot.setObjectName("newsDot")
        dot.setFixedWidth(12)

        query = urllib.parse.quote(
            f"{headline} site:{league_domain}"
        )

        link = QLabel(
            f'<a href="https://www.google.com/search?q={query}">'
            f'{html.escape(headline)}</a>'
        )
        link.setObjectName("newsHeadline")
        link.setOpenExternalLinks(True)
        link.setWordWrap(True)
        link.setSizePolicy(
            QSizePolicy.Expanding,
            QSizePolicy.Preferred
        )

        arrow = QLabel("↗")
        arrow.setObjectName("rowLink")

        layout.addWidget(dot)
        layout.addWidget(link, 1)
        layout.addWidget(arrow)

        return row

    def render_output(self, raw):
        self._icon_cache = self._build_icon_cache()

        league, rows, news, games, date_label = parse_cli(raw)

        self.current_rows = list(rows)
        self.sort_key = "pos"
        self.sort_reverse = False

        self.render_standings()

        self.clear_layout(self.games_content)
        self.clear_layout(self.news_content)

        domain = (
            "hockeyallsvenskan.se"
            if self.league == "ha"
            else "shl.se"
        )

        date = QLabel(date_label)
        date.setObjectName("dateLabel")
        self.games_content.addWidget(date)

        if games:
            for time, home, away in games:
                self.games_content.addWidget(
                    self.make_game_row(time, home, away, domain)
                )
        else:
            self.games_content.addWidget(
                self.muted_label(
                    "Inga matcher hittades i CLI-utdata."
                )
            )

        if news:
            for headline in news:
                self.news_content.addWidget(
                    self.make_news_row(headline, domain)
                )
        else:
            self.news_content.addWidget(
                self.muted_label(
                    "Inga nyhetsrubriker hittades i CLI-utdata."
                )
            )


STYLE = """
QWidget#root {
    background: #0b111b;
    color: #e7edf5;
}

QScrollArea#mainScroll {
    background: #0b111b;
    border: 0;
}

QScrollArea#mainScroll > QWidget > QWidget {
    background: #0b111b;
}

QLabel#section {
    color: #91a0b3;
    font-size: 10px;
    font-weight: 900;
    letter-spacing: 2px;
}

QLabel#status {
    color: #92a0b2;
    font-size: 11px;
}

QLabel#muted {
    color: #91a0b3;
    font-size: 12px;
    padding: 5px 2px;
}

QPushButton {
    background: #1b2a3d;
    color: #dce6f2;
    border: 1px solid #34465d;
    border-radius: 7px;
    padding: 6px 10px;
    font-size: 10px;
    font-weight: 800;
}

QPushButton:hover {
    background: #293d55;
}

QPushButton:disabled {
    color: #718096;
}

QPushButton#leagueTab {
    padding: 6px 13px;
    font-size: 10px;
    border-radius: 7px;
    background: #1b2a3d;
    color: #aab8ca;
    border: 1px solid #34465d;
}

QPushButton#leagueTab:checked {
    background: #d8f34b;
    color: #111827;
    border-color: #d8f34b;
}

QPushButton#leagueTab:hover {
    border-color: #d8f34b;
}

QPushButton#topTab {
    padding: 6px 10px;
    font-size: 9px;
    border-radius: 7px;
}

QPushButton#topTab:checked {
    background: #d8f34b;
    color: #111827;
    border-color: #d8f34b;
}

QPushButton#refresh {
    min-width: 27px;
    max-width: 27px;
    padding: 5px;
    font-size: 14px;
}

QFrame#card {
    background: #141f2d;
    border: 1px solid #26384d;
    border-radius: 15px;
}

QFrame#gameRow {
    background: #1b2a3d;
    border: 1px solid #2a3d53;
    border-radius: 9px;
}

QFrame#gameRow:hover {
    background: #22364d;
}

QLabel#gameTime {
    color: #d8f34b;
    font-size: 12px;
    font-weight: 900;
}

QLabel#gameTeam {
    color: #e7edf5;
    font-size: 13px;
    font-weight: 750;
}

QLabel#versus {
    color: #91a0b3;
    font-size: 12px;
    font-weight: 700;
}

QLabel#rowLink {
    color: #91a0b3;
    font-size: 14px;
    font-weight: 800;
}

QLabel#dateLabel {
    color: #91a0b3;
    font-size: 11px;
    font-weight: 800;
    padding: 2px 1px 5px 1px;
}

QWidget#standingsHeader {
    background: #223247;
    border-radius: 7px;
}

QPushButton#columnHeader {
    background: transparent;
    color: #9cacc0;
    border: 0;
    border-radius: 4px;
    padding: 3px 0;
    font-size: 9px;
    font-weight: 900;
}

QPushButton#columnHeader:hover {
    background: #344a63;
    color: #ffffff;
}

QPushButton#columnHeaderActive {
    background: transparent;
    color: #d8f34b;
    border: 0;
    border-radius: 4px;
    padding: 3px 0;
    font-size: 9px;
    font-weight: 900;
}

QPushButton#columnHeaderActive:hover {
    background: #344a63;
}

QFrame#standingsRow {
    background: #121c29;
    border-bottom: 1px solid #263548;
}

QFrame#standingsRowAlt {
    background: #182536;
    border-bottom: 1px solid #263548;
}

QLabel#position {
    color: #aab8ca;
    font-size: 10px;
    font-weight: 800;
}

QLabel#teamName {
    color: #e7edf5;
    font-size: 11px;
    font-weight: 700;
}

QLabel#teamName a {
    color: #e7edf5;
    text-decoration: none;
}

QLabel#statValue {
    color: #c7d2df;
    font-size: 10px;
    font-weight: 600;
}

QLabel#points {
    color: #d8f34b;
    font-size: 11px;
    font-weight: 900;
}

QFrame#newsRow {
    background: transparent;
    border-bottom: 1px solid #263548;
}

QLabel#newsDot {
    color: #d8f34b;
    font-size: 10px;
}

QLabel#newsHeadline {
    color: #e7edf5;
    font-size: 12px;
    font-weight: 650;
}

QLabel#newsHeadline a {
    color: #e7edf5;
    text-decoration: none;
}

QLabel#newsHeadline a:hover {
    color: #d8f34b;
}

QPlainTextEdit#log {
    background: #080d14;
    color: #d3deeb;
    border: 1px solid #26384d;
    border-radius: 10px;
    padding: 12px;
}
"""


if __name__ == "__main__":
    app = QApplication(sys.argv)
    app.setDesktopFileName("duckPUCK")
    window = HockeyWindow()
    window.show()
    raise SystemExit(app.exec())
