class Liteblob < Formula
  desc "Simple, streaming object storage"
  homepage "https://lab.partoska.com/liteblob"
  license "AGPL-3.0-or-later"
  version "2.1.1"

  on_macos do
    url "https://github.com/partoska/liteblob/releases/download/v#{version}/liteblob_#{version}_darwin_universal"
    sha256 "775e2a3bad15d3363c2ebdd4c9a9fc7edacba3df45c0a11632d864a172a80473"
  end

  on_linux do
    on_intel do
      url "https://github.com/partoska/liteblob/releases/download/v#{version}/liteblob_#{version}_linux_amd64"
      sha256 "7d7b907df8d3075e23cf3aedebbf7d52fb1e4557537add3a578674bafe3a3373"
    end
    on_arm do
      url "https://github.com/partoska/liteblob/releases/download/v#{version}/liteblob_#{version}_linux_arm64"
      sha256 "a0721391813bdd4218af80909b0d22175f3e59d1f6c93b428c0b632070332a40"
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
