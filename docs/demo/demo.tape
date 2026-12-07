# README demo: list worktrees, mark the two finished ones in the fzf picker, remove them, list again.
# Needs `vhs`, `fzf`, Worktrunk (`wt`), Ruby and bash 4+; nothing is stubbed, everything really runs.
#
#   docs/demo/seed.sh          # builds the throwaway home at /Users/Shared/wt-cleanup-demo
#   vhs docs/demo/demo.tape    # run from the repo root; rewrites docs/demo/demo.gif (committed:
#                              re-render it whenever the picker or its output changes)
#
# It runs against a scratch git repo under /Users/Shared/wt-cleanup-demo (with HOME pointed there) and never
# touches your own repositories or Worktrunk config. The GIF opens and ends on the same title card, so
# it loops cleanly.

Output docs/demo/demo.gif

Require fzf
Require wt
Require python3

Set Shell "bash"
Set FontSize 15
Set Width 1400
Set Height 620
Set Padding 24
Set TypingSpeed 40ms
Set Theme "Catppuccin Mocha"

# Hidden setup: demo home, a modern bash and wt-cleanup on the PATH, and a banner() for the title card
Env HOME "/Users/Shared/wt-cleanup-demo/home"
Hide
Type "export REPO=$PWD GIT_CONFIG_GLOBAL=/Users/Shared/wt-cleanup-demo/home/.gitconfig PATH=/opt/homebrew/bin:$PWD/bin:$PATH && cd /Users/Shared/wt-cleanup-demo/home/src/app"
Enter
Type `banner() { clear; python3 $REPO/docs/demo/banner.py "wt-cleanup" "Clean up Worktrunk worktrees with fzf"; }`
Enter
Type "PS1= && banner"
Enter
Show

# Title card
Sleep 2500ms

Hide
Type "tput cnorm && PS1='$ ' && clear"
Enter
Show

Type@25ms "# Four worktrees. Two are merged and done; two are still in progress."
Enter
Type "wt list"
Sleep 500ms
Enter
Sleep 3s

Ctrl+L
Type@25ms "# Open the picker. Tab marks the two merged ones, Enter removes them."
Enter
Type "wt-cleanup"
Sleep 500ms
Enter
Sleep 2500ms
Type "add-login"
Sleep 800ms
Tab
Sleep 800ms
Ctrl+U
Type "fix-typo"
Sleep 800ms
Tab
Sleep 800ms
Ctrl+U
Sleep 1500ms
Enter
Sleep 2500ms
Type "y"
Enter
Sleep 3s

Ctrl+L
Type@25ms "# Only the two unfinished worktrees are left."
Enter
Type "wt list"
Sleep 500ms
Enter
Sleep 3s

# Back to the title card, so the loop restarts on the frame it began with
Hide
Type "PS1= && banner"
Enter
Show
Sleep 2500ms
