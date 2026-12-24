cask "agent-archive" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "7da7e7f1503f25b0ea664441cdeec5e9d55e76697b7b9740743b2890416327fa",
         intel: "da0960eb9ad79307d9929b11d7dd43a73f87bc01ee96acda0a687c95e2cedea8"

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
