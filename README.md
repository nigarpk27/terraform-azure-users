# Terraform Azure AD User Provisioning

## 📌 Project Overview

This project demonstrates how to create multiple Azure Active Directory (Azure AD) users using Terraform (Infrastructure as Code).

It automates the bulk creation of users in Azure, making user management efficient and repeatable.

---

## 🚀 Technologies Used

* Terraform
* Azure Active Directory (Azure AD)
* Azure CLI
* Git & GitHub
* Visual Studio Code

---

## 👥 Users Created

The following users are created using Terraform:

* Atique
* Noman
* Aleena
* Amaira
* Addu
* Nahid

---

## 📂 Project Structure

```
terraform-azure-users/
│
├── main.tf                # Terraform configuration file
├── .gitignore             # Ignored files
└── .terraform.lock.hcl    # Provider lock file
```

---

## ⚙️ Prerequisites

Before running this project, ensure you have:

* Terraform installed
* Azure CLI installed
* Azure account with active subscription
* Logged in using:

  ```
  az login
  ```

---

## 🛠️ How to Use

### 1. Clone the repository

```
git clone https://github.com/nigarpk27/terraform-azure-users.git
cd terraform-azure-users
```

### 2. Initialize Terraform

```
terraform init
```

### 3. Preview changes

```
terraform plan
```

### 4. Apply configuration

```
terraform apply
```

Type `yes` when prompted.

---

## 🔐 Security Note

⚠️ Passwords are hardcoded in this project for learning purposes.

In real-world scenarios:

* Use variables (`.tfvars`)
* Use Azure Key Vault
* Never commit secrets to GitHub

---

## ✅ Output

After execution, users will be created in Azure Active Directory with the specified domain.

---

## 📈 Future Enhancements

* Use variables for dynamic user creation
* Add Azure AD groups and assign users
* Assign roles and permissions
* Integrate with GitHub Actions for CI/CD
* Store secrets securely using Azure Key Vault

---

## 🤝 Contribution

Feel free to fork this repository and enhance it.

---

## 📧 Author

**GitHub:** [https://github.com/nigarpk27](https://github.com/nigarpk27)

---

## ⭐ If you found this useful

Give this repo a star ⭐

