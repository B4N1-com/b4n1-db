'use strict';
const fs = require('fs');
const BIN = process.env.B4N1DB_BIN || '/home/b4n1/B4N1-Frameworks/private-repos/b4n1-db/target/release/b4n1-db';
console.log('binary exists:', fs.existsSync(BIN));
console.assert(fs.existsSync(BIN));
console.log('OK');
