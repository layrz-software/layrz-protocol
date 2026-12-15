CHMOD_CMD = chmod +x .githooks/pre-commit
ifeq ($(OS),Windows_NT)
    CHMOD_CMD = echo "Skipping chmod on Windows"
endif

.PHONY: install-hooks
install-hooks:
	@echo "Installing git hooks from .githooks directory..."
	@$(CHMOD_CMD)
	@git config core.hooksPath .githooks

.PHONY: checks
checks:
	@echo "Running checks for all languages..."
	@$(MAKE) -C python checks
	@$(MAKE) -C dart checks
	@$(MAKE) -C go checks
	@$(MAKE) -C cpp checks

.PHONY: coverage
coverage:
	@echo "Running coverage for all languages..."
	@$(MAKE) -C python coverage
	@$(MAKE) -C dart coverage
	@$(MAKE) -C go coverage
	@$(MAKE) -C cpp coverage
	@./scripts/coverage-summary.sh

# >>> layrz-deploy
# Managed by `layrz-deploy ci`. Do not edit between these markers: the block is rewritten on every run.
.PHONY: ci self-update update-ci

ci: ## Regenerate the CI workflows
	layrz-deploy ci monorepo-package --version flutter-3.47.9 --version python-3.15.3 --version go-1.27.4 --visibility public --coverage 80 --coverage-library layrz_protocol --tests=true

self-update: ## Update layrz-deploy to the latest version
	layrz-deploy update

update-ci: ## Regenerate the CI workflows (alias of ci)
	layrz-deploy ci monorepo-package --version flutter-3.47.9 --version python-3.15.3 --version go-1.27.4 --visibility public --coverage 80 --coverage-library layrz_protocol --tests=true
# <<< layrz-deploy
