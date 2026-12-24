class Threads < Formula
  desc "Always-visible working memory for terminals, browser tabs and agents"
  homepage "https://github.com/maimon33/threads"
  url "https://github.com/maimon33/threads/releases/download/v0.1.0/Threads-0.1.0.zip", using: :nounzip
  sha256 "b42519507d72ac88b7e27fc54d0d50befea091436285c1c9fe43d1ec058db9d7"
  license "MIT"

  depends_on :macos

  def install
    # Homebrew rewrites libraries it installs, which breaks the app's signature. Unpack after that step.
    prefix.install "Threads-#{version}.zip" => "Threads.zip"
    (bin/"threads").write <<~SH
      #!/bin/sh
      exec "#{opt_prefix}/Threads.app/Contents/Resources/bin/threads" "$@"
    SH
  end

  post_install_steps do
    if_path_exists "Threads.zip", base: :prefix do
      run "/usr/bin/ditto", args: ["-x", "-k", "{{prefix}}/Threads.zip", "{{prefix}}"]
      remove "Threads.zip", base: :prefix
    end
  end

  def caveats
    <<~EOS
      Start Threads with:
        open #{opt_prefix}/Threads.app
    EOS
  end

  test do
    assert_match "exit", shell_output("#{bin}/threads detectors")
  end
end
