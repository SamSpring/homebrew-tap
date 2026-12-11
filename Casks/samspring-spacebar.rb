# frozen_string_literal: true

cask "samspring-spacebar" do
  version "2.5.0"
  sha256 "172c7f1469ec03972b32107a8ea0c1285f670ddb494692ec08895039d58c5730"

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
