# 🎮 Dodge the Turtles 

## 🧩 Descrição geral  

**Dodge the Turtles** é um jogo desenvolvido em **VHDL** para **FPGA** como projeto final da disciplina **Lógica Reconfigurável**.  
Inspirado em jogos clássicos de reflexo e desvio, ele desafia **dois jogadores** simultaneamente: cada um controla um personagem e devem **desviar das tartarugas** que caem do topo da tela.  



## 🕹️ Objetivo do jogo  

- Desviar das tartarugas que caem verticalmente.  
- Cada tartaruga que passa pela tela **sem colidir** adiciona **1 ponto** ao placar.  
- Se qualquer jogador colidir com uma tartaruga → **GAME OVER**. 



## ⚙️ Estrutura do projeto  

O projeto foi totalmente modularizado para melhor organização e reutilização dos componentes em VHDL.

| Módulo | Função |
|--------|--------|
| `layout.vhd` | Define o layout base da tela (bordas, divisões e áreas de score). |
| `font_rom.vhd` | Contém as letras e números usados na exibição de textos (8×8). |
| `text_display.vhd` | Mostra textos na tela (“PLAYER 1”, “PLAYER 2”, “SCORE”, “GAME OVER”). |
| `mario.vhd` | Sprite monocromático do personagem Mario (32×32). |
| `player.vhd` | Controla o movimento dos dois jogadores pelas chaves SW9 e SW7. |
| `turtles.vhd` | Controla a queda das tartarugas (32×32) com pseudoaleatoriedade. |
| `collision.vhd` | Detecta colisões entre jogadores e tartarugas e gera o sinal `game_over`. |
| `score.vhd` | Incrementa o placar e converte o valor para ASCII. |
| `bin_to_bcd.vhd` | Converte números binários em dígitos BCD (para exibição). |


## 🧠 Lógica de funcionamento  

1. **Inicialização:**  
   O sistema é resetado e todos os elementos voltam às posições iniciais.  
   As tartarugas são geradas em colunas aleatórias e começam a cair.

2. **Movimentação:**  
   - SW9/SW7 = `0` → personagem na esquerda  
   - SW9/SW7 = `1` → personagem na direita  

3. **Pseudoaleatoriedade:**  
   Cada lado da tela tem um gerador independente (`rand_left`, `rand_right`) com defasagem e mistura de sementes para garantir spawn variado.  

4. **Pontuação:**  
   Cada tartaruga que passa completamente pela tela gera um evento `obj_passed_* = '1'`, que incrementa o **score** (máx. 999).  

5. **Colisão:**  
   Caso qualquer jogador toque uma tartaruga, o módulo `collision` ativa `game_over`.  
   O sinal é propagado para os outros módulos, **congelando o jogo** imediatamente.

6. **Reinício:**  
   Após a colisão o contador inicia e quando chega em 30 ele gera um sinal de **reset** que restaura o estado inicial do jogo, mantendo a aleatoriedade viva para não repetir padrões.  

## 🔢 Tabela de caracteres ASCII utilizados  

| Texto | Códigos Hexadecimais |
|-------|------------------------|
| **PLAYER 1** | `x"50" x"4C" x"41" x"59" x"45" x"52" x"20" x"31"` |
| **PLAYER 2** | `x"50" x"4C" x"41" x"59" x"45" x"52" x"20" x"32"` |
| **SCORE** | `x"53" x"43" x"4F" x"52" x"45"` |
| **GAMEOVER** | `x"47" x"41" x"4D" x"45" x"4F" x"56" x"45" x"52"` |



## 🚀 Possíveis expansões futuras  

- 🧍‍♂️ Sistema de **vidas múltiplas** para cada jogador.  
- ⚡ Dificuldade progressiva (aumentar velocidade com o tempo).  
- 🌈 Sprites coloridos (versão RGB do Mario e das tartarugas).  
- 💥 Efeito de “GAME OVER” piscando na tela.  
- 🔊 Adição de efeitos sonoros via PWM.  
