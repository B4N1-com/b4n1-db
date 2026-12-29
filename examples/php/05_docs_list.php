<?php
$bin = "/home/b4n1/B4N1-Frameworks/private-repos/b4n1-db/target/release/b4n1-db";
$out = trim(shell_exec(escapeshellarg($bin) . " docs --list 2>&1"));
echo "docs: " . substr($out, 0, 120) . "\n";
echo "OK\n";
