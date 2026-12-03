# Kubernetes_Pods
kubectl get pods # List all Pods in the current namespace
kubectl describe pod <pod-name> # Get detailed information about a specific Pod, including events and status
kubectl logs <pod-name> # View the log output of a specific Pod
kubectl exec -it <pod-name> -- /bin/bash # Execute interactive commands inside a container within a Pod
kubectl apply -f pod.yaml # Create a new Pod using a YAML file or directly via command
kubectl delete pod <pod-name> # Delete a specific Pod
kubectl run <pod-name> --image=<image-name> # Create a specific Pod
kubectl get pod <pod-name> -o yaml # Export the complete YAML configuration of a specific Pod
kubectl top pod <pod-name> # Monitor the CPU and memory usage of a Pod

#  Kubernetes_Namespaces
kubectl get namespaces # List all namespaces in the cluster
kubectl describe namespace <namespace-name> # Get detailed information about a specific namespace, including status and resource quotas.
kubectl create namespace <namespace-name> # Create a new namespace
kubectl delete namespace <namespace-name> # Delete a specific namespace and all its resources
kubectl get namespace <namespace-name> -o yaml # Export the complete YAML configuration of a specific namespace
kubectl config set-context --current --namespace=<namespace-name> # Set the default namespace for the current context
kubectl config view --minify | grep namespace: # View the namespace currently in use in the current context
kubectl apply -f <resource-file.yaml> -n <namespace-name> # Create resources (e.g., Pods, Services) in a specific name-space
kubectl config set-context --current --namespace=<namespace-name> # Operate on resources within a specific namespace

# Kubernetes_Deployment
kubectl get deployments # List all deployments in the current namespace
kubectl describe deployment <deployment-name> # Get detailed information about a specific deployment, including status, replica count, and Pod template
kubectl apply -f deployment.yaml # Create a new deployment using a YAML file
kubectl delete deployment <deployment-name> # Delete a specific deployment
kubectl get deployment <deployment-name> -o yaml # Export the complete YAML configuration of a specific deployment
kubectl set image deployment/,deployment-name> --replicas=<desired-replica-count> # Scale the number of replicas for a specific deployment to expand or reduce its size
kubectl rollout undo deployment/<deployment-name> # Roll back a deployment to its previous version
kubectl rollout history deployment/<deployment-name> # View the revision history of a specific deployment

# Kubernetes_Services
kubectl get services # List all services in the current namespace
kubectl describe service <service-name> # Get detailed information about a specific service, including type, cluster IP, and ports
kubectl apply -f service.yaml # Create a new service using a YAML file
kubectl delete service <service-name> # Delete a specific service
kubectl get service <service-name> -o yaml # Export the complete YAML configuration of a specific service
kubectl get endpoints <service-name> # View the backend Pod endpoints of a specific service
kubectl edit service <service-name> # Edit the configuration of a specific service
kubectl get service <service-name> -o wide # View the external access address of a Load Balancer type service

# Git_Repository
git init # Initialize a new Git repository
git clone <repository-url> # Clone a remote repository to your local machine
git status # Show the current status of the working directory and staging area
git add <file-name> / git add # Add specific files or all changes to the staging area
git commit -m "commit message" # Commit staged changes to the local repository with a message
git push origin <branch-name> # Push local branch code to the specified branch of the remote repository
git pull origin <branch-name> # Pull the latest code from the remote repository and merge it into the local branch
git log # Show the commit history
git checkout -b <branch-name> / git switch -c <brabch-name> # Create a new branch and switch to it immediately

# Git_Repository_Branch
git branch # List all local branches, marking the current branch with *
git branch <branch-name> # Create a new branch without switching to it
git branch -d <branch-name> # Delete a local branch
git branch -D <branch-name> # Force delete a local branch even if it hasn't been merged
git branch -r # List all remote branches
git branch -a # List all local and remote branches

# Git_Merge
git merge <branch-name. # Merge the changes from the specified branch into the current branch
git status # Check conflicting files during a merge conflict using this command
git add <file-name> # After resolving conflicts, mark the file as resolved and stage it
git merge --abort # Cancel the merge and revert to the pre-merge state if conflicts occur
git merge --f-only <branch-name> # Perform a merge only if a fast-forward merge is possible
git log --merges # View the commit history that includes merge commits
git cherry-pick <commit-hash> # Apply a specific commit to the current branch

# Git_Commit
git commit -m "commit message" # Commit staged changes to the local repository with a short message
git commit --amend # Amend the previous commit's content or message
git diff --cached # Show the difference between the staging area and the last commit
git commit -a -m "commit message" # Skip the staging area and commit changes to all tracked files directly
git commit --allow-empty -m "empty commit" # Create an empty commit with no actual code changes
git commit -S -m "signed commit" # Sign the commit using GPG to ensure authenticity
git log # View the commit history of the current branch
git reset --soft HEAD^ # Undo the last commit but keep the changes in the staging area

# Jenkins_Pipeline
pipeline {} # Define the starting point of a Pipeline
agent {} # Specify where the Pipeline or stage will run
stage('StageName'){} # Define a stage in the Pipeline
steps {} # Define a specific steps to execute within a stage
sh 'command' # Execute a Shell command on Linux or Mac systems
bat 'command' # Execute a batch command on Windows systems
echo 'message' # Print a message to the console log
input 'message' # Wait for user input to continue the Pipeline execution
parallel {} # Execute multiple stages in parallel

# Jenkins_Triggers
schedule: MINUTE HOUR DOM MONTH DOW # Schedule builds to run at specific intervals
Plugin: Generic Webhook Trigger Plugin # Trigger a build using a generic webhook (e.g, from GitLab, Bitbucket, etc.)
Token: webhook-token
Authentication Token: my-build-token # Trigger a build remotely using an API token
Projets to watch: upstream-project-name # Trigger a build after other projects have been built
Upstream Project: parent-project-name # Trigger a build based on upstream or downstream project dependencies
Downstream Project: child-project-name

# Jenkins_Plugins
Repository URL: https://*** # Integrate Git source code management
Branch Specifier; */main
pipeline { agent any stags { stage('Build'){ steps { echo 'Building...'}}}} # Use Pipeline to define CI/CD processes
docker.image ('maven:3.8.1-jdk-11').inside { # Integrate Docker containerization support
  sh 'mvn clean package'
}
Enable "Github hook trigger for GITScm polling" # Integrate GitHub Webhook to trigger builds
podTemplate { containers { # Integrate Kubernetes for dynamic node management
  container(name: 'maven', image: 'maven:3.8.1-jdk-11')
    { sh 'mvn clean package' }
  }
}

# Jenkins_Job
Jenkins URL: http://*** # Create a new job in Jenkins
Job Name: my-new-job
Type: Freestyle project or Pipeline
Original Job: existing-job # Clone an existing job to create a new one
Cloned Job: cloned-job
Action: Click "Delete Job" in the job''s configuration page # Delete a job from Jenkins

# Docker_Networking
docker network create [OPTIONS] NETWORK_NAME # Create a new Docker network
docker network ls # List all Docker networks
docker network inspect NETWOR_NAME # Display detailed information about one or more networks, including subnets, gateways, and connected containers
docker network rm NETWORK_NAME # Remove one or more unused Docker networks
docker network connect NETWORK_NAME CONTAINER # Connect a running container to a specified network
docker network disconnect NETWORK_NAME CONTAINER # Disconnect a container from a specified network
docker run --network NETWORK_NAME IMAGE # Specify the network to which a container should connect when starting it
docker network prune # Clean up unused Docker networks to free up resources
docker port CONTAINER [CONTAINER_PORT] # View the port mapping of a container, showing the mapping between container ports and host ports

# Docker_Image_Management
docker images [OPTIONS] # List all Docker images available locally on your system
docker build [OPTION] PATH|URL| - # Build a new image from a Dockerfile #
docker build -t my-image-name .
docker pull [OPTIONS] NAME[:TAG|@DIGEST] # Pull an image from a remote registry (e.g., Docker Hub) to your local machine
docker push [OPTIONS] NAME[:TAG] # Push a local image to a remote registry (e.g.,Docker Hub or a private registry)
docker rmi [OPTIONS] IMAGE [IMAGE...] # Remove one or more local Docker images
docker tag SOURCE_IMAGE[:TAG] TARGET_IMAGE[:TAG] # Create a new tag for a local image without creating a new image
docker inspect [OPTIONS] IMAGE [IMAGE...] # Display detailed information about one or more images, including configuration and metadata
docker history [OPTIONS] IMAGE # Show the history of an image, i.e., the layers used to create it
docker save [OPTIONS] IMAGE [IMAGE...] > filename.tar # Save one or more images into a tar file
docker load [OPTIONS] < filename.tar # Load one or more images from a tar file into the local system

# Docker_Data_Persistence # Docker persistence is the ability to keep application data safe and intact even after a container is stopped, updated, or deleted.
docker volumne create [OPTIONS] VOLUME_NAME # Create a new data volume
docker volume ls # List all created data volumes
docker volume inspect VOLUME_NAME # Display detailed information about one or more volumes, including paths and mount points
docker volume rm VOLUME_NAME # Remove one or more unused volumes
docker run -v HOST_PATH:CONTAINER_PATH IMAGE # Mount a volume or host directory into a container when running it to achieve data persistence
docker cp CONTAINER:CONTAINER_PATH HOST_PATH # Copy files or directories between a container and the host
docker commit CONTAINER NEW_IMAGE_NAME # Save the current state of a container as a new image
docker export CONTAINER > FILE.tar # Export a container's filesystem as a tar file

# Docker_Container_Operations
docker run [OPTIONS] IMAGE [COMMAND][ARG...] # Create and start a new container
docker ps [OPTIONS] # List all running containers
docker start [OPTIONS] CONTAINER [CONTAINER...] # Start one or more stopped containers
docker stop [OPTIONS] CONTAINER[CONTAINER...] # Stop one or more running containers
docker restart [OPTIONS] CONTAINER [CONTAINER...] # Start one or more running containers
docker pause CONTAINER [CONTAINER...] # Pause all processes within one or more containers
docker unpause CONTAINER [CONTAINER...] # Resume all processes within one or more paused containers
docker kill [OPTIONS] CONTAINER [CONTAINER...] # Forcefully stop one or ore running containers
docker rm [OPTIONS] CONTAINER [CONTRAINER...] # Remove one or more containers
docker exec [OPTIONS] CONTAINER COMMAND [ARG..] # Execute a command inside a running container
docker logs [OPTIONS] CONTAINER # View the log output of a container
docker inspect [OPTIONS] CONTAINER [CONTAINER...] # Display detailed information about one or more containers, including configuration, network, and status
