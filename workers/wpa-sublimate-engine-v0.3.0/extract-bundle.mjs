import { createHash } from 'node:crypto';
import { mkdir, readFile, writeFile } from 'node:fs/promises';
import { spawnSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';

const EXPECTED_SHA256 = 'b8b6d4ad55468c811119f53d04be98160503e04faaf85ef0503f60c3c25db4d3';
const source = new URL('./wpa-sublimate-engine-v0.3.0.tar.gz.b64', import.meta.url);
const outDir = new URL('./extracted/', import.meta.url);
const archive = new URL('./extracted/wpa-sublimate-engine-v0.3.0.tar.gz', import.meta.url);

await mkdir(outDir, { recursive: true });
const encoded = (await readFile(source, 'utf8')).replace(/\s+/g, '');
const bytes = Buffer.from(encoded, 'base64');
const actual = createHash('sha256').update(bytes).digest('hex');

if (actual !== EXPECTED_SHA256) {
  throw new Error(`Checksum mismatch: ${actual}`);
}

await writeFile(archive, bytes);
const result = spawnSync(
  'tar',
  ['-xzf', fileURLToPath(archive), '-C', fileURLToPath(outDir)],
  { stdio: 'inherit' }
);

if (result.status !== 0) {
  throw new Error('tar extraction failed');
}

console.log(`Extracted and verified ${bytes.length} bytes.`);
