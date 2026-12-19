# 🧱 Montagem do Laboratório (passo a passo)

## 1. Requisitos
- VirtualBox instalado
- ISO/imagem do **Kali Linux** (pré-build oficial)
- Imagem do **Metasploitable 2** (`.vmdk` — já traz o DVWA embutido)

## 2. Rede isolada (host-only / interna)
Em **ambas** as VMs:
1. Desligue a VM.
2. `Configurações → Rede → Adaptador 1`.
3. "Conectado a": **Rede interna** (ou **Host-only**).
4. Use o mesmo nome de rede (ex.: `labsec`) nas duas VMs.

> Isso impede qualquer tráfego de ataque de sair para a internet / rede doméstica.

## 3. IPs do laboratório
| Máquina          | IP sugerido  |
|------------------|--------------|
| Kali (atacante)  | 10.0.0.10    |
| Metasploitable 2 | 10.0.0.20    |

No Metasploitable 2, se precisar fixar IP:
```bash
sudo ifconfig eth0 10.0.0.20 netmask 255.255.255.0 up
```

## 4. Login padrão do Metasploitable 2
```
usuário: msfadmin
senha:   msfadmin
```

## 5. Acessar o DVWA
No navegador do Kali:
```
http://10.0.0.20/dvwa/
```
- Login inicial: `admin` / `password`
- Vá em **DVWA Security** e defina como `low` (para o laboratório de brute force).
- Se o banco não estiver criado, clique em **"Create / Reset Database"** em `setup.php`.

## 6. Ferramentas no Kali
Já vêm instaladas na maioria das builds; se faltar:
```bash
sudo apt update
sudo apt install -y medusa nmap hydra enum4linux
```

## 7. Validar conectividade
```bash
ping -c 3 10.0.0.20
nmap -sV -p 21,80,139,445 10.0.0.20
```
