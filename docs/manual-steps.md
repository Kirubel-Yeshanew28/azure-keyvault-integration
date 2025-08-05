## 🔧 Manual Configuration Steps (Post-Bicep Deployment)

After deploying the infrastructure with Bicep, a few manual actions are required to complete secure integration between **Azure Key Vault** and your **App Service** or **Virtual Machine**.

---

### 🔹 Step 1: Assign a System Assigned Managed Identity

> This identity allows the app or VM to access Key Vault securely **without storing credentials**.

#### 🖥️ For Virtual Machine

```bash
az vm identity assign \
  --name <vm-name> \
  --resource-group <resource-group>



   For App Service

az webapp identity assign \
  --name <app-name> \
  --resource-group <resource-group>

Step 2: Get the Identity’s Object ID

 For VM

 az vm show \
  --name <vm-name> \
  --resource-group <resource-group> \
  --query identity.principalId \
  --output tsv



For App Service

az webapp show \
  --name <app-name> \
  --resource-group <resource-group> \
  --query identity.principalId \
  --output tsv

  Step 3: Grant Access to Key Vault

  az keyvault set-policy \
  --name <keyvault-name> \
  --object-id <identity-object-id> \
  --secret-permissions get list

 Step 4: Add a Secret to Key Vault

 az keyvault secret set \
  --vault-name <keyvault-name> \
  --name "DbPassword" \
  --value "SuperSecure123!"



