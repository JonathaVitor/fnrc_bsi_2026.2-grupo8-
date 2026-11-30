<div align="center">

# Roteiro da Apresentação — Projeto Final

**IFAL · BSI · bsi-26-2 (2026.2)** · **Fundamentos de Redes de Computadores** · Professor Alaelson Jatobá<br>
**Grupo 8** · `grupo8.bsi-26-2.maceio.lab` · `192.168.26.128/28`

</div>

## 1. Roteiro de cada integrante

| Integrante | PC | Roteiro |
| :-- | :-: | :-- |
| Tiago Batista Correia Costa Filho | PC1 | [g8-pc1.md](roteiros/g8-pc1.md) |
| Jonatha Vitor Lira Santana | PC2 | [g8-pc2.md](roteiros/g8-pc2.md) |
| Kelven Eduardo Terto dos Santos | PC3 | [g8-pc3.md](roteiros/g8-pc3.md) |
| Emily Cecília Souza da Silva | PC4 | [g8-pc4.md](roteiros/g8-pc4.md) |

## 2. Inicialização (todos os PCs)

1. Importar a VM base (`.ova`), criar a VM2 como clone vinculado (**novos MACs**) e ligar as duas VMs.
2. Ajustar o Netplan (`sudo nano /etc/netplan/00-installer-config.yaml`) conforme a tabela e aplicar com `sudo netplan apply`:

|     | VM1 | VM2 |
| :-- | :-- | :-- |
| PC1 | [g8-pc1-vm1.yaml](configs/netplan/g8-pc1-vm1.yaml) — `192.168.26.129` | [g8-pc1-vm2.yaml](configs/netplan/g8-pc1-vm2.yaml) — `192.168.26.130` |
| PC2 | [g8-pc2-vm1.yaml](configs/netplan/g8-pc2-vm1.yaml) — `192.168.26.131` | [g8-pc2-vm2.yaml](configs/netplan/g8-pc2-vm2.yaml) — `192.168.26.132` |
| PC3 | [g8-pc3-vm1.yaml](configs/netplan/g8-pc3-vm1.yaml) — `192.168.26.133` | [g8-pc3-vm2.yaml](configs/netplan/g8-pc3-vm2.yaml) — `192.168.26.134` |
| PC4 | [g8-pc4-vm1.yaml](configs/netplan/g8-pc4-vm1.yaml) — `192.168.26.135` | [g8-pc4-vm2.yaml](configs/netplan/g8-pc4-vm2.yaml) — `192.168.26.136` |

3. Definir o hostname:

```bash
sudo hostnamectl set-hostname g8-pc<numero_do_pc>-vm<numero_da_vm>.grupo8.bsi-26-2.maceio.lab
```

4. Conferir o `/etc/hosts` com o bloco de [configs/hosts](configs/hosts).

## 3. Comandos da demonstração

```bash
ping -c 4 192.168.26.<ultimo_octeto>
ping -c 4 g8-pc<numero_do_pc>-vm<numero_da_vm>
ping -c 4 g8-pc<numero_do_pc>-vm<numero_da_vm>.grupo8.bsi-26-2.maceio.lab
ssh <usuario>@192.168.26.<ultimo_octeto>
ssh <usuario>@g8-pc<numero_do_pc>-vm<numero_da_vm>.grupo8.bsi-26-2.maceio.lab
hostname; w; exit      # dentro da sessão SSH
```

## 4. Planejamento

**Alvos:** ping por IP · ssh por IP · ping por FQDN · ssh por FQDN — sempre entre **PCs diferentes**.

**Usuários:** `tiago.batista`, `jonatha.lira`, `kelven.terto`, `emily.souza`

| Endereço | Hostname |
| :-- | :-- |
| `192.168.26.129` | `g8-pc1-vm1` |
| `192.168.26.130` | `g8-pc1-vm2` |
| `192.168.26.131` | `g8-pc2-vm1` |
| `192.168.26.132` | `g8-pc2-vm2` |
| `192.168.26.133` | `g8-pc3-vm1` |
| `192.168.26.134` | `g8-pc3-vm2` |
| `192.168.26.135` | `g8-pc4-vm1` |
| `192.168.26.136` | `g8-pc4-vm2` |

### Execução

**PC1 (Tiago Batista Correia Costa Filho)**

1. VM1: ping por IP para g8-pc2-vm2 — `ping -c 4 192.168.26.132`
2. VM1: ssh por IP para g8-pc3-vm1 com `tiago.batista` — `ssh tiago.batista@192.168.26.133`
3. VM2: ping por FQDN para g8-pc4-vm2 — `ping -c 4 g8-pc4-vm2.grupo8.bsi-26-2.maceio.lab`
4. VM2: ssh por FQDN para g8-pc2-vm1 com `jonatha.lira` — `ssh jonatha.lira@g8-pc2-vm1.grupo8.bsi-26-2.maceio.lab`

**PC2 (Jonatha Vitor Lira Santana)**

1. VM1: ping por IP para g8-pc3-vm2 — `ping -c 4 192.168.26.134`
2. VM1: ssh por IP para g8-pc4-vm1 com `jonatha.lira` — `ssh jonatha.lira@192.168.26.135`
3. VM2: ping por FQDN para g8-pc1-vm2 — `ping -c 4 g8-pc1-vm2.grupo8.bsi-26-2.maceio.lab`
4. VM2: ssh por FQDN para g8-pc3-vm1 com `kelven.terto` — `ssh kelven.terto@g8-pc3-vm1.grupo8.bsi-26-2.maceio.lab`

**PC3 (Kelven Eduardo Terto dos Santos)**

1. VM1: ping por IP para g8-pc4-vm2 — `ping -c 4 192.168.26.136`
2. VM1: ssh por IP para g8-pc1-vm1 com `kelven.terto` — `ssh kelven.terto@192.168.26.129`
3. VM2: ping por FQDN para g8-pc2-vm2 — `ping -c 4 g8-pc2-vm2.grupo8.bsi-26-2.maceio.lab`
4. VM2: ssh por FQDN para g8-pc4-vm1 com `emily.souza` — `ssh emily.souza@g8-pc4-vm1.grupo8.bsi-26-2.maceio.lab`

**PC4 (Emily Cecília Souza da Silva)**

1. VM1: ping por IP para g8-pc1-vm2 — `ping -c 4 192.168.26.130`
2. VM1: ssh por IP para g8-pc2-vm1 com `emily.souza` — `ssh emily.souza@192.168.26.131`
3. VM2: ping por FQDN para g8-pc3-vm2 — `ping -c 4 g8-pc3-vm2.grupo8.bsi-26-2.maceio.lab`
4. VM2: ssh por FQDN para g8-pc1-vm1 com `tiago.batista` — `ssh tiago.batista@g8-pc1-vm1.grupo8.bsi-26-2.maceio.lab`

## 5. Encerramento

Mostrar a saída do `validacao-pf.sh` de uma VM (nenhum item com `FALHOU`) e a pasta [validacao/](validacao/) do repositório.
