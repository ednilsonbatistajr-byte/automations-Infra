#!/bin/bash
echo ".....   ....  ..    . . .      ....... ....... ..    ."
echo ".       .   . . .   . . .      .       .     . . .   ."
echo "....    .   . .  .  . . .      ....... .     . .  .  ."
echo ".       .   . .   . . . .            . .     . .   . ."
echo ".....   ....  .    .. . ...... ....... ....... .    .."
echo "script criado por Ednilson Junior"
echo "Recife, 07 de setembro de 2025"
echo
echo
echo "Esse script vai configurar seu ip fixo usando as configurações do Netplan."
cat <<EOF

 ****Atenção****
Esse script foi produzido apenas para distro Ubuntu e Ubuntu-server.
foi testado apenas na versão Ubuntu 24.04.03 LTS

EOF
while true; do
echo "escolha entre as opções e clique no numero"
select opcao in "inserir" "confirmar" "encerrar"; do
    case "$opcao" in
       inserir)
            echo "IP_DO_HOST:"
            read IP_DO_HOST
            echo "SUBREDE NO FORMATO CIDR, EXEMPLO /24,/16,/10"
            read cidr
            echo "DNS SERVER PRIMARIO:"
            read DNS_PRIMARY
            echo "DNS SERVER SECUNDARIO:"
            read DNS_SECONDARY

            echo "Confirmar dados:"
            echo "IP DO HOST: $IP_DO_HOST"
            echo "DNS PRIMARIO: $DNS_PRIMARY"
            echo "DNS SECUNDARIO: $DNS_SECONDARY"
            echo
            echo "1. corrigir 2. confirmar 3.encerrar"
        ;;
        cat <<EOF > teste.txt
network:
  version: 2
  renderer: networkd
  ethernets:
    enp0s3:
      addresses:
        - $IP_DO_HOST/24
      dhcp4: false
      nameservers:
        addresses:
          - $DNS_PRIMARY
          - $DNS_SECONDARY
EOF
            echo "Arquivo teste.txt gerado!"
        break 2
        ;;
        encerrar)
 echo "Encerrando..."
           break 2
        ;;
        *)
        echo "Opção invalida Digite novamente"
    esac
done
done


