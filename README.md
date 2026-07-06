# OpenTofu Databricks Modules

Reusable OpenTofu modules for Databricks resources — account-level and workspace-level.

## Table of contents

- [Overview](#overview)
- [Repository structure](#repository-structure)
- [Stack and versions](#stack-and-versions)
- [Prerequisites](#prerequisites)
- [Usage](#usage)
- [Modules](#modules)

## Overview

- Modules are consumed via Terragrunt from a separate infrastructure repository
- Each module is self-contained with its own `variables.tf` and `outputs.tf`
- No module tags — pin sources by commit SHA in the consuming `terragrunt.hcl`
- Account-level modules require the `_provider_account.hcl` include; workspace-level modules require `_provider_workspace.hcl`
- Modules are organized into category directories following the [Databricks provider resource categories](https://search.opentofu.org/provider/databricks/databricks/latest)

## Repository structure

```
opentofu-databricks-modules/
├── billing/
│   └── budget/                       # Budget alert (workspace-level)
├── compute/
│   └── cluster-policy/               # Cluster policy (workspace-level)
├── databricks-sql/
│   ├── sql-global-config/            # Workspace SQL global settings (workspace-level)
│   └── sql-warehouse/                # SQL warehouse (workspace-level)
├── deployment/
│   ├── mws-credentials/              # MWS IAM credentials (account-level)
│   ├── mws-log-delivery/             # MWS log delivery configuration (account-level)
│   └── mws-storage-configuration/    # MWS S3 storage configuration (account-level)
├── security/
│   ├── ip-access-list/               # IP access list (workspace-level)
│   └── service-principal/            # Service principal and OAuth secret (workspace-level)
├── settings/
│   ├── git-credential/               # Git provider credential (workspace-level)
│   └── workspace-conf/               # Workspace configuration settings (workspace-level)
└── unity-catalog/
    ├── catalog/                      # Unity Catalog catalog (workspace-level)
    ├── catalog-workspace-binding/    # Catalog-to-workspace binding (workspace-level)
    ├── external-location/            # External S3 location (workspace-level)
    ├── grants/                       # Unity Catalog privilege grants (workspace-level)
    ├── metastore/                    # Unity Catalog metastore (account-level)
    ├── metastore-assignment/         # Metastore-to-workspace assignment (account-level)
    ├── metastore-data-access/        # Metastore default storage credential (account-level)
    ├── schema/                       # Unity Catalog schema (workspace-level)
    ├── storage-credential/           # Unity Catalog storage credential (workspace-level)
    ├── system-schema/                # System schema enablement (workspace-level)
    └── volume/                       # Unity Catalog volume (workspace-level)
```

## Stack and versions

| Tool | Version |
|---|---|
| OpenTofu | `>= 1.6.0` |
| Databricks provider | `databricks/databricks >= 1.119.0, < 2.0.0` |

## Prerequisites

- [OpenTofu](https://opentofu.org)
- [Terragrunt](https://terragrunt.com)
- AWS CLI with credentials configured for the target account

## Usage

Reference modules by commit SHA from the consuming `terragrunt.hcl`:

```hcl
terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//unity-catalog/metastore?ref=<commit-sha>"
}
```

## Modules

| Module | Level | Description |
|---|---|---|
| [billing/budget](billing/budget/) | Workspace | Budget alert configuration |
| [compute/cluster-policy](compute/cluster-policy/) | Workspace | Cluster policy |
| [databricks-sql/sql-global-config](databricks-sql/sql-global-config/) | Workspace | Workspace-level SQL global settings |
| [databricks-sql/sql-warehouse](databricks-sql/sql-warehouse/) | Workspace | SQL warehouse (serverless, pro, or classic) |
| [deployment/mws-credentials](deployment/mws-credentials/) | Account | MWS IAM credentials for log delivery |
| [deployment/mws-log-delivery](deployment/mws-log-delivery/) | Account | MWS log delivery configuration |
| [deployment/mws-storage-configuration](deployment/mws-storage-configuration/) | Account | MWS S3 storage configuration |
| [security/ip-access-list](security/ip-access-list/) | Workspace | IP access list |
| [security/service-principal](security/service-principal/) | Workspace | Service principal and OAuth secret |
| [settings/git-credential](settings/git-credential/) | Workspace | Git provider credential |
| [settings/workspace-conf](settings/workspace-conf/) | Workspace | Workspace configuration settings |
| [unity-catalog/catalog](unity-catalog/catalog/) | Workspace | Unity Catalog catalog |
| [unity-catalog/catalog-workspace-binding](unity-catalog/catalog-workspace-binding/) | Workspace | Catalog-to-workspace binding |
| [unity-catalog/external-location](unity-catalog/external-location/) | Workspace | External S3 location |
| [unity-catalog/grants](unity-catalog/grants/) | Workspace | Unity Catalog privilege grants |
| [unity-catalog/metastore](unity-catalog/metastore/) | Account | Unity Catalog metastore |
| [unity-catalog/metastore-assignment](unity-catalog/metastore-assignment/) | Account | Metastore-to-workspace assignment |
| [unity-catalog/metastore-data-access](unity-catalog/metastore-data-access/) | Account | Metastore default storage credential |
| [unity-catalog/schema](unity-catalog/schema/) | Workspace | Unity Catalog schema |
| [unity-catalog/storage-credential](unity-catalog/storage-credential/) | Workspace | Unity Catalog storage credential |
| [unity-catalog/system-schema](unity-catalog/system-schema/) | Workspace | System schema enablement |
| [unity-catalog/volume](unity-catalog/volume/) | Workspace | Unity Catalog volume |
