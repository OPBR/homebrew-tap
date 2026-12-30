cask "agent-archive" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.1"
  sha256 arm:   "2394821a7a13744b304cab2f352d1a9fad1affa83703fb3a39cd68db9b400bae",
         intel: "2069f61a5ce9a29b6bc64e9a2f335519ba93a7d2b557dcc6535831708ee6b88f"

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
