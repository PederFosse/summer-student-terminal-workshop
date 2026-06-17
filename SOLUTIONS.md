# 🔑 Solutions

Spoilers ahead. Try [`README.md`](./README.md) first — peek here only when stuck.
There's usually more than one right answer; these are just one clean way.

---

## Task 1 — moving around

```bash
pwd        # where am I
ls -la     # list all, including hidden
cd ~       # go home
cd -       # jump back
```

---

## Task 2 — build the sandbox

```bash
mkdir -p ~/termis-workshop/notes     # folder + subfolder in one go
touch todo.txt ideas.md              # two empty files, here
mv todo.txt ~/termis-workshop/        # move into the workshop
mv ideas.md ~/termis-workshop/notes/  # move into the notes subfolder
cd ~/termis-workshop
ls -R                                # list recursively
```

---

## Task 3 — writing & reading a file

```bash
echo "improvise" > todo.txt    # overwrite
echo "adapt" >> todo.txt       # append
echo "overcome" >> todo.txt    # append
cat todo.txt                   # whole file
tail -n 1 todo.txt             # last line only
```

Bonus — write several lines at once with a heredoc:

```bash
cat > todo.txt << eof
fuck around
find out
eof
```

---

## Task 4 — finding things

```bash
grep -n "out" todo.txt                  # which line has "out"
find ~/termis-workshop -name "*.md"     # every .md file under the workshop
```

---

## Treasure hunt #1 — find the password

```bash
grep -r "PASSWORD:" ~/treasure     # search inside every file, recursively
```

Add `-n` to also see the line number: `grep -rn "PASSWORD:" ~/treasure`

---

## Task 5 — pipes

```bash
cat todo.txt | wc -l                       # count lines (cat into wc)
sort todo.txt                              # print sorted
find ~/treasure -name "*.txt" | wc -l      # bonus: count the treasure files
```

> `wc -l` alone also works without `cat`: `wc -l < todo.txt`.

---

## Task 6 — wildcard + chaining

```bash
ls notes/*.md && echo "found markdown ✅"
```

`&&` runs the `echo` only if the `ls` succeeded (found at least one match).

---

## Final boss — the project report

```bash
# 1. fresh project
mkdir -p ~/termis-workshop/report && cd ~/termis-workshop/report

# 2. generate some data
for i in 1 2 3 4 5; do echo "task $i done" >> log.txt; done

# 3. add a couple of "errors"
echo "ERROR: disk full" >> log.txt
echo "ERROR: timeout"   >> log.txt

# 4. count errors and save a summary
grep -c "ERROR" log.txt > summary.txt

# 5. append the total line count
echo "total lines: $(wc -l < log.txt)" >> summary.txt

# 6. read the result
cat summary.txt
```

Stretch goals:

```bash
grep "ERROR" log.txt                       # only the error lines
sort log.txt | uniq                        # sorted, duplicates removed
find ~/termis-workshop -name "*.txt"       # every .txt under the workshop
```

---

## Treasure hunt #2 — the grand finale

```bash
grep -rn "part" ~/finale | sort     # find all three parts, in order
```

Read the parts in order to assemble the secret. 🥷
