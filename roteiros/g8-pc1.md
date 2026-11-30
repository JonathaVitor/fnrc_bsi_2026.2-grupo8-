<div align="center">

# Roteiro PC1 — Tiago

**IFAL · BSI · bsi-26-2 (2026.2)** · **Fundamentos de Redes de Computadores** · Professor Alaelson Jatobá<br>
**Grupo 8** · `grupo8.bsi-26-2.maceio.lab` · `192.168.26.128/28`

</div>

| Integrante | Usuário | VM1 | VM2 |
| :-- | :-- | :-- | :-- |
| Tiago Batista Correia Costa Filho | `tiago.batista` | `g8-pc1-vm1` — `192.168.26.129` | `g8-pc1-vm2` — `192.168.26.130` |

## 1. Preparação (antes da apresentação)

1. Importar o `.ova` da VM base no VirtualBox e criar a VM2 como clone vinculado (**gerar novos MACs**).
2. Nomear as VMs `g8-pc1-vm1` e `g8-pc1-vm2`; Adaptador 1 em **Placa em Ponte** na placa cabeada do PC.
3. Ligar as duas VMs e, em cada uma, ajustar o Netplan com o arquivo correspondente:

| VM | Arquivo de referência | Endereço |
| :-- | :-- | :-- |
| VM1 | [g8-pc1-vm1.yaml](../configs/netplan/g8-pc1-vm1.yaml) | `192.168.26.129/28` |
| VM2 | [g8-pc1-vm2.yaml](../configs/netplan/g8-pc1-vm2.yaml) | `192.168.26.130/28` |

```bash
sudo nano /etc/netplan/00-installer-config.yaml   # use o nome listado em ls /etc/netplan/
sudo netplan apply
ip -4 addr show enp0s3
```

4. Hostname:

```bash
# VM1
sudo hostnamectl set-hostname g8-pc1-vm1.grupo8.bsi-26-2.maceio.lab
# VM2
sudo hostnamectl set-hostname g8-pc1-vm2.grupo8.bsi-26-2.maceio.lab
```

5. `/etc/hosts`: linha `127.0.1.1` com o nome da própria VM e o bloco de [configs/hosts](../configs/hosts).

6. Rodar a validação em cada VM e guardar a saída:

```bash
sudo bash validacao-pf.sh | tee validacao-$(hostname -s).txt
```

## 2. Demonstração

### Etapa 1 — VM1 (`g8-pc1-vm1`): ping por IP para g8-pc2-vm2

```bash
ping -c 4 192.168.26.132
```

### Etapa 2 — VM1 (`g8-pc1-vm1`): ssh por IP para g8-pc3-vm1 com `tiago.batista`

```bash
ssh tiago.batista@192.168.26.133
hostname
w
exit
```

### Etapa 3 — VM2 (`g8-pc1-vm2`): ping por FQDN para g8-pc4-vm2

```bash
ping -c 4 g8-pc4-vm2.grupo8.bsi-26-2.maceio.lab
```

### Etapa 4 — VM2 (`g8-pc1-vm2`): ssh por FQDN para g8-pc2-vm1 com `jonatha.lira`

```bash
ssh jonatha.lira@g8-pc2-vm1.grupo8.bsi-26-2.maceio.lab
hostname
w
exit
```

Voltar ao [roteiro geral](../roteiro-apresentacao.md).
