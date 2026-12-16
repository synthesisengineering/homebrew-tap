class SynthesisCalendarSync < Formula
  desc "Keep availability in sync across your calendars"
  homepage "https://synthesiswork.org/calendar-sync/"
  url "https://github.com/synthesisengineering/synthesis-calendar-sync/archive/7e3caf3d45dbb77cf20253fb04557631309f7434.tar.gz"
  version "0.1.0-preview.1"
  sha256 "041052a650f6c06feeea9cd2130aaf8f829c263c4a6056779e8b750768543076"
  license "Apache-2.0"

  depends_on "rust" => :build

  on_macos do
    depends_on "python@3.12" => :build
    depends_on macos: :ventura
  end

  on_linux do
    depends_on "pkgconf" => :build
    depends_on "dbus"
    depends_on "libx11"
    depends_on "libxkbcommon"
    depends_on "mesa"
    depends_on "wayland"
  end

  def install
    cli = "synthesis-calendar-sync"
    gui = "#{cli}-desktop"
    stage = buildpath/"brew-calendar-stage"
    ENV["CARGO_TARGET_DIR"] = (buildpath/"target").to_s
    %w[crates/cli crates/desktop].each do |crate|
      system "cargo", "install", *std_cargo_args(root: stage, path: crate), "--no-track"
    end

    if OS.mac?
      target = Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
      products = buildpath/"brew-calendar-packages"
      system formula_opt_bin("python@3.12")/"python3.12", "packaging/package.py",
             "--bin-dir", stage/"bin", "--target", target, "--output", products
      app = "Synthesis Calendar Sync.app"
      system "/usr/bin/ditto", "-x", "-k", products/"#{cli}-#{version}-#{target}.zip", products
      prefix.install products/app
      bin.install_symlink [prefix/app/"Contents/MacOS"/cli, prefix/app/"Contents/MacOS"/gui]
    else
      bin.install stage/"bin"/cli, stage/"bin"/gui
      (share/"applications").install "packaging/calendar-sync.desktop" => "org.synthesiswork.CalendarSync.desktop"
      icons = share/"icons/hicolor/128x128/apps"
      icons.install "crates/desktop/assets/calendar-sync.png" => "org.synthesiswork.CalendarSync.png"
    end
  end

  def caveats
    "Open the app with synthesis-calendar-sync-desktop. Run synthesis-calendar-sync demo for a sample schedule."
  end

  test do
    output = shell_output("#{bin}/synthesis-calendar-sync --json --data-dir '#{testpath}/sample' demo")
    titles = JSON.parse(output).fetch("rows").map { |row| row.fetch("title") }
    assert_includes titles, "Family commitment — please ask before booking"
    assert_includes titles, "Focus time — may book over"
    assert_predicate bin/"synthesis-calendar-sync-desktop", :executable?
    if OS.mac?
      assert_predicate prefix/"Synthesis Calendar Sync.app/Contents/Info.plist", :file?
      reader = prefix/"Synthesis Calendar Sync.app/Contents/MacOS/MacCalendarReader"
      assert_predicate reader, :executable?
      assert_includes shell_output("'#{reader}' self-check"), '"self_check":true'
    else
      assert_predicate share/"applications/org.synthesiswork.CalendarSync.desktop", :file?
      assert_predicate share/"icons/hicolor/128x128/apps/org.synthesiswork.CalendarSync.png", :file?
    end
  end
end
