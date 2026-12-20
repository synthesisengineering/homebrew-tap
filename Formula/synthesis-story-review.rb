class SynthesisStoryReview < Formula
  desc "Inspect writing quality with your chosen model provider"
  homepage "https://storyreview.synthesiswork.org/"
  url "https://github.com/synthesisengineering/synthesis-story-review/releases/download/v0.6.1/synthesis-story-review-0.6.1.tar.gz"
  sha256 "9a3dbc83f8cd60e3fb89c0a383ccd009b344e261d7c0f5272040aadb5230e210"
  license "MIT"
  depends_on "python@3.12"

  def install
    libexec.install Dir["cli/*"]
    (bin/"synthesis-story-review").write <<~SHELL
      #!/bin/sh
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" "#{libexec}/story_review.py" "$@"
    SHELL
    chmod 0755, bin/"synthesis-story-review"
  end

  test do
    assert_match "--provider anthropic", shell_output("#{bin}/synthesis-story-review --list-models")
  end
end
