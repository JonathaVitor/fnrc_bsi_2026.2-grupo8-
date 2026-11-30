# 02 — Criação das VMs e Instalação do Ubuntu Server

Baseado no [Roteiro 01](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/01-instalacao-ubuntu-server.md) e no [Roteiro 07 — VM base enxuta](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/07-reduzir-e-clonar-vms.md) do material de consulta.

---

## 1. Hardware de cada VM

| Recurso | Configuração |
| :-- | :-- |
| Sistema operacional | Ubuntu Server 22.04.5 LTS (64-bit) — [ubuntu-22.04.5-live-server-amd64.iso](https://releases.ubuntu.com/jammy/ubuntu-22.04.5-live-server-amd64.iso) |
| CPU | 1 vCPU |
| Memória RAM | 1536 MB (1,5 GB) na instalação → **512 MB** depois da primeira atualização |
| Disco | 32 GB, VDI, alocação dinâmica |
| Particionamento (LVM) | `/` 29 GB · `/boot` 1 GB · `swap` 2 GB |
| Adaptador 1 (`enp0s3`) | NAT durante a instalação → **Placa em Ponte** depois ([04-rede-netplan.md](04-rede-netplan.md)) |
| Hipervisor | VirtualBox com Extension Pack |

### Distribuição das VMs por PC

| PC | Responsável | VM 1 | VM 2 |
| :-- | :-- | :-- | :-- |
| PC1 | Tiago Batista | `g8-pc1-vm1` — 192.168.26.129 | `g8-pc1-vm2` — 192.168.26.130 |
| PC2 | Jonatha Lira | `g8-pc2-vm1` — 192.168.26.131 | `g8-pc2-vm2` — 192.168.26.132 |
| PC3 | Kelven Terto | `g8-pc3-vm1` — 192.168.26.133 | `g8-pc3-vm2` — 192.168.26.134 |
| PC4 | Emily Souza | `g8-pc4-vm1` — 192.168.26.135 | `g8-pc4-vm2` — 192.168.26.136 |

---

## 2. Pastas no PC (Windows do laboratório)

| Item | Caminho |
| :-- | :-- |
| ISO original | `C:\2026.2\BSI\VM\original` |
| VMs do aluno | `C:\2026.2\BSI\VM\<NomeDoAluno>` |
| Servidor de arquivos | `\\172.20.20.21\public` |

---

## 3. Instalação

1. **VirtualBox → Novo:** nome = hostname curto da VM (ex.: `g8-pc1-vm1`), tipo Linux / Ubuntu (64-bit), 1536 MB, 1 CPU, disco VDI dinâmico de 32 GB.
2. **Instalador do Ubuntu Server:**
   - Idioma e teclado: Português (Brasil) / ABNT2.
   - Rede: manter o DHCP do NAT (a VM precisa de internet nesta fase).
   - Disco: layout personalizado com LVM (`/` 29 GB, `/boot` 1 GB, `swap` 2 GB).
   - **Your server's name:** hostname curto (ex.: `g8-pc1-vm1`).
   - **Usuário:** `administrador`, com a senha padrão do laboratório.
   - Marcar **Install OpenSSH Server**.
3. Após reiniciar, ainda em **NAT**, atualizar e instalar os utilitários:

```bash
sudo apt update
sudo apt install -y net-tools traceroute
```

4. Ainda em NAT, baixar o script de validação (usado em [06-testes.md](06-testes.md)):

```bash
wget https://raw.githubusercontent.com/alaelson/fnrc_bsi_2026.2/main/projeto-final/validacao-pf.sh
```

> Também é possível usar a cópia já configurada para o Grupo 8: [scripts/validacao-pf.sh](scripts/validacao-pf.sh).

5. Desligar a VM e reduzir a memória para **512 MB** (Configurações → Sistema).

---

## 4. VM base e clonagem (opcional, recomendado)

Para não instalar o Ubuntu 8 vezes, o grupo pode preparar **uma VM base** (já com usuários e pacotes — ver [03-usuarios.md](03-usuarios.md)), reduzi-la e exportar um `.ova`, seguindo o Roteiro 07:

1. Na VM base: limpar cache (`sudo apt clean`), remover kernels antigos e preencher o espaço livre com zeros.
2. No host: compactar o disco (`VBoxManage modifymedium disk <arquivo>.vdi --compact`) e exportar o `.ova`.
3. Em cada PC: importar o `.ova` como VM1 e criar a VM2 como **clone vinculado**.

> ⚠️ **Ao importar/clonar, gere novos endereços MAC para todas as placas.** Duas VMs com o mesmo MAC no mesmo switch não se comunicam corretamente.

Depois de clonar, dê identidade própria a cada VM:

```bash
# Novo machine-id
sudo rm -f /etc/machine-id /var/lib/dbus/machine-id
sudo systemd-machine-id-setup
sudo ln -sf /etc/machine-id /var/lib/dbus/machine-id

# Novas chaves SSH do servidor
sudo rm -f /etc/ssh/ssh_host_*
sudo dpkg-reconfigure openssh-server
```

O hostname é ajustado em [05-hostname-e-hosts.md](05-hostname-e-hosts.md).

---

## 5. Evidências

Cada integrante adiciona as capturas das suas VMs na pasta [imagens/](imagens/) e substitui o ⬜ por ✅.

| PC | Captura | Arquivo | Status |
| :-- | :-- | :-- | :--: |
| PC1 | VMs criadas no VirtualBox (hardware) | `imagens/pc1_virtualbox_vms.png` | ⬜ |
| PC2 | VMs criadas no VirtualBox (hardware) | `imagens/pc2_virtualbox_vms.png` | ⬜ |
| PC3 | VMs criadas no VirtualBox (hardware) | `imagens/pc3_virtualbox_vms.png` | ⬜ |
| PC4 | VMs criadas no VirtualBox (hardware) | `imagens/pc4_virtualbox_vms.png` | ⬜ |

<!-- Exemplo de inclusão de imagem:
![VMs do PC1 no VirtualBox](imagens/pc1_virtualbox_vms.png)
-->

---

Anterior: [01-planejamento.md](01-planejamento.md) · Próxima etapa: [03-usuarios.md](03-usuarios.md)
