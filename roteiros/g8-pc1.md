# Roteiro do PC1 — Tiago

**Responsável:** Tiago Batista Correia Costa Filho (`tiago.batista`) · **VMs:** `g8-pc1-vm1` (192.168.26.129) e `g8-pc1-vm2` (192.168.26.130) · **Fala sobre:** planejamento e cálculo da sub-rede /28

Volta para o [roteiro geral](../roteiro-apresentacao.md).

---

## 1. Checklist antes da aula

- [ ] VM base importada; VM2 criada como clone vinculado **com novos MACs**.
- [ ] VMs nomeadas `g8-pc1-vm1` e `g8-pc1-vm2` no VirtualBox, 512 MB de RAM.
- [ ] Adaptador 1 em **Placa em Ponte**, na placa cabeada do PC.
- [ ] Netplan conferido: [g8-pc1-vm1.yaml](../configs/netplan/g8-pc1-vm1.yaml) e [g8-pc1-vm2.yaml](../configs/netplan/g8-pc1-vm2.yaml).
- [ ] Hostname com o FQDN e `/etc/hosts` igual ao [configs/hosts](../configs/hosts).
- [ ] `validacao-pf.sh` executado nas duas VMs, sem `FALHOU`.

Comandos de ajuste, se algo estiver diferente:

```bash
sudo nano /etc/netplan/00-installer-config.yaml && sudo netplan apply
sudo hostnamectl set-hostname g8-pc1-vm1.grupo8.bsi-26-2.maceio.lab   # na VM1
sudo hostnamectl set-hostname g8-pc1-vm2.grupo8.bsi-26-2.maceio.lab   # na VM2
sudo nano /etc/hosts
```

---

## 2. Sequência da demonstração

### Passo 1 · VM2 — Ping para `g8-pc3-vm1` (PC3) pelas três formas de endereço

```bash
ping -c 3 192.168.26.133
ping -c 3 g8-pc3-vm1
ping -c 3 g8-pc3-vm1.grupo8.bsi-26-2.maceio.lab
```

**O que deve aparecer:** 3 respostas em cada ping, 0% de perda; o nome aparece resolvido para o IP.

### Passo 2 · VM1 — Resolver e acessar `g8-pc4-vm2` (PC4) por SSH, usando o apelido

```bash
getent hosts g8-pc4-vm2
ssh tiago.batista@g8-pc4-vm2
hostname
w
exit
```

**O que deve aparecer:** `hostname` mostra `g8-pc4-vm2.grupo8.bsi-26-2.maceio.lab`; `w` mostra a sessão vinda de 192.168.26.129.

### Passo 3 · VM2 — Acessar `g8-pc2-vm1` (PC2) por SSH, usando o FQDN

```bash
ssh tiago.batista@g8-pc2-vm1.grupo8.bsi-26-2.maceio.lab
hostname
w
exit
```

**O que deve aparecer:** `hostname` mostra `g8-pc2-vm1.grupo8.bsi-26-2.maceio.lab`; `w` mostra a sessão vinda de 192.168.26.130.

### Passo 4 · VM1 — Mostrar o resumo do script de validação

```bash
sudo bash validacao-pf.sh | tail -n 7
```

**O que deve aparecer:** `Falhou: 0` e `Resultado: VM configurada corretamente`.

---

## 3. Se algo der errado

| Sintoma | Verificar |
| :-- | :-- |
| `Destination Host Unreachable` | `ip -4 addr show enp0s3` e se o adaptador está em Placa em Ponte |
| Ping por IP funciona, por nome não | `getent hosts <nome>` e as linhas do `/etc/hosts` |
| SSH recusa a conexão | `systemctl status ssh` na VM de destino |
| `REMOTE HOST IDENTIFICATION HAS CHANGED` | `ssh-keygen -R <nome-ou-ip>` e conectar de novo |
| As duas VMs do PC não se enxergam | MACs repetidos: gerar novos MACs no VirtualBox |
