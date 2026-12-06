class Slopcheck < Formula
  desc "Inspect writing quality with your chosen model provider"
  homepage "https://tools.synthesiswriting.org/slopcheck/"
  url "https://github.com/synthesisengineering/synthesis-slopcheck/releases/download/v0.5.0/slopcheck-0.5.0.tar.gz"
  sha256 "48a5be52e1ac451ee4b9b3b6203079c48be5e6f64953cb0c01e58ed59cc05dad"
  license "MIT"
  depends_on "python@3.12"

  def install
    libexec.install Dir["cli/*"]
    (bin/"slopcheck").write <<~SHELL
      #!/bin/sh
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" "#{libexec}/slopcheck.py" "$@"
    SHELL
    chmod 0755, bin/"slopcheck"
  end

  test do
    assert_match "--provider anthropic", shell_output("#{bin}/slopcheck --list-models")
  end
end
