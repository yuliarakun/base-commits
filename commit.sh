#!/bin/bash
for i in $(seq 1 100)
do
  echo "commit $i - $(date)" >> log.txt
  git add .
  git commit -m "update $i"
  echo "Done commit $i"
done
