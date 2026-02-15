# Terraform Infrastructure

## What gets created

- **Cloudflare zone** `dmytroz.pp.ua` (imported from existing)
- **Route53 hosted zone** `internal.dmytroz.pp.ua` with NS delegation from Cloudflare
- **EC2 instance `web_server`** (t3.micro, eu-north-1) — public-facing web server
- **EC2 instance `app`** (t3.micro, eu-north-1) — application server
- **A records** in Route53: `web.internal.dmytroz.pp.ua` and `app.internal.dmytroz.pp.ua`
- **Security groups:**
  - `web_server`: HTTP (80), HTTPS (443), SSH (22) from anywhere
  - `app`: port 8080 only from `web_server`, SSH (22) from anywhere

## Prerequisites

- Terraform >= 1.14
- AWS CLI configured with credentials
- Cloudflare API token with Zone:Edit and DNS:Edit permissions
- AWS key pair `macbook-air-dimaster` created in eu-north-1

## Usage

1. Copy the sample tfvars and fill in your values:

```bash
cp terraform.tfvars.sample terraform.tfvars
```

Edit `terraform.tfvars`:

```hcl
cloudflare_api_token  = "your-cloudflare-api-token"
cloudflare_zone_id    = "your-cloudflare-zone-id"
cloudflare_account_id = "your-cloudflare-account-id"
```

2. Initialize and apply:

```bash
terraform init
terraform plan
terraform apply
```

## SSH access

Add the following to `~/.ssh/config` to connect using your AWS key pair:

```
Host *.internal.dmytroz.pp.ua
    IdentityFile ~/.ssh/macbook-air-dimaster-aws.pem
    User ubuntu
```

Then connect:

```bash
ssh web.internal.dmytroz.pp.ua
ssh app.internal.dmytroz.pp.ua
```
