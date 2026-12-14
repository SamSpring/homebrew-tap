# frozen_string_literal: true

cask "samspring-spacebar" do
  version "2.5.1"
  sha256 "22c83e10404b92c70b3867782258642ad2b0bfe8b9b31105176f8d84a624f3a3"

  url "https://github.com/SamSpring/SpaceBar-Public/releases/download/v#{version}/SpaceBar-#{version}-arm64.zip"
  name "SpaceBar"
  desc "Menu bar spacers, dividers, and a flexible gap"
  homepage "https://samspring.github.io/SpaceBar-Public/"

  livecheck do
    url "https://github.com/SamSpring/SpaceBar-Public"
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "SpaceBar.app"

  uninstall quit: "local.samuelaviv.MenuBarSpacers"
end
