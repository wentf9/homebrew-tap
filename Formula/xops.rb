class Xops < Formula
  desc "Single-binary SSH/SFTP operations and guardrailed AI automation CLI"
  homepage "https://github.com/wentf9/xops-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wentf9/xops-cli/releases/download/v0.19.0/xops-darwin-arm64.tar.gz"
      sha256 "fb942d2ae7ffefd165164c32db8890e3e7023427b06c68464535d47da7394f0f"
    end

    on_intel do
      url "https://github.com/wentf9/xops-cli/releases/download/v0.19.0/xops-darwin-amd64.tar.gz"
      sha256 "c56bc8f1927ca218b602b3d47b118f0e6badf5c9810a2ee140f23156cf3e731f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wentf9/xops-cli/releases/download/v0.19.0/xops-linux-aarch64.tar.gz"
      sha256 "f0b52925ceede774bf82c8354658513b2ccbad1c7aa175fa7e978bbb638fccdd"
    end

    on_intel do
      url "https://github.com/wentf9/xops-cli/releases/download/v0.19.0/xops-linux-amd64.tar.gz"
      sha256 "e60f947c5ff7813cab34a2c9ab594ae1c05bdcb4ae0086290ad864c8f3350289"
    end
  end

  def install
    bin.install "xops"
  end

  test do
    require "json"

    xops_json = JSON.parse(shell_output("#{bin}/xops version --json"))
    assert_equal version.to_s, xops_json["version"].to_s.delete_prefix("v")
  end
end
