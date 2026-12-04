class Slopcheck < Formula
  desc "Inspect writing quality with your chosen model provider"
  homepage "https://tools.synthesiswriting.org/slopcheck/"
  url "https://github.com/synthesisengineering/synthesis-slopcheck/releases/download/v0.4.0/slopcheck-0.4.0.tar.gz"
  sha256 "95444eea0fdfcd95ea144afc8ca316fbefe8a9e07969fe32cab30567c2c19e32"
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
