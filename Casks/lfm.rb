# Written by lfm's release/cask.sh on each release; edits here are replaced.
cask "lfm" do
  version "0.3.2"

  on_macos do
    on_arm do
      sha256 "e64db563ae67c84413072866b9ae22ad43fd51e6ad23d1744d597a089c3b9e25"
      url "https://github.com/Anonyfox/lfm/releases/download/v#{version}/lfm_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "12c8722e32ab88603f6a4e0eeedbf195e8c0f19cc48392e6107072e5b02fa60f"
      url "https://github.com/Anonyfox/lfm/releases/download/v#{version}/lfm_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "047c6fc1329af16411b9d308d22c32372e9ab872c0dd468486f69cc2b1d53b37"
      url "https://github.com/Anonyfox/lfm/releases/download/v#{version}/lfm_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "241b0ef011e56b7b579d1c63f00d7445d29d43ce9e2fa9d6148140983f436ab5"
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
