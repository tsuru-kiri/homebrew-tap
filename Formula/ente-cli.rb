class EnteCli < Formula
  desc "Ente's new CLI for terminals and agents"
  homepage "https://ente.com/help/cli/"
  version "0.4.7"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    regex(/^ente-cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/ente/ente/releases/download/ente-cli-v#{version}/ente-cli-v#{version}-macos-arm64.tar.gz"
      sha256 "e7f3bec31fd8310a4747a4eb8cca1d3f38330f40e23a99abd7a8c6a5e8d80f8d"
    end
    on_intel do
      url "https://github.com/ente/ente/releases/download/ente-cli-v#{version}/ente-cli-v#{version}-macos-amd64.tar.gz"
      sha256 "396b3dece51df91503c03309cb6c8afdef792777d120c19526af148b1b4c84b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ente/ente/releases/download/ente-cli-v#{version}/ente-cli-v#{version}-linux-arm64.tar.gz"
      sha256 "be217b1f2a8bc87a72a60fb241f639668e3d1b77b557000164283413b2195296"
    end
    on_intel do
      url "https://github.com/ente/ente/releases/download/ente-cli-v#{version}/ente-cli-v#{version}-linux-amd64.tar.gz"
      sha256 "21303c2f49ac9f9ce6aa1690c7fae65600da5de17240444528ea9c2f0391942d"
    end
  end

  def install
    bin.install "ente"
  end

  test do
    assert_equal "ente #{version}", shell_output("#{bin}/ente --version").strip
  end
end
