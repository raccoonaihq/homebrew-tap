# Raccoon in your terminal. Written by the release workflow for 0.0.1-beta.1; do not edit by hand.
class Raccoon < Formula
  desc "Raccoon in your terminal: sessions that run on your computer, in your project"
  homepage "https://raccoonai.tech"
  version "0.0.1-beta.1"

  on_macos do
    on_arm do
      url "https://releases.raccoonai.tech/0.0.1-beta.1/darwin-arm64/raccoon", using: :nounzip
      sha256 "135e88bcea8a1cf9e12357a945c0ea00d32b648fde10ecb4b40af81261555a6d"
    end
    on_intel do
      url "https://releases.raccoonai.tech/0.0.1-beta.1/darwin-x64/raccoon", using: :nounzip
      sha256 "01dd49ce018b8ff09f260c5acfe0bd8e4097c48faa2282ee601c222aaedfc23c"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.raccoonai.tech/0.0.1-beta.1/linux-arm64/raccoon", using: :nounzip
      sha256 "99ce78913fbc045779b612d020aacb60a56a8e9873ff2384ed378882b82269e8"
    end
    on_intel do
      url "https://releases.raccoonai.tech/0.0.1-beta.1/linux-x64/raccoon", using: :nounzip
      sha256 "e68279094020b56ecc2d6fdff997327b1fdc54c89a0aa7f9a29f53ba93a9df11"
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
