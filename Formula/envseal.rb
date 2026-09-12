class Envseal < Formula
  include Language::Python::Virtualenv

  desc "Secure, centralized environment variable management for the AI coding era"
  homepage "https://github.com/chicogong/envseal"
  url "https://files.pythonhosted.org/packages/77/d8/0a3bd35e7113842a045e65dca10fcd43ba8576b683060623d96577b7db74/envseal_vault-0.3.2.tar.gz"
  sha256 "5c82a37e1523b1806ce513c075ab74aca8ab2798101ecff5dc078cb40886e9ba"
  license "Apache-2.0"

  depends_on "age"
  depends_on "python@3.12"
  depends_on "sops"

  def install
    virtualenv_install_with_resources
  end

  test do
    system bin/"envseal", "--version"
  end
end
