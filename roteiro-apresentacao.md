# Roteiro da Apresentação — Grupo 8

Apresentação final do Projeto de FNRC (bsi-26-2). Cada integrante cuida de um PC, apresenta uma parte da configuração e executa a sua sequência de testes.

---

## 1. Ordem de fala

| Ordem | Integrante | Assunto | Roteiro do PC |
| :-: | :-- | :-- | :-- |
| 1 | Tiago Batista Correia Costa Filho | Planejamento e cálculo da sub-rede /28 | [g8-pc1.md](roteiros/g8-pc1.md) |
| 2 | Jonatha Vitor Lira Santana | Placa em Ponte e IP estático (Netplan) | [g8-pc2.md](roteiros/g8-pc2.md) |
| 3 | Kelven Eduardo Terto dos Santos | Hostname, FQDN e /etc/hosts | [g8-pc3.md](roteiros/g8-pc3.md) |
| 4 | Emily Cecília Souza da Silva | Usuários, SSH e script de validação | [g8-pc4.md](roteiros/g8-pc4.md) |

Cada fala é curta (cerca de 2 minutos), usando como apoio as figuras de [01-planejamento.md](01-planejamento.md) e o arquivo da etapa correspondente.

---

## 2. Preparação comum aos 4 PCs

1. Importar a VM base (`.ova`), criar a segunda VM como clone vinculado e **gerar novos MACs**.
2. Colocar o Adaptador 1 em Placa em Ponte e ligar as duas VMs.
3. Conferir o Netplan da VM (tabela abaixo), o hostname e o `/etc/hosts`.

| VM | Hostname | IP | Netplan |
| :--: | :-- | :-- | :-- |
| VM1 | `g8-pc1-vm1` | `192.168.26.129` | [g8-pc1-vm1.yaml](configs/netplan/g8-pc1-vm1.yaml) |
| VM2 | `g8-pc1-vm2` | `192.168.26.130` | [g8-pc1-vm2.yaml](configs/netplan/g8-pc1-vm2.yaml) |
| VM3 | `g8-pc2-vm1` | `192.168.26.131` | [g8-pc2-vm1.yaml](configs/netplan/g8-pc2-vm1.yaml) |
| VM4 | `g8-pc2-vm2` | `192.168.26.132` | [g8-pc2-vm2.yaml](configs/netplan/g8-pc2-vm2.yaml) |
| VM5 | `g8-pc3-vm1` | `192.168.26.133` | [g8-pc3-vm1.yaml](configs/netplan/g8-pc3-vm1.yaml) |
| VM6 | `g8-pc3-vm2` | `192.168.26.134` | [g8-pc3-vm2.yaml](configs/netplan/g8-pc3-vm2.yaml) |
| VM7 | `g8-pc4-vm1` | `192.168.26.135` | [g8-pc4-vm1.yaml](configs/netplan/g8-pc4-vm1.yaml) |
| VM8 | `g8-pc4-vm2` | `192.168.26.136` | [g8-pc4-vm2.yaml](configs/netplan/g8-pc4-vm2.yaml) |

---

## 3. Mapa da demonstração

Regra usada: o **ping** vai para o PC da frente (PC+2), o **SSH por apelido** vai para o PC anterior e o **SSH por FQDN** vai para o PC seguinte. Assim todo PC origina e recebe conexões, sempre entre máquinas físicas diferentes, e cada integrante entra com o **próprio usuário**.

| PC | Ping (IP, apelido e FQDN) | SSH por apelido (VM1) | SSH por FQDN (VM2) | Usuário |
| :-: | :-- | :-- | :-- | :-- |
| PC1 | `g8-pc1-vm2` → `g8-pc3-vm1` | `g8-pc1-vm1` → `g8-pc4-vm2` | `g8-pc1-vm2` → `g8-pc2-vm1` | `tiago.batista` |
| PC2 | `g8-pc2-vm2` → `g8-pc4-vm1` | `g8-pc2-vm1` → `g8-pc1-vm2` | `g8-pc2-vm2` → `g8-pc3-vm1` | `jonatha.lira` |
| PC3 | `g8-pc3-vm2` → `g8-pc1-vm1` | `g8-pc3-vm1` → `g8-pc2-vm2` | `g8-pc3-vm2` → `g8-pc4-vm1` | `kelven.terto` |
| PC4 | `g8-pc4-vm2` → `g8-pc2-vm1` | `g8-pc4-vm1` → `g8-pc3-vm2` | `g8-pc4-vm2` → `g8-pc1-vm1` | `emily.souza` |

No fim, cada PC mostra o resumo do `validacao-pf.sh` (`sudo bash validacao-pf.sh | tail -n 7`).

---

## 4. Plano B

- Se um PC não subir a rede a tempo, os outros três seguem com a sequência e o colega mostra as capturas de [06-testes.md](06-testes.md).
- Se o SSH pedir para confirmar a chave, responder `yes`; se reclamar de chave trocada (VM clonada), usar `ssh-keygen -R <nome>`.
- As saídas completas do script ficam em [validacao/](validacao/).
