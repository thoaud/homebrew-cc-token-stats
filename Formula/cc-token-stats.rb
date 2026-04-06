class CcTokenStats < Formula
  desc "Cross-session token analytics for Claude Code"
  homepage "https://github.com/thoaud/cc-token-stats"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thoaud/cc-token-stats/releases/download/v0.1.0/cc-token-stats-darwin-arm64"
      sha256 "b66a1be49bf2b5e1cb49112fb31527a48829f1773a1ef2c61e262232461a6fd0"

      def install
        bin.install "cc-token-stats-darwin-arm64" => "cc-token-stats"
      end
    end
  end

  on_linux do
    url "https://github.com/thoaud/cc-token-stats/releases/download/v0.1.0/cc-token-stats-linux-amd64"
    sha256 "5181925227a29d82e4c9a48918d7a4448600e4189db869fc1000f8029762dad7"

    def install
      bin.install "cc-token-stats-linux-amd64" => "cc-token-stats"
    end
  end

  test do
    system "#{bin}/cc-token-stats", "--version"
  end
end
