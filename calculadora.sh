#!/bin/bash

echo "===== CALCULADORA ====="

echo "Digite o primeiro numero:"
read num1

echo "Digite o segundo numero:"
read num2

echo "Escolha a operacao:"
echo "1 - Adicao"
echo "2 - Subtracao"
echo "3 - Multiplicacao"
echo "4 - Divisao"

read operacao

case $operacao in
  1) resultado=$((num1 + num2))
     echo "Resultado: $resultado" ;;
  2) resultado=$((num1 - num2))
     echo "Resultado: $resultado" ;;
  3) resultado=$((num1 * num2))
     echo "Resultado: $resultado" ;;
  4) if [ "$num2" -ne 0 ]; then
       resultado=$((num1 / num2))
       echo "Resultado: $resultado"
     else
       echo "Erro: divisao por zero!"
     fi ;;
  *) echo "Operacao invalida!" ;;
esac

