# Polaris packages

Each subdirectory is one package and contains a `PKGBUILD` (pacman format).

Build a single package:
```
cd packages/<name>
makepkg -s
```

Build the whole repo (CI does this):
```
cd packages
for d in */; do (cd "$d" && makepkg -s); done
repo-add ../repo/polaris.db.tar.gz ../packages/*/*.pkg.tar.zst
```
