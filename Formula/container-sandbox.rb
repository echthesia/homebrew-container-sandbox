class ContainerSandbox < Formula
  desc "Sandbox environments for AI coding agents (container plugin)"
  homepage "https://github.com/echthesia/container-sandbox"
  url "https://github.com/echthesia/container-sandbox/releases/download/v0.1.0/container-sandbox-v0.1.0-arm64.tar.gz"
  sha256 "013b795a355d07c9e28c649873e71c912bf710e77d52db41952ff6542b561e54"
  version "0.1.0"
  license "Apache-2.0"

  depends_on "container"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  # The plugin is invoked as `container sandbox`; nothing to expose on PATH.
  keg_only "container-sandbox is a plugin for `container`, not a standalone CLI"

  def install
    prefix.install Dir["*"]
  end

  def post_install
    plugin_root = Formula["container"].opt_libexec/"container-plugins"
    plugin_root.mkpath
    target = plugin_root/"sandbox"
    target.unlink if target.symlink? || target.exist?
    target.make_symlink opt_prefix
  end

  def caveats
    plugin_link = Formula["container"].opt_libexec/"container-plugins"/"sandbox"
    <<~EOS
      container-sandbox installs as a `container` plugin via a symlink at:
        #{plugin_link}

      Verify with:
        container sandbox --help

      Note: `brew upgrade container` recreates container's libexec directory
      and removes third-party plugin symlinks. After upgrading container, run:
        brew postinstall container-sandbox
    EOS
  end

  test do
    system Formula["container"].opt_bin/"container", "sandbox", "--help"
  end
end
