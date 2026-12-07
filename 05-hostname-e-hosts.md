# 05 — Hostname, FQDN e `/etc/hosts`

Baseado no [Roteiro 06](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/06-nomes-de-host-e-etc-hosts.md) do material de consulta.

---

## 1. Conceitos

- **Hostname curto:** identifica a máquina — ex.: `g8-pc1-vm1`.
- **Domínio:** `grupo8.bsi-26-2.maceio.lab`.
- **FQDN** (*Fully Qualified Domain Name*): hostname + domínio — ex.: `g8-pc1-vm1.grupo8.bsi-26-2.maceio.lab`.
- A rede do grupo **não tem servidor DNS**, então a resolução de nomes é feita localmente pelo `/etc/hosts`.

---

## 2. Hostname

Em cada VM, configurar o **FQDN completo** com `hostnamectl`:

| VM | Comando |
| :-- | :-- |
| g8-pc1-vm1 | `sudo hostnamectl set-hostname g8-pc1-vm1.grupo8.bsi-26-2.maceio.lab` |
| g8-pc1-vm2 | `sudo hostnamectl set-hostname g8-pc1-vm2.grupo8.bsi-26-2.maceio.lab` |
| g8-pc2-vm1 | `sudo hostnamectl set-hostname g8-pc2-vm1.grupo8.bsi-26-2.maceio.lab` |
| g8-pc2-vm2 | `sudo hostnamectl set-hostname g8-pc2-vm2.grupo8.bsi-26-2.maceio.lab` |
| g8-pc3-vm1 | `sudo hostnamectl set-hostname g8-pc3-vm1.grupo8.bsi-26-2.maceio.lab` |
| g8-pc3-vm2 | `sudo hostnamectl set-hostname g8-pc3-vm2.grupo8.bsi-26-2.maceio.lab` |
| g8-pc4-vm1 | `sudo hostnamectl set-hostname g8-pc4-vm1.grupo8.bsi-26-2.maceio.lab` |
| g8-pc4-vm2 | `sudo hostnamectl set-hostname g8-pc4-vm2.grupo8.bsi-26-2.maceio.lab` |

Conferir:

```bash
hostname          # g8-pc1-vm1.grupo8.bsi-26-2.maceio.lab
hostname -s       # g8-pc1-vm1
cat /etc/hostname
```

---

## 3. `/etc/hosts`

```bash
sudo nano /etc/hosts
```

**a)** A linha `127.0.1.1`, criada na instalação, deve apontar para o nome **da própria VM** (exemplo da `g8-pc1-vm1`):

```text
127.0.1.1    g8-pc1-vm1.grupo8.bsi-26-2.maceio.lab    g8-pc1-vm1
```

**b)** Abaixo das linhas de `localhost`, adicionar o bloco do grupo — **igual nas 8 VMs** ([configs/hosts](configs/hosts)):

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

O formato de cada linha é `IP  FQDN  apelido` (ver `man 5 hosts`).

Conferir a resolução:

```bash
getent hosts g8-pc4-vm2
getent hosts g8-pc4-vm2.grupo8.bsi-26-2.maceio.lab
```

Saída esperada:

```text
192.168.26.136  g8-pc4-vm2.grupo8.bsi-26-2.maceio.lab g8-pc4-vm2
```

---

## 4. Evidências

| VM | Captura | Arquivo | Situação |
| :-- | :-- | :-- | :--: |
| g8-pc1-vm1 | `hostname` + `cat /etc/hosts` | `imagens/g8-pc1-vm1_hosts.png` | ok |
| g8-pc1-vm2 | `hostname` + `cat /etc/hosts` | `imagens/g8-pc1-vm2_hosts.png` | ok |
| g8-pc2-vm1 | `hostname` + `cat /etc/hosts` | `imagens/g8-pc2-vm1_hosts.png` | pendente |
| g8-pc2-vm2 | `hostname` + `cat /etc/hosts` | `imagens/g8-pc2-vm2_hosts.png` | pendente |
| g8-pc3-vm1 | `hostname` + `cat /etc/hosts` | `imagens/g8-pc3-vm1_hosts.jpg` | ok |
| g8-pc3-vm2 | `hostname` + `cat /etc/hosts` | `imagens/g8-pc3-vm2_hosts.jpg` | ok |
| g8-pc4-vm1 | `hostname` + `cat /etc/hosts` | `imagens/g8-pc4-vm1_hosts.png` | pendente |
| g8-pc4-vm2 | `hostname` + `cat /etc/hosts` | `imagens/g8-pc4-vm2_hosts.png` | pendente |

### Capturas

**Hostname e /etc/hosts da g8-pc1-vm1**

![Hostname e /etc/hosts da g8-pc1-vm1](imagens/g8-pc1-vm1_hosts.png)

**Hostname e /etc/hosts da g8-pc1-vm2**

![Hostname e /etc/hosts da g8-pc1-vm2](imagens/g8-pc1-vm2_hosts.png)

**Ajuste e conferência do /etc/hosts da g8-pc3-vm1**

![Ajuste e conferência do /etc/hosts da g8-pc3-vm1](imagens/g8-pc3-vm1_hosts.jpg)

**/etc/hosts da g8-pc3-vm2**

![/etc/hosts da g8-pc3-vm2](imagens/g8-pc3-vm2_hosts.jpg)

---

Anterior: [04-rede-netplan.md](04-rede-netplan.md) · Próxima etapa: [06-testes.md](06-testes.md)
