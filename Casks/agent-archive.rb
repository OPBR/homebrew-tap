cask "agent-archive" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.3"
  sha256 arm:   "a2c4a51afe62fe52fa438f6822ae5d8b28cf03afa6567eca7348b59c152b745e",
         intel: "ab254640bd8da57c5d801b9c70d577966bcb64f1c0baca353d2ee81e03598594"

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
