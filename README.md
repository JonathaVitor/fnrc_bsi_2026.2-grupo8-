# fnrc_bsi_2026.2-grupo8-
Projeto Final — Rede virtualizada com 8 VMs
Disciplina: Fundamentos de Redes de Computadores (FNRC) Curso: Bacharelado em Sistemas de Informação (BSI) — IFAL Campus Maceió Semestre: 2026.2 Professor: Alaelson (@alaelson) Grupo: X

👥 Integrantes
Integrante	Usuário nas VMs	GitHub	PC / VMs que configurou
Tiago Batista  1	tiago1.batista1	@usuario1	PC1 (gX-pc1-vm1, gX-pc1-vm2)
Nome Sobrenome 2	nome2.sobrenome2	@usuario2	PC2 (gX-pc2-vm1, gX-pc2-vm2)
Nome Sobrenome 3	nome3.sobrenome3	@usuario3	PC3 (gX-pc3-vm1, gX-pc3-vm2)
Nome Sobrenome 4	nome4.sobrenome4	@usuario4	PC4 (gX-pc4-vm1, gX-pc4-vm2)
🎯 Sobre o projeto
O grupo montou uma rede com 8 máquinas virtuais Ubuntu Server 22.04 LTS, distribuídas em 4 PCs do laboratório (2 VMs por PC). Todas as VMs usam o modo Placa em Ponte (Bridge) do VirtualBox e ficam no mesmo segmento do switch do laboratório.

Configurações feitas em todas as VMs:

IP estático com Netplan, na sub-rede /28 do grupo, sem gateway.
Hostname e FQDN no domínio grupoX.bsi-26-2.maceio.lab.
Resolução local de nomes pelo /etc/hosts, com as 8 máquinas do grupo.
Usuário administrador e um usuário para cada integrante.
Testes de conectividade com ping e ssh, e o script de validação validacao-pf.sh.
🌐 Resumo da rede
Item	Valor
Rede	192.168.26.N/28
Máscara	255.255.255.240
Endereços das VMs	192.168.26.N+1 a 192.168.26.N+8
Endereços livres	192.168.26.N+9 a 192.168.26.N+14
Broadcast	192.168.26.N+15
Gateway	não tem (a rede só fala dentro da sub-rede)
Domínio	grupoX.bsi-26-2.maceio.lab
VM	PC	Hostname	IP / máscara	FQDN
VM1	PC1	gX-pc1-vm1	192.168.26.N+1/28	gX-pc1-vm1.grupoX.bsi-26-2.maceio.lab
VM2	PC1	gX-pc1-vm2	192.168.26.N+2/28	gX-pc1-vm2.grupoX.bsi-26-2.maceio.lab
VM3	PC2	gX-pc2-vm1	192.168.26.N+3/28	gX-pc2-vm1.grupoX.bsi-26-2.maceio.lab
VM4	PC2	gX-pc2-vm2	192.168.26.N+4/28	gX-pc2-vm2.grupoX.bsi-26-2.maceio.lab
VM5	PC3	gX-pc3-vm1	192.168.26.N+5/28	gX-pc3-vm1.grupoX.bsi-26-2.maceio.lab
VM6	PC3	gX-pc3-vm2	192.168.26.N+6/28	gX-pc3-vm2.grupoX.bsi-26-2.maceio.lab
VM7	PC4	gX-pc4-vm1	192.168.26.N+7/28	gX-pc4-vm1.grupoX.bsi-26-2.maceio.lab
VM8	PC4	gX-pc4-vm2	192.168.26.N+8/28	gX-pc4-vm2.grupoX.bsi-26-2.maceio.lab
Topologia do Grupo X

📂 Documentação
Os arquivos seguem a ordem da implementação:

#	Arquivo	Conteúdo
1	01-planejamento.md	Endereçamento, nomes, usuários e topologia do grupo
2	02-criacao-das-vms.md	Hardware de cada VM e instalação do Ubuntu Server
3	03-usuarios.md	Criação dos usuários dos integrantes
4	04-rede-netplan.md	Placa em Ponte e IP estático de cada VM
5	05-hostname-e-hosts.md	Hostname e /etc/hosts
6	06-testes.md	Testes de ping, ssh e resolução de nomes
Arquivos de configuração
configs/hosts: bloco do /etc/hosts usado nas 8 VMs.
configs/netplan/: arquivo Netplan de cada VM (gX-pcY-vmZ.yaml).
Validação
Saída do script validacao-pf.sh em cada VM (resultado esperado: nenhum item com FALHOU):

validacao-gX-pc1-vm1.txt
validacao-gX-pc1-vm2.txt
validacao-gX-pc2-vm1.txt
validacao-gX-pc2-vm2.txt
validacao-gX-pc3-vm1.txt
validacao-gX-pc3-vm2.txt
validacao-gX-pc4-vm1.txt
validacao-gX-pc4-vm2.txt
Imagens
As capturas de tela de evidência ficam na pasta imagens/.

🗂️ Estrutura do repositório
fnrc-2026.2-bsi-pf-grupoX/
├── README.md
├── 01-planejamento.md
├── 02-criacao-das-vms.md
├── 03-usuarios.md
├── 04-rede-netplan.md
├── 05-hostname-e-hosts.md
├── 06-testes.md
├── configs/
│   ├── hosts
│   └── netplan/
│       ├── gX-pc1-vm1.yaml
│       └── ... (uma por VM)
├── validacao/
│   ├── validacao-gX-pc1-vm1.txt
│   └── ... (uma por VM)
└── imagens/
    ├── topologia-grupoX.png
    └── ... (capturas de tela)
🛠️ Ambiente utilizado
Hipervisor: VirtualBox, com Extension Pack.
Sistema das VMs: Ubuntu Server 22.04.5 LTS (64-bit).
Hardware de cada VM: 1 CPU, disco de 32 GB (VDI, alocação dinâmica), 1,5 GB de RAM na instalação e 512 MB depois.
Rede: adaptador 1 (enp0s3) em Placa em Ponte.
📅 Entregas
 Etapa 1 — Planejamento: repositório criado, professor adicionado como colaborador e 01-planejamento.md publicado.
 Etapa 2 — Implementação e apresentação: 8 VMs funcionando, documentação completa, saídas do script de validação e apresentação com ping e ssh entre VMs de PCs diferentes.
📖 Referências
Repositório da disciplina: https://github.com/alaelson/fnrc_bsi_2026.2
CANONICAL. Configuring networks. Ubuntu Server documentation. https://ubuntu.com/server/docs/configuring-networks
NETPLAN. Netplan reference. https://netplan.readthedocs.io/en/latest/reference/
KUROSE, James F.; ROSS, Keith W. Redes de Computadores e a Internet. 8. ed. Pearson, 2022.
hosts(5). Linux man-pages. https://man7.org/linux/man-pages/man5/hosts.5.html