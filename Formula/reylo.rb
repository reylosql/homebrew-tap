# Written by reylosql/reylo's release workflow (.github/scripts/channels.sh) for each release.
class Reylo < Formula
  desc "Infer types for SQL queries from the database itself"
  homepage "https://reylo.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/reylosql/reylo/releases/download/v0.11.0/reylo-darwin-arm64.tar.gz"
      sha256 "380ab92bf7eeaf3fea83697ff7b05c16b40e2dd5887f54fd1ea68de8dffe26db"
    end
    on_intel do
      url "https://github.com/reylosql/reylo/releases/download/v0.11.0/reylo-darwin-x64.tar.gz"
      sha256 "f00602dcc3d49fc5a66100f4213517ed3ce4bbe904dcac6a9b1a90a50df2bbff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reylosql/reylo/releases/download/v0.11.0/reylo-linux-arm64.tar.gz"
      sha256 "7c2b57f9cd91c412bce491802f2be4616f4035cef1577018eb4b88bf0d33e8e9"
    end
    on_intel do
      url "https://github.com/reylosql/reylo/releases/download/v0.11.0/reylo-linux-x64.tar.gz"
      sha256 "7977dd5b3379294b1f614f9907ede0225b95c3ab0dfc40034e8480923ffa49de"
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
