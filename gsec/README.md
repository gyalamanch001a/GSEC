# GSEC - Password Manager SaaS

GSEC is a cross-platform, zero-knowledge password manager SaaS.
1. Terraform Structure
gsec/infra/
├── providers.tf
├── variables.tf
├── outputs.tf
├── modules/
│   ├── api/
│   │   └── main.tf
│   ├── auth/
│   │   └── main.tf
│   ├── storage/
│   │   └── main.tf
│   ├── database/
│   │   └── main.tf
│   └── security/
│       └── main.tf
└── envs/
    ├── staging/
    │   └── main.tf
    └── prod/
        └── main.tf
2. Lambda Directory

gsec/lambda/
├── handler.py
├── utils.py
└── requirements.txt

3. .gitignore & README
   
