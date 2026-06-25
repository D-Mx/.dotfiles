alias ios="open -a Simulator"

# Open file(s) in Xcode (defaults to current dir if no arg)
xcode() { open -a Xcode "${@:-.}"; }
