#!/usr/bin/env python3
# 🐈 Kitty kitten ⮞ copy previous command output

import subprocess
import sys

from kittens.tui.handler import Handler


class CopyOutput(Handler):

    def main(self):
        pass

    def on_start(self):
        try:
            result = subprocess.run(
                [
                    "kitty",
                    "@",
                    "get-text",
                    "--match",
                    "id:self",
                    "--extent",
                    "all",
                ],
                capture_output=True,
                text=True,
                check=True,
            )

            output = result.stdout

            subprocess.run(
                ["wl-copy"],
                input=output,
                text=True,
                check=True,
            )

        except subprocess.CalledProcessError as error:
            print(f"Copy failed: {error}", file=sys.stderr)

        self.quit_loop(0)


def main(args):
    from kittens.tui.loop import Loop

    loop = Loop()
    loop.loop(CopyOutput())
