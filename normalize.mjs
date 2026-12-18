import fs from 'node:fs';
import path from 'node:path';

const ROOT = process.cwd();
const CHECK_ONLY = process.argv.includes('--check');

const ALWAYS_IGNORE_DIRS = new Set([
  '.git',
  'node_modules',
  'target',
  'dist',
  '.next',
  '.mvn',
  '.metadata',
]);

const ALWAYS_IGNORE_EXTS = new Set([
  '.graphml',
  '.drawio',
  '.circ',
  '.typ',
  '.pdf',
  '.png',
  '.jpg',
  '.jpeg',
  '.ico',
  '.svg',
  '.docx',
  '.pptx',
  '.xlsx',
  '.zip',
  '.ipynb',
]);

function loadPrettierIgnore() {
  const ignorePath = path.join(ROOT, '.prettierignore');
  if (!fs.existsSync(ignorePath)) return [];

  return fs
    .readFileSync(ignorePath, 'utf8')
    .replace(/\r/g, '')
    .split('\n')
    .map((line) => line.trim())
    .filter((line) => line && !line.startsWith('#'));
}

function compileIgnoreMatchers(patterns) {
  return patterns.map((raw) => {
    const isDirOnly = raw.endsWith('/');
    let p = raw.replace(/\/+$/, '');

    const hasLeadingGlobstar = p.startsWith('**/');
    if (hasLeadingGlobstar) {
      p = p.slice(3);
    }

    p = p.replace(/[.+^${}()|[\]\\]/g, '\\$&');
    p = p.replace(/\*\*/g, '___DOUBLE_STAR___');
    p = p.replace(/\*/g, '[^/]*');
    p = p.replace(/\?/g, '[^/]');
    p = p.replace(/___DOUBLE_STAR___/g, '.*');

    const regexStr = !hasLeadingGlobstar && p.includes('/') ? `^${p}(?:$|/)` : `(?:^|/)${p}(?:$|/)`;

    return { regex: new RegExp(regexStr), isDirOnly };
  });
}

function isIgnored(relPath, isDirectory, matchers) {
  const normalized = relPath.split(path.sep).join('/');
  return matchers.some(({ regex, isDirOnly }) => {
    if (isDirOnly && !isDirectory) return false;
    return regex.test(normalized);
  });
}

function isBinaryBuffer(buf) {
  const sampleLen = Math.min(buf.length, 8000);
  for (let i = 0; i < sampleLen; i++) {
    if (buf[i] === 0) return true;
  }
  return false;
}

const REPLACEMENTS = [
  [/[\u2010\u2011\u2012\u2013\u2014\u2015\u2212\uFE58\uFE63\uFF0D]/g, '-'],
  [/[\u21D4\u27FA]/g, '<=>'],
  [/[\u21D2\u27F9]/g, '=>'],
  [/[\u21D0\u27F8]/g, '<='],
  [/[\u2194\u27F7]/g, '<->'],
  [/[\u2192\u27F6]/g, '->'],
  [/[\u2190\u27F5]/g, '<-'],
  [/\u00DF/g, 'ss'],
  [/\u1E9E/g, 'SS'],
  [/\b([zduosv])\.\s+([Bhaäou])\./g, '$1.$2.'],
  [/\u00AB/g, '<<'],
  [/\u00BB/g, '>>'],
  [/\u2039/g, '<'],
  [/\u203A/g, '>'],
  [/[\u201C\u201D\u201E\u201F]/g, '"'],
  [/[\u2018\u2019\u201A\u201B]/g, "'"],
  [/\u2026/g, '...'],
  [/[\u00D7\u22C5\u2715\u2716]/g, '*'],
  [/[\u00F7\u2215]/g, '/'],
  [/[\u2795\uFF0B]/g, '+'],
  [/\u2260/g, '!='],
  [/\u2264/g, '<='],
  [/\u2265/g, '>='],
  [/[\u00A0\u1680\u2000-\u200A\u202F\u205F\u3000]/g, ' '],
];

function normalizeText(content, filePath) {
  let result = content;
  for (const [pattern, replacement] of REPLACEMENTS) {
    result = result.replace(pattern, replacement);
  }
  const tabSpaces = /\.(ya?ml)$/i.test(filePath) ? '  ' : '    ';
  return result.replace(/\t/g, tabSpaces);
}

function walk(dir, matchers, dirtyFiles) {
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    if (entry.isDirectory() && ALWAYS_IGNORE_DIRS.has(entry.name)) continue;

    const fullPath = path.join(dir, entry.name);
    const relPath = path.relative(ROOT, fullPath);

    if (isIgnored(relPath, entry.isDirectory(), matchers)) continue;

    if (entry.isDirectory()) {
      walk(fullPath, matchers, dirtyFiles);
      continue;
    }

    if (!entry.isFile()) continue;

    const ext = path.extname(entry.name).toLowerCase();
    if (ALWAYS_IGNORE_EXTS.has(ext)) continue;

    const buf = fs.readFileSync(fullPath);
    if (isBinaryBuffer(buf)) continue;

    const original = buf.toString('utf8');
    const updated = normalizeText(original, relPath);

    if (updated !== original) {
      dirtyFiles.push(relPath);
      if (!CHECK_ONLY) {
        fs.writeFileSync(fullPath, updated, 'utf8');
      }
    }
  }
}

const matchers = compileIgnoreMatchers(loadPrettierIgnore());
const dirtyFiles = [];
walk(ROOT, matchers, dirtyFiles);

if (CHECK_ONLY && dirtyFiles.length > 0) {
  console.error('Files need character normalization:');
  for (const file of dirtyFiles) {
    console.error(`  - ${file}`);
  }
  process.exit(1);
}

if (!CHECK_ONLY) {
  if (dirtyFiles.length > 0) {
    console.log(`Normalized characters in ${dirtyFiles.length} file(s).`);
  } else {
    console.log('No files needed character normalization.');
  }
}
