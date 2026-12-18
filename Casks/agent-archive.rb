cask "agent-archive" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.1"
  sha256 arm:   "a5b51f41a48ef1450cc2f92750cf53e23c7e1aa1323a2c69594336f743484876",
         intel: "2ebb169d23525f52d64882c665fa0fccfc32bf7220fd5b4541c32cb462d44ce3"

  url "https://github.com/OPBR/agent-archive/releases/download/v#{version}/Agent.Archive_#{version}_#{arch}.dmg"
  name "Agent Archive"
  desc "Local-first archive for AI coding-agent conversations"
  homepage "https://archive.opbr.xyz"

  app "Agent Archive.app"

  caveats <<~EOS
    Agent Archive is not currently code-signed or notarized. If macOS blocks
    first launch, right-click the app and choose Open, or allow it in System
    Settings > Privacy & Security. If macOS reports the app as damaged, run:
      xattr -dr com.apple.quarantine "/Applications/Agent Archive.app"
  EOS

  zap trash: [
    "~/Library/Application Support/dev.agentarchive.app",
    "~/Library/Caches/dev.agentarchive.app",
    "~/Library/WebKit/dev.agentarchive.app",
    "~/Library/Preferences/dev.agentarchive.app.plist",
    "~/Library/Saved Application State/dev.agentarchive.app.savedState",
  ]
end
