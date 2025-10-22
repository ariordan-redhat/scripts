#!/bin/zsh
alias build-aap="docker run -it -v ${HOME}:/docs --workdir /docs/${PWD/${HOME}\/} quay.io/ivanhorvath/ccutil:amazing ccutil compile --lang=en-US --main-file master.adoc"
alias opengc="open -a 'Google Chrome' build/tmp/en-US/html-single/index.html"
alias openff="open -a 'Firefox' build/tmp/en-US/html-single/index.html"
#
cd /Users/ariordan/repos/aap-docs/downstream/titles/troubleshooting-aap 
source ~/.zshrc
echo "Building troubleshooting guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/aap-operations-guide  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/eda/eda-user-guide  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/eda/eda-getting-started-guide  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/upgrade  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/aap-operator-installation  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/aap-installation-guide  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/aap-planning-guide  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/edge-manager/edge-manager-user-guide  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/operator-mesh  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/automation-mesh  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/ocp_performance_guide  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/aap-plugin-rhdh-using  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/security-guide  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/playbooks/playbooks-getting-started  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/playbooks/playbooks-reference  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/release-notes  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/controller/controller-user-guide  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/controller/controller-admin-guide  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/controller/controller-getting-started  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/controller/controller-api-overview  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/topologies  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/aap-operator-backup  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/central-auth  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/getting-started  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/aap-containerized-install  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/self-service-using  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/self-service-install  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/navigator-guide  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/updating-aap  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/dev-guide  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/aap-hardening  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/aap-plugin-rhdh-install  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/builder  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/hub/managing-content  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/hub/getting-started  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/analytics  
echo "Building aap-installation-guide"
build-aap
openff
cd /Users/ariordan/repos/aap-docs/downstream/titles/develop-automation-content  
echo "Building aap-installation-guide"
build-aap
openff
