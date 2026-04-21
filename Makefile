.DEFAULT_GOAL := help

#
# @<command> suppresses the command output
#

help:  ## 💬 This help message
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'


clean:  ## Clean
		@rm -rf .terraform* vm.tfplan terraform.tfstate \
			terraform.tfstate.backup main.destroy.tfplan
		@echo "Terraform temp files cleaned"

init:	## 🎯 init
		terraform init

plan:	## plan
		terraform plan -out vm.tfplan

apply:	## apply
		terraform apply "vm.tfplan"

build:	clean init plan apply ## clean, init, plan, apply 

rebuild: plan apply ## plan

destroy: ## Release resorces
		terraform plan -destroy -out main.destroy.tfplan
		terraform apply main.destroy.tfplan