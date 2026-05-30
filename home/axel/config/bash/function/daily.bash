daily() {
  sudo rpm -aV
  sudo dnf distro-sync
  sudo dnf upgrade --refresh
  sudo dnf clean all
}
