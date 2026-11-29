# XAUTO BR

Projeto brasileiro de instalação e configuração do **VIctory-NVIDIA** e do **XSEmu** no Windows. O XAUTO BR baixa os runtimes, aplica a configuração inicial e reúne os comandos para iniciar uma instalação local compatível. Pode ser usado sem assistente de IA.

## Requisitos

- Windows 10 x64 (build 19041 ou superior) ou Windows 11.
- 16 GB de RAM. O instalador recomenda 32 GB.
- Pelo menos 30 GB livres em `C:` para passar na checagem inicial. Se ativar o pagefile fixo, reserve também espaço para o tamanho configurado.
- GPU compatível com o runtime escolhido. A disponibilidade de DLSS e Frame Generation depende da GPU, do driver e da configuração.
- Internet para baixar os runtimes e uma cópia própria, já descompactada, com `game_scarlett_master.exe`.

## Instalação

1. Extraia o pacote e mantenha a pasta `lib` ao lado dos arquivos `.cmd`.
2. Execute `install.cmd` e indique a pasta da sua cópia local quando solicitado. O script pede elevação do Windows para os ajustes de sistema.
3. Se aceitar mudanças no pagefile ou no HAGS, reinicie o Windows antes de testá-las.
4. Abra `victoryexe.cmd` ou `playxsem.cmd`.

### Comandos

Execute a partir da pasta do XAUTO BR.

| Comando | O que faz |
| --- | --- |
| `install.cmd /diagnostico` | Mostra as checagens de compatibilidade sem instalar os runtimes nem alterar pagefile ou HAGS. |
| `install.cmd /pasta "D:\MinhaCopia"` | Indica a pasta que contém o executável. |
| `install.cmd /desfazer` | Restaura pagefile e HAGS a partir dos backups disponíveis. Reinicie depois de restaurar. |
| `victoryexe.cmd` | Inicia com VIctory-NVIDIA. |
| `playxsem.cmd` | Inicia com XSEmu Core. |
| `playxsem.cmd /ui` | Abre a interface gráfica do XSEmu. |

## O que muda na instalação

- Baixa as releases dos runtimes no GitHub. Se já houver uma versão no destino e a instalação a substituir, o script guarda uma cópia da versão anterior.
- Grava um perfil para o VIctory que ajusta o orçamento de texturas, a reserva para alvos de renderização, os envios em voo e as cópias de buffers. O impacto varia conforme a máquina e a cena.
- Cria o `xcl.toml` quando ele está ausente. Se encontrar um valor positivo em `title_memory_mb` na configuração existente, troca por `0` para usar o dimensionamento automático.
- Oferece ajustar o pagefile para **40 GB** e ativar o **HAGS** (agendamento de GPU com aceleração de hardware). Os valores anteriores são guardados em `%ProgramData%\XAUTO\backup`. Guarde esse backup se pretende reinstalar e depois voltar às configurações originais.

## Exemplos de desempenho

**Configuração usada para testar o perfil** — AMD Ryzen 7 5700X, 32 GB de RAM e NVIDIA GeForce RTX 4060 de 8 GB.

Os resultados variam com a cena, o driver e a versão do runtime.

| Runtime e cenário | Resultado observado |
| --- | --- |
| VIctory-NVIDIA em 1440p, primeiro comparativo | Mediana de **10,4 → 13,0 FPS** com o perfil (+25%). |
| VIctory-NVIDIA em 1440p, repetição | Mediana de **10,7 → 15,6 FPS** com o perfil (+46%). |
| VIctory-NVIDIA em Series S, cenas 3D com DLSS Performance | Medianas de **10,5 a 11,9 FPS renderizados** nas sessões registradas. |
| XSEmu Launcher com VIctory-NVIDIA, Series S em gameplay | Mediana de **10,2 FPS renderizados**, de **8,5 a 13,1 FPS** em 7 amostras. DLSS Performance de **960×540 para 1920×1080**. |
| XSEmu em Series S, tela de carregamento | Amostras de **26,7 a 29,9 FPS**. Na transição para a cena 3D, outro teste caiu para cerca de **0 FPS** com pipelines pendentes. |

No trecho medido pelo XSEmu Launcher, o Frame Generation estava configurado em 2× e o log registrou **zero quadros gerados exibidos**. Nenhum pipeline estava em compilação nas amostras. As novas texturas aguardavam espaço no orçamento de VRAM. O tempo mediano foi de **54,5 ms na GPU** e **30,4 ms na preparação na CPU**.

Os comparativos em 1440p foram feitos em sessões curtas. Para uma comparação mais precisa, repita a mesma cena e anote separadamente o FPS renderizado e o FPS exibido com Frame Generation.

## Solução de problemas

- **A janela fecha cedo.** Execute `install.cmd /diagnostico` em um Prompt de Comando aberto e confira os logs em `%ProgramData%\XAUTO\logs`.
- **O executável não foi encontrado.** Aponte `/pasta` para o diretório que contém `game_scarlett_master.exe`.
- **O XSEmu fica em 0 FPS.** Verifique o log para saber se ainda há compilação de pipelines ou se falta memória de commit. O primeiro carregamento pode demorar.

## Escopo e créditos

O XAUTO BR distribui scripts de instalação e configuração. Os arquivos do título, firmware e chaves ficam fora do pacote. Use os runtimes com uma cópia obtida legalmente.

- [VIctory-NVIDIA](https://github.com/trustno1-coder/VIctory-NVIDIA)
- [XSEmu](https://github.com/zortos293/XSEmu)
