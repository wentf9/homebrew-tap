class Xops < Formula
  desc "Single-binary SSH/SFTP operations and guardrailed AI automation CLI"
  homepage "https://github.com/wentf9/xops-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wentf9/xops-cli/releases/download/v0.18.0/xops-darwin-arm64.tar.gz"
      sha256 "dd1ec70db946ab7acd78c4acbad6e46a2b9d6b119c423d9e3fa55f86c86ab66b"
    end

    on_intel do
      url "https://github.com/wentf9/xops-cli/releases/download/v0.18.0/xops-darwin-amd64.tar.gz"
      sha256 "0ce2b4ddac0b16b1a00561d121dab16e9cc79a4f4732b5e913cdfd1a9095c6d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wentf9/xops-cli/releases/download/v0.18.0/xops-linux-aarch64.tar.gz"
      sha256 "943e3ae9f3300932c7bee3303f7d7885b494ac9776326d767c840b373d6206f0"
    end

    on_intel do
      url "https://github.com/wentf9/xops-cli/releases/download/v0.18.0/xops-linux-amd64.tar.gz"
      sha256 "39d25bdf2a7bede19454086fc0536289ff037faf02b9ee22ec5bc7dcb96008ec"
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
