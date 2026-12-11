class Xops < Formula
  desc "Single-binary SSH/SFTP operations and guardrailed AI automation CLI"
  homepage "https://github.com/wentf9/xops-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wentf9/xops-cli/releases/download/v0.17.0/xops-darwin-arm64.tar.gz"
      sha256 "b5894376ba352266a03975975ef77d5ce2844b91299cf7561ee1b91c9e529f32"
    end

    on_intel do
      url "https://github.com/wentf9/xops-cli/releases/download/v0.17.0/xops-darwin-amd64.tar.gz"
      sha256 "6ebf4c2bdbcdbbbfa27afff5a9ee25e4a7ac9663534c9196c8d9eb6ee0b0f727"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wentf9/xops-cli/releases/download/v0.17.0/xops-linux-aarch64.tar.gz"
      sha256 "6480f0cbe31e5ff79515f7c29a3ae32b706a58eedfae5d6c769ad8e974948dd4"
    end

    on_intel do
      url "https://github.com/wentf9/xops-cli/releases/download/v0.17.0/xops-linux-amd64.tar.gz"
      sha256 "3b3051bf498280f26f7c2ee77459d3f054053e209a7c7454f10dd8cecb69baeb"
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
