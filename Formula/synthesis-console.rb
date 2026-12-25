class SynthesisConsole < Formula
  desc "Local project console for the Synthesis ecosystem"
  homepage "https://synthesiswork.org/download/"
  url "https://github.com/synthesisengineering/synthesis-console/releases/download/v3.0.2/synthesis-console-3.0.2.tar.gz"
  sha256 "dcab546c74430a8f09cc772b17c9b6e0039c8a7eaa6eb13c0e40d10fbb9a6a73"
  license "Apache-2.0"
  depends_on "oven-sh/bun/bun"
  depends_on "git"
  def install
    libexec.install Dir["*"]
    (bin/"synthesis-console").write_env_script libexec/"bin/synthesis-console",
      PATH: "#{Formula["oven-sh/bun/bun"].opt_bin}:$PATH"
  end
  test do
    assert_match "3.0.2", shell_output("#{bin}/synthesis-console --version")
    assert_match "autostart", shell_output("#{bin}/synthesis-console --help")
  end
end
