# 04 — Placa em Ponte e IP Estático (Netplan)

Baseado no [Roteiro 05](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/05-bridge-e-ip-estatico-netplan.md) do material de consulta.

> A rede do grupo **não tem saída para a internet**. Antes desta etapa, os pacotes (`net-tools`, `traceroute`) e o script de validação já devem estar na VM.

---

## 1. Placa em Ponte no VirtualBox

Com a VM **desligada**: **Configurações → Rede → Adaptador 1**

- **Conectado a:** Placa em Ponte (Bridge Adapter)
- **Nome:** a placa de rede física do PC (cabeada)
- **Avançado → Endereço MAC:** único (se a VM foi clonada, gere um novo)

---

## 2. Endereços de cada VM

| VM | Hostname | Interface | IP / máscara | Arquivo Netplan |
| :--: | :-- | :-- | :-- | :-- |
| VM1 | `g8-pc1-vm1` | `enp0s3` | `192.168.26.129/28` | [g8-pc1-vm1.yaml](configs/netplan/g8-pc1-vm1.yaml) |
| VM2 | `g8-pc1-vm2` | `enp0s3` | `192.168.26.130/28` | [g8-pc1-vm2.yaml](configs/netplan/g8-pc1-vm2.yaml) |
| VM3 | `g8-pc2-vm1` | `enp0s3` | `192.168.26.131/28` | [g8-pc2-vm1.yaml](configs/netplan/g8-pc2-vm1.yaml) |
| VM4 | `g8-pc2-vm2` | `enp0s3` | `192.168.26.132/28` | [g8-pc2-vm2.yaml](configs/netplan/g8-pc2-vm2.yaml) |
| VM5 | `g8-pc3-vm1` | `enp0s3` | `192.168.26.133/28` | [g8-pc3-vm1.yaml](configs/netplan/g8-pc3-vm1.yaml) |
| VM6 | `g8-pc3-vm2` | `enp0s3` | `192.168.26.134/28` | [g8-pc3-vm2.yaml](configs/netplan/g8-pc3-vm2.yaml) |
| VM7 | `g8-pc4-vm1` | `enp0s3` | `192.168.26.135/28` | [g8-pc4-vm1.yaml](configs/netplan/g8-pc4-vm1.yaml) |
| VM8 | `g8-pc4-vm2` | `enp0s3` | `192.168.26.136/28` | [g8-pc4-vm2.yaml](configs/netplan/g8-pc4-vm2.yaml) |

---

## 3. Configuração do Netplan

Ver qual arquivo existe e editá-lo:

```bash
ls /etc/netplan/
sudo nano /etc/netplan/00-installer-config.yaml   # use o nome do arquivo listado
```

Conteúdo para a `g8-pc1-vm1` (nas outras VMs muda **apenas** o endereço em `addresses`):

```yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    enp0s3:
      dhcp4: false
      addresses:
        - 192.168.26.129/28
```

- **Sem `routes`/`gateway4` e sem `nameservers`:** a rede do grupo não tem gateway; a VM fala apenas com as máquinas da própria sub-rede.
- Use **espaços** (nunca `Tab`), com 2 espaços por nível.
- Se o `netplan` avisar que as permissões estão abertas demais: `sudo chmod 600 /etc/netplan/*.yaml`.

Aplicar e conferir:

```bash
sudo netplan apply
ip -4 addr show enp0s3      # deve mostrar 192.168.26.129/28
ip route                    # deve mostrar 192.168.26.128/28 dev enp0s3
```

Saída esperada de `ip route` (sem linha `default`):

```text
192.168.26.128/28 dev enp0s3 proto kernel scope link src 192.168.26.129
```

---

## 4. Evidências

| VM / PC | Captura | Arquivo | Situação |
| :-- | :-- | :-- | :--: |
| PC1 | Adaptador em Placa em Ponte | `imagens/pc1_virtualbox_bridge.png` | pendente |
| PC2 | Adaptador em Placa em Ponte | `imagens/pc2_virtualbox_bridge.png` | pendente |
| PC3 | Adaptador em Placa em Ponte | `imagens/pc3_virtualbox_bridge.png` | pendente |
| PC4 | Adaptador em Placa em Ponte | `imagens/pc4_virtualbox_bridge.png` | pendente |
| g8-pc1-vm1 | `ip -4 addr show enp0s3` + `ip route` | `imagens/g8-pc1-vm1_ip_addr.png` | ok |
| g8-pc1-vm2 | `ip -4 addr show enp0s3` + `ip route` | `imagens/g8-pc1-vm2_ip_addr.png` | ok |
| g8-pc2-vm1 | `ip -4 addr show enp0s3` + `ip route` | `imagens/g8-pc2-vm1_ip_addr.png` | pendente |
| g8-pc2-vm2 | `ip -4 addr show enp0s3` + `ip route` | `imagens/g8-pc2-vm2_ip_addr.png` | pendente |
| g8-pc3-vm1 | `ip -4 addr show enp0s3` + `ip route` | `imagens/g8-pc3-vm1_ip_addr.jpg` | ok |
| g8-pc3-vm2 | `ip -4 addr show enp0s3` + `ip route` | `imagens/g8-pc3-vm2_ip_addr.jpg` | ok |
| g8-pc4-vm1 | `ip -4 addr show enp0s3` + `ip route` | `imagens/g8-pc4-vm1_ip_addr.png` | pendente |
| g8-pc4-vm2 | `ip -4 addr show enp0s3` + `ip route` | `imagens/g8-pc4-vm2_ip_addr.png` | pendente |

### Capturas

**IP e rota da g8-pc1-vm1 (192.168.26.129/28)**

![IP e rota da g8-pc1-vm1 (192.168.26.129/28)](imagens/g8-pc1-vm1_ip_addr.png)

**IP e rota da g8-pc1-vm2 (192.168.26.130/28)**

![IP e rota da g8-pc1-vm2 (192.168.26.130/28)](imagens/g8-pc1-vm2_ip_addr.png)

**Netplan e IP da g8-pc3-vm1 (192.168.26.133/28)**

![Netplan e IP da g8-pc3-vm1 (192.168.26.133/28)](imagens/g8-pc3-vm1_ip_addr.jpg)

**Identidade (machine-id, chaves SSH, hostname), Netplan e IP da g8-pc3-vm2 (192.168.26.134/28)**

![Identidade (machine-id, chaves SSH, hostname), Netplan e IP da g8-pc3-vm2 (192.168.26.134/28)](imagens/g8-pc3-vm2_ip_addr.jpg)

---

Anterior: [03-usuarios.md](03-usuarios.md) · Próxima etapa: [05-hostname-e-hosts.md](05-hostname-e-hosts.md)
