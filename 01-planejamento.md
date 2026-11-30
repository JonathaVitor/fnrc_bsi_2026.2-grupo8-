# 01 — Planejamento do Grupo 8

Endereçamento, nomes, usuários e topologia da rede do Grupo 8 (Etapa 1 do projeto).

---

## 1. Cálculo da sub-rede

A turma **bsi-26-2** usa a rede `192.168.26.0/24`, dividida em sub-redes `/28` (máscara `255.255.255.240`), uma por grupo. O Grupo **X** usa a sub-rede `192.168.26.(16 × X)/28`.

Para o **Grupo 8**: `16 × 8 = 128` → sub-rede **`192.168.26.128/28`**.

Uma `/28` tem 4 bits para hosts: 2⁴ = **16 endereços**. O primeiro identifica a rede, o último é o broadcast e os **14** do meio podem ser atribuídos a máquinas.

| Parâmetro | Valor |
| :-- | :-- |
| Endereço de rede | `192.168.26.128` |
| Máscara | `255.255.255.240` (`/28`) |
| Primeiro endereço útil | `192.168.26.129` |
| Último endereço útil | `192.168.26.142` |
| Broadcast | `192.168.26.143` |
| Hosts úteis | 14 |
| Endereços das 8 VMs | `192.168.26.129` a `192.168.26.136` |
| Endereços livres | `192.168.26.137` a `192.168.26.142` |
| Gateway | não tem |

**Conferência em binário (último octeto):**

```text
Máscara  /28  = 11111111.11111111.11111111.1111 0000  → 255.255.255.240
Rede     .128 = 1000 0000
Broadcast.143 = 1000 1111
```

---

## 2. Nomes de máquina e domínio (FQDN)

- **Domínio do grupo:** `grupo8.bsi-26-2.maceio.lab`
- **Hostname curto:** `g8-pcY-vmZ` (PC de 1 a 4, VM 1 ou 2), sempre em minúsculas.
- **FQDN:** `g8-pcY-vmZ.grupo8.bsi-26-2.maceio.lab`
- O nome da VM no VirtualBox é igual ao hostname curto.

| VM | PC | Hostname | Interface / modo | IP / máscara | FQDN |
| :--: | :--: | :-- | :-- | :-- | :-- |
| VM1 | PC1 | g8-pc1-vm1 | enp0s3 · Bridge | 192.168.26.129/28 | g8-pc1-vm1.grupo8.bsi-26-2.maceio.lab |
| VM2 | PC1 | g8-pc1-vm2 | enp0s3 · Bridge | 192.168.26.130/28 | g8-pc1-vm2.grupo8.bsi-26-2.maceio.lab |
| VM3 | PC2 | g8-pc2-vm1 | enp0s3 · Bridge | 192.168.26.131/28 | g8-pc2-vm1.grupo8.bsi-26-2.maceio.lab |
| VM4 | PC2 | g8-pc2-vm2 | enp0s3 · Bridge | 192.168.26.132/28 | g8-pc2-vm2.grupo8.bsi-26-2.maceio.lab |
| VM5 | PC3 | g8-pc3-vm1 | enp0s3 · Bridge | 192.168.26.133/28 | g8-pc3-vm1.grupo8.bsi-26-2.maceio.lab |
| VM6 | PC3 | g8-pc3-vm2 | enp0s3 · Bridge | 192.168.26.134/28 | g8-pc3-vm2.grupo8.bsi-26-2.maceio.lab |
| VM7 | PC4 | g8-pc4-vm1 | enp0s3 · Bridge | 192.168.26.135/28 | g8-pc4-vm1.grupo8.bsi-26-2.maceio.lab |
| VM8 | PC4 | g8-pc4-vm2 | enp0s3 · Bridge | 192.168.26.136/28 | g8-pc4-vm2.grupo8.bsi-26-2.maceio.lab |

---

## 3. Bloco do `/etc/hosts`

O mesmo bloco vai para as **8 VMs** (arquivo: [configs/hosts](configs/hosts)):

```text
# Grupo 8 - bsi-26-2 - grupo8.bsi-26-2.maceio.lab
192.168.26.129   g8-pc1-vm1.grupo8.bsi-26-2.maceio.lab    g8-pc1-vm1
192.168.26.130   g8-pc1-vm2.grupo8.bsi-26-2.maceio.lab    g8-pc1-vm2
192.168.26.131   g8-pc2-vm1.grupo8.bsi-26-2.maceio.lab    g8-pc2-vm1
192.168.26.132   g8-pc2-vm2.grupo8.bsi-26-2.maceio.lab    g8-pc2-vm2
192.168.26.133   g8-pc3-vm1.grupo8.bsi-26-2.maceio.lab    g8-pc3-vm1
192.168.26.134   g8-pc3-vm2.grupo8.bsi-26-2.maceio.lab    g8-pc3-vm2
192.168.26.135   g8-pc4-vm1.grupo8.bsi-26-2.maceio.lab    g8-pc4-vm1
192.168.26.136   g8-pc4-vm2.grupo8.bsi-26-2.maceio.lab    g8-pc4-vm2
```

---

## 4. Usuários

O conjunto de usuários é **o mesmo nas 8 VMs**. Cada um tem `/home/<usuário>` e shell `/bin/bash`.

| Usuário | Nome completo | Papel |
| :-- | :-- | :-- |
| `administrador` | Administrador do sistema | Administrador (sudo), senha padrão do laboratório |
| `tiago.batista` | Tiago Batista Correia Costa Filho | Integrante |
| `jonatha.lira` | Jonatha Vitor Lira Santana | Integrante |
| `kelven.terto` | Kelven Eduardo Terto dos Santos | Integrante |
| `emily.souza` | Emily Cecília Souza da Silva | Integrante |

---

## 5. Divisão de tarefas

| Integrante | PC | VMs | IPs |
| :-- | :--: | :-- | :-- |
| Tiago Batista Correia Costa Filho | PC1 | `g8-pc1-vm1`, `g8-pc1-vm2` | `.129`, `.130` |
| Jonatha Vitor Lira Santana | PC2 | `g8-pc2-vm1`, `g8-pc2-vm2` | `.131`, `.132` |
| Kelven Eduardo Terto dos Santos | PC3 | `g8-pc3-vm1`, `g8-pc3-vm2` | `.133`, `.134` |
| Emily Cecília Souza da Silva | PC4 | `g8-pc4-vm1`, `g8-pc4-vm2` | `.135`, `.136` |

Cada integrante faz o commit da documentação e das evidências das VMs do seu PC.

---

## 6. Topologia

**Figura 1 — Topologia física.** 4 PCs do laboratório, cada um com 2 VMs ligadas ao switch pelo modo Placa em Ponte.

![Topologia física do Grupo 8](imagens/topologia-fisica-grupo8.png)

**Figura 2 — Topologia lógica.** As 8 VMs estão no mesmo segmento `/28` e se encontram pelo nome graças ao `/etc/hosts`.

![Topologia lógica do Grupo 8](imagens/topologia-logica-grupo8.png)

> **Por que Placa em Ponte?** No modo Bridge, a placa virtual da VM é ligada diretamente à placa de rede física do PC, e a VM aparece no switch do laboratório como mais um computador. É isso que permite que VMs em PCs diferentes conversem entre si. A rede do grupo (`192.168.26.128/28`) é um segmento lógico que trafega pelo mesmo switch físico do laboratório (rede `172.20.20.0/22`).

---

Próxima etapa: [02-criacao-das-vms.md](02-criacao-das-vms.md)
