# Projeto prt05: Relógio Digital em VHDL

Este repositório contém o projeto completo "prt05", um relógio/temporizador digital de dois dígitos desenvolvido em VHDL. O projeto foi criado na suíte **Intel Quartus Prime** e está pronto para síntese, simulação e implementação em FPGAs.

## Arquitetura do Sistema

O projeto utiliza um design modular, com a entidade top-level descrita em um arquivo de diagrama de blocos (`prt05.bdf`). A arquitetura é composta pelos seguintes módulos:

1.  **`ajusteFreq.vhd` - Divisor de Frequência**
    -   **Função:** Recebe um sinal de clock de entrada de alta frequência e gera um sinal mais lento para servir como base de tempo para o temporizador.
    -   **Tipo:** Circuito Sequencial.

2.  **`temporizador.vhd` - Temporizador de Década**
    -   **Função:** É o núcleo do sistema, atuando como um contador de dois dígitos. Suas saídas representam os dígitos das unidades e dezenas em formato BCD.
    -   **Tipo:** Circuito Sequencial.

3.  **`conta.vhd` - Decodificador Hexadecimal para 7 Segmentos**
    -   **Função:** Converte a saída BCD de 4 bits de cada dígito do temporizador em um sinal de 7 bits para controlar um display de 7 segmentos. Este módulo é capaz de exibir valores de 0 a F.
    -   **Tipo:** Circuito Combinacional.

## Estrutura de Arquivos Essenciais

-   `prt05.qpf`: O arquivo principal do projeto Quartus (*Quartus Prime Project File*).
-   `prt05.qsf`: O arquivo de configurações (*Quartus Prime Settings File*).
-   `prt05.bdf`: O diagrama de blocos (*Block Diagram File*) que representa a entidade top-level e conecta todos os módulos.
-   `ajusteFreq.vhd`: Código-fonte do divisor de frequência.
-   `temporizador.vhd`: Código-fonte do temporizador.
-   `conta.vhd`: Código-fonte do decodificador para 7 segmentos.
-   `Waveform.vwf`: Arquivo de forma de onda para simulação do circuito.