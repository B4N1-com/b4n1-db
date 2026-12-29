<?php
$bin = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-db/target/release/b4n1-db";
$out = trim(shell_exec(escapeshellarg($bin) . " licenses 2>&1"));
echo "licenses lines: " . count(explode("\n", $out)) . "\n";
echo "OK\n";
