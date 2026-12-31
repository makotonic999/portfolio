# variables.tf

variable "domain_name" {
  type        = string
  description = "サイトのルートドメイン名"
  default     = "okada-chikuro-kougyousyo.com"
}

# お問い合わせフォームの送信元・通知先メールアドレス
# （SES で検証済みのアドレスを指定する）
# 実値は公開リポジトリに含めず、terraform.tfvars で渡す（例は terraform.tfvars.example を参照）。
variable "contact_email" {
  type        = string
  description = "お問い合わせフォームの送信元／通知先メールアドレス（SES検証済み）"
}

# 自 AWS アカウントID（OIDC プロバイダ ARN の組み立てに使用）。
# 実値は公開リポジトリに含めず、terraform.tfvars で渡す。
variable "aws_account_id" {
  type        = string
  description = "リソースをデプロイする AWS アカウントID（12桁）"
}

# DNS（Route53）を管理する AWS アカウントID。
# クロスアカウントの assume role ARN の組み立てに使用する。
variable "dns_account_id" {
  type        = string
  description = "Route53 ホストゾーンを管理する AWS アカウントID（12桁）"
}

# CORS を許可するオリジン（本番ドメインのみを許可し、ワイルドカードを避ける）
variable "allowed_origins" {
  type        = list(string)
  description = "お問い合わせAPI（API Gateway / Lambda）で許可する CORS オリジンの一覧"
  default = [
    "https://okada-chikuro-kougyousyo.com",
    "https://www.okada-chikuro-kougyousyo.com",
  ]
}

# GitHub Actions OIDC 用: sub クレームのリポジトリ部分。
# 2026-07-15 以降に作成・リネームされたリポジトリは immutable subject になり、
# sub が "repo:<owner>@<owner_id>/<repo>@<repo_id>:..." 形式で発行される。
# 実際の値は `gh api repos/<owner>/<repo>/actions/oidc/customization/sub` の
# sub_claim_prefix（先頭の "repo:" を除いた部分）で確認できる。
variable "github_repository" {
  type        = string
  description = "OIDC sub のリポジトリ部分（immutable 形式: owner@OWNER_ID/repo@REPO_ID）"
  default     = "makotonic999@226275451/portfolio@1324741049"
}

# OIDC でロールを引き受けられる ref（ブランチ）の一覧。
# sub は "repo:<owner>/<repo>:ref:<ref>" まで限定する。
variable "github_deploy_refs" {
  type        = list(string)
  description = "デプロイを許可する Git ref（例: refs/heads/main）"
  default = [
    "refs/heads/main",
  ]
}
