# 03 — Usuários dos Integrantes

Baseado nos Roteiros [02](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/02-usuarios-grupos-permissoes.md) e [03](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/03-arquivos-e-automacao-de-usuarios.md) do material de consulta. Feito com a placa ainda em **NAT**.

---

## 1. Usuários

Cada VM tem o usuário `administrador` (criado na instalação) e **um usuário para cada integrante**, no formato `nome.sobrenome`, em minúsculas, sem acentos e sem espaços. O conjunto é **o mesmo nas 8 VMs**.

| Usuário | Nome completo | Diretório | Shell |
| :-- | :-- | :-- | :-- |
| `administrador` | Administrador do sistema | `/home/administrador` | `/bin/bash` |
| `tiago.batista` | Tiago Batista Correia Costa Filho | `/home/tiago.batista` | `/bin/bash` |
| `jonatha.lira` | Jonatha Vitor Lira Santana | `/home/jonatha.lira` | `/bin/bash` |
| `kelven.terto` | Kelven Eduardo Terto dos Santos | `/home/kelven.terto` | `/bin/bash` |
| `emily.souza` | Emily Cecília Souza da Silva | `/home/emily.souza` | `/bin/bash` |

---

## 2. Criação em lote

Executado em cada VM (ou uma vez na VM base, antes de clonar):

```bash
for u in tiago.batista jonatha.lira kelven.terto emily.souza; do
  sudo useradd -m -s /bin/bash "$u"
  sudo passwd "$u"
done
```

> `useradd -m` cria o diretório `/home/<usuário>` e `-s /bin/bash` define o shell. O `passwd` pede a senha de cada usuário.

---

## 3. Verificação

```bash
getent passwd tiago.batista jonatha.lira kelven.terto emily.souza
ls -l /home
```

Saída esperada (os UIDs podem variar):

```text
tiago.batista:x:1001:1001::/home/tiago.batista:/bin/bash
jonatha.lira:x:1002:1002::/home/jonatha.lira:/bin/bash
kelven.terto:x:1003:1003::/home/kelven.terto:/bin/bash
emily.souza:x:1004:1004::/home/emily.souza:/bin/bash
```

---

## 4. Evidências

| VM | Captura | Arquivo | Situação |
| :-- | :-- | :-- | :--: |
| g8-pc1-vm1 | `getent passwd` + `ls -l /home` | `imagens/g8-pc1-vm1_usuarios.png` | ok |
| g8-pc1-vm2 | `getent passwd` + `ls -l /home` | `imagens/g8-pc1-vm2_usuarios.png` | ok |
| g8-pc2-vm1 | `getent passwd` + `ls -l /home` | `imagens/g8-pc2-vm1_usuarios.png` | pendente |
| g8-pc2-vm2 | `getent passwd` + `ls -l /home` | `imagens/g8-pc2-vm2_usuarios.png` | pendente |
| g8-pc3-vm1 | `getent passwd` + `ls -l /home` | `imagens/g8-pc3-vm1_usuarios.png` | pendente |
| g8-pc3-vm2 | `getent passwd` + `ls -l /home` | `imagens/g8-pc3-vm2_usuarios.png` | pendente |
| g8-pc4-vm1 | `getent passwd` + `ls -l /home` | `imagens/g8-pc4-vm1_usuarios.png` | pendente |
| g8-pc4-vm2 | `getent passwd` + `ls -l /home` | `imagens/g8-pc4-vm2_usuarios.png` | pendente |

### Capturas

**Usuários na g8-pc1-vm1**

![Usuários na g8-pc1-vm1](imagens/g8-pc1-vm1_usuarios.png)

**Usuários na g8-pc1-vm2**

![Usuários na g8-pc1-vm2](imagens/g8-pc1-vm2_usuarios.png)

---

Anterior: [02-criacao-das-vms.md](02-criacao-das-vms.md) · Próxima etapa: [04-rede-netplan.md](04-rede-netplan.md)
