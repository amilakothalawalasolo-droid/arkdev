FROM amilakothalawalasolo/ark:latest

USER root

RUN apk add --no-cache \ 
 kubectl \
 helm \
 k9s \
 ansible \
 opentofu \
 sops \
 age \
 prometheus


# 2. Install stern & trivy from Alpine edge/testing repository
RUN apk add --no-cache --repository=https://dl-cdn.alpinelinux.org/alpine/edge/testing \
    stern \
    trivy

# 3. Install kubectx & kubens binaries
RUN curl -fsSL https://raw.githubusercontent.com/ahmetb/kubectx/master/kubectx -o /usr/local/bin/kubectx && \
    curl -fsSL https://raw.githubusercontent.com/ahmetb/kubectx/master/kubens -o /usr/local/bin/kubens && \
    chmod +x /usr/local/bin/kubectx /usr/local/bin/kubens

USER dev
WORKDIR /workspace
