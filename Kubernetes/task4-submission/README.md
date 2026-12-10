\# AI KNOWLEDGE OS – KUBERNETES TASK 4

\## Break and Fix – Kubernetes Troubleshooting



\*\*Project:\*\* AI Knowledge OS

\*\*Task:\*\* Task 4 – Break and Fix

\*\*Platform:\*\* Windows 11, Docker Desktop, Kubernetes

\*\*Cluster Tool:\*\* kind (Kubernetes in Docker)

\*\*Namespace:\*\* `ai-knowledge-os`



\---



\## 1. Project Overview



This project demonstrates Kubernetes deployment, troubleshooting, and recovery using the AI Knowledge OS application.



The objective of this task is to intentionally introduce common Kubernetes configuration errors, identify their causes using Kubernetes debugging commands, fix the errors, and verify that the resources work correctly.



Four troubleshooting experiments were completed:



1\. Wrong container image – ImagePullBackOff

2\. Wrong readiness probe path – Running but 0/1 Ready

3\. Wrong Service selector – No endpoints

4\. Insufficient memory limit – OOMKilled



All experiments were performed using a local Kubernetes cluster. AWS resources were not required.



\## 2. Technologies Used



\- Docker Desktop

\- Windows PowerShell

\- Kubernetes

\- kind

\- kubectl

\- Nginx

\- Node.js backend

\- React frontend

\- MongoDB

\- YAML configuration files



\## 3. Project Folder Structure



```text

task4-submission/

│

├── README.md

├── kind-config.yaml

│

├── k8s/

    ├── backend.yaml

    ├── frontend.yaml

    ├── mongodb.yaml

    ├── ingress.yaml

    ├── ingress-nginx-kind.yaml

    ├── break-image.yaml

    ├── break-readiness.yaml

    ├── break-service.yaml

    └── break-memory.yaml

```



\## 4. Prerequisites



Install and configure the following tools:



1\. Docker Desktop

2\. kubectl

3\. kind



Verify the installations:



```powershell

docker version

kubectl version --client

kind version

```



Make sure Docker Desktop is running before using kind.



\## 5. Kubernetes Cluster Setup



The cluster used for this project is:



`ai-knowledge-os`



It contains three nodes:



\- ai-knowledge-os-control-plane

\- ai-knowledge-os-worker

\- ai-knowledge-os-worker2



\### Check whether the cluster already exists



```powershell

kind get clusters

kubectl config current-context

kubectl get nodes -o wide

```



If the cluster already exists, use it:



```powershell

kubectl config use-context kind-ai-knowledge-os

kubectl cluster-info

kubectl get nodes

```



If the cluster does not exist, create it from the project directory:



```powershell

kind create cluster --name ai-knowledge-os --config .\\kind-config.yaml

```



Then verify:



```powershell

kubectl get nodes -o wide

```



\*\*Important:\*\* Do not recreate an existing cluster. Creating a cluster with a name that already exists produces an error.



\## 6. Namespace Setup



Create the application namespace:



```powershell

kubectl create namespace ai-knowledge-os

```



If it already exists, verify it:



```powershell

kubectl get namespaces

```



\## 7. Application Deployment



Before deploying the application, ensure that:



\- Required backend and frontend Docker images are built.

\- The images are available to the kind cluster.

\- The backend ConfigMap exists.

\- The backend Secret exists.

\- The MongoDB connection configuration is supplied securely.



Load local images into kind when necessary. The image names and tags must match those referenced in the YAML manifests.



Example:



```powershell

kind load docker-image IMAGE\_NAME:TAG --name ai-knowledge-os

```



Create the application's ConfigMap and Secret using the required configuration values. Do not place passwords, JWT secrets, MongoDB credentials, or Secret values in this repository.



Apply the manifests:



```powershell

kubectl apply -f .\\k8s\\mongodb.yaml

kubectl apply -f .\\k8s\\backend.yaml

kubectl apply -f .\\k8s\\frontend.yaml

```



Install the Ingress controller when it is not already installed:



```powershell

kubectl apply -f .\\k8s\\ingress-nginx-kind.yaml

```



Apply the application Ingress:



```powershell

kubectl apply -f .\\k8s\\ingress.yaml

```



Verify the application resources:



```powershell

kubectl get deployments -n ai-knowledge-os

kubectl get pods -n ai-knowledge-os

kubectl get services -n ai-knowledge-os

kubectl get ingress -n ai-knowledge-os

```



\## 8. Task 4 – Break and Fix Experiments



All experiments were performed using separate test resources in the `ai-knowledge-os` namespace to avoid intentionally breaking the original application deployments.



\### Experiment A – Wrong Image Name



\*\*Objective:\*\* Understand how Kubernetes handles an invalid container image.



\*\*Failure introduced:\*\*



An incorrect image name was configured:



`wrong-backend-image:v999`



\*\*Observed result:\*\*



\- ErrImagePull

\- ImagePullBackOff

\- Pod could not download the specified image.



\*\*Debugging commands:\*\*



```powershell

kubectl get pods -n ai-knowledge-os -l app=break-image-test

kubectl describe pod -l app=break-image-test -n ai-knowledge-os

kubectl get events -n ai-knowledge-os --sort-by=.lastTimestamp

```



\*\*Root cause:\*\*



The configured image repository did not exist.



\*\*Fix implemented:\*\*



\- Corrected the image name to `ai-knowledge-os-backend:v2`.

\- Changed imagePullPolicy to `IfNotPresent` for the locally loaded image.

\- Added references to the existing backend ConfigMap and Secret.



\*\*Verification:\*\*



```powershell

kubectl get pods -n ai-knowledge-os -l app=break-image-test

kubectl logs deployment/break-image-test -n ai-knowledge-os

```



\*\*Final result:\*\* Pod successfully reached `1/1 Running`.



\### Experiment B – Wrong Readiness Probe Path



\*\*Objective:\*\* Understand how readiness probes determine whether a Pod is ready to receive traffic.



\*\*Failure introduced:\*\*



Configured the readiness probe with an incorrect path:



`/wrong-health`



\*\*Observed result:\*\*



\- Container status: Running

\- Pod readiness: 0/1

\- Readiness probe failed because the requested HTTP path did not return a successful response.



\*\*Debugging commands:\*\*



```powershell

kubectl get pods -n ai-knowledge-os -l app=break-readiness-test

kubectl describe pod -l app=break-readiness-test -n ai-knowledge-os

kubectl get events -n ai-knowledge-os --sort-by=.lastTimestamp

```



\*\*Root cause:\*\*



The Nginx container serves its default page at `/`, not `/wrong-health`.



\*\*Fix implemented:\*\*



Changed the readiness probe path:



`/wrong-health` → `/`



\*\*Verification:\*\*



```powershell

kubectl get pods -n ai-knowledge-os -l app=break-readiness-test

```



\*\*Final result:\*\* Pod successfully reached `1/1 Running` and became Ready.



\### Experiment C – Wrong Service Selector



\*\*Objective:\*\* Understand how Kubernetes Services select Pods.



\*\*Failure introduced:\*\*



Configured an incorrect Service selector:



```yaml

selector:

&#x20; app: wrong-app-name

```



\*\*Observed result:\*\*



The Service was created, but it had no endpoints.



```text

NAME                 ENDPOINTS

break-service-test   <none>

```



\*\*Debugging commands:\*\*



```powershell

kubectl get services -n ai-knowledge-os

kubectl describe service break-service-test -n ai-knowledge-os

kubectl get endpoints break-service-test -n ai-knowledge-os

```



\*\*Root cause:\*\*



The Service selector did not match the Nginx Pod label.



\*\*Fix implemented:\*\*



Changed the selector to:



```yaml

selector:

&#x20; app: break-readiness-test

```



\*\*Verification:\*\*



```powershell

kubectl get endpoints break-service-test -n ai-knowledge-os

```



\*\*Observed successful endpoint:\*\*



```text

NAME                 ENDPOINTS

break-service-test   10.244.1.17:80

```



\*\*Final result:\*\* Service successfully selected the Nginx Pod and generated an endpoint.



\### Experiment D – Memory Limit Too Low



\*\*Objective:\*\* Understand Kubernetes container memory limits and OOMKilled errors.



\*\*Failure introduced:\*\*



Configured a low memory limit and executed a memory-intensive process inside the BusyBox container.



The final failure test used:



```yaml

resources:

&#x20; requests:

&#x20;   memory: "64Mi"

&#x20; limits:

&#x20;   memory: "128Mi"

```



\*\*Observed result:\*\*



\- Container initially started.

\- Memory usage exceeded the configured limit.

\- Kubernetes reported OOMKilled.

\- Container restarted repeatedly.

\- Pod entered CrashLoopBackOff between restarts.



\*\*Debugging commands:\*\*



```powershell

kubectl get pods -n ai-knowledge-os -l app=break-memory-test

kubectl describe pod -l app=break-memory-test -n ai-knowledge-os

kubectl get events -n ai-knowledge-os --sort-by=.lastTimestamp

```



\*\*Root cause:\*\*



The container exceeded its configured memory limit.



\*\*Fix implemented:\*\*



Increased the memory limit from `128Mi` to `512Mi`.



\*\*Verification:\*\*



```powershell

kubectl get pods -n ai-knowledge-os -l app=break-memory-test

```



\*\*Final result:\*\*



```text

READY   STATUS

1/1     Running

```



The Pod had zero restarts after the corrected configuration was applied.



\## 9. Kubernetes Debugging Commands Practiced



The following commands were used during the troubleshooting experiments.



\*\*Check Pods:\*\*



```powershell

kubectl get pods -n ai-knowledge-os

```



\*\*Get detailed Pod information:\*\*



```powershell

kubectl describe pod POD\_NAME -n ai-knowledge-os

```



\*\*View container logs:\*\*



```powershell

kubectl logs POD\_NAME -n ai-knowledge-os

```



\*\*View previous container logs:\*\*



```powershell

kubectl logs POD\_NAME -n ai-knowledge-os --previous

```



\*\*Check Kubernetes events:\*\*



```powershell

kubectl get events -n ai-knowledge-os --sort-by=.lastTimestamp

```



\*\*Check Services:\*\*



```powershell

kubectl get services -n ai-knowledge-os

```



\*\*Check Service endpoints:\*\*



```powershell

kubectl get endpoints -n ai-knowledge-os

```



\*\*Check Deployments:\*\*



```powershell

kubectl get deployments -n ai-knowledge-os

```



\*\*Check cluster nodes:\*\*



```powershell

kubectl get nodes -o wide

```



Replace `POD\_NAME` with the actual Pod name.



\## 10. Final Verification



The following commands were used to verify the application and test resources:



```powershell

kubectl get nodes

kubectl get pods -n ai-knowledge-os

kubectl get deployments -n ai-knowledge-os

kubectl get services -n ai-knowledge-os

kubectl get endpoints -n ai-knowledge-os

```



\*\*Final verification result:\*\*



\- All three Kubernetes nodes were Ready.

\- Both backend Pods were Running and Ready.

\- Both frontend Pods were Running and Ready.

\- MongoDB Pod was Running and Ready.

\- Experiment A test Pod was Running and Ready.

\- Experiment B test Pod was Running and Ready.

\- Experiment D test Pod was Running and Ready.

\- Experiment C Service had a valid endpoint.



The final Pod verification showed eight Pods in `1/1 Running` state.



MongoDB had one historical restart but was healthy during final verification.



\## 11. Break and Fix Summary



| Experiment | Failure | Root Cause | Fix |

|---|---|---|---|

| A – Image | ImagePullBackOff | Incorrect image name | Corrected image name and pull policy |

| B – Readiness | Running, 0/1 Ready | Incorrect probe path | Changed path to `/` |

| C – Service | No endpoints | Incorrect selector | Matched the Pod label |

| D – Memory | OOMKilled | Insufficient memory limit | Increased limit to 512Mi |



\## 12. Screenshots Required for Submission



Place actual screenshots in the `screenshots` folder.



\### Cluster and Application Evidence



1\. Kubernetes nodes showing Ready status.

2\. Application Pods and Deployments.

3\. AI Knowledge OS application working in the browser.

4\. HPA scaling evidence from Task 3.

5\. Deployment rollout history and rollback evidence from Task 3.



\### Experiment A – Image



1\. A1-Wrong-Image.png

2\. A2-Image-Pull-Debugging.png

3\. A3-Fixed-Image-Pod.png



\### Experiment B – Readiness



1\. B1-Wrong-Readiness-Probe.png

2\. B2-Incorrect-Probe-Configuration.png

3\. B3-Fixed-Readiness-Probe.png



\### Experiment C – Service



1\. C1-Service-No-Endpoints.png

2\. C2-Wrong-Service-Selector.png

3\. C3-Fixed-Service-Endpoints.png



\### Experiment D – Memory



1\. D1-Low-Memory-Limit-Failure.png

2\. D2-OOMKilled-Details.png

3\. D3-Fixed-Memory-Limit.png



Only include screenshots that were actually captured.



\## 13. Security Guidelines



The submission must not contain:



\- `.env` files

\- kubeconfig files

\- Passwords

\- JWT secrets

\- MongoDB credentials

\- Actual Kubernetes Secret values

\- AWS access keys or secret keys



Kubernetes manifests may refer to existing ConfigMaps and Secrets by name, but must not expose their sensitive values.



\## 14. Conclusion



Successfully completed Kubernetes Task 4 – Break and Fix using the AI Knowledge OS project and a local kind cluster.



The experiments demonstrated how to identify, troubleshoot, and resolve common Kubernetes problems involving:



\- Container image configuration

\- Readiness probes

\- Service selectors and endpoints

\- Container memory limits and OOMKilled errors



Kubernetes debugging commands such as `kubectl get`, `kubectl describe`, `kubectl logs`, and `kubectl get events` were used to identify the root causes and verify the fixes.



\*\*Task 4 – Break and Fix completed successfully.\*\*
