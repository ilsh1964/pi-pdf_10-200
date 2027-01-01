#!/bin/bash
git status | grep -q "nothing to commit"
if [ $? != "0" ]; then
  clear
  TS=$(date -I)
  git add .
  git commit -m "$TS Update"
  git push origin main
  echo
  echo === END OF COMMIT ===========
  echo
else
    echo "Nothing to commit"
fi
