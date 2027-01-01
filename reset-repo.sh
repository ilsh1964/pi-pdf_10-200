clear
git checkout --orphan temp_branch
git add -A
git commit -m "Initial commit"
git branch -D main
git branch -m main
git push --force origin main

sleep 3
echo
echo
echo
SIZE=$(du -hs .git)
echo "Current size of .git: $SIZE"
echo
echo
# Delete references to previous commits
git reflog expire --expire=now --expire-unreachable=now --all

# Remove unreachable objects and repack the repository
git gc --prune=now --aggressive

# Check repository size
SIZE=$(du -hs .git)
echo
echo
echo "Current size of .git: $SIZE"
