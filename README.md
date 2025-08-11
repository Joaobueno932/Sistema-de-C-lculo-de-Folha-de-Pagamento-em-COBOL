# Sistema de Cálculo de Folha de Pagamento em COBOL

## Visão Geral

Este projeto é um exemplo simples de como calcular uma folha de pagamento usando COBOL.
O programa lê os dados dos funcionários, calcula salário bruto, impostos e salário líquido, e gera um relatório final com os totais.

## O que o sistema faz

* Lê os dados dos funcionários a partir de um arquivo
* Calcula o salário bruto (horas trabalhadas × valor da hora)
* Aplica impostos conforme a faixa salarial:

  * Até R\$ 500: 5%
  * De R\$ 500 a R\$ 1000: 10%
  * Acima de R\$ 1000: 15%
* Calcula o salário líquido (bruto - impostos)
* Gera um relatório detalhado e totalizadores gerais

## Estrutura dos arquivos

* `PAYROLL.COB` – Código-fonte do programa principal em COBOL
* `EMPLOYEES.DAT` – Arquivo com os dados dos funcionários
* `PAYROLL.RPT` – Relatório gerado pelo sistema

## Formato do arquivo de funcionários (`EMPLOYEES.DAT`)

Cada linha contém:

* Posições 1-5: ID do funcionário (numérico)
* Posições 6-35: Nome do funcionário
* Posições 36-40: Horas trabalhadas (formato 999.99)
* Posições 41-45: Valor da hora (formato 999.99)
* Posições 46-65: Departamento

## Como executar

1. Compile o programa:

   ```bash
   cobc -x PAYROLL.COB
   ```
2. Rode o executável:

   ```bash
   ./PAYROLL
   ```
3. O relatório será gerado no arquivo `PAYROLL.RPT`

## Saída esperada

No console, o programa mostra:

* Quantidade de funcionários processados
* Total bruto da folha
* Total de impostos
* Total líquido

E no arquivo `PAYROLL.RPT`, você encontra todos os cálculos por funcionário de forma detalhada.

## Tecnologias

* COBOL (COmmon Business-Oriented Language)
* Arquivos sequenciais para entrada e saída de dados

## Nota

Este projeto tem fins educacionais e serve para demonstrar:

* Estrutura básica de um programa em COBOL
* Leitura e escrita de arquivos
* Cálculos e formatação de relatórios
* Uso de estruturas de controle como IF e PERFORM
