class Liteblob < Formula
  desc "Simple, streaming object storage"
  homepage "https://lab.partoska.com/liteblob"
  license "AGPL-3.0-or-later"
  version "2.0.0"

  on_macos do
    url "https://github.com/partoska/liteblob/releases/download/v#{version}/liteblob_#{version}_darwin_universal"
    sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  end

  on_linux do
    on_intel do
      url "https://github.com/partoska/liteblob/releases/download/v#{version}/liteblob_#{version}_linux_amd64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_arm do
      url "https://github.com/partoska/liteblob/releases/download/v#{version}/liteblob_#{version}_linux_arm64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    if OS.mac?
      bin.install "liteblob_#{version}_darwin_universal" => "liteblob"
    elsif Hardware::CPU.intel?
      bin.install "liteblob_#{version}_linux_amd64" => "liteblob"
    else
      bin.install "liteblob_#{version}_linux_arm64" => "liteblob"
    end
  end

  def post_install
    (var/"liteblob").mkpath
  end

  def caveats
    <<~EOS
      brew services start liteblob serves #{var}/liteblob on 127.0.0.1:8081.
      Settings: LITEBLOB_* variables or a config file (liteblob serve --help).
    EOS
  end

  service do
    run [opt_bin/"liteblob", "serve", "--store", var/"liteblob/store", "--meta", var/"liteblob/meta"]
    keep_alive true
    working_dir var/"liteblob"
    log_path var/"log/liteblob.log"
    error_log_path var/"log/liteblob.log"
  end

  test do
    assert_match "liteblob #{version}", shell_output("#{bin}/liteblob --version")
    port = free_port
    pid = spawn bin/"liteblob", "serve", "--port", port.to_s,
                "--store", testpath/"store", "--meta", testpath/"meta"
    begin
      sleep 1
      url = "http://127.0.0.1:#{port}"
      (testpath/"hello.txt").write "hello"
      id = shell_output("#{bin}/liteblob put #{testpath}/hello.txt --url #{url}").strip
      assert_equal "hello", shell_output("#{bin}/liteblob get #{id} --url #{url}")
    ensure
      Process.kill("TERM", pid)
      Process.wait(pid)
    end
  end
end
