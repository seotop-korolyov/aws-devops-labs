# AWS DevOps Labs

Hands-on DevOps engineering labs focused on AWS, Terraform,
and infrastructure automation.

This repository documents my practical learning journey
toward becoming a DevOps engineer, progressing from
fundamental Infrastructure as Code concepts to reusable
modules, state management, automated testing, and advanced HCL.

## Technologies

- **AWS:** IAM Identity Center, S3, AWS data sources,
  and security group configuration
- **Terraform:** Infrastructure as Code (IaC), HCL,
  modules, state management, validation, and automated testing
- **Git & GitHub:** Version control, feature branches,
  pull requests, and code reviews

## Terraform Labs

| Lab | Topic | Key concepts |
|---|---|---|
| [01](terraform/lab-01/) | AWS Provider and Data Sources | Providers, variables, data sources, outputs, state |
| [02](terraform/lab-02/) | Local Resources | `local_file`, lifecycle changes, drift, destroy |
| [03](terraform/lab-03/) | AWS S3 Bucket | Resource creation, tags, drift detection |
| [04](terraform/lab-04/) | Resource Dependencies | Implicit dependencies, dependency graph, S3 versioning |
| [05](terraform/lab-05/) | Secure S3 Bucket | Public access blocking, encryption, versioning |
| [06](terraform/lab-06/) | Remote State and Locking | S3 backend, state migration, locking |
| [07](terraform/lab-07/) | Terraform Modules | Child modules, inputs, outputs, module instances |
| [08](terraform/lab-08/) | Reusable AWS S3 Module | Input validation, secure reusable infrastructure |
| [09](terraform/lab-09/) | Count and For Each | Numeric indices, stable keys, maps, `for` expressions |
| [10](terraform/lab-10/) | Local Values and Naming Conventions | `locals`, common tags, naming prefixes, output maps |
| [11](terraform/lab-11/) | Lifecycle Management | Lifecycle rules, `ignore_changes`, configuration changes |
| [12](terraform/lab-12/) | Data Sources and Dependencies | AWS caller identity, region, dependencies |
| [13](terraform/lab-13/) | State Management and Drift Detection | State inspection, refresh-only operations, drift reconciliation |
| [14](terraform/lab-14/) | Import Existing Resources | CLI imports, import blocks, state reconciliation |
| [15](terraform/lab-15/) | State Refactoring and Resource Removal | `moved` blocks, resource renaming, state management |
| [16](terraform/lab-16/) | Infrastructure Validation | Variable validation, preconditions, postconditions, check blocks |
| [17](terraform/lab-17/) | Automated Infrastructure Testing | `terraform test`, assertions, expected failures, mock providers |
| [18](terraform/lab-18/) | Advanced HCL and Dynamic Configuration | Collection transformations, optional attributes, dynamic blocks, resource overrides |

## Automated Testing

Labs 17 and 18 introduce automated infrastructure testing
using Terraform's native testing framework.

Concepts covered include:

- Plan-based testing
- Apply-based testing
- Test assertions
- Expected validation failures
- Mock AWS providers
- Plan-time resource overrides
- Test isolation and cleanup
- Test exit codes for CI/CD integration
- Testing reusable Terraform modules

Run the tests:

```bash
cd terraform/lab-18
terraform init
terraform fmt -check -recursive
terraform validate
terraform test
```

### Test Results

| Lab | Tests passed |
|---|---|
| Lab 17 | 7 |
| Lab 18 | 2 |

These results are documented in the corresponding
[Lab 17 pull request](https://github.com/seotop-korolyov/aws-devops-labs/pull/18)
and
[Lab 18 pull request](https://github.com/seotop-korolyov/aws-devops-labs/pull/19).

Lab 18 demonstrates dynamic ingress rules in a reusable
AWS security group module without provisioning real AWS
infrastructure.

The empty-ingress test uses an explicit resource override
to demonstrate plan-time mocking rather than independently
verify actual AWS ingress behavior.

## Requirements

- Terraform >= 1.17.0
- AWS CLI v2
- AWS account with IAM Identity Center access for live AWS labs
- Git

## Running a Terraform Lab

Navigate to a lab directory:

```bash
cd terraform/lab-09
```

Initialize Terraform:

```bash
terraform init
```

Format and validate the configuration:

```bash
terraform fmt -check -recursive
terraform validate
```

Review the execution plan:

```bash
terraform plan
```

Apply the configuration when appropriate:

```bash
terraform apply
```

Clean up temporary resources:

```bash
terraform destroy
```

Some labs create AWS resources that may incur charges.
Always review the Terraform plan and follow lab-specific
cleanup instructions.

## AWS Authentication

AWS labs use IAM Identity Center (SSO) authentication
rather than long-lived access keys.

```bash
aws sso login --profile devops-learning
```

The configured AWS profile and region may need adjustment
for other environments.

## Terraform State

Terraform state files, provider directories, and sensitive
local configuration files are excluded from Git.

Lab 06 demonstrates remote Terraform state storage
using an S3 backend with state locking.

The backend bootstrap configuration is maintained
separately from the labs that use the remote backend.

**Do not destroy the persistent backend bucket during
routine lab cleanup.**

## Git Workflow

Each lab is developed using a feature branch and merged
into `main` through a GitHub pull request.

```bash
git switch main
git pull --ff-only origin main
git switch -c feature/terraform-lab-XX
```

After completing the lab:

```bash
git add terraform/lab-XX/
git commit -m "Add Terraform lab XX"
git push -u origin feature/terraform-lab-XX
```

Create and merge a pull request, then synchronize
the local `main` branch.

## Security and Cost Awareness

- Never commit credentials, secrets, or Terraform state files.
- Use temporary AWS credentials through IAM Identity Center.
- Review Terraform plans before applying changes.
- Use mock providers where appropriate.
- Destroy temporary AWS infrastructure after completing labs.
- Monitor AWS spending.
- Remember that AWS budget alerts do not automatically stop charges.

## Learning Progress

**Terraform: Labs 01–18 completed.**

Completed learning areas:

- Terraform fundamentals
- Infrastructure as Code
- AWS S3 and remote state
- Reusable Terraform modules
- Resource lifecycle management
- State management and refactoring
- Infrastructure validation
- Automated infrastructure testing
- Advanced HCL
- Dynamic resource configuration

## Future Learning Objectives

- AWS VPC and networking
- EC2 infrastructure provisioning
- IAM roles and policies
- Container infrastructure
- Kubernetes
- GitHub Actions and CI/CD
- Monitoring and observability
- End-to-end infrastructure automation
