<div align="center">

# Projeto Final — Rede virtualizada com 8 VMs

**Instituto Federal de Alagoas — IFAL · Campus Maceió**<br>
**Bacharelado em Sistemas de Informação — turma bsi-26-2 (2026.2)**<br>
**Disciplina:** Fundamentos de Redes de Computadores (FNRC) &nbsp;·&nbsp; **Professor:** Alaelson Jatobá (`alaelson`)<br>
**Grupo 8** &nbsp;·&nbsp; `grupo8.bsi-26-2.maceio.lab` &nbsp;·&nbsp; `192.168.26.128/28`

</div>

---

## 1. Identificação

| Campo | Informação |
| :-- | :-- |
| Instituição | Instituto Federal de Alagoas — IFAL, Campus Maceió |
| Curso / turma | Bacharelado em Sistemas de Informação — bsi-26-2 (2026.2) |
| Disciplina | Fundamentos de Redes de Computadores (FNRC) |
| Professor | Alaelson Jatobá |
| Grupo | **8** |
| Sub-rede | `192.168.26.128/28` |
| Domínio | `grupo8.bsi-26-2.maceio.lab` |
| Repositório da disciplina | <https://github.com/alaelson/fnrc_bsi_2026.2> |

### 👥 Integrantes

| Integrante | Usuário nas VMs | GitHub | PC / VMs que configurou |
| :-- | :-- | :-- | :-- |
| Tiago Batista Correia Costa Filho | `tiago.batista` | `@usuario` | PC1 (`g8-pc1-vm1`, `g8-pc1-vm2`) |
| Jonatha Vitor Lira Santana | `jonatha.lira` | `@JonathaVitor` | PC2 (`g8-pc2-vm1`, `g8-pc2-vm2`) |
| Kelven Eduardo Terto dos Santos | `kelven.terto` | `@usuario` | PC3 (`g8-pc3-vm1`, `g8-pc3-vm2`) |
| Emily Cecília Souza da Silva | `emily.souza` | `@usuario` | PC4 (`g8-pc4-vm1`, `g8-pc4-vm2`) |

> Os usuários seguem o padrão `nome.sobrenome` (primeiro nome + primeiro sobrenome), em minúsculas, sem acentos e sem espaços.

---

## 2. Sobre o projeto

O grupo montou uma rede com **8 máquinas virtuais Ubuntu Server 22.04 LTS**, distribuídas em **4 PCs** do laboratório (2 VMs por PC). Todas as VMs usam o modo **Placa em Ponte (Bridge)** do VirtualBox e ficam no mesmo segmento do switch do laboratório.

Configurações feitas em **todas** as VMs:

- IP estático com **Netplan**, na sub-rede `/28` do grupo, **sem gateway**.
- Hostname e FQDN no domínio `grupo8.bsi-26-2.maceio.lab`.
- Resolução local de nomes pelo `/etc/hosts`, com as 8 máquinas do grupo.
- Usuário `administrador` e um usuário para cada integrante.
- Testes de conectividade com `ping` e `ssh` e o script de validação [`validacao-pf.sh`](scripts/validacao-pf.sh).

---

## 3. Resumo da rede

| Item | Valor |
| :-- | :-- |
| Rede | `192.168.26.128/28` |
| Máscara | `255.255.255.240` |
| Endereços das VMs | `192.168.26.129` a `192.168.26.136` |
| Endereços livres | `192.168.26.137` a `192.168.26.142` |
| Broadcast | `192.168.26.143` |
| Gateway | não tem (a rede só fala dentro da sub-rede) |
| Domínio | `grupo8.bsi-26-2.maceio.lab` |

| VM | PC | Hostname | IP / máscara | FQDN |
| :--: | :--: | :-- | :-- | :-- |
| VM1 | PC1 | `g8-pc1-vm1` | `192.168.26.129/28` | `g8-pc1-vm1.grupo8.bsi-26-2.maceio.lab` |
| VM2 | PC1 | `g8-pc1-vm2` | `192.168.26.130/28` | `g8-pc1-vm2.grupo8.bsi-26-2.maceio.lab` |
| VM3 | PC2 | `g8-pc2-vm1` | `192.168.26.131/28` | `g8-pc2-vm1.grupo8.bsi-26-2.maceio.lab` |
| VM4 | PC2 | `g8-pc2-vm2` | `192.168.26.132/28` | `g8-pc2-vm2.grupo8.bsi-26-2.maceio.lab` |
| VM5 | PC3 | `g8-pc3-vm1` | `192.168.26.133/28` | `g8-pc3-vm1.grupo8.bsi-26-2.maceio.lab` |
| VM6 | PC3 | `g8-pc3-vm2` | `192.168.26.134/28` | `g8-pc3-vm2.grupo8.bsi-26-2.maceio.lab` |
| VM7 | PC4 | `g8-pc4-vm1` | `192.168.26.135/28` | `g8-pc4-vm1.grupo8.bsi-26-2.maceio.lab` |
| VM8 | PC4 | `g8-pc4-vm2` | `192.168.26.136/28` | `g8-pc4-vm2.grupo8.bsi-26-2.maceio.lab` |

![Topologia lógica do Grupo 8](imagens/topologia-logica-grupo8.png)

---

## 4. 📂 Documentação

Os arquivos seguem a ordem da implementação:

| # | Arquivo | Conteúdo |
| :-: | :-- | :-- |
| 1 | [01-planejamento.md](01-planejamento.md) | Endereçamento, nomes, usuários e topologia do grupo |
| 2 | [02-criacao-das-vms.md](02-criacao-das-vms.md) | Hardware de cada VM e instalação do Ubuntu Server |
| 3 | [03-usuarios.md](03-usuarios.md) | Criação dos usuários dos integrantes |
| 4 | [04-rede-netplan.md](04-rede-netplan.md) | Placa em Ponte e IP estático de cada VM |
| 5 | [05-hostname-e-hosts.md](05-hostname-e-hosts.md) | Hostname e `/etc/hosts` |
| 6 | [06-testes.md](06-testes.md) | Testes de `ping`, `ssh`, resolução de nomes e script de validação |

**Apresentação:** [roteiro-apresentacao.md](roteiro-apresentacao.md), com um roteiro por integrante em [roteiros/](roteiros/).

### Arquivos de configuração

- [configs/hosts](configs/hosts): bloco do `/etc/hosts` usado nas 8 VMs.
- [configs/netplan/](configs/netplan/): arquivo Netplan de cada VM (`g8-pcY-vmZ.yaml`).
- [scripts/validacao-pf.sh](scripts/validacao-pf.sh): script de validação do professor, já configurado para o Grupo 8.

### Validação

Saída do script `validacao-pf.sh` em cada VM (resultado esperado: nenhum item com `FALHOU`):

| PC1 | PC2 | PC3 | PC4 |
| :-- | :-- | :-- | :-- |
| [validacao-g8-pc1-vm1.txt](validacao/validacao-g8-pc1-vm1.txt) | [validacao-g8-pc2-vm1.txt](validacao/validacao-g8-pc2-vm1.txt) | [validacao-g8-pc3-vm1.txt](validacao/validacao-g8-pc3-vm1.txt) | [validacao-g8-pc4-vm1.txt](validacao/validacao-g8-pc4-vm1.txt) |
| [validacao-g8-pc1-vm2.txt](validacao/validacao-g8-pc1-vm2.txt) | [validacao-g8-pc2-vm2.txt](validacao/validacao-g8-pc2-vm2.txt) | [validacao-g8-pc3-vm2.txt](validacao/validacao-g8-pc3-vm2.txt) | [validacao-g8-pc4-vm2.txt](validacao/validacao-g8-pc4-vm2.txt) |

### Imagens

As capturas de tela de evidência ficam na pasta [imagens/](imagens/).

---

## 5. 🗂️ Estrutura do repositório

```text
fnrc-2026.2-bsi-pf-grupo8/
├── README.md
├── 01-planejamento.md
├── 02-criacao-das-vms.md
├── 03-usuarios.md
├── 04-rede-netplan.md
├── 05-hostname-e-hosts.md
├── 06-testes.md
├── roteiro-apresentacao.md       # Roteiro geral da apresentação
├── roteiros/                     # Roteiro de cada integrante (um por PC)
│   ├── g8-pc1.md
│   ├── g8-pc2.md
│   ├── g8-pc3.md
│   └── g8-pc4.md
├── configs/
│   ├── hosts                     # Bloco do /etc/hosts das 8 VMs
│   └── netplan/
│       ├── g8-pc1-vm1.yaml
│       └── ... (uma por VM)
├── scripts/
│   └── validacao-pf.sh           # Script de validação configurado para o Grupo 8
├── validacao/
│   ├── validacao-g8-pc1-vm1.txt
│   └── ... (saída do script em cada VM)
└── imagens/
    ├── topologia-fisica-grupo8.png
    ├── topologia-logica-grupo8.png
    └── ... (capturas de tela)
```

---

## 6. 🛠️ Ambiente utilizado

- **Hipervisor:** VirtualBox, com Extension Pack.
- **Sistema das VMs:** Ubuntu Server 22.04.5 LTS (64-bit).
- **Hardware de cada VM:** 1 CPU, disco de 32 GB (VDI, alocação dinâmica), 1,5 GB de RAM na instalação e 512 MB depois.
- **Rede:** adaptador 1 (`enp0s3`) em Placa em Ponte.

---

## 7. 📅 Entregas

- [ ] **Etapa 1 — Planejamento:** repositório criado, professor (`alaelson`) adicionado como colaborador e [01-planejamento.md](01-planejamento.md) publicado.
- [ ] **Etapa 2 — Implementação e apresentação:** 8 VMs funcionando, documentação completa, saídas do script de validação e apresentação com `ping` e `ssh` entre VMs de PCs diferentes.

---

## 8. 📖 Referências

1. Repositório da disciplina: <https://github.com/alaelson/fnrc_bsi_2026.2>
2. CANONICAL. **Configuring networks**. Ubuntu Server documentation. <https://ubuntu.com/server/docs/configuring-networks>
3. NETPLAN. **Netplan reference**. <https://netplan.readthedocs.io/en/latest/reference/>
4. KUROSE, James F.; ROSS, Keith W. **Redes de Computadores e a Internet**. 8. ed. Pearson, 2022.
5. LINUX MAN-PAGES PROJECT. **hosts(5)**. <https://man7.org/linux/man-pages/man5/hosts.5.html>

---

<div align="center">

Projeto Final · FNRC · Turma bsi-26-2 · 2026.2 · **Grupo 8**

</div>
