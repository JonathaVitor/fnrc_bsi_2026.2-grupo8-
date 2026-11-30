# Saídas do script de validação

Coloque aqui os 8 arquivos gerados em cada VM com:

```bash
sudo bash validacao-pf.sh | tee validacao-$(hostname -s).txt
```

| PC1 | PC2 | PC3 | PC4 |
| :-- | :-- | :-- | :-- |
| `validacao-g8-pc1-vm1.txt` | `validacao-g8-pc2-vm1.txt` | `validacao-g8-pc3-vm1.txt` | `validacao-g8-pc4-vm1.txt` |
| `validacao-g8-pc1-vm2.txt` | `validacao-g8-pc2-vm2.txt` | `validacao-g8-pc3-vm2.txt` | `validacao-g8-pc4-vm2.txt` |

Resultado esperado: **nenhum item com `FALHOU`**.
