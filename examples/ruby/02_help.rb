# frozen_string_literal: true
BIN = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-db/target/release/b4n1-db"
out = `#{BIN} --help 2>&1`.strip
puts "help lines: #{out.lines.size}"
puts "OK"
