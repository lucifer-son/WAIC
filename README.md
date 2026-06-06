# ✈️ Simulação de Redes Aviônicas: AFDX vs Híbrido (WAIC/AFDX) no OMNeT++

Este repositório contém os arquivos de simulação e a infraestrutura de rede no **OMNeT++** integrando o **INET Framework**. O projeto foca no estudo comparativo entre uma rede aviônica tradicional totalmente cabeada baseada no protocolo **AFDX** (Avionics Full-Duplex Switched Ethernet) e uma arquitetura **Híbrida**, que introduz a tecnologia **WAIC** (Wireless Avionics Intra-Communications).

## 📖 Sobre o Projeto

Com a crescente demanda por sensores e sistemas de controle em aeronaves de próxima geração (Next-Gen Aircraft), o peso do cabeamento (EWIS) tornou-se um gargalo crítico, afetando o consumo de combustível e os custos de manutenção [1]. Tecnologias sem fio como o WAIC surgem como alternativas viáveis para aplicações que exigem comunicação de alta confiabilidade e baixa latência [2, 3]. 

Este projeto avalia dois cenários de topologia de rede na aeronave:
1. **Cenário Baseline (AFDX Legacy):** Uma rede com 20 nós totalmente cabeada, representando os sistemas tradicionais, como os controles de voo e sensores SHM (Structural Health Monitoring).
2. **Cenário Híbrido (AFDX + WAIC):** Uma rede mista onde 10 nós críticos (Flight Control) mantêm-se cabeados no AFDX, enquanto 10 nós de sensores operam via comunicação sem fio (WAIC).

## 🛠️ Pré-requisitos

Para compilar e executar esta simulação, você precisará ter o seguinte ambiente configurado:
* **[OMNeT++](https://omnetpp.org/):** Versão 5.6 ou superior (recomendada versão 6.x).
* **[INET Framework](https://inet.omnetpp.org/):** Versão compatível com a sua instalação do OMNeT++ (ex: INET 4.x).

## 📂 Estrutura do Projeto

* `AvionicsNetworks.ned`: Código principal descrevendo a topologia estrutural (Nós e Conexões).
* `baseline.ini`: Arquivo de inicialização e parâmetros de simulação para a rede totalmente cabeada.
* `hybrid.ini`: Arquivo de inicialização para a configuração de rede híbrida.
* `hybrid_ra.ini`: Variação da rede híbrida (possivelmente lidando com simulações de interferência de Rádio Altímetros, comum na faixa WAIC de 4.2-4.4 GHz [4]).

---

## 🚀 Passo a Passo para Simulação

### Passo 1: Configurando o Workspace
1. Abra a IDE do OMNeT++.
2. Importe o **INET Framework** para o seu workspace caso ainda não o tenha feito (`File > Import > General > Existing Projects into Workspace`).
3. Crie um novo projeto no OMNeT++ (`File > New > OMNeT++ Project`). Dê o nome de `avionics_waic`.
4. Ao ser perguntado sobre as dependências do projeto (Project References), marque a caixa do **INET**.

### Passo 2: Adicionando as Topologias de Rede (.ned)
1. Dentro do seu projeto, crie os pacotes necessários. Crie uma pasta chamada `src` (caso não exista) e configure a estrutura de pacotes para corresponder a `inet.examples.avionics_waic`.
2. Crie um novo arquivo chamado `AvionicsNetworks.ned` e cole o código fornecido da topologia da rede (`BaselineAFDXNetwork` e `HybridAFDXWAICNetwork`).

### Passo 3: Configurando os Arquivos de Inicialização (.ini)
Mova os arquivos de configuração que você possui (`baseline.ini`, `hybrid.ini` e `hybrid_ra.ini`) para a mesma pasta onde o arquivo `.ned` está localizado. 
*(Nota: Esses arquivos contêm as definições do tráfego UDP dos controles de voo e sensores que as topologias necessitam).*

### Passo 4: Compilando o Projeto
1. Clique com o botão direito na pasta do seu projeto (`avionics_waic`) e selecione **Build Project**.
2. Certifique-se de que não há erros de compilação. Se o INET estiver corretamente lincado, a rede reconhecerá os módulos `StandardHost`, `WirelessHost`, `EthernetSwitch` e `Ieee80211ScalarRadioMedium`.

### Passo 5: Executando a Simulação
1. Clique no arquivo `.ini` desejado (por exemplo, `baseline.ini`).
2. Clique no ícone de "Run" (ou pressione `Ctrl + F11`).
3. Uma caixa de diálogo do Qtenv aparecerá. Selecione qual configuração deseja rodar.
4. Clique no botão **"Run"** (ou "Fast/Express Run") no topo da interface gráfica para ver a troca de pacotes entre o tráfego dos nós críticos (flight control) em direção aos atuadores/switches IMA e a atuação do tráfego de sensores sem fio.

---

## 📊 Metodologia e Avaliação
A análise da rede pode ser feita através das ferramentas nativas de plotagem e coleta de métricas do OMNeT++ (arquivos `.sca` e `.vec` gerados após a simulação na pasta `results`). Recomenda-se analisar:
* **End-to-End Delay (Latência):** Essencial para verificar se o protocolo WAIC não interfere no determinismo necessário da rede de aviônica [5].
* **Packet Loss (Perda de Pacotes):** Importante especialmente no cenário híbrido e variações com possíveis interferências de canal e sobreposição de tráfego.
* **Throughput (Vazão):** Para garantir o escalonamento da largura de banda sem afetar fluxos críticos.

---

## 📚 Referências

1. PARK, Pangun et al. *Wireless Avionics Intracommunications: A Survey of Benefits, Challenges, and Solutions*. IEEE Internet of Things Journal, v. 8, n. 10, p. 7745–7767, 2021.
2. KULTUR, Osman Rasit; BILGE, Hasan Sakir. *Comparative Analysis of Next Generation Aircraft Data Networks*. Aselsan Inc. & Gazi University, Turquia.
3. SCHMIDT, Jorge F. et al. *Wireless Connectivity in Airplanes: Challenges and the Case for UWB*. IEEE Access, v. 9, 2021.
4. LANSINK ROTGERINK, Jesper. *Shielded Aircraft Windows to Protect Radio Altimeters in the Presence of Wireless Avionics Intra-Communication*. NLR.
5. ZHAO, Luxi et al. *Avaliação do desempenho da rede com base na análise de interferência em redes comutadas de aviônica*. Beihang University.
