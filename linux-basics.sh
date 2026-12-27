#!/usr/bin/env bash
# The line above is called a "shebang". It tells the computer to run
# this file using a program called Bash, which reads and carries out
# the commands below, one at a time, from top to bottom.
#
# Any other line starting with "#" is a comment. Bash ignores it.
# Comments are notes for people reading the script.
#
# What this script does: it creates these folders (also called
# "directories") inside a folder that you choose when you run it:
#
#   project/
#   ├── docs/
#   ├── src/
#   │   ├── modules/
#   │   └── config/
#   └── logs/


# "set" turns on some safety settings, so mistakes don't go unnoticed:
#   -e           stop the script if a command fails
#   -u           treat the use of an undefined variable (a named value
#                that was never set) as an error
#   -o pipefail  if commands are chained with "|" (explained below),
#                count the chain as failed if any one of them fails
set -euo pipefail


# A "function" is a named group of commands. Writing it here does not
# run it. It runs later, when we use its name.
choose_directory() {
    # "pwd" means "print working directory". The working directory is
    # the folder you are in right now.
    echo "You are currently in:"
    pwd

    # "while true" repeats the lines down to "done" again and again,
    # until "break" tells it to stop.
    while true; do
        # "read" waits for you to type something and press Enter.
        #   -r   treat a backslash "\" as an ordinary character
        #   -p   show this message (the "prompt") first
        # What you type is stored in a variable called "target".
        read -r -p "Type the correct directory (or press Enter to stay here): " target

        # A "~" is shorthand for your home folder. Bash does not expand
        # it in typed input, so this line replaces a leading "~" with
        # your home folder, which is stored in "HOME".
        target="${target/#\~/$HOME}"

        # -z means "is empty". "." means "the folder I am in now".
        if [ -z "$target" ]; then
            target="."
        fi

        # "cd" means "change directory": it moves into another folder.
        # The quotes keep names containing spaces in one piece, and
        # "--" says that what follows is a folder name, not an option.
        # If cd works, we leave the loop. If not, we ask again.
        if cd -- "$target"; then
            break
        fi
        echo "Could not open that directory. Please try again."
    done

    echo "Working in:"
    pwd
}


# Run the function now, before creating any folders.
choose_directory


# "mkdir" means "make directory". It creates folders.
#
# The "-p" option (p for "parents") does two helpful things:
#   1. It creates any missing outer folders. For example, to make
#      project/src/modules it first makes project, then src.
#   2. It does not complain if a folder already exists, so you can
#      safely run this script more than once.
#
# The "/" separates a folder from the folder inside it.
#
# The "\" at the end of a line means "this command continues on the
# next line". It is only there to make the list easier to read.
# Nothing may come after the "\", not even a space.
mkdir -p project/docs \
         project/src/modules \
         project/src/config \
         project/logs


# "echo" prints a message on the screen.
echo "Directory structure created:"

# Show the result, so you can check that it worked.
#   find project   list everything inside "project", including itself
#   -type d        only list directories (d), not ordinary files
#   |              a "pipe": sends the output of the command on the
#                  left into the command on the right
#   sort           put the lines in order
find project -type d | sort


# ---------------------------------------------------------------
# Practice section: some common file commands.
# Everything below works only with example files inside "project".
# Running the script again replaces these example files.
# ---------------------------------------------------------------

echo
echo "--- touch: create an empty file ---"
# If the file already exists, "touch" keeps its contents and only
# updates the time it was last changed.
touch project/docs/notes.txt
echo "Created project/docs/notes.txt"

echo
echo "--- echo: write text into a file ---"
# ">" sends the output into a file, REPLACING what was there.
# ">>" adds to the end of the file instead. Take care not to mix them up.
echo "Line 1: Linux basics" >  project/docs/notes.txt
echo "Line 2: touch"        >> project/docs/notes.txt
echo "Line 3: echo"         >> project/docs/notes.txt
echo "Line 4: cat"          >> project/docs/notes.txt
echo "Line 5: copy"         >> project/docs/notes.txt
echo "Line 6: move"         >> project/docs/notes.txt
echo "Added six lines to notes.txt"

echo
echo "--- cat: show a whole file ---"
cat project/docs/notes.txt

echo
echo "--- cp: copy a file ---"
# The first name is the original, the second is the new copy.
# The original stays where it is.
cp project/docs/notes.txt project/src/notes-copy.txt
echo "Copied notes.txt to project/src/notes-copy.txt"

echo
echo "--- mv: move or rename a file ---"
# Unlike "cp", the file no longer exists in its old place.
# Here the file is moved AND given a new name.
mv project/src/notes-copy.txt project/src/config/notes-backup.txt
echo "Moved the copy to project/src/config/notes-backup.txt"

echo
echo "--- ln -s: create a symbolic link (a shortcut) ---"
# The first path is what the link points to, the second is the link.
# A relative target is read from the folder that holds the LINK,
# not the folder you are in. ".." means "one folder up".
#   -s   make a symbolic link
#   -f   replace a link left over from an earlier run
ln -sf ../docs/notes.txt project/logs/notes-link.txt
# "ls -l" lists a file with details. The "->" shows where a link points.
ls -l project/logs/notes-link.txt

echo
echo "--- cat: read a file through the link ---"
# Opening the link shows the contents of the file it points to.
cat project/logs/notes-link.txt

echo
echo "--- head: show the start of a file ---"
# "-n 2" means "2 lines". Without it, head shows 10 lines.
head -n 2 project/docs/notes.txt

echo
echo "--- tail: show the end of a file ---"
# Without "-n", tail also shows 10 lines.
tail -n 2 project/docs/notes.txt