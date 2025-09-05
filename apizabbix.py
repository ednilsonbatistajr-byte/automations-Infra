from zabbix_utils import ZabbixAPI
from pydantic import BaseModel

api = ZabbixAPI(url="192.168.0.3/zabbix")
api.login(user="Admin", password="zabbix")

class usuario(BaseModel):
    id: int                                                                                 
    login: str
    nome: str

user_dados = api.user.get(
    output=['userid','username','name']
)
print (user_dados)
usuarios: list[usuario] = []

for dicionario_user in user_dados:
    recebe_dados = usuario(
        id = int(dicionario_user['userid']),
        login = dicionario_user['username'],
        nome = dicionario_user['name']
    )
    usuarios.append(recebe_dados)

for user in usuarios:
    print(f"ID: {user.id}")
    print(f"Usuário: {user.login}")
    print(f"Nome completo: {user.nome}")
    print("-" * 20)


api.logout()