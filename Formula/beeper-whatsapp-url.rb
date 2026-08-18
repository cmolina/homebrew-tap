class BeeperWhatsappUrl < Formula
  desc "Open wa.me WhatsApp links in Beeper Desktop"
  homepage "https://github.com/cmolina/beeper-whatsapp-url"
  url "https://github.com/cmolina/beeper-whatsapp-url/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "a150aacb241d8080e02d4870bf90f1269e58c1fae6ce6323d7d63a96a3703311"
  license "MIT"

  depends_on "node" => "22.6.0"

  def install
    libexec.install Dir["src", "package.json", "tsconfig.json"]
    (bin/"beeper-whatsapp-url").write <<~EOS
      #!/usr/bin/env bash
      exec "#{formula_opt_bin("node")}/node" --experimental-strip-types "#{libexec}/src/server.ts" "$@"
    EOS
  end

  service do
    run [opt_bin/"beeper-whatsapp-url"]
    keep_alive true
    log_path var/"log/beeper-whatsapp-url.log"
    error_log_path var/"log/beeper-whatsapp-url.log"
    working_dir var
  end

  test do
    port = free_port
    pid = fork do
      ENV["PORT"] = port.to_s
      exec bin/"beeper-whatsapp-url"
    end
    sleep 2
    begin
      output = shell_output("curl -s http://127.0.0.1:#{port}/health")
      assert_match "beeper-whatsapp-url", output
    ensure
      Process.kill("TERM", pid)
      Process.wait(pid)
    end
  end
end
