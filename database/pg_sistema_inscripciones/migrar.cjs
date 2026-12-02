/* global process, console, __dirname */
// Ejecutor de migrations y seeders (PostgreSQL) con historial. Sin dependencias (usa psql).
// Uso: node migrar.cjs <status|migrate|seed|fresh>   Variables: DB_NAME, PGHOST, PGPORT, PGUSER, PGPASSWORD, PSQL_BIN
const { spawnSync } = require('child_process'); const fs = require('fs'); const path = require('path'); const crypto = require('crypto');
const ESTANDAR = /^\d{4}_\d{2}_\d{2}_\d{6}_.+\.sql$/; // solo archivos con nomenclatura estándar
const DB = process.env.DB_NAME || 'sistema_inscripciones';
const buscarPsql = () => { if (process.env.PSQL_BIN) return process.env.PSQL_BIN; const ext = process.platform === 'win32' ? '.exe' : '';
  const dir = 'C:/Program Files/PostgreSQL'; if (fs.existsSync(dir)) for (const v of fs.readdirSync(dir).sort((a, b) => Number(b) - Number(a))) { const p = path.join(dir, v, 'bin', 'psql' + ext); if (fs.existsSync(p)) return p; }
  return 'psql'; };
const PSQL = buscarPsql();
const env = { ...process.env, PGHOST: process.env.PGHOST || '127.0.0.1', PGUSER: process.env.PGUSER || 'postgres' };
const psql = (db, args, input) => { const r = spawnSync(PSQL, ['-d', db, '-v', 'ON_ERROR_STOP=1', '-q', '-At', ...args], { env, input, encoding: 'utf8', maxBuffer: 1 << 28 }); if (r.status !== 0) throw new Error(r.stderr); return r.stdout.replace(/\r/g, '').trim(); };
const sql = (db, q) => psql(db, ['-c', q]);
const tipos = { migrations: ['migrations_historial', 'migrations'], seeders: ['seeders_historial', 'seeders'] };
const esTrig = (f) => /_trigger\.sql$/.test(f);
const crearHist = () => { for (const [h] of Object.values(tipos)) sql(DB, `CREATE TABLE IF NOT EXISTS "${h}" (id SERIAL PRIMARY KEY, archivo VARCHAR(255) NOT NULL UNIQUE, lote INT NOT NULL, hash CHAR(64) NOT NULL, ejecutado_en TIMESTAMP DEFAULT NOW())`); };
const asegurarDb = () => { if (!sql('postgres', `SELECT 1 FROM pg_database WHERE datname='${DB}'`)) sql('postgres', `CREATE DATABASE "${DB}"`); };
function aplicar(tipo, fase) {
  const [h, dir] = tipos[tipo]; const hechos = new Set(sql(DB, `SELECT archivo FROM "${h}"`).split('\n').filter(Boolean));
  const lote = Number(sql(DB, `SELECT COALESCE(MAX(lote),0)+1 FROM "${h}"`));
  const pend = fs.readdirSync(path.join(__dirname, dir)).filter(f => ESTANDAR.test(f) && !hechos.has(f) && (tipo === 'seeders' || (fase === 'triggers' ? esTrig(f) : !esTrig(f)))).sort();
  for (const f of pend) { const s = fs.readFileSync(path.join(__dirname, dir, f), 'utf8'); psql(DB, [], s);
    sql(DB, `INSERT INTO "${h}" (archivo,lote,hash) VALUES ('${f}',${lote},'${crypto.createHash('sha256').update(s).digest('hex')}')`); console.log(tipo, 'OK', f); }
  console.log(pend.length ? `${pend.length} ${tipo} aplicados (lote ${lote})` : `Nada pendiente en ${tipo}`);
}
const cmd = process.argv[2] || 'status';
if (cmd === 'status') { asegurarDb(); crearHist(); for (const t of Object.keys(tipos)) { const [h, dir] = tipos[t]; const ok = new Set(sql(DB, `SELECT archivo FROM "${h}"`).split('\n').filter(Boolean));
  for (const f of fs.readdirSync(path.join(__dirname, dir)).filter(x => ESTANDAR.test(x)).sort()) console.log(ok.has(f) ? '[x]' : '[ ]', t, f); } }
else if (cmd === 'migrate') { asegurarDb(); crearHist(); aplicar('migrations'); }
else if (cmd === 'seed') { asegurarDb(); crearHist(); aplicar('seeders'); aplicar('migrations', 'triggers'); }
else if (cmd === 'fresh') { sql('postgres', `DROP DATABASE IF EXISTS "${DB}" WITH (FORCE)`); sql('postgres', `CREATE DATABASE "${DB}"`); crearHist(); aplicar('migrations'); aplicar('seeders'); aplicar('migrations', 'triggers'); }
else console.log('Comandos: status | migrate | seed | fresh');
