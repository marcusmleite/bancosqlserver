# CI/CD Azure SQL Server com Azure DevOps

## 1. Criar uma máquina Linux para servir de Agent

### Download do Azure DevOps Agent

```bash
curl -O https://download.agent.dev.azure.com/agent/4.272.0/vsts-agent-linux-x64-4.272.0.tar.gz

mkdir agent
cd agent

tar zxvf ~/vsts-agent-linux-x64-4.272.0.tar.gz
```

---

### Configuração do Agent

```bash
./config.sh
```

Preencher:

```text
Enter agent pool (press enter for default) >
Enter agent name (press enter for vm-linux) > azure-vm-linux
Scanning for tool capabilities.
Connecting to the server.
Successfully added the agent
Testing agent connection.
Enter work folder (press enter for _work) >
```

---

## Instalação do sqlcmd

### Adicionar repositório Microsoft

```bash
curl https://packages.microsoft.com/keys/microsoft.asc | sudo apt-key add -

curl https://packages.microsoft.com/config/ubuntu/22.04/prod.list \
    | sudo tee /etc/apt/sources.list.d/mssql-release.list
```

---

### Instalar sqlcmd

```bash
sudo apt-get update

sudo ACCEPT_EULA=Y apt-get install -y mssql-tools18 unixodbc-dev
```

---

### Adicionar sqlcmd no PATH

```bash
echo 'export PATH="$PATH:/opt/mssql-tools18/bin"' >> ~/.bashrc

export PATH="$PATH:/opt/mssql-tools18/bin"
```

---

### Validar instalação

```bash
sqlcmd -?
```

---

## Instalação do Azure CLI

```bash
curl -fsSL 'https://azurecliprod.blob.core.windows.net/$root/deb_install.sh' | sudo bash
```

---

## Iniciar o Agent

```bash
./run.sh
```

---

# 2. Criar Projeto no Azure DevOps

Nome do projeto:

```text
CI - Azure SqlServer
```

---

# 3. Configurar modo clássico da Pipeline

Acessar:

```text
Organization Settings -> Pipelines
```

Desabilitar:

```text
Disable creation of classic build pipelines
Disable creation of classic release pipelines
```

---

# 4. Importar repositório para Azure Repos

Repositório:

```text
bancosqlserver
```

GitHub:

```text
https://github.com/marcusmleite/bancosqlserver.git
```

---

# 5. Criação da Pipeline

## Criar Pipeline

### Configurações

```text
Use the classic editor
Repository: bancosqlserver
Branch: main
Select a template: Empty Job
```

---

## Configurar Pipeline

### Informações gerais

```text
Pipeline Name: Banco SQL Server-CI
Agent Pool: Default
Display Name: Provisioning database
```

### Demands (se necessário)

```text
Agent.Name = avell-wsl
```

---

# Configuração das Tasks

## A. Task Azure CLI

Adicionar task no Agent Job:

```text
Provisioning database
```

### Configurações

```text
Task: Azure CLI
Azure Resource Manager connection: Sua subscription -> Authorize
Script Type: Shell
Script Location: Script Path
Script Path: azurecli.sh
```

---

## B. Adicionar novo Agent Job

Acessar:

```text
Pipeline -> ... -> Add an agent job
```

### Configurações

```text
Display Name: Windows - DDL e DML
Dependencies: Provisioning database
```

### Demands (se necessário)

```text
Agent.Name = avell-wsl
```

---

## C. Adicionar Tasks no Agent Job "Windows - DDL e DML"

---

## 1. Task - DDL - Criando estrutura de tabelas

### Tipo da Task

```text
Bash
```

### Script

```bash
sqlcmd \
    -S rm552603.database.windows.net \
    -d extremedb \
    -U admin_fiap \
    -P StrongP@ssword123 \
    -i ddl.sql
```

---

## 2. Task - DML - Removendo registros

### Tipo da Task

```text
Bash
```

### Script

```bash
sqlcmd \
    -S rm552603.database.windows.net \
    -d extremedb \
    -U admin_fiap \
    -P StrongP@ssword123 \
    -Q "
        delete from EventosClimaticos;
        delete from EmissoesPorSetor;
        delete from ProgramasClimaticos;
    "
```

---

## 3. Task - DML - Adicionando registros

### Tipo da Task

```text
Bash
```

### Script

```bash
sqlcmd \
    -S rm552603.database.windows.net \
    -d extremedb \
    -U admin_fiap \
    -P StrongP@ssword123 \
    -i dml.sql
```

---

# 6. Configurar Trigger

Acessar:

```text
Triggers
```

Habilitar:

```text
Enable continuous integration
```

---

# 7. Executar Pipeline

```text
Save and Queue
```
