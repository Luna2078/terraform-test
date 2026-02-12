# Terraform Test

Projeto de teste para validar GitHub Environments, Secrets e Terraform.
Segue os mesmos padroes do Autoritas (estrutura de arquivos, naming, URL pattern).

**Nao precisa de Azure/AWS** - usa recursos locais para simular o fluxo completo.

## Estrutura

```
terraform-test/
├── .github/workflows/
│   └── test-deploy.yaml        # Workflow com build-vars + deploy (igual Autoritas)
├── infra/terraform/
│   ├── _providers.tf           # Providers (nenhum - tudo local)
│   ├── _variables.tf           # Variaveis (resource_environment, prefix, subject)
│   ├── _locals.tf              # Naming convention + URL pattern com replace("-prd","")
│   └── general.tf              # Recursos simulados + outputs
└── README.md
```

## Testar Terraform localmente

### 1. Init + Plan + Apply
```bash
cd G:\Projetos\terraform-test\infra\terraform

# Inicializar
terraform init

# Ver o que seria criado para DEV
terraform plan -var="resource_environment=dev"

# Ver o que seria criado para PRD
terraform plan -var="resource_environment=prd"

# Aplicar (cria state local, sem custo)
terraform apply -var="resource_environment=dev" -auto-approve

# Ver outputs
terraform output

# Ver output sensivel
terraform output -json container_app_env_vars

# Destruir
terraform destroy -var="resource_environment=dev" -auto-approve
```

### 2. O que observar nos outputs

**Com `resource_environment=dev`:**
```
urls = {
  portal = "https://portal-dev.autoritas.com.br"
  admin  = "https://admin-dev.autoritas.com.br"
  api    = "https://api-dev.autoritas.com.br"
}
resource_names = {
  resource_group = "trp-dev-rg-test-app"
  key_vault      = "trp-dev-kv-test-app"
}
```

**Com `resource_environment=prd`:**
```
urls = {
  portal = "https://portal.autoritas.com.br"    <-- sem -prd!
  admin  = "https://admin.autoritas.com.br"     <-- sem -prd!
  api    = "https://api.autoritas.com.br"       <-- sem -prd!
}
resource_names = {
  resource_group = "trp-prd-rg-test-app"        <-- recursos mantém -prd
  key_vault      = "trp-prd-kv-test-app"
}
```

## Testar GitHub Workflow

### 1. Repositorio

https://github.com/Luna2078/terraform-test

### 2. Configurar Environments
- Repo > **Settings** > **Environments**
- Criar **Development** e **Production**
- Em cada um, adicionar secret **APP_SECRET_DEV** / **APP_SECRET_PRD**

### 3. Rodar workflow
- **Actions** > **App - Build and Deploy** > **Run workflow**
- Selecionar Development ou Production
- Ver nos logs os secrets sendo injetados (mascarados)
