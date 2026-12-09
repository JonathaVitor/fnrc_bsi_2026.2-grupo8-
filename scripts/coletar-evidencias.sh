#!/usr/bin/env bash
# Coleta, numa VM do Grupo 8, as evidências pedidas no 06-testes.md.
# Uso (na VM, com o validacao-pf.sh no mesmo diretório):
#   sudo bash coletar-evidencias.sh | tee evidencias-$(hostname -s).txt
# Depois: tire as prints da tela e copie evidencias-*.txt e validacao-*.txt para o repositório.

D="grupo8.bsi-26-2.maceio.lab"
VMS=(g8-pc1-vm1 g8-pc1-vm2 g8-pc2-vm1 g8-pc2-vm2 g8-pc3-vm1 g8-pc3-vm2 g8-pc4-vm1 g8-pc4-vm2)
EU=$(hostname -s)

sec(){ echo; echo "===== $1 ====="; }

sec "Identificação ($(date '+%d/%m/%Y %H:%M:%S'))"
hostname
ip -4 addr show enp0s3 | grep inet
ip route

sec "Usuários"
getent passwd tiago.batista jonatha.lira kelven.terto emily.souza

sec "Ping (IP, apelido e FQDN) para as outras 7 VMs"
printf '%-12s %-16s %-8s %-8s %-8s %s\n' DESTINO IP IP APELIDO FQDN "RTT méd. (ms)"
for n in "${VMS[@]}"; do
  [[ "$n" == "$EU" ]] && continue
  ip=$(getent hosts "$n" | awk '{print $1; exit}')
  r=(); rtt="-"
  for alvo in "$ip" "$n" "$n.$D"; do
    out=$(ping -c 3 -W 2 "$alvo" 2>&1)
    if echo "$out" | grep -q ' 0% packet loss'; then r+=(ok); else r+=(FALHOU); fi
    m=$(echo "$out" | awk -F/ '/^rtt/{print $5}'); [[ -n "$m" ]] && rtt=$m
  done
  printf '%-12s %-16s %-8s %-8s %-8s %s\n' "$n" "${ip:-?}" "${r[0]}" "${r[1]}" "${r[2]}" "$rtt"
done

sec "Porta 22 (SSH) nas outras 7 VMs"
for n in "${VMS[@]}"; do
  [[ "$n" == "$EU" ]] && continue
  timeout 3 bash -c "</dev/tcp/$n/22" &>/dev/null && echo "$n: aberta" || echo "$n: FECHADA"
done

if [[ -f validacao-pf.sh ]]; then
  sec "Script de validação"
  bash validacao-pf.sh > "validacao-$EU.txt" 2>&1
  tail -n 6 "validacao-$EU.txt"
  echo "(saída completa em validacao-$EU.txt)"
fi

echo
echo "Agora faça o SSH do roteiro deste PC (roteiros/g8-pcN.md) e tire a print: ssh <usuario>@<destino>; hostname; w; exit"
