cask "agent-archive" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "847a3668f9714b582076d4513c22b4a4e482dd6e5c7572ff60008b0b9e48f895",
         intel: "604cc740ada591fbaa4e40cbef5d9e18e0f8824b8c72c663f593e2641f2d1004"

  url "https://github.com/OPBR/agent-archive/releases/download/v#{version}/Agent.Archive_#{version}_#{arch}.dmg"
  name "Agent Archive"
  desc "Local-first archive for AI coding-agent conversations"
  homepage "https://archive.opbr.xyz"

  app "Agent Archive.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/Agent Archive.app"],
                   must_succeed: false
  end

  caveats <<~EOS
    Agent Archive is not currently code-signed or notarized. Homebrew clears
    the quarantine flag for this app so it can open without the "damaged"
    warning. Direct DMG downloads still need:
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
