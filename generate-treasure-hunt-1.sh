#!/usr/bin/env bash
mkdir -p ~/treasure && cd ~/treasure
for d in alpha beta gamma delta; do
  mkdir -p $d/sub
  for i in 1 2 3 4 5; do echo "just regular noise $i" > $d/sub/file$i.txt; done
done
echo "PASSWORD: jeg-elsker-å-bade123" > gamma/sub/file4.txt