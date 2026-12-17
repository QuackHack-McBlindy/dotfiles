# dotfiles/home/gitignore.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{
  config,
  lib,
  ...
} : let
in {
  file.".gitignore" = ''
    *.bak
    *.backup
    dump/
    **/dump/
    .env
    **/.env
    target/
    **/target/
    release/
    **/release/


    ### SECTION 1: OPERATING SYSTEM ARTIFACTS ###
    # macOS
    .DS_Store
    .AppleDouble
    .LSOverride
    .Spotlight-V100
    .Trashes
    ._*
    .fseventsd

    # Linux
    .directory
    .trash-*
    *.swp
    *.swo
    *.un~

    ### SECTION 2: EDITOR/IDE ARTIFACTS ###
    # VS Code
    .vscode/
    !.vscode/settings.json
    !.vscode/tasks.json
    !.vscode/launch.json
    !.vscode/extensions.json
    *.code-workspace

    # IntelliJ
    .idea/
    *.iml
    *.ipr
    *.iws
    *.ids
    *.orig

    # Vim
    *.swp
    *.swo
    *.un~
    Session.vim
    .netrwhist

    # Sublime Text
    *.sublime-workspace
    *.sublime-project

    # EMACS
    *~
    \#*\#
    /.emacs.desktop
    /.emacs.desktop.lock
    .elc
    auto-save-list
    tramp
    .\#*

    ### SECTION 3: DEVELOPMENT ARTIFACTS ###
    # General
    build/
    dist/
    out/
    *.exe
    *.dll
    *.so
    *.dylib
    *.o
    *.a
    *.lib
    *.sln
    *.suo
    *.user
    *.cache

    # Python
    __pycache__/
    *.py[cod]
    .python-version
    .pytest_cache/
    venv/
    env/
    .env/
    .venv/
    *.egg-info/
    .eggs/

    # Node.js
    node_modules/
    npm-debug.log*
    yarn-debug.log*
    yarn-error.log*
    .pnp/
    .pnp.js
    .yarn-integrity

    # Java
    *.class
    *.jar
    *.war
    *.ear
    *.nar
    hs_err_pid*

    # Rust
    /target/
    **/*.rs.bk


    # C/C++
    *.depend
    *.layout
    *.layout.bak
    *.dSYM/

    ### SECTION 4: SECURITY SENSITIVE FILES ###
    # Never commit secrets!
    *.key
    *.pem
    *.crt
    *.pub
    *.priv
    *.secret
    *.token
    *.env
    .env.local
    .env.*.local
    secrets.yml
    vault.yml
    *.kdbx
    htpasswd
    **/credentials*
    **/passwd
    **/shadow
    **/known_hosts

    ### SECTION 5: BUILD SYSTEMS ###
    # Nix
    result
    result-*
    *.drv
    .direnv/


    # CI/CD
    .circleci/
    .gitlab-ci.yml
    .azure-pipelines/
    .cache/
    .coverage

    ### SECTION 6: PROJECT-SPECIFIC PATTERNS ###
    # Local development artifacts
    played_news.txt
    speedtest_speeds.txt
    borg_settings.txt
    *_DECRYPTED

    # Temporary files
    *.log
    *.tmp
    *.bak
    *.pid
    *.sock

    # Experimental/development directories
    #develop/*
    #!develop/python/flake.nix
    #!develop/python/.envrc
    #!develop/bash/

    # Documentation artifacts
    _site/
    .sass-cache/
    .jekyll-metadata

    ### SECTION 7: VERSION CONTROL METADATA ###
    # Git
    .git-rewrite/
    .gitattributes
    .gitconfig
    .gitkeep
    .gitmodules

    # Mercurial
    .hg/
    .hgignore

    # Subversion
    .svn/

    ### SECTION 8: MISCELLANEOUS ###
    # Compression files
    *.7z
    *.dmg
    *.gz
    #*.iso
    #*.rar
    #*.tar
    #*.zip

    # Media files
    #*.mp4
    *.mov
    *.avi
    *.mkv
    #*.wav
    #*.mp3

    # Documents
    #*.pdf
    #*.doc
    *.docx
    *.xls
    *.xlsx
    *.ppt
    *.pptx

    # Prevent accidental commit of large files
    *.psd
    *.tiff
    *.bmp

  '';

  }
