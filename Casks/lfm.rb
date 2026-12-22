# Written by lfm's release/cask.sh on each release; edits here are replaced.
cask "lfm" do
  version "0.3.1"

  on_macos do
    on_arm do
      sha256 "3cce9dd022233d605eb9e5d1a4e22d97343c4a41ce610314aa528a5a816fb801"
      url "https://github.com/Anonyfox/lfm/releases/download/v#{version}/lfm_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "1938eda3d4394ae9dea8c645683aba1161cd8995e3d0aa989485a1a4d3358030"
      url "https://github.com/Anonyfox/lfm/releases/download/v#{version}/lfm_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "122028c6fed104fda7aca99851e256035affdc94a833926428be35b149166521"
      url "https://github.com/Anonyfox/lfm/releases/download/v#{version}/lfm_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "e8dd624c62ffa0ae9b409353b962f22c4985b2ea7aa8fe6c675989b5f71277b0"
      url "https://github.com/Anonyfox/lfm/releases/download/v#{version}/lfm_linux_amd64.tar.gz"
    end
  end

  name "lfm"
  desc "Agent-first compiler for landing pages, sites and the products they sell"
  homepage "https://lfm.cash/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "lfm"

  # The binary is not notarized: without this, Gatekeeper stops its first run.
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/lfm"]
    end
  end

  # Hooks stay the user's choice: an uninstall step would also run on every upgrade.
  caveats <<~EOS
    lfm agent attach hooks your coding agents so every edit they make is checked.
    Before uninstalling, lfm agent detach removes those hooks.
  EOS
end
