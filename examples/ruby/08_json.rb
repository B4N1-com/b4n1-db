# frozen_string_literal: true
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-db/target/release/b4n1-db"
out = `#{BIN} demo --json 2>&1`.strip
puts "json: #{out[0, 120]}"
puts "OK"
