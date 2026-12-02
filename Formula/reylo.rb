# Written by reylosql/reylo's release workflow (.github/scripts/channels.sh) for each release.
class Reylo < Formula
  desc "Infer types for SQL queries from the database itself"
  homepage "https://reylo.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/reylosql/reylo/releases/download/v0.10.0/reylo-darwin-arm64.tar.gz"
      sha256 "74a96165353abe81e4ca1c5c8b11c940bd47a3c1756c75ed3bd0630a474f621b"
    end
    on_intel do
      url "https://github.com/reylosql/reylo/releases/download/v0.10.0/reylo-darwin-x64.tar.gz"
      sha256 "bd9736946c32f12415a3aab7cca9f3f816204d7a4607ba263ea75edccdfeb9da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reylosql/reylo/releases/download/v0.10.0/reylo-linux-arm64.tar.gz"
      sha256 "ca2fbbcd4e12fcce9a18ba594d0bb6159d0d1b55dec02fa90673321fc35a5034"
    end
    on_intel do
      url "https://github.com/reylosql/reylo/releases/download/v0.10.0/reylo-linux-x64.tar.gz"
      sha256 "6753ef2155fb2bed00334ad928ecabd2563a85d058ead1da8ca5701b2ce8324e"
    end
  end

  def install
    bin.install "reylo"
    prefix.install Dir["LICENSE*", "NOTICE.md"]
  end

  test do
    assert_match "reylo #{version}", shell_output("#{bin}/reylo --version")
    (testpath/"app.db").write ""
    system bin/"reylo", "run", "create table users (id integer primary key, email text not null) strict",
           "--url", "sqlite:#{testpath}/app.db"
    assert_match '"cardinality":"many"',
                 shell_output("#{bin}/reylo analyze --sql 'select email from users' " \
                              "--url sqlite:#{testpath}/app.db --format json")
  end
end
