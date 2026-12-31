class Cisivi < Formula
  desc "Query and edit CSV files from the command line"
  homepage "https://lab.partoska.com/cisivi"
  license "MIT"
  version "1.1.0"

  on_macos do
    url "https://github.com/partoska/cisivi/releases/download/v#{version}/cisivi_#{version}_darwin_universal"
    sha256 "cdec3012a818e29ebbf4d32ba6d88f041b1dfc5b4aeb74e38a08cf627e1496bd"
  end

  on_linux do
    on_intel do
      url "https://github.com/partoska/cisivi/releases/download/v#{version}/cisivi_#{version}_linux_amd64"
      sha256 "a49ed2cf42c717c60f88fa4d9d18bc11a0ced2f07c988176310982a6d37ff7d6"
    end
    on_arm do
      url "https://github.com/partoska/cisivi/releases/download/v#{version}/cisivi_#{version}_linux_arm64"
      sha256 "0e460c040ff843280c8ac782823fd5f5c607d310177f82d8ce4a0382a2210dcc"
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
