# frozen_string_literal: true

cask "shrinkers" do
  version "0.3.1"
  sha256 "38e172c847f39172d7d402b1ad75c7f1c770e6ab902f3c8a580bee59f5608f82"

  url "https://github.com/anthony-rm/shrinkers/releases/download/v#{version}/Shrinkers-#{version}.zip"
  name "Shrinkers"
  desc "Free space in iCloud Photos without deleting memories"
  homepage "https://github.com/anthony-rm/shrinkers"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Shrinkers.app"

  caveats <<~EOS
    Shrinkers is ad-hoc signed (not notarized by Apple), so macOS Gatekeeper
    will warn the first time you open it. Either:

      • Open System Settings → Privacy & Security, scroll to Security and
        click "Open Anyway" (macOS 15 Sequoia and later), or Control-click
        Shrinkers in Applications → Open (macOS 13–14); or
      • run: xattr -dr com.apple.quarantine "#{appdir}/Shrinkers.app"

    Shrinkers reads your photo library through PhotoKit. Photos itself moves
    replaced originals to Recently Deleted (30-day recovery).
  EOS
end
