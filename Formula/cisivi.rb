class Cisivi < Formula
  desc "Query and edit CSV files from the command line"
  homepage "https://lab.partoska.com/cisivi"
  license "MIT"
  version "1.1.1"

  on_macos do
    url "https://github.com/partoska/cisivi/releases/download/v#{version}/cisivi_#{version}_darwin_universal"
    sha256 "19c7ed9a96897955e54328e0a20c07706467581a2bbdcf930c1be2f44c952f0b"
  end

  on_linux do
    on_intel do
      url "https://github.com/partoska/cisivi/releases/download/v#{version}/cisivi_#{version}_linux_amd64"
      sha256 "f2d1b523e6d0d7739a26000d11a68e2b8fff80ff6150a9c9ae0564f548f3577c"
    end
    on_arm do
      url "https://github.com/partoska/cisivi/releases/download/v#{version}/cisivi_#{version}_linux_arm64"
      sha256 "b255d1919f4ce4b496ce24fd1e1425a6aed935b4f51655a37de580c65e50c39b"
    end
  end

  def install
    if OS.mac?
      bin.install "cisivi_#{version}_darwin_universal" => "cisivi"
    elsif Hardware::CPU.intel?
      bin.install "cisivi_#{version}_linux_amd64" => "cisivi"
    else
      bin.install "cisivi_#{version}_linux_arm64" => "cisivi"
    end
  end

  test do
    assert_match "cisivi #{version}", shell_output("#{bin}/cisivi --version")
    (testpath/"crew.csv").write <<~CSV
      name,age
      Kirk,34
    CSV
    assert_equal "Kirk\n", shell_output("#{bin}/cisivi name #{testpath}/crew.csv")
    shell_output("#{bin}/cisivi species #{testpath}/crew.csv", 1)
  end
end
