# Written by reylosql/reylo's release workflow (.github/scripts/channels.sh) for each release.
class Reylo < Formula
  desc "Infer types for SQL queries from the database itself"
  homepage "https://reylo.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/reylosql/reylo/releases/download/v0.12.0/reylo-darwin-arm64.tar.gz"
      sha256 "1b5b70db03df3c1d73ad33ae775876f277e7c940d88b3d81b2635c4744bc8877"
    end
    on_intel do
      url "https://github.com/reylosql/reylo/releases/download/v0.12.0/reylo-darwin-x64.tar.gz"
      sha256 "61fc9e7623528bc6d09a6e339dcdc32bc319da18ced05c950a01a57ec31b180a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reylosql/reylo/releases/download/v0.12.0/reylo-linux-arm64.tar.gz"
      sha256 "251013cf7cda8486d36d496e4e788b824048e06ee7d0a032d3827cec9910531d"
    end
    on_intel do
      url "https://github.com/reylosql/reylo/releases/download/v0.12.0/reylo-linux-x64.tar.gz"
      sha256 "8fce32c11af4936359ff0ed599e4f498a7d75d765b625ad5609a77c19e324110"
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
