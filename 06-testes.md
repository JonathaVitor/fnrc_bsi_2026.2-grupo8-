# 06 — Testes e Validação

Baseado no [Roteiro 04](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/material-consulta/04-ssh-e-diagnostico-de-rede.md) e na seção 12 do [enunciado do projeto](https://github.com/alaelson/fnrc_bsi_2026.2/blob/main/projeto-final/README.md).

Todos os testes são executados depois das etapas [02](02-criacao-das-vms.md) a [05](05-hostname-e-hosts.md), com as 8 VMs ligadas em Placa em Ponte.

> **Como preencher:** cada integrante roda os testes nas VMs do seu PC, cola as saídas nas tabelas abaixo (troque `—` pelo valor obtido) e salva as capturas em [imagens/](imagens/).
>
> Atalho: o script [scripts/coletar-evidencias.sh](scripts/coletar-evidencias.sh) roda numa VM todos os pings (IP, apelido e FQDN), testa a porta 22 nas outras 7 VMs e executa o `validacao-pf.sh`, gerando a saída já no formato destas tabelas:
>
> ```bash
> sudo bash coletar-evidencias.sh | tee evidencias-$(hostname -s).txt
> ```

---

## 1. Ping por IP, apelido e FQDN

De cada VM para as outras 7:

```bash
ping -c 3 192.168.26.131
ping -c 3 g8-pc2-vm1
ping -c 3 g8-pc2-vm1.grupo8.bsi-26-2.maceio.lab
```

Para testar as 7 de uma vez (em cada VM):

```bash
for n in g8-pc1-vm1 g8-pc1-vm2 g8-pc2-vm1 g8-pc2-vm2 g8-pc3-vm1 g8-pc3-vm2 g8-pc4-vm1 g8-pc4-vm2; do
  [ "$n" = "$(hostname -s)" ] && continue
  ping -c 3 "$n.grupo8.bsi-26-2.maceio.lab" | tail -2
done
```

### 1.1 Matriz de conectividade (marcar `ok` quando os três testes — IP, apelido e FQDN — tiverem 0% de perda)

| Origem ↓ / Destino → | pc1-vm1 | pc1-vm2 | pc2-vm1 | pc2-vm2 | pc3-vm1 | pc3-vm2 | pc4-vm1 | pc4-vm2 |
| :-- | :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| **g8-pc1-vm1** | · | — | — | — | — | — | — | — |
| **g8-pc1-vm2** | — | · | — | — | — | — | — | — |
| **g8-pc2-vm1** | — | — | · | — | — | — | — | — |
| **g8-pc2-vm2** | — | — | — | · | — | — | — | — |
| **g8-pc3-vm1** | — | — | — | — | · | — | — | — |
| **g8-pc3-vm2** | — | — | — | — | — | · | — | — |
| **g8-pc4-vm1** | — | — | — | — | — | — | · | — |
| **g8-pc4-vm2** | — | — | — | — | — | — | — | · |

### 1.2 Exemplo detalhado — a partir da `g8-pc1-vm1`

| Destino | IP | Enviados | Recebidos | Perda | RTT méd. |
| :-- | :-- | :-: | :-: | :-: | :-: |
| g8-pc1-vm2 | 192.168.26.130 | 3 | — | — | — |
| g8-pc2-vm1 | 192.168.26.131 | 3 | — | — | — |
| g8-pc2-vm2 | 192.168.26.132 | 3 | — | — | — |
| g8-pc3-vm1 | 192.168.26.133 | 3 | — | — | — |
| g8-pc3-vm2 | 192.168.26.134 | 3 | — | — | — |
| g8-pc4-vm1 | 192.168.26.135 | 3 | — | — | — |
| g8-pc4-vm2 | 192.168.26.136 | 3 | — | — | — |

Saída esperada de um ping bem-sucedido:

```text
PING g8-pc2-vm1.grupo8.bsi-26-2.maceio.lab (192.168.26.131) 56(84) bytes of data.
64 bytes from g8-pc2-vm1.grupo8.bsi-26-2.maceio.lab (192.168.26.131): icmp_seq=1 ttl=64 time=... ms
...
3 packets transmitted, 3 received, 0% packet loss
```

---

## 2. SSH entre VMs de PCs diferentes

Cada integrante acessa, com o **próprio usuário**, uma VM de **outro PC**:

```bash
ssh tiago.batista@g8-pc4-vm2
hostname     # já dentro da sessão remota
w            # mostra a sessão aberta e o IP de origem
exit
```

| Origem | Destino | Forma | Usuário | Resultado |
| :-- | :-- | :-- | :-- | :-- |
| g8-pc1-vm1 | g8-pc4-vm2 | apelido | `tiago.batista` | — |
| g8-pc1-vm2 | g8-pc2-vm1.grupo8.bsi-26-2.maceio.lab | FQDN | `tiago.batista` | — |
| g8-pc2-vm1 | g8-pc1-vm2 | apelido | `jonatha.lira` | — |
| g8-pc2-vm2 | g8-pc3-vm1.grupo8.bsi-26-2.maceio.lab | FQDN | `jonatha.lira` | — |
| g8-pc3-vm1 | g8-pc2-vm2 | apelido | `kelven.terto` | — |
| g8-pc3-vm2 | g8-pc4-vm1.grupo8.bsi-26-2.maceio.lab | FQDN | `kelven.terto` | — |
| g8-pc4-vm1 | g8-pc3-vm2 | apelido | `emily.souza` | — |
| g8-pc4-vm2 | g8-pc1-vm1.grupo8.bsi-26-2.maceio.lab | FQDN | `emily.souza` | — |

> Na primeira conexão o SSH pergunta se confia na chave do servidor: responda `yes`.

---

## 3. Resolução de nomes

```bash
getent hosts g8-pc4-vm2
getent hosts g8-pc4-vm2.grupo8.bsi-26-2.maceio.lab
```

---

## 4. Script de validação

Em cada VM, usar o [`validacao-pf.sh`](scripts/validacao-pf.sh). A seção *CONFIGURAÇÃO DO GRUPO* já está preenchida para o Grupo 8:

```bash
GRUPO=8
TURMA="bsi-26-2"
USUARIOS=( "tiago.batista" "jonatha.lira" "kelven.terto" "emily.souza" )
```

Se o script foi baixado do repositório do professor, edite essas linhas com `nano validacao-pf.sh`. Se esqueceu de baixá-lo, copie de outra VM do grupo:

```bash
scp administrador@g8-pc1-vm1:validacao-pf.sh .
```

Executar e salvar a saída:

```bash
sudo bash validacao-pf.sh | tee validacao-$(hostname -s).txt
```

O script confere IP e máscara, Netplan, hostname, `/etc/hosts`, resolução de nomes, usuários, serviço SSH e conectividade (`ping` e porta 22) com as outras 7 VMs. **Resultado esperado: nenhum item com `FALHOU`.**

| VM | Arquivo | Passou | Falhou | Avisos |
| :-- | :-- | :-: | :-: | :-: |
| g8-pc1-vm1 | [validacao-g8-pc1-vm1.txt](validacao/validacao-g8-pc1-vm1.txt) | — | — | — |
| g8-pc1-vm2 | [validacao-g8-pc1-vm2.txt](validacao/validacao-g8-pc1-vm2.txt) | — | — | — |
| g8-pc2-vm1 | [validacao-g8-pc2-vm1.txt](validacao/validacao-g8-pc2-vm1.txt) | — | — | — |
| g8-pc2-vm2 | [validacao-g8-pc2-vm2.txt](validacao/validacao-g8-pc2-vm2.txt) | — | — | — |
| g8-pc3-vm1 | [validacao-g8-pc3-vm1.txt](validacao/validacao-g8-pc3-vm1.txt) | — | — | — |
| g8-pc3-vm2 | [validacao-g8-pc3-vm2.txt](validacao/validacao-g8-pc3-vm2.txt) | — | — | — |
| g8-pc4-vm1 | [validacao-g8-pc4-vm1.txt](validacao/validacao-g8-pc4-vm1.txt) | — | — | — |
| g8-pc4-vm2 | [validacao-g8-pc4-vm2.txt](validacao/validacao-g8-pc4-vm2.txt) | — | — | — |

Para tirar o `.txt` da VM (sem internet), copie-o por `scp` para uma VM/PC com acesso ou mostre-o com `cat` e tire a captura de tela.

---

## 5. Evidências (capturas)

| VM | Captura | Arquivo | Situação |
| :-- | :-- | :-- | :--: |
| g8-pc1-vm1 | ping para as outras 7 | `imagens/g8-pc1-vm1_ping.png` | pendente |
| g8-pc1-vm2 | ping para as outras 7 | `imagens/g8-pc1-vm2_ping.png` | pendente |
| g8-pc2-vm1 | ping para as outras 7 | `imagens/g8-pc2-vm1_ping.png` | pendente |
| g8-pc2-vm2 | ping para as outras 7 | `imagens/g8-pc2-vm2_ping.png` | pendente |
| g8-pc3-vm1 | ping para as outras 7 | `imagens/g8-pc3-vm1_ping.png` | pendente |
| g8-pc3-vm2 | ping para as outras 7 | `imagens/g8-pc3-vm2_ping.png` | pendente |
| g8-pc4-vm1 | ping para as outras 7 | `imagens/g8-pc4-vm1_ping.png` | pendente |
| g8-pc4-vm2 | ping para as outras 7 | `imagens/g8-pc4-vm2_ping.png` | pendente |
| g8-pc1-vm1 | SSH + `hostname` + `w` | `imagens/g8-pc1-vm1_ssh.png` | pendente |
| g8-pc2-vm1 | SSH + `hostname` + `w` | `imagens/g8-pc2-vm1_ssh.png` | pendente |
| g8-pc3-vm1 | SSH + `hostname` + `w` | `imagens/g8-pc3-vm1_ssh.png` | pendente |
| g8-pc4-vm1 | SSH + `hostname` + `w` | `imagens/g8-pc4-vm1_ssh.png` | pendente |
| g8-pc3-vm1 | Teste preliminar: ping e SSH para a g8-pc3-vm2 (mesmo PC) | `imagens/g8-pc3-vm1_ping_ssh_local.jpg` | ok |

### Capturas

**Teste preliminar no PC3: ping por apelido e SSH da g8-pc3-vm1 para a g8-pc3-vm2**

![Teste preliminar no PC3: ping por apelido e SSH da g8-pc3-vm1 para a g8-pc3-vm2](imagens/g8-pc3-vm1_ping_ssh_local.jpg)

> Este teste foi feito entre as duas VMs do mesmo PC, antes da montagem no laboratório. Os testes exigidos pelo enunciado (entre PCs diferentes, com o usuário de cada integrante) estão na seção 2.

---

Anterior: [05-hostname-e-hosts.md](05-hostname-e-hosts.md) · Voltar ao [README](README.md)
