class Itr < Formula
  desc "Inspectable integrity-first relay and opt-in persistent command observability"
  homepage "https://github.com/Hritik-Vashishth/ITR"
  url "https://github.com/Hritik-Vashishth/ITR.git",
      revision: "d6b6b44ea322ed4bb290110f982a7aca34c73546"
  version "0.4.0-rc1"
  license "MIT"

  depends_on "python@3.13"

  def install
    python = Formula["python@3.13"].opt_bin/"python3.13"
    system python, "build.py", "itr.pyz"
    libexec.install "itr.pyz"
    (bin/"itr").write <<~SH
      #!/bin/sh
      exec "#{python}" "#{libexec}/itr.pyz" "$@"
    SH
    chmod 0755, bin/"itr"
  end

  def caveats
    <<~EOS
      Local file and stream relays need no account.
      Private GitHub issue delivery requires GitHub CLI and authentication:
        brew install gh
        gh auth login --hostname github.com
      Persistent request relay (macOS, opt-in only):
        itr watch install --repo OWNER/PRIVATE_REPO --issue 1 --consent
        itr watch capture -- COMMAND ARGS

      Review data before manual delivery. Persistent relay is limited to
      explicitly designated captures and uses heuristic secret screening.
      Stop an existing Homebrew-installed listener before upgrading and
      reinstall after upgrading. Existing source-installed listeners can
      remain in place until deliberately migrated.
      Request-relay source workflow is Mac-tested; packaged listener
      qualification remains pending.
    EOS
  end

  test do
    payload = "ITR Homebrew smoke test\n"
    (testpath/"input.txt").write payload
    system bin/"itr", "relay", "--source", "file:#{testpath}/input.txt",
           "--destination", "file:#{testpath}/output.txt", "--directory", testpath/"state"
    assert_equal payload, (testpath/"output.txt").read
    assert_match "relay", shell_output("#{bin}/itr --help")
    assert_match "capture", shell_output("#{bin}/itr watch --help")
  end
end
