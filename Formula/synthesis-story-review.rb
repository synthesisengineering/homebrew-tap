class SynthesisStoryReview < Formula
  desc "Inspect writing quality with your chosen model provider"
  homepage "https://storyreview.synthesiswork.org/"
  url "https://github.com/synthesisengineering/synthesis-story-review/releases/download/v0.6.0/synthesis-story-review-0.6.0.tar.gz"
  sha256 "c64ed21f1eea2450c3875058ed8f339cfaf5f90919a7538af50509281ef62b87"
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
