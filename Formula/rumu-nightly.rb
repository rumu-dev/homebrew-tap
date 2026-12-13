class RumuNightly < Formula
  desc "Small, calm AI agent with a good memory (nightly build)"
  homepage "https://github.com/rumu-dev/rumu"
  version "0.1.0-nightly.202612131622"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612131622-aarch64-apple-darwin.tar.gz"
      sha256 "290f8554937e90be605c4c409da8f13511b36a1918da5be0cdd9feaf333dfe92"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612131622-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "076ca26a76643ac0fe0f069b97c1208e8a0fbaf3484521492bf71f2d64730ac2"
    end
    on_arm do
      url "https://github.com/rumu-dev/rumu/releases/download/nightly/rumu-0.1.0-nightly.202612131622-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11de102090b5664296fdb084dba77eff8aa87781120c10b200147ef66216105a"
    end
  end

  def install
    bin.install "rumu"
  end

  def caveats
    <<~EOS
      rumu listens on http://localhost:7878. Open it with the token in ~/.rumu/token:
        http://localhost:7878/#token=<contents of ~/.rumu/token>
    EOS
  end

  service do
    # Through the user's login shell, so the agent's bash tool sees the
    # same PATH as a terminal rather than launchd's minimal one.
    run ["/bin/sh", "-c", "exec \"${SHELL:-/bin/sh}\" -lc 'exec #{opt_bin}/rumu'"]
    keep_alive true
    working_dir Dir.home
    process_type :interactive
    environment_variables PATH: std_service_path_env
    log_path var/"log/rumu.log"
    error_log_path var/"log/rumu.log"
  end

  test do
    assert_match "rumu ", shell_output("#{bin}/rumu --version")
  end
end
