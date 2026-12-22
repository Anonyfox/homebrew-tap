# Written by lfm's release/cask.sh on each release; edits here are replaced.
cask "lfm" do
  version "0.3.0"

  on_macos do
    on_arm do
      sha256 "0e2696375cdca4dc1fedb89dc32d0871dfdcc6f1d6481c43b42086d769a680ec"
      url "https://github.com/Anonyfox/lfm/releases/download/v#{version}/lfm_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "b9e223a030184f4151ba8c448c0357928e8ab3150eaf8aba5967ea7a69c2634b"
      url "https://github.com/Anonyfox/lfm/releases/download/v#{version}/lfm_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "995a148c75000fbf4bac1ab3436390ae23bd519636da14fe5df640a7d67f1b76"
      url "https://github.com/Anonyfox/lfm/releases/download/v#{version}/lfm_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "aad98124d877c9ca10ff59a991f5b766c2172848b009e2fecbacfd0964c201d6"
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
