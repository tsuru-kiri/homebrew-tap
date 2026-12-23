class EnteCli < Formula
  desc "Ente's new CLI for terminals and agents"
  homepage "https://ente.com/help/cli/"
  version "0.4.10"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    regex(/^ente-cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/ente/ente/releases/download/ente-cli-v#{version}/ente-cli-v#{version}-macos-arm64.tar.gz"
      sha256 "eb4d8f15c6970c49269e88fef178fde80b31f62c2dc53b4a07459f09cb4d92c9"
    end
    on_intel do
      url "https://github.com/ente/ente/releases/download/ente-cli-v#{version}/ente-cli-v#{version}-macos-amd64.tar.gz"
      sha256 "b8a18a294f82f8c1d13a9052ad7bab3d9a6e82c597478581ea1d0e48945739c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ente/ente/releases/download/ente-cli-v#{version}/ente-cli-v#{version}-linux-arm64.tar.gz"
      sha256 "280226c5cb39eba57ed8d5698b71d10ee14880aff5c21ce8a39a959e500089b5"
    end
    on_intel do
      url "https://github.com/ente/ente/releases/download/ente-cli-v#{version}/ente-cli-v#{version}-linux-amd64.tar.gz"
      sha256 "1accf5456a75bad899ea0229b14e80d47a8680e86762c6376eba6dfc484e1cc8"
    end
  end

  def install
    bin.install "ente"
  end

  test do
    assert_equal "ente #{version}", shell_output("#{bin}/ente --version").strip
  end
end
