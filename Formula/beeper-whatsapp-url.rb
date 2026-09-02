class BeeperWhatsappUrl < Formula
  desc "Open wa.me WhatsApp links in Beeper Desktop"
  homepage "https://github.com/cmolina/beeper-whatsapp-url"
  url "https://github.com/cmolina/beeper-whatsapp-url/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "a314fdbe8bb9fc2370c4e8abc616354bfeaa258bed6d8ec57f60763b0b0e1758"
  license "MIT"

  depends_on "node"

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
