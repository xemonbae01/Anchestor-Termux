# Publishing Anchestor so people can `pkg install anchestor`

Anchestor is a Termux thing, so the "sudo apt install nodejs" equivalent
is Termux's own package manager: `pkg install anchestor`. There are
three real routes, from fastest to most official.

## Route 1 — Your own APT repo on GitHub Pages (fastest, you control it)

Build the package and repo index:

```bash
packaging/build-deb.sh 5.0.0 dist
packaging/make-apt-repo.sh dist
```

Publish the `dist/` folder with GitHub Pages (repo Settings → Pages).
Note: Pages on a **private** repo needs a paid GitHub plan, so this
route means making Anchestor-Termux public (it's MIT-licensed already,
and contains no secrets — checked).

Anyone can then install with two commands, once:

```bash
echo "deb [trusted=yes] https://xemonbae01.github.io/Anchestor-Termux/ ./" \
  > $PREFIX/etc/apt/sources.list.d/anchestor.list
pkg update && pkg install anchestor
anchestor-setup
```

After that, updates arrive through normal `pkg upgrade` whenever a new
.deb + index is published. Automate publishing with a GitHub Actions
workflow on version tags so a release is one `git tag` away.

`trusted=yes` skips GPG signature checks. The proper upgrade is signing
the Release file with your own key and shipping the public key — do
that before promoting it widely.

## Route 2 — TUR (Termux User Repository)

TUR is the community repo for Termux. If they accept the package,
anyone installs with:

```bash
pkg install tur-repo
pkg install anchestor
```

Steps: fork github.com/termux-user-repository/tur, add
`tur/anchestor/build.sh` (a draft recipe is in `packaging/tur/`),
open a pull request. Requirements that matter:

- Source must come from a public release tarball with a SHA256.
- The package installs files only; no downloading stuff in postinst.
  Anchestor fits: the .deb ships the command + setup script, and
  `anchestor-setup` does the interactive part when the user runs it.
- Maintainers review; expect a few rounds of changes.

## Route 3 — Official termux-packages

Same recipe format, stricter review, and the package must be generally
useful, build from source, and follow their packaging rules. This is
the "in the main repo like nodejs" endgame. Realistically: ship Route 1
now, try TUR next, and let official come after Anchestor has users.

## Direct .deb (no repo at all)

The built `anchestor_5.0.0_all.deb` can also be shared as a file
(GitHub Release asset, Telegram, anywhere). Install with:

```bash
pkg install ./anchestor_5.0.0_all.deb
anchestor-setup
```

No auto-updates this way, but zero publishing setup.

## What about apt / apk on real Linux?

- **Debian/Ubuntu apt**: same .deb idea, but paths become `/usr/bin/...`
  and Anchestor currently assumes Termux paths, so it needs a small
  port first. Then: own APT repo (as above) or a Launchpad PPA.
- **Alpine apk**: needs an APKBUILD recipe, a signed repository, and
  users adding your repo + key. Also needs the Linux port.

Termux first — that's where Anchestor lives.
