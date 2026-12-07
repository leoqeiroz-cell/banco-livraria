"""Integração de laboratório: execute somente em instância MySQL de testes."""
from pathlib import Path
import json,os,subprocess

BASE=Path(__file__).resolve().parents[1]
def sql(texto):
    cmd=[os.environ.get('MYSQL_BIN','mysql'),'--protocol=tcp','--host='+os.environ.get('MYSQL_HOST','127.0.0.1'),
         '--port='+os.environ.get('MYSQL_PORT','3306'),'--user='+os.environ.get('MYSQL_USER','root'),
         '--default-character-set=utf8mb4','--batch','--skip-column-names']
    r=subprocess.run(cmd,input=texto.encode('utf-8'),capture_output=True)
    if r.returncode:raise RuntimeError(r.stderr.decode('utf-8',errors='replace'))
    return r.stdout.decode('utf-8').replace('\r\n','\n').strip()

if __name__=='__main__':
    config=json.loads((BASE/'tests/casos.json').read_text(encoding='utf-8'))
    for nome in config['scripts']:sql((BASE/nome).read_text(encoding='utf-8'))
    if config.get('preparar'):sql(config['preparar'])
    total=0
    for caso in config['casos']:
        if sql(caso['sql'])!=caso['esperado']:raise AssertionError(caso['descricao'])
        print('OK — '+caso['descricao']);total+=1
    for comando in config.get('recusados',[]):
        try:sql(comando)
        except RuntimeError:print('OK — chave estrangeira recusa registro órfão');total+=1
        else:raise AssertionError('Integridade referencial não protegida')
    print(f'{total} verificações SQL aprovadas.')
