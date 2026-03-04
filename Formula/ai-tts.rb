class AiTts < Formula
  desc "AI-powered text-to-speech CLI with multi-voice narration and MP3 support"
  homepage "https://github.com/chicogong/simple-web-trtc-ai/tree/main/ai-tts-cli"
  url "https://registry.npmjs.org/ai-tts/-/ai-tts-1.2.0.tgz"
  sha256 "1c99c6504519882c5dc18bd5cba679ea019ae1a446ee04456d0aff6aab359a48"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "ai-tts v#{version}", shell_output("#{bin}/ai-tts --version")
  end
end
