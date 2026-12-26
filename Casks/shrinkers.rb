# frozen_string_literal: true

cask "shrinkers" do
  version "0.3.0"
  sha256 "0d35a25532d53f2f9523288f45fd787e4431cfc6c252f65a8d3cbf45b8c1a5d6"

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
