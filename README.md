# Hvordan herje i termisen

A short, hands-on talk on going from terminal beginner to terminal ninja.
Each section builds on the last. Try every command yourself — muscle memory beats slides.

> 🧠 **Try the tasks first!** Solutions live in [`SOLUTIONS.md`](./SOLUTIONS.md).
> Peek only when you're truly stuck — struggling a little is how it sticks.

---

## 0. The mental model

- The terminal is just a place to type commands instead of clicking.
- You are always *somewhere* (a directory). Most commands act on "here".
- Pattern: `command [options] [arguments]` → e.g. `ls -l /tmp`.
- Stuck? `Ctrl+C` cancels. `q` quits most viewers. `clear` wipes the screen.

---

## 1. `man` — the built-in manual 📖

Before we start: you never *have* to google a command. The terminal explains itself.

```bash
man ls        # full manual for ls (q to quit, / to search)
ls --help     # quick summary (works for most commands)
```

> 💡 see an unknown command? `man <command>` first.

---

## 2. Where am I & moving around

| Command | Does |
|---|---|
| `pwd` | print working directory ("where am I") |
| `ls` | list files here |
| `ls -la` | list **all** (incl. hidden) with details |
| `cd folder` | go into a folder |
| `cd ..` | go up one level |
| `cd ~` or `cd` | go home |
| `cd -` | jump back to previous directory |

**🎯 Task 1:**
1. Find out where you are.
2. List everything here, including hidden files.
3. Go to your home folder.
4. Jump back to where you just were.

---

## 3. Making & destroying things

| Command | Does |
|---|---|
| `mkdir name` | make a directory |
| `mkdir -p a/b/c` | make nested dirs in one go |
| `touch file.txt` | create an empty file (or update its timestamp) |
| `cp src dst` | copy |
| `cp -r dir dst` | copy a folder |
| `mv src dst` | move **or** rename |
| `rm file` | delete a file |
| `rm -r dir` | delete a folder ⚠️ |

> ⚠️ `rm` has no recycle bin. Think before you `rm -rf`.

**🎯 Task 2:** Build a sandbox we'll reuse for the rest of the talk, at `~/termis-workshop`.
1. Make the folder `~/termis-workshop` with a `notes` subfolder inside it.
2. Create two empty files where you are now: `todo.txt` and `ideas.md`.
3. Move `todo.txt` into the workshop folder, and `ideas.md` into the `notes` subfolder.
4. Go into the workshop folder and list everything in it, including subfolders.

---

## 4. Reading files without opening an editor

| Command | Does |
|---|---|
| `cat file` | dump whole file |
| `less file` | scroll a file (`q` to quit, `/` to search) |
| `head -n 5 file` | first 5 lines |
| `tail -n 5 file` | last 5 lines |
| `tail -f log` | follow a file live (great for logs) |
| `echo "text"` | print text |
| `echo "text" > file` | write text to file (overwrite) |
| `echo "text" >> file` | append text to file |

**🎯 Task 3:**
1. Write a first line into `todo.txt` (overwrite whatever's there).
2. Add two more lines to it (append, don't overwrite).
3. Print the whole file.
4. Print only the last line.

---

## 5. Finding things (the real productivity jump)

| Command | Does |
|---|---|
| `grep "word" file` | find lines containing a word |
| `grep -ri "word" .` | search recursively, case-insensitive, here |
| `grep -n "word" file` | show line numbers |
| `find . -name "*.md"` | find files by name/pattern |
| `find . -type d` | find directories |
| `which cmd` | where a command lives |
| `history` | everything you've typed |

**🎯 Task 4:**
1. Find which line of `todo.txt` contains the word "out" (show its line number).
2. Locate every markdown (`.md`) file anywhere under `~/termis-workshop`.

---

## 6. 🗺️ Treasure hunt #1 — find the password

Run the setup script to scatter a bunch of files under `~/treasure`:

```bash
./generate-treasure-hunt-1.sh
```

**🎯 Find the treasure — terminal only:**
A password is hidden in one of the files, in the format `PASSWORD: xxxxxxx`.
Search the whole `~/treasure` folder and find it. (Hint: which command searches *inside* files, recursively?)

---

## 7. Pipes & stuff

This is the big idea: **small tools, chained together.**
`|` (pipe) sends the output of one command into the next.

| Symbol | Does |
|---|---|
| `\|` | pipe output → next command |
| `>` | redirect output to file (overwrite) |
| `>>` | redirect output to file (append) |
| `wc -l` | count lines |
| `sort` | sort lines |

**🎯 Task 5:**
1. Count how many lines `todo.txt` has.
2. Print its lines in sorted order.
3. Bonus: count how many `.txt` files the treasure hunt created under `~/treasure`.

---

## 8. Speed tricks (where the saved time lives) ⌨️

> **macOS note:** `Cmd` shortcuts control the *terminal window* (Terminal/iTerm).
> `Ctrl` shortcuts control the *command line* and work everywhere.

- **Tab** = autocomplete. Half-type a name, hit Tab. Use it constantly.
- **↑ / ↓** = scroll previous commands.
- **`Ctrl+R`** = search history (fuzzy). Type a bit and it surfaces. 🔥
- **`Cmd+K`** = clear the whole terminal window (macOS). Text version: `clear` or **`Ctrl+L`**.
- **`Ctrl+A` / `Ctrl+E`** = jump to start / end of line.
- **`Ctrl+C`** = cancel whatever is running.
- `cmd1 && cmd2` = run cmd2 only if cmd1 succeeds.
- `*` wildcard: `rm *.txt`, `ls notes/*.md`.

**🎯 Task 6:** In your workshop folder, list every `.md` file inside `notes/` using a wildcard, and *only if that succeeds*, print a "found markdown ✅" message — all on one line.

---

## 9. 🏆 Final boss: put it all together

Build a tiny "project report" using everything above — no editor. Work in `~/termis-workshop/report`.

**🎯 Steps:**
1. Make a fresh `report` folder under your workshop and go into it.
2. Generate some data: write 5 lines like `task 1 done`, `task 2 done`, … into `log.txt`.
3. Append two "error" lines to `log.txt` (each starting with `ERROR:`).
4. Count how many lines contain `ERROR` and save that number into `summary.txt`.
5. Append the total line count of `log.txt` to `summary.txt` too.
6. Read `summary.txt`.

**🎯 Stretch goals:**
- Show only the error lines of the log.
- Print the log sorted, with duplicate lines removed.
- Find every `.txt` file anywhere under your workshop folder.

---

## 10. 🗺️ Treasure hunt #2 — the grand finale

A secret password is split into pieces, scattered across many files. Run the setup:

```bash
./generate-finale.sh
```

**🎯 Assemble the password:** the three parts live in files under `~/finale`, each line starting with `part`. Find all three with a single search and read the secret in order.

---

## 11. Cleanup

```bash
rm -r ~/termis-workshop ~/treasure ~/finale   # remove all sandboxes (careful!)
```

---

## 🥷 Ninja cheat sheet

```
man  --help                  # help yourself
pwd  ls -la  cd  cd -         # navigate
mkdir -p  touch  cp -r  mv    # create
rm -r                         # destroy (no undo!)
cat  less  head  tail -f      # read
grep -rni  find  which        # search
|  >  >>  wc  sort  uniq  du  # combine
Tab  Ctrl+R  Cmd+K  !!  &&  * # speed
```

> The ninja secret: you don't memorize commands, you memorize **how to combine them.**
