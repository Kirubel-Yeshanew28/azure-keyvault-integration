#  Azure Key Vault Integration Using Bicep

##  Overview

This project demonstrates secure secret management on Microsoft Azure using **Azure Key Vault** and **Managed Identity**, deployed and configured entirely with **Bicep**.

The goal is to integrate Azure Key Vault with a compute service (such as **Azure App Service** or **Virtual Machine**) so that applications can securely retrieve secrets at runtime **without hardcoding any credentials or secrets** into the source code or configuration files.

By implementing this pattern, we follow cloud security best practices — secrets are never stored in source control, and access is controlled using identity-based access policies.

---

##  Key Features

-  Deploy Azure Key Vault with secure access control  
-  Configure **System Assigned Managed Identity**  
-  Grant the identity permission to read secrets  
-  Securely retrieve secrets from Key Vault in an application  
-  All infrastructure is written in **modular Bicep** for clean, reusable deployment  

---

##  Architecture Overview

