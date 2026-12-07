import {DatabaseSync}from 'node:sqlite';
export class LocalD1 {
 constructor(path){this.db=new DatabaseSync(path);this.db.exec('PRAGMA foreign_keys=ON; PRAGMA journal_mode=WAL;');}
 exec(sql){this.db.exec(sql);}
 prepare(sql){return new Statement(this,sql,[]);}
 async batch(statements){this.db.exec('BEGIN IMMEDIATE');try{const results=statements.map(s=>s.execute());this.db.exec('COMMIT');return results;}catch(error){this.db.exec('ROLLBACK');throw error;}}
 close(){this.db.close();}
}
class Statement{
 constructor(db,sql,args){this.owner=db;this.sql=sql;this.args=args;}
 bind(...args){return new Statement(this.owner,this.sql,args.map(v=>v===undefined?null:v));}
 execute(){const statement=this.owner.db.prepare(this.sql);if(statement.columns().length){const results=statement.all(...this.args).map(row=>({...row}));return {success:true,results,meta:{changes:results.length}};}const r=statement.run(...this.args);return {success:true,results:[],meta:{changes:Number(r.changes),last_row_id:Number(r.lastInsertRowid)}};}
 async first(column){const row=this.execute().results[0]||null;return column&&row?row[column]:row;}
 async all(){return this.execute();}
 async run(){return this.execute();}
}
