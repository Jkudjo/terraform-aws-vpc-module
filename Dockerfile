# =============================================================================
# Terraform AWS VPC Module - Docker Image
# =============================================================================

FROM hashicorp/terraform:1.6.0

# Set working directory
WORKDIR /workspace

# Install additional tools
RUN apk add --no-cache \
    curl \
    jq \
    aws-cli \
    git

# Copy module files
COPY . /workspace/

# Set default entrypoint
ENTRYPOINT ["terraform"]
CMD ["--help"]

# Labels for metadata
LABEL maintainer="Philip Kumah Junior <philip@vertaforge.com>"
LABEL description="Terraform AWS VPC Module - Production-ready VPC infrastructure"
LABEL version="1.0.0"
LABEL repository="https://github.com/Jkudjo/terraform-aws-vpc-module"
