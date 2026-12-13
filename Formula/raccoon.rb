# Raccoon in your terminal. Written by the release workflow for 0.0.1-beta.3; do not edit by hand.
class Raccoon < Formula
  desc "Raccoon in your terminal: sessions that run on your computer, in your project"
  homepage "https://raccoonai.tech"
  version "0.0.1-beta.3"

  on_macos do
    on_arm do
      url "https://releases.raccoonai.tech/0.0.1-beta.3/darwin-arm64/raccoon", using: :nounzip
      sha256 "e80fe7880b04a6e57a8f6d511ae70105bd787c52f17e9a91d3ee33e30db5dfb9"
    end
    on_intel do
      url "https://releases.raccoonai.tech/0.0.1-beta.3/darwin-x64/raccoon", using: :nounzip
      sha256 "f34f6a303710bf213a15d1e3decffef51e3a100b448d969de4e2bd3bc768bc15"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.raccoonai.tech/0.0.1-beta.3/linux-arm64/raccoon", using: :nounzip
      sha256 "9d0c7c8c25d1a4455efd2626a8cf04d7d636360614a19a324020f307e8884a5a"
    end
    on_intel do
      url "https://releases.raccoonai.tech/0.0.1-beta.3/linux-x64/raccoon", using: :nounzip
      sha256 "f18d686fa26845d2fb2035a1a1f00506ee3a68b34d076e451fcb6af8bac1152c"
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
