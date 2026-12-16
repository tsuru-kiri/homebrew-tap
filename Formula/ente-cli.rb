class EnteCli < Formula
  desc "Ente's new CLI for terminals and agents"
  homepage "https://ente.com/help/cli/"
  version "0.4.9"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    regex(/^ente-cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/ente/ente/releases/download/ente-cli-v#{version}/ente-cli-v#{version}-macos-arm64.tar.gz"
      sha256 "0d063ae38b1504429944689dee3da04ce78f6ebcfdcf970c56e1e53049064acc"
    end
    on_intel do
      url "https://github.com/ente/ente/releases/download/ente-cli-v#{version}/ente-cli-v#{version}-macos-amd64.tar.gz"
      sha256 "d4398d61360abab3b1db99936d1128f646b65a9dfdc22b14f39911cc5a4e9878"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ente/ente/releases/download/ente-cli-v#{version}/ente-cli-v#{version}-linux-arm64.tar.gz"
      sha256 "b158b18731a73807c0499cd10aee13c5fcf9ee61bf641e59009c77ce8b4fa1e2"
    end
    on_intel do
      url "https://github.com/ente/ente/releases/download/ente-cli-v#{version}/ente-cli-v#{version}-linux-amd64.tar.gz"
      sha256 "58ac29bfaaca54225cd0c19385abe68bf63641b9bb2aef1d52ddff278339e02e"
    end
  end

  def install
    bin.install "ente"
  end

  test do
    assert_equal "ente #{version}", shell_output("#{bin}/ente --version").strip
  end
end
