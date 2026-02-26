ARG AGENT_VERSION="4.270.0"

FROM opensuse/tumbleweed

# Install pipeline dependencies
RUN zypper -n install jq zip java-openjdk docker docker-compose git awk wget libicu unzip gettext-runtime azure-cli

# Add user for running pipeline
RUN useradd -m vsts-agent
RUN usermod -aG docker vsts-agent

# Install kubectl
RUN curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
RUN install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl

# Install Terraform
RUN curl -LO https://releases.hashicorp.com/terraform/1.14.6/terraform_1.14.6_linux_amd64.zip
RUN unzip terraform_1.11.4_linux_amd64.zip
RUN mv terraform /usr/local/bin

# Install helm
RUN curl -fsSL -o get_helm.sh https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3
RUN chmod 700 get_helm.sh
RUN ./get_helm.sh

# Install VSTS Agent
RUN wget "https://download.agent.dev.azure.com/agent/${AGENT_VERSION}/vsts-agent-linux-x64-${AGENT_VERSION}.tar.gz"
RUN mkdir agent-${AGENT_VERSION}
RUN tar xzf vsts-agent-linux-x64-${AGENT_VERSION}.tar.gz -C agent-${AGENT_VERSION}

USER vsts-agent
WORKDIR /home/vsts-agent

COPY ./scripts/start.sh .
CMD ./start.sh