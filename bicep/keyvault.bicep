param location string
param keyVaultName string
param secretName string
@secure()
param secretValue string

resource keyVault 'Microsoft.KeyVault/vaults@2023-02-01' = {
  name: keyVaultName
  location: location
  properties: {
    tenantId: subscription().tenantId
    sku: {
      family: 'A'
      name: 'standard'
    }
    accessPolicies: [] // Access policies will be added later via RBAC or modules
    enableSoftDelete: true
    enabledForDeployment: true
  }
}

resource secret 'Microsoft.KeyVault/vaults/secrets@2023-02-01' = {
  name: '${keyVaultName}/${secretName}'
  properties: {
    value: secretValue
  }
  dependsOn: [
    keyVault
  ]
}
