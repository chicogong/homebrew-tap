class Envseal < Formula
  include Language::Python::Virtualenv

  desc "Secure, centralized environment variable management for the AI coding era"
  homepage "https://github.com/chicogong/envseal"
  url "https://files.pythonhosted.org/packages/de/4b/4816d82175455ac5f711023cd67df8782a3d2eff4e7bdb73629e4dbd86ab/envseal_vault-0.4.0.tar.gz"
  sha256 "b26367f9957966de4c060c4ed3e19bcd02ff6432a5e83da2a50d5128fc3fb901"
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
