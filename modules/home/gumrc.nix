# dotfiles/home/gumrc.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{
  config,
  lib,
  ...
} : let
in {
  file.".gumrc" = ''
    # 🦆 says ⮞ my default Gum config

    #===🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆
    # 🦆 says ⮞ GUM CHOOSE

    export GUM_CHOOSE_CURSOR="🦆 ➤ " # 🦆 says ⮞ Pointing finger for selection
    export GUM_CHOOSE_CURSOR_FOREGROUND="214" # 🦆 says ⮞ Orange
    #export GUM_CHOOSE_HEADER="🦆 Make your choice!" # 🦆 says ⮞ Fun header
    export GUM_CHOOSE_HEADER_FOREGROUND="45" # 🦆 says ⮞ Blue-Green
    export GUM_CHOOSE_SELECTED_PREFIX="✅ " # 🦆 says ⮞ Green checkmark for selected items
    export GUM_CHOOSE_UNSELECTED_PREFIX="⚪ " # 🦆 says ⮞ Empty circle for unselected
    export GUM_CHOOSE_CURSOR_PREFIX="🔥 " # 🦆 says ⮞ Fire icon for the cursor
    export GUM_CHOOSE_ITEM_FOREGROUND="15" # 🦆 says ⮞ White
    export GUM_CHOOSE_SELECTED_FOREGROUND="46" # 🦆 says ⮞ Green

    # 🦆 says ⮞ Set behavior
    export GUM_CHOOSE_HEIGHT="12" # 🦆 says ⮞ Show more options
    export GUM_CHOOSE_SHOW_HELP="true" # 🦆 says ⮞ Show keybinds
    export GUM_CHOOSE_NO_LIMIT="true" # 🦆 says ⮞ Allow multiple selections

    #===🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆
    # 🦆 says ⮞ GUM CONFIRM

    export GUM_CONFIRM_PROMPT_FOREGROUND="214" # 🦆 says ⮞ Orange
    export GUM_CONFIRM_SELECTED_FOREGROUND="46" # 🦆 says ⮞ Green for selected option
    export GUM_CONFIRM_SELECTED_BACKGROUND="0" # 🦆 says ⮞ Black background
    export GUM_CONFIRM_UNSELECTED_FOREGROUND="244" # 🦆 says ⮞ Gray for unselected
    export GUM_CONFIRM_UNSELECTED_BACKGROUND="0" # 🦆 says ⮞ Black background

    # 🦆 says ⮞ Custom messages
    export GUM_CONFIRM_AFFIRMATIVE="👍 Yes"
    export GUM_CONFIRM_NEGATIVE="👎 No"
    export GUM_CONFIRM_SHOW_HELP="true" # 🦆 says ⮞ Show help keybinds

    # 🦆 says ⮞ Behavior
    export GUM_CONFIRM_TIMEOUT="10s" # 🦆 says ⮞ Auto-cancel after 10s


    #===🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆
    # 🦆 says ⮞ GUM PAGER

    export GUM_PAGER_FOREGROUND="46" # 🦆 says ⮞ Bright green text
    export GUM_PAGER_BACKGROUND="0" # 🦆 says ⮞ Black background
    export GUM_PAGER_LINE_NUMBER_FOREGROUND="214" # 🦆 says ⮞ Orange line numbers
    export GUM_PAGER_MATCH_FOREGROUND="51" # 🦆 says ⮞ Cyan match text
    export GUM_PAGER_MATCH_HIGHLIGHT_FOREGROUND="235" # 🦆 says ⮞ Dark match highlight
    export GUM_PAGER_MATCH_HIGHLIGHT_BACKGROUND="225" # 🦆 says ⮞ Pink highlight
    export GUM_PAGER_HELP_FOREGROUND="244" # 🦆 says ⮞ Gray help text

    # 🦆 says ⮞ Enable features
    export GUM_PAGER_SHOW_LINE_NUMBERS="true" # 🦆 says ⮞ Show line numbers
    export GUM_PAGER_SOFT_WRAP="true" # 🦆 says ⮞ Enable soft wrapping
    export GUM_PAGER_TIMEOUT="30s" # 🦆 says ⮞ Auto-exit after 30 seconds


    #===🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆
    # 🦆 says ⮞ GUM STYLE

    export FOREGROUND="46" # 🦆 says ⮞ Bright green text
    export BACKGROUND="0" # 🦆 says ⮞ Black background
    export BORDER="rounded" # 🦆 says ⮞ Rounded border for a cool look
    export BORDER_FOREGROUND="214" # 🦆 says ⮞ Orange border
    export BORDER_BACKGROUND="0" # 🦆 says ⮞ Black background
    export ALIGN="center" # 🦆 says ⮞ Center the text
    export HEIGHT="3" # 🦆 says ⮞ Set height for better visibility
    export WIDTH="40" # 🦆 says ⮞ Define width for a neat display
    export MARGIN="1 1" # 🦆 says ⮞ Add some space around
    export PADDING="1 2" # 🦆 says ⮞ Give text some breathing room
    export BOLD="true" # 🦆 says ⮞ Make text bold
    export ITALIC="true" # 🦆 says ⮞ Add style with italics
    export UNDERLINE="true" # 🦆 says ⮞ Emphasize text with underline


    #===🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆
    # 🦆 says ⮞ GUM FILE

    export GUM_FILE_CURSOR="🔍"
    export GUM_FILE_CURSOR_FOREGROUND="214" # 🦆 says ⮞ Orange
    export GUM_FILE_SYMLINK_FOREGROUND="51" # 🦆 says ⮞ Cyan
    export GUM_FILE_DIRECTORY_FOREGROUND="33" # 🦆 says ⮞ Yellow
    export GUM_FILE_FILE_FOREGROUND="15" # 🦆 says ⮞ White
    export GUM_FILE_PERMISSIONS_FOREGROUND="244" # 🦆 says ⮞ Gray
    export GUM_FILE_SELECTED_FOREGROUND="196" # 🦆 says ⮞ Red
    export GUM_FILE_FILE_SIZE_FOREGROUND="35" # 🦆 says ⮞ Magenta
    export GUM_FILE_HEADER_FOREGROUND="45" # 🦆 says ⮞ Blue-Green

    # 🦆 says ⮞ Set behavior
    export GUM_FILE_PATH="$HOME" # 🦆 says ⮞ Start browsing from home
    export GUM_FILE_ALL="true" # 🦆 says ⮞ Show hidden files
    export GUM_FILE_FILE="true" # 🦆 says ⮞ Allow selecting files
    export GUM_FILE_DIRECTORY="true" # 🦆 says ⮞ Allow selecting directories
    export GUM_FILE_SHOW_HELP="true" # 🦆 says ⮞ Show help key binds
    export GUM_FILE_TIMEOUT="30s" # 🦆 says ⮞ Auto-exit after 30s
    export GUM_FILE_HEADER="🎉 Pick a file or folder! 🎉"
    export GUM_FILE_HEIGHT="15" # 🦆 says ⮞ Show more entries


    #===🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆
    # 🦆 says ⮞ GUM LOG

    export GUM_LOG_LEVEL="info"
    export GUM_LOG_LEVEL_FOREGROUND="51" # 🦆 says ⮞ Cyan
    export GUM_LOG_TIME_FOREGROUND="208" # 🦆 says ⮞ Orange
    export GUM_LOG_PREFIX_FOREGROUND="45" # 🦆 says ⮞ Blue-Green
    export GUM_LOG_MESSAGE_FOREGROUND="15" # 🦆 says ⮞ White
    export GUM_LOG_SEPARATOR_FOREGROUND="244" # 🦆 says ⮞ Gray

    # 🦆 says ⮞ Set behavior
    export GUM_LOG_FORMATTER="text" # 🦆 says ⮞ Keep it simple
    export GUM_LOG_TIME="15:04:05" # 🦆 says ⮞ Show only time
    export GUM_LOG_MIN_LEVEL="debug" # 🦆 says ⮞ Show all logs
    export GUM_LOG_PREFIX="🚀 LOG" # 🦆 says ⮞ Fun prefix


    #===🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆🦆
    # 🦆 says ⮞ GUM INPUT

    export GUM_INPUT_PROMPT="💬 " # 🦆 says ⮞ Chat bubble prompt
    export GUM_INPUT_PROMPT_FOREGROUND="214" # 🦆 says ⮞ Orange prompt color
    export GUM_INPUT_CURSOR_MODE="blink"  # 🦆 says ⮞ Blinking cursor for effect
    export GUM_INPUT_CURSOR_FOREGROUND="51" # 🦆 says ⮞ Cyan cursor color
    export GUM_INPUT_PLACEHOLDER="Start typing... ✍️"  # 🦆 says ⮞ Fun placeholder
    export GUM_INPUT_PLACEHOLDER_FOREGROUND="244" # 🦆 says ⮞ Gray placeholder text
    export GUM_INPUT_HEADER="🔍 Enter your input below:" # 🦆 says ⮞ Fun header
    export GUM_INPUT_HEADER_FOREGROUND="45" # 🦆 says ⮞ Blue-Green header color
    export GUM_INPUT_WIDTH="30" # 🦆 says ⮞ Limit input width for a neat look
    export GUM_INPUT_SHOW_HELP="true" # 🦆 says ⮞ Show help keybinds
    export GUM_INPUT_TIMEOUT="20s" # 🦆 says ⮞ Auto-cancel after 20 seconds
  '';

  }
