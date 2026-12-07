import{readFile,readdir}from'node:fs/promises';
export async function migrateLocal(db){
 db.exec('CREATE TABLE IF NOT EXISTS _nvh_local_migrations(name TEXT PRIMARY KEY)');
 const directory=new URL('../migrations/',import.meta.url);
 for(const name of(await readdir(directory)).filter(n=>/^\d+.*\.sql$/.test(n)).sort()){
  if(await db.prepare('SELECT name FROM _nvh_local_migrations WHERE name=?').bind(name).first())continue;
  const sql=await readFile(new URL(name,directory),'utf8');
  db.exec('BEGIN IMMEDIATE');try{db.exec(sql);await db.prepare('INSERT INTO _nvh_local_migrations(name)VALUES(?)').bind(name).run();db.exec('COMMIT');}catch(e){db.exec('ROLLBACK');throw e;}
 }
}
