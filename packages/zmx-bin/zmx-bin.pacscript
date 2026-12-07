pkgname="zmx-bin"
gives="zmx"
pkgver="1.0.3.mod.1.1"
pkgdesc="Session persistence for terminal processes (fork with --min-window and session info)"
url="https://github.com/lutianyu2001/zmx"
arch=('amd64' 'arm64')
maintainer=("q0wkp <q0wkp@users.noreply.github.com>")
source_amd64=("${url}/releases/download/v1.0.3-mod.1.1/zmx-1.0.3-mod.1.1-linux-x86_64.tar.gz")
source_arm64=("${url}/releases/download/v1.0.3-mod.1.1/zmx-1.0.3-mod.1.1-linux-aarch64.tar.gz")
sha256sums_amd64=("2bbd93f3970bbf25c90ae0475d048e1df33b8cf09a23a213bbad25b3abda12c1")
sha256sums_arm64=("aa13b25222746756071461ac0547c2a0afc3a72dac74043151d060a4df22f965")

package() {
  install -Dm755 "${srcdir}/zmx" -t "${pkgdir}/usr/bin"
  # The license texts the archive carries: the project's, and those of what is built into it.
  local f
  for f in "${srcdir}"/LICENSE* "${srcdir}"/COPYING* "${srcdir}"/NOTICE*; do
    if [ -f "$f" ]; then install -Dm644 "$f" -t "${pkgdir}/usr/share/doc/${pkgname}"; fi
  done
  if [ -d "${srcdir}/third-party" ]; then
    install -dm755 "${pkgdir}/usr/share/doc/${pkgname}"
    cp -r --no-preserve=ownership "${srcdir}/third-party" "${pkgdir}/usr/share/doc/${pkgname}/"
  fi
}
