# Raccoon in your terminal. Written by the release workflow for 0.0.1-beta.2; do not edit by hand.
class Raccoon < Formula
  desc "Raccoon in your terminal: sessions that run on your computer, in your project"
  homepage "https://raccoonai.tech"
  version "0.0.1-beta.2"

  on_macos do
    on_arm do
      url "https://releases.raccoonai.tech/0.0.1-beta.2/darwin-arm64/raccoon", using: :nounzip
      sha256 "8dd38024daa26427f52ea177ca9c5fd11f21fc4d52c1662aa983bc9c640651a2"
    end
    on_intel do
      url "https://releases.raccoonai.tech/0.0.1-beta.2/darwin-x64/raccoon", using: :nounzip
      sha256 "7971507f2176504d33a2bb03095dec8ddb8532f99e439234eaefbc1cbcd95d54"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.raccoonai.tech/0.0.1-beta.2/linux-arm64/raccoon", using: :nounzip
      sha256 "5c3165da209e611150898793377bbcc872fb88521d54c9a45e74a8363ffeae27"
    end
    on_intel do
      url "https://releases.raccoonai.tech/0.0.1-beta.2/linux-x64/raccoon", using: :nounzip
      sha256 "ab9f770dbe8e1b49e8f2164b89759e6e0e23d0b9c92f935fc05bcb0505b7aa8d"
    end
  end

  livecheck do
    url "https://releases.raccoonai.tech/latest"
    regex(/^v?(\d+(?:\.\d+)+(?:-[0-9a-z.]+)?)$/i)
  end

  def install
    # Homebrew names the download after the last part of the address that looks like a file name, which is the version
    bin.install Dir["*"].first => "raccoon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/raccoon --version")
  end
end
