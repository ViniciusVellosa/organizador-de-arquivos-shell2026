#!/bin/bash

# 1 e 2 Cria a pasta principal e as subpastas
mkdir -p organizacao/{textos, imagens, codigos, outros}

# Variável para rastrear a quantidade de arquivos movidos
contador=0

#Evita mover a si mesmo
NOME_SCRIPT=$(basename "$0")

# 3 Verifica todos os arquivos exeistentes na pasta atual
for arquivo in *; do

	#Confirma se o item é realmente um arquivo comum
	if [ -f "$arquivo" ]; then

		# Ignora o próprio script de organizacao
		if [ "$arquivo" == "$NOME_SCRIPT" ]; then
			continue
		fi

		extensao="${arquivo##*.}"
		if [ "$arquivo" == "$extensao" ]; then
			mv "$arquivo" "organizacao/outros/"
			((contador++))
			continue
		fi

		extensao=$(echo "$extensao" | tr '[:upper:]' '[:lower]')

		case "$extensao" in
			txt|pdf)
				mv "$arquivo" "organizacao/textos/"
				;;
			jpg|png)
				mv "$arquivo" "organizacao/imagens/"
				;;
			c|sh)
				mv "$arquivo" "organizacao/codigos/"
				;;
			*)
				mv "$arquivo" "oraganizacao/outros/"
				;;
		esac
		((contador++))
	fi
done

echo "Organização concluida com sucesso!"
echo "Total de arquivos movidos: $contador"
