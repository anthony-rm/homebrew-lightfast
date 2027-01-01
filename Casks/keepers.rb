# frozen_string_literal: true

cask "keepers" do
  version "0.8.0"
  sha256 "c7ba0834b088f15c0b02316936acd8c2f125b41ca8be6037cb39b75171d4bf74"

  url "https://github.com/anthony-rm/keepers/releases/download/v#{version}/Keepers-#{version}.zip"
  name "Keepers"
  desc "Find and clear near-duplicate photos in Apple Photos"
  homepage "https://github.com/anthony-rm/keepers"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Keepers.app"

  caveats <<~EOS
    Keepers is ad-hoc signed (not notarized by Apple), so macOS Gatekeeper
    will warn the first time you open it. Either:

      • Open System Settings → Privacy & Security, scroll to Security and
        click "Open Anyway" (macOS 15 Sequoia and later), or Control-click
        Keepers in Applications → Open (macOS 13–14); or
      • run: xattr -dr com.apple.quarantine "#{appdir}/Keepers.app"

    Keepers reads your photo library through PhotoKit. Photos itself moves
    marked photos to Recently Deleted (30-day recovery).
  EOS
end
