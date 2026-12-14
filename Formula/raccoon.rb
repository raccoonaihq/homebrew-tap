# Raccoon in your terminal. Written by the release workflow for 0.0.1-beta.4; do not edit by hand.
class Raccoon < Formula
  desc "Raccoon in your terminal: sessions that run on your computer, in your project"
  homepage "https://raccoonai.tech"
  version "0.0.1-beta.4"

  on_macos do
    on_arm do
      url "https://releases.raccoonai.tech/0.0.1-beta.4/darwin-arm64/raccoon", using: :nounzip
      sha256 "0c305e76749d084303cef8ab2294c6c2e37e4e482d081402ca2111f3133a1059"
    end
    on_intel do
      url "https://releases.raccoonai.tech/0.0.1-beta.4/darwin-x64/raccoon", using: :nounzip
      sha256 "8b00eb4362c573606692a6ef5adf154ec4a5492e5d4048a28bbb264bf510ff2b"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.raccoonai.tech/0.0.1-beta.4/linux-arm64/raccoon", using: :nounzip
      sha256 "8e4a297076bf9b9ad7ab9ae0abbaac8be8333bff6fea95ca713358eb0cdc6fbb"
    end
    on_intel do
      url "https://releases.raccoonai.tech/0.0.1-beta.4/linux-x64/raccoon", using: :nounzip
      sha256 "e52f530e7328311bfda2a82554f88e0469b71f928ef54e1dd91203b860b97655"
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
