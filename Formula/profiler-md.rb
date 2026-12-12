class ProfilerMd < Formula
  desc "Convert performance profiles to human and LLM friendly Markdown"
  homepage "https://github.com/TomerAberbach/profiler-md"
  url "https://registry.npmjs.org/profiler-md/-/profiler-md-0.10.4.tgz"
  sha256 "b2819d8ec884d31daeec06e3b9973fc94c349bbbaec547920f9da0ec41f5eae5"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
    man1.install_symlink libexec.glob("share/man/man1/*")
    # The CLI names PowerShell `pwsh`, which a custom format passes through
    generate_completions_from_executable(bin/"profiler-md", shell_parameter_format: "--completion=",
                                                            shells:                 [:bash, :zsh, :fish, :pwsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/profiler-md --version")

    output = pipe_output("#{bin}/profiler-md --format collapsed", "main;work 3\nmain;idle 1\n", 0)
    assert_match "Collected 4 samples", output
  end
end
