@description('Location for all resources')
param location string = resourceGroup().location

@description('Name of the Key Vault')
param keyVaultName string

@description('Name of the App Service Plan')
param appServicePlanName string

@description('Name of the Web App')
param webAppName string

@description('Name of the secret to create')
param secretName string = 'DbPassword'

@description('Value of the secret')
@secure()
param secretValue string

module keyVaultModule 'keyvault.bicep' = {
  name: 'deployKeyVault'
  params: {
    location: location
    keyVaultName: keyVaultName
    secretName: secretName
    secretValue: secretValue
  }
}

module appServiceModule 'appservice.bicep' = {
  name: 'deployAppService'
  params: {
    location: location
    appServicePlanName: appServicePlanName
    webAppName: webAppName
    keyVaultName: keyVaultName
  }
  dependsOn: [
    keyVaultModule
  ]
}
