all: info

info:
	@echo "Usage:"
	@grep -hE '^[a-zA-Z0-9_.-]+:.*# ' $(MAKEFILE_LIST) | \
		sort | \
		awk 'BEGIN {FS = ":.*# "}; {printf "  make %-20s - %s\n", $$1, $$2}'
	@echo

build-rpm: # Build RPM package
	# Install required scripts
	sudo dnf install -y gitlab-ci-pipeline
	sudo dnf install -y dnf-plugins-core

	# Create archive
	create-archive.sh
	preprocess-spec-m4-macros.sh include/rhel9

	# Install build requirements
	sudo dnf builddep -y rpmbuild/SPECS/dpres-ipt.spec

	# Build package
	build-rpm.sh

clean-rpm: # Clean RPM build artifacts
	rm -rf rpmbuild/
