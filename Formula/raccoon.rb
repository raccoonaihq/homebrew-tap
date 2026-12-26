# Raccoon in your terminal. Written by the release workflow for 0.0.1-beta.5; do not edit by hand.
class Raccoon < Formula
  desc "Raccoon in your terminal: sessions that run on your computer, in your project"
  homepage "https://raccoonai.tech"
  version "0.0.1-beta.5"

  on_macos do
    on_arm do
      url "https://releases.raccoonai.tech/0.0.1-beta.5/darwin-arm64/raccoon", using: :nounzip
      sha256 "8db93d0c8592c484845fcd26f5c7864ec6c97935b81edc308a95a001e1257311"
    end
    on_intel do
      url "https://releases.raccoonai.tech/0.0.1-beta.5/darwin-x64/raccoon", using: :nounzip
      sha256 "ee8a7afdbd85ac448d4a6a12dc743e6003977089ead5800cd005223515e6185f"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.raccoonai.tech/0.0.1-beta.5/linux-arm64/raccoon", using: :nounzip
      sha256 "c2cec21839e44045b35ba7ca59fc55041baa8821d0718b65ace5d10bf2c1e327"
    end
    on_intel do
      url "https://releases.raccoonai.tech/0.0.1-beta.5/linux-x64/raccoon", using: :nounzip
      sha256 "1c364220f8f5e73c0f1bc8be3a815713b3a6210feb28400ac3c44e17dff6b26c"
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
