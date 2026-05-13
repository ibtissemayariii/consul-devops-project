cd terraform
    terraform init
    terraform apply
    ```
---

# 🚀 Enterprise Service Discovery Lab: Terraform, Ansible & Consul

## 📖 Project Overview
In modern cloud environments, services are dynamic and frequently change IP addresses. This project implements a **Service Discovery** ecosystem using **HashiCorp Consul**. The goal is to automate the entire lifecycle of a web service: from provisioning the virtual hardware to configuring the software and ensuring it is discoverable and healthy.

This project follows the industry-standard workflow:
1. **Provisioning**: Defining infrastructure as code.
2. **Configuration**: Automating software installation and setup.
3. **Registration**: Enabling services to announce their presence to a central registry.

---

## 🏗️ Architecture Workflow
The project is built around the architecture shown in **image_3c2338.png**:<img width="1000" height="827" alt="image" src="https://github.com/user-attachments/assets/a2eda88b-051c-4c0f-b300-5fd8b388d955" />



*   **Step 1 (Terraform)**: Provisions the EC2 instances and Security Groups in the cloud.
*   **Step 2 (Ansible)**: Configures the provisioned servers by installing Nginx and Consul.
*   **Step 3 (Consul)**: Acts as the "Source of Truth" (Service Registry), monitoring the health of the Nginx backend.

---

## 📂 File Explanations

### 1. Terraform Directory (`/terraform`)
*   **`main.tf`**: The core infrastructure file. It defines the AWS provider and creates the EC2 instances and Security Groups. It ensures ports 80 (Nginx), 8500 (Consul UI), and 22 (SSH) are open.
*   **`variables.tf`**: Stores configurable values like the AWS region and instance types to keep the code modular and reusable.
*   **`outputs.tf`**: Prints the public IP address of the server once it is created, which is needed for the Ansible inventory.

### 2. Ansible Directory (`/ansible`)
*   **`inventory.ini`**: A list of the server IPs that Ansible will manage.
*   **`playbook.yml`**: A set of automated tasks that updates the system, installs Nginx, creates the Consul directories, and deploys the configuration files.

### 3. Consul Configuration (`/consul-configs`)
*   **`consul.hcl`**: The main configuration for the Consul agent. It enables the Server mode, the Web UI, and—critically—script-based health checks.
*   **`backend.hcl`**: The service definition file. It tells Consul that an Nginx service is running on port 80 and provides a specific "Health Check" command to monitor it.

---

## 🔧 Deployment Steps

1.  **Infrastructure Provisioning**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Software Configuration**:
    Update the `inventory.ini` with your new IP and run:
    Here is the complete, professional `README.md` content in English, structured to explain every file and the overall purpose of the project based on the architecture in **image_3c2338.png**.

---

# 🚀 Enterprise Service Discovery Lab: Terraform, Ansible & Consul

## 📖 Project Overview
In modern cloud environments, services are dynamic and frequently change IP addresses. This project implements a **Service Discovery** ecosystem using **HashiCorp Consul**. The goal is to automate the entire lifecycle of a web service: from provisioning the virtual hardware to configuring the software and ensuring it is discoverable and healthy.

This project follows the industry-standard workflow:
1. **Provisioning**: Defining infrastructure as code.
2. **Configuration**: Automating software installation and setup.
3. **Registration**: Enabling services to announce their presence to a central registry.

---

## 🏗️ Architecture Workflow
The project is built around the architecture shown in **image_3c2338.png**:

![Architecture Diagram](./images/image_3c2338.png)

*   **Step 1 (Terraform)**: Provisions the EC2 instances and Security Groups in the cloud.
*   **Step 2 (Ansible)**: Configures the provisioned servers by installing Nginx and Consul.
*   **Step 3 (Consul)**: Acts as the "Source of Truth" (Service Registry), monitoring the health of the Nginx backend.

---

## 📂 File Explanations

### 1. Terraform Directory (`/terraform`)
*   **`main.tf`**: The core infrastructure file. It defines the AWS provider and creates the EC2 instances and Security Groups. It ensures ports 80 (Nginx), 8500 (Consul UI), and 22 (SSH) are open.
*   **`variables.tf`**: Stores configurable values like the AWS region and instance types to keep the code modular and reusable.
*   **`outputs.tf`**: Prints the public IP address of the server once it is created, which is needed for the Ansible inventory.

### 2. Ansible Directory (`/ansible`)
*   **`inventory.ini`**: A list of the server IPs that Ansible will manage.
*   **`playbook.yml`**: A set of automated tasks that updates the system, installs Nginx, creates the Consul directories, and deploys the configuration files.

### 3. Consul Configuration (`/consul-configs`)
*   **`consul.hcl`**: The main configuration for the Consul agent. It enables the Server mode, the Web UI, and—critically—script-based health checks.
*   **`backend.hcl`**: The service definition file. It tells Consul that an Nginx service is running on port 80 and provides a specific "Health Check" command to monitor it.

---

## 🔧 Deployment Steps

1.  **Infrastructure Provisioning**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Software Configuration**:
    Update the `inventory.ini` with your new IP and run:
    ```bash
    cd ../ansible
    ansible-playbook playbook.yml
    ```
3.  **Verification**:
    Access the Consul UI at `http://<YOUR_SERVER_IP>:850Here is the complete, professional `README.md` content in English, structured to explain every file and the overall purpose of the project based on the architecture in **image_3c2338.png**.

---

# 🚀 Enterprise Service Discovery Lab: Terraform, Ansible & Consul

## 📖 Project Overview
In modern cloud environments, services are dynamic and frequently change IP addresses. This project implements a **Service Discovery** ecosystem using **HashiCorp Consul**. The goal is to automate the entire lifecycle of a web service: from provisioning the virtual hardware to configuring the software and ensuring it is discoverable and healthy.

This project follows the industry-standard workflow:
1. **Provisioning**: Defining infrastructure as code.
2. **Configuration**: Automating software installation and setup.
3. **Registration**: Enabling services to announce their presence to a central registry.

---

## 🏗️ Architecture Workflow
The project is built around the architecture shown in **image_3c2338.png**:

![Architecture Diagram](./images/image_3c2338.png)

*   **Step 1 (Terraform)**: Provisions the EC2 instances and Security Groups in the cloud.
*   **Step 2 (Ansible)**: Configures the provisioned servers by installing Nginx and Consul.
*   **Step 3 (Consul)**: Acts as the "Source of Truth" (Service Registry), monitoring the health of the Nginx backend.

---

## 📂 File Explanations

### 1. Terraform Directory (`/terraform`)
*   **`main.tf`**: The core infrastructure file. It defines the AWS provider and creates the EC2 instances and Security Groups. It ensures ports 80 (Nginx), 8500 (Consul UI), and 22 (SSH) are open.
*   **`variables.tf`**: Stores configurable values like the AWS region and instance types to keep the code modular and reusable.
*   **`outputs.tf`**: Prints the public IP address of the server once it is created, which is needed for the Ansible inventory.

### 2. Ansible Directory (`/ansible`)
*   **`inventory.ini`**: A list of the server IPs that Ansible will manage.
*   **`playbook.yml`**: A set of automated tasks that updates the system, installs Nginx, creates the Consul directories, and deploys the configuration files.

### 3. Consul Configuration (`/consul-configs`)
*   **`consul.hcl`**: The main configuration for the Consul agent. It enables the Server mode, the Web UI, and—critically—script-based health checks.
*   **`backend.hcl`**: The service definition file. It tells Consul that an Nginx service is running on port 80 and provides a specific "Health Check" command to monitor it.

---

## 🔧 Deployment Steps

1.  **Infrastructure Provisioning**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Software Configuration**:
    Update the `inventory.ini` with your new IP and run:
    ```bash
    cd ../ansible
    ansible-playbook playbook.yml
    ```
3.  **Verification**:
    Access the Consul UI at `http://<YOUR_SERVER_IP>:8500`.

---

## 🚦 System Health Monitoring
As seen in the verification stage (referencing **image_2c281b.pngHere is the complete, professional `README.md` content in English, structured to explain every file and the overall purpose of the project based on the architecture in **image_3c2338.png**.

---

# 🚀 Enterprise Service Discovery Lab: Terraform, Ansible & Consul

## 📖 Project Overview
In modern cloud environments, services are dynamic and frequently change IP addresses. This project implements a **Service Discovery** ecosystem using **HashiCorp Consul**. The goal is to automate the entire lifecycle of a web service: from provisioning the virtual hardware to configuring the software and ensuring it is discoverable and healthy.

This project follows the industry-standard workflow:
1. **Provisioning**: Defining infrastructure as code.
2. **Configuration**: Automating software installation and setup.
3. **Registration**: Enabling services to announce their presence to a central registry.

---

## 🏗️ Architecture Workflow
The project is built around the architecture shown in **image_3c2338.png**:

![Architecture Diagram](./images/image_3c2338.png)

*   **Step 1 (Terraform)**: Provisions the EC2 instances and Security Groups in the cloud.
*   **Step 2 (Ansible)**: Configures the provisioned servers by installing Nginx and Consul.
*   **Step 3 (Consul)**: Acts as the "Source of Truth" (Service Registry), monitoring the health of the Nginx backend.

---

## 📂 File Explanations

### 1. Terraform Directory (`/terraform`)
*   **`main.tf`**: The core infrastructure file. It defines the AWS provider and creates the EC2 instances and Security Groups. It ensures ports 80 (Nginx), 8500 (Consul UI), and 22 (SSH) are open.
*   **`variables.tf`**: Stores configurable values like the AWS region and instance types to keep the code modular and reusable.
*   **`outputs.tf`**: Prints the public IP address of the server once it is created, which is needed for the Ansible inventory.

### 2. Ansible Directory (`/ansible`)
*   **`inventory.ini`**: A list of the server IPs that Ansible will manage.
*   **`playbook.yml`**: A set of automated tasks that updates the system, installs Nginx, creates the Consul directories, and deploys the configuration files.

### 3. Consul Configuration (`/consul-configs`)
*   **`consul.hcl`**: The main configuration for the Consul agent. It enables the Server mode, the Web UI, and—critically—script-based health checks.
*   **`backend.hcl`**: The service definition file. It tells Consul that an Nginx service is running on port 80 and provides a specific "Health Check" command to monitor it.

---

## 🔧 Deployment Steps

1.  **Infrastructure Provisioning**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Software Configuration**:
    Update the `inventory.ini` with your new IP and run:
    ```bash
    cd ../ansible
    ansible-playbook playbook.yml
    ```
3.  **Verification**:
    Access the Consul UI at `http://<YOUR_SERVER_IP>:8500`.

---

## 🚦 System Health Monitoring
As seen in the verification stage (referencing **image_2c281b.png**), the system provides real-time visibility into service health.

![Consul Dashboard](./images/image_2c281b.png)

*   **GreenHere is the complete, professional `README.md` content in English, structured to explain every file and the overall purpose of the project based on the architecture in **image_3c2338.png**.

---

# 🚀 Enterprise Service Discovery Lab: Terraform, Ansible & Consul

## 📖 Project Overview
In modern cloud environments, services are dynamic and frequently change IP addresses. This project implements a **Service Discovery** ecosystem using **HashiCorp Consul**. The goal is to automate the entire lifecycle of a web service: from provisioning the virtual hardware to configuring the software and ensuring it is discoverable and healthy.

This project follows the industry-standard workflow:
1. **Provisioning**: Defining infrastructure as code.
2. **Configuration**: Automating software installation and setup.
3. **Registration**: Enabling services to announce their presence to a central registry.

---

## 🏗️ Architecture Workflow
The project is built around the architecture shown in **image_3c2338.png**:

![Architecture Diagram](./images/image_3c2338.png)

*   **Step 1 (Terraform)**: Provisions the EC2 instances and Security Groups in the cloud.
*   **Step 2 (Ansible)**: Configures the provisioned servers by installing Nginx and Consul.
*   **Step 3 (Consul)**: Acts as the "Source of Truth" (Service Registry), monitoring the health of the Nginx backend.

---

## 📂 File Explanations

### 1. Terraform Directory (`/terraform`)
*   **`main.tf`**: The core infrastructure file. It defines the AWS provider and creates the EC2 instances and Security Groups. It ensures ports 80 (Nginx), 8500 (Consul UI), and 22 (SSH) are open.
*   **`variables.tf`**: Stores configurable values like the AWS region and instance types to keep the code modular and reusable.
*   **`outputs.tf`**: Prints the public IP address of the server once it is created, which is needed for the Ansible inventory.

### 2. Ansible Directory (`/ansible`)
*   **`inventory.ini`**: A list of the server IPs that Ansible will manage.
*   **`playbook.yml`**: A set of automated tasks that updates the system, installs Nginx, creates the Consul directories, and deploys the configuration files.

### 3. Consul Configuration (`/consul-configs`)
*   **`consul.hcl`**: The main configuration for the Consul agent. It enables the Server mode, the Web UI, and—critically—script-based health checks.
*   **`backend.hcl`**: The service definition file. It tells Consul that an Nginx service is running on port 80 and provides a specific "Health Check" command to monitor it.

---

## 🔧 Deployment Steps

1.  **Infrastructure Provisioning**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Software Configuration**:
    Update the `inventory.ini` with your new IP and run:
    ```bash
    cd ../ansible
    ansible-playbook playbook.yml
    ```
3.  **Verification**:
    Access the Consul UI at `http://<YOUR_SERVER_IP>:8500`.

---

## 🚦 System Health Monitoring
As seen in the verification stage (referencing **image_2c281b.png**), the system provides real-time visibility into service health.

![Consul Dashboard](./images/image_2c281b.png)

*   **Green Checks**: Indicate that the Nginx service is responding correctly to the `curl` health check.
*   **Automatic Discovery**: Any other service in the network can now query ConsulHere is the complete, professional `README.md` content in English, structured to explain every file and the overall purpose of the project based on the architecture in **image_3c2338.png**.

---

# 🚀 Enterprise Service Discovery Lab: Terraform, Ansible & Consul

## 📖 Project Overview
In modern cloud environments, services are dynamic and frequently change IP addresses. This project implements a **Service Discovery** ecosystem using **HashiCorp Consul**. The goal is to automate the entire lifecycle of a web service: from provisioning the virtual hardware to configuring the software and ensuring it is discoverable and healthy.

This project follows the industry-standard workflow:
1. **Provisioning**: Defining infrastructure as code.
2. **Configuration**: Automating software installation and setup.
3. **Registration**: Enabling services to announce their presence to a central registry.

---

## 🏗️ Architecture Workflow
The project is built around the architecture shown in **image_3c2338.png**:

![Architecture Diagram](./images/image_3c2338.png)

*   **Step 1 (Terraform)**: Provisions the EC2 instances and Security Groups in the cloud.
*   **Step 2 (Ansible)**: Configures the provisioned servers by installing Nginx and Consul.
*   **Step 3 (Consul)**: Acts as the "Source of Truth" (Service Registry), monitoring the health of the Nginx backend.

---

## 📂 File Explanations

### 1. Terraform Directory (`/terraform`)
*   **`main.tf`**: The core infrastructure file. It defines the AWS provider and creates the EC2 instances and Security Groups. It ensures ports 80 (Nginx), 8500 (Consul UI), and 22 (SSH) are open.
*   **`variables.tf`**: Stores configurable values like the AWS region and instance types to keep the code modular and reusable.
*   **`outputs.tf`**: Prints the public IP address of the server once it is created, which is needed for the Ansible inventory.

### 2. Ansible Directory (`/ansible`)
*   **`inventory.ini`**: A list of the server IPs that Ansible will manage.
*   **`playbook.yml`**: A set of automated tasks that updates the system, installs Nginx, creates the Consul directories, and deploys the configuration files.

### 3. Consul Configuration (`/consul-configs`)
*   **`consul.hcl`**: The main configuration for the Consul agent. It enables the Server mode, the Web UI, and—critically—script-based health checks.
*   **`backend.hcl`**: The service definition file. It tells Consul that an Nginx service is running on port 80 and provides a specific "Health Check" command to monitor it.

---

## 🔧 Deployment Steps

1.  **Infrastructure Provisioning**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Software Configuration**:
    Update the `inventory.ini` with your new IP and run:
    ```bash
    cd ../ansible
    ansible-playbook playbook.yml
    ```
3.  **Verification**:
    Access the Consul UI at `http://<YOUR_SERVER_IP>:8500`.

---

## 🚦 System Health Monitoring
As seen in the verification stage (referencing **image_2c281b.png**), the system provides real-time visibility into service health.

![Consul Dashboard](./images/image_2c281b.png)

*   **Green Checks**: Indicate that the Nginx service is responding correctly to the `curl` health check.
*   **Automatic Discovery**: Any other service in the network can now query Consul to find this backend without knowing its IP address beforehand.

---

## 🛡️ Key Technical Takeaways

*   **Infrastructure as Code (IaC)**Here is the complete, professional `README.md` content in English, structured to explain every file and the overall purpose of the project based on the architecture in **image_3c2338.png**.

---

# 🚀 Enterprise Service Discovery Lab: Terraform, Ansible & Consul

## 📖 Project Overview
In modern cloud environments, services are dynamic and frequently change IP addresses. This project implements a **Service Discovery** ecosystem using **HashiCorp Consul**. The goal is to automate the entire lifecycle of a web service: from provisioning the virtual hardware to configuring the software and ensuring it is discoverable and healthy.

This project follows the industry-standard workflow:
1. **Provisioning**: Defining infrastructure as code.
2. **Configuration**: Automating software installation and setup.
3. **Registration**: Enabling services to announce their presence to a central registry.

---

## 🏗️ Architecture Workflow
The project is built around the architecture shown in **image_3c2338.png**:

![Architecture Diagram](./images/image_3c2338.png)

*   **Step 1 (Terraform)**: Provisions the EC2 instances and Security Groups in the cloud.
*   **Step 2 (Ansible)**: Configures the provisioned servers by installing Nginx and Consul.
*   **Step 3 (Consul)**: Acts as the "Source of Truth" (Service Registry), monitoring the health of the Nginx backend.

---

## 📂 File Explanations

### 1. Terraform Directory (`/terraform`)
*   **`main.tf`**: The core infrastructure file. It defines the AWS provider and creates the EC2 instances and Security Groups. It ensures ports 80 (Nginx), 8500 (Consul UI), and 22 (SSH) are open.
*   **`variables.tf`**: Stores configurable values like the AWS region and instance types to keep the code modular and reusable.
*   **`outputs.tf`**: Prints the public IP address of the server once it is created, which is needed for the Ansible inventory.

### 2. Ansible Directory (`/ansible`)
*   **`inventory.ini`**: A list of the server IPs that Ansible will manage.
*   **`playbook.yml`**: A set of automated tasks that updates the system, installs Nginx, creates the Consul directories, and deploys the configuration files.

### 3. Consul Configuration (`/consul-configs`)
*   **`consul.hcl`**: The main configuration for the Consul agent. It enables the Server mode, the Web UI, and—critically—script-based health checks.
*   **`backend.hcl`**: The service definition file. It tells Consul that an Nginx service is running on port 80 and provides a specific "Health Check" command to monitor it.

---

## 🔧 Deployment Steps

1.  **Infrastructure Provisioning**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Software Configuration**:
    Update the `inventory.ini` with your new IP and run:
    ```bash
    cd ../ansible
    ansible-playbook playbook.yml
    ```
3.  **Verification**:
    Access the Consul UI at `http://<YOUR_SERVER_IP>:8500`.

---

## 🚦 System Health Monitoring
As seen in the verification stage (referencing **image_2c281b.png**), the system provides real-time visibility into service health.

![Consul Dashboard](./images/image_2c281b.png)

*   **Green Checks**: Indicate that the Nginx service is responding correctly to the `curl` health check.
*   **Automatic Discovery**: Any other service in the network can now query Consul to find this backend without knowing its IP address beforehand.

---

## 🛡️ Key Technical Takeaways

*   **Infrastructure as Code (IaC)**: Using Terraform ensures that our network and servers are defined in version-controlled files.
*   **Security & Script Checks**: We manually enabled `enable_scriptHere is the complete, professional `README.md` content in English, structured to explain every file and the overall purpose of the project based on the architecture in **image_3c2338.png**.

---

# 🚀 Enterprise Service Discovery Lab: Terraform, Ansible & Consul

## 📖 Project Overview
In modern cloud environments, services are dynamic and frequently change IP addresses. This project implements a **Service Discovery** ecosystem using **HashiCorp Consul**. The goal is to automate the entire lifecycle of a web service: from provisioning the virtual hardware to configuring the software and ensuring it is discoverable and healthy.

This project follows the industry-standard workflow:
1. **Provisioning**: Defining infrastructure as code.
2. **Configuration**: Automating software installation and setup.
3. **Registration**: Enabling services to announce their presence to a central registry.

---

## 🏗️ Architecture Workflow
The project is built around the architecture shown in **image_3c2338.png**:

![Architecture Diagram](./images/image_3c2338.png)

*   **Step 1 (Terraform)**: Provisions the EC2 instances and Security Groups in the cloud.
*   **Step 2 (Ansible)**: Configures the provisioned servers by installing Nginx and Consul.
*   **Step 3 (Consul)**: Acts as the "Source of Truth" (Service Registry), monitoring the health of the Nginx backend.

---

## 📂 File Explanations

### 1. Terraform Directory (`/terraform`)
*   **`main.tf`**: The core infrastructure file. It defines the AWS provider and creates the EC2 instances and Security Groups. It ensures ports 80 (Nginx), 8500 (Consul UI), and 22 (SSH) are open.
*   **`variables.tf`**: Stores configurable values like the AWS region and instance types to keep the code modular and reusable.
*   **`outputs.tf`**: Prints the public IP address of the server once it is created, which is needed for the Ansible inventory.

### 2. Ansible Directory (`/ansible`)
*   **`inventory.ini`**: A list of the server IPs that Ansible will manage.
*   **`playbook.yml`**: A set of automated tasks that updates the system, installs Nginx, creates the Consul directories, and deploys the configuration files.

### 3. Consul Configuration (`/consul-configs`)
*   **`consul.hcl`**: The main configuration for the Consul agent. It enables the Server mode, the Web UI, and—critically—script-based health checks.
*   **`backend.hcl`**: The service definition file. It tells Consul that an Nginx service is running on port 80 and provides a specific "Health Check" command to monitor it.

---

## 🔧 Deployment Steps

1.  **Infrastructure Provisioning**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Software Configuration**:
    Update the `inventory.ini` with your new IP and run:
    ```bash
    cd ../ansible
    ansible-playbook playbook.yml
    ```
3.  **Verification**:
    Access the Consul UI at `http://<YOUR_SERVER_IP>:8500`.

---

## 🚦 System Health Monitoring
As seen in the verification stage (referencing **image_2c281b.png**), the system provides real-time visibility into service health.

![Consul Dashboard](./images/image_2c281b.png)

*   **Green Checks**: Indicate that the Nginx service is responding correctly to the `curl` health check.
*   **Automatic Discovery**: Any other service in the network can now query Consul to find this backend without knowing its IP address beforehand.

---

## 🛡️ Key Technical Takeaways

*   **Infrastructure as Code (IaC)**: Using Terraform ensures that our network and servers are defined in version-controlled files.
*   **Security & Script Checks**: We manually enabled `enable_script_checks = true` in `consul.hcl`. This is a security requirement for running automated monitoring scripts.
*   **Dynamic Networking**: SettingHere is the complete, professional `README.md` content in English, structured to explain every file and the overall purpose of the project based on the architecture in **image_3c2338.png**.

---

# 🚀 Enterprise Service Discovery Lab: Terraform, Ansible & Consul

## 📖 Project Overview
In modern cloud environments, services are dynamic and frequently change IP addresses. This project implements a **Service Discovery** ecosystem using **HashiCorp Consul**. The goal is to automate the entire lifecycle of a web service: from provisioning the virtual hardware to configuring the software and ensuring it is discoverable and healthy.

This project follows the industry-standard workflow:
1. **Provisioning**: Defining infrastructure as code.
2. **Configuration**: Automating software installation and setup.
3. **Registration**: Enabling services to announce their presence to a central registry.

---

## 🏗️ Architecture Workflow
The project is built around the architecture shown in **image_3c2338.png**:

![Architecture Diagram](./images/image_3c2338.png)

*   **Step 1 (Terraform)**: Provisions the EC2 instances and Security Groups in the cloud.
*   **Step 2 (Ansible)**: Configures the provisioned servers by installing Nginx and Consul.
*   **Step 3 (Consul)**: Acts as the "Source of Truth" (Service Registry), monitoring the health of the Nginx backend.

---

## 📂 File Explanations

### 1. Terraform Directory (`/terraform`)
*   **`main.tf`**: The core infrastructure file. It defines the AWS provider and creates the EC2 instances and Security Groups. It ensures ports 80 (Nginx), 8500 (Consul UI), and 22 (SSH) are open.
*   **`variables.tf`**: Stores configurable values like the AWS region and instance types to keep the code modular and reusable.
*   **`outputs.tf`**: Prints the public IP address of the server once it is created, which is needed for the Ansible inventory.

### 2. Ansible Directory (`/ansible`)
*   **`inventory.ini`**: A list of the server IPs that Ansible will manage.
*   **`playbook.yml`**: A set of automated tasks that updates the system, installs Nginx, creates the Consul directories, and deploys the configuration files.

### 3. Consul Configuration (`/consul-configs`)
*   **`consul.hcl`**: The main configuration for the Consul agent. It enables the Server mode, the Web UI, and—critically—script-based health checks.
*   **`backend.hcl`**: The service definition file. It tells Consul that an Nginx service is running on port 80 and provides a specific "Health Check" command to monitor it.

---

## 🔧 Deployment Steps

1.  **Infrastructure Provisioning**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Software Configuration**:
    Update the `inventory.ini` with your new IP and run:
    ```bash
    cd ../ansible
    ansible-playbook playbook.yml
    ```
3.  **Verification**:
    Access the Consul UI at `http://<YOUR_SERVER_IP>:8500`.

---

## 🚦 System Health Monitoring
As seen in the verification stage (referencing **image_2c281b.png**), the system provides real-time visibility into service health.

![Consul Dashboard](./images/image_2c281b.png)

*   **Green Checks**: Indicate that the Nginx service is responding correctly to the `curl` health check.
*   **Automatic Discovery**: Any other service in the network can now query Consul to find this backend without knowing its IP address beforehand.

---

## 🛡️ Key Technical Takeaways

*   **Infrastructure as Code (IaC)**: Using Terraform ensures that our network and servers are defined in version-controlled files.
*   **Security & Script Checks**: We manually enabled `enable_script_checks = true` in `consul.hcl`. This is a security requirement for running automated monitoring scripts.
*   **Dynamic Networking**: Setting the `bind_addr` to `0.0.0.0` allows the Consul agent to communicate across all network interfaces, which is essential for cloud-based virtualHere is the complete, professional `README.md` content in English, structured to explain every file and the overall purpose of the project based on the architecture in **image_3c2338.png**.

---

# 🚀 Enterprise Service Discovery Lab: Terraform, Ansible & Consul

## 📖 Project Overview
In modern cloud environments, services are dynamic and frequently change IP addresses. This project implements a **Service Discovery** ecosystem using **HashiCorp Consul**. The goal is to automate the entire lifecycle of a web service: from provisioning the virtual hardware to configuring the software and ensuring it is discoverable and healthy.

This project follows the industry-standard workflow:
1. **Provisioning**: Defining infrastructure as code.
2. **Configuration**: Automating software installation and setup.
3. **Registration**: Enabling services to announce their presence to a central registry.

---

## 🏗️ Architecture Workflow
The project is built around the architecture shown in **image_3c2338.png**:

![Architecture Diagram](./images/image_3c2338.png)

*   **Step 1 (Terraform)**: Provisions the EC2 instances and Security Groups in the cloud.
*   **Step 2 (Ansible)**: Configures the provisioned servers by installing Nginx and Consul.
*   **Step 3 (Consul)**: Acts as the "Source of Truth" (Service Registry), monitoring the health of the Nginx backend.

---

## 📂 File Explanations

### 1. Terraform Directory (`/terraform`)
*   **`main.tf`**: The core infrastructure file. It defines the AWS provider and creates the EC2 instances and Security Groups. It ensures ports 80 (Nginx), 8500 (Consul UI), and 22 (SSH) are open.
*   **`variables.tf`**: Stores configurable values like the AWS region and instance types to keep the code modular and reusable.
*   **`outputs.tf`**: Prints the public IP address of the server once it is created, which is needed for the Ansible inventory.

### 2. Ansible Directory (`/ansible`)
*   **`inventory.ini`**: A list of the server IPs that Ansible will manage.
*   **`playbook.yml`**: A set of automated tasks that updates the system, installs Nginx, creates the Consul directories, and deploys the configuration files.

### 3. Consul Configuration (`/consul-configs`)
*   **`consul.hcl`**: The main configuration for the Consul agent. It enables the Server mode, the Web UI, and—critically—script-based health checks.
*   **`backend.hcl`**: The service definition file. It tells Consul that an Nginx service is running on port 80 and provides a specific "Health Check" command to monitor it.

---

## 🔧 Deployment Steps

1.  **Infrastructure Provisioning**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Software Configuration**:
    Update the `inventory.ini` with your new IP and run:
    ```bash
    cd ../ansible
    ansible-playbook playbook.yml
    ```
3.  **Verification**:
    Access the Consul UI at `http://<YOUR_SERVER_IP>:8500`.

---

## 🚦 System Health Monitoring
As seen in the verification stage (referencing **image_2c281b.png**), the system provides real-time visibility into service health.

![Consul Dashboard](./images/image_2c281b.png)

*   **Green Checks**: Indicate that the Nginx service is responding correctly to the `curl` health check.
*   **Automatic Discovery**: Any other service in the network can now query Consul to find this backend without knowing its IP address beforehand.

---

## 🛡️ Key Technical Takeaways

*   **Infrastructure as Code (IaC)**: Using Terraform ensures that our network and servers are defined in version-controlled files.
*   **Security & Script Checks**: We manually enabled `enable_script_checks = true` in `consul.hcl`. This is a security requirement for running automated monitoring scripts.
*   **Dynamic Networking**: Setting the `bind_addr` to `0.0.0.0` allows the Consul agent to communicate across all network interfaces, which is essential for cloud-based virtual machines.

---

## 🛠️ Tech Stack
*   **Infrastructure**: Terraform
*   **Configuration**: Ansible
*   **Service Discovery**: HashiHere is the complete, professional `README.md` content in English, structured to explain every file and the overall purpose of the project based on the architecture in **image_3c2338.png**.

---

# 🚀 Enterprise Service Discovery Lab: Terraform, Ansible & Consul

## 📖 Project Overview
In modern cloud environments, services are dynamic and frequently change IP addresses. This project implements a **Service Discovery** ecosystem using **HashiCorp Consul**. The goal is to automate the entire lifecycle of a web service: from provisioning the virtual hardware to configuring the software and ensuring it is discoverable and healthy.

This project follows the industry-standard workflow:
1. **Provisioning**: Defining infrastructure as code.
2. **Configuration**: Automating software installation and setup.
3. **Registration**: Enabling services to announce their presence to a central registry.

---

## 🏗️ Architecture Workflow
The project is built around the architecture shown in **image_3c2338.png**:

![Architecture Diagram](./images/image_3c2338.png)

*   **Step 1 (Terraform)**: Provisions the EC2 instances and Security Groups in the cloud.
*   **Step 2 (Ansible)**: Configures the provisioned servers by installing Nginx and Consul.
*   **Step 3 (Consul)**: Acts as the "Source of Truth" (Service Registry), monitoring the health of the Nginx backend.

---

## 📂 File Explanations

### 1. Terraform Directory (`/terraform`)
*   **`main.tf`**: The core infrastructure file. It defines the AWS provider and creates the EC2 instances and Security Groups. It ensures ports 80 (Nginx), 8500 (Consul UI), and 22 (SSH) are open.
*   **`variables.tf`**: Stores configurable values like the AWS region and instance types to keep the code modular and reusable.
*   **`outputs.tf`**: Prints the public IP address of the server once it is created, which is needed for the Ansible inventory.

### 2. Ansible Directory (`/ansible`)
*   **`inventory.ini`**: A list of the server IPs that Ansible will manage.
*   **`playbook.yml`**: A set of automated tasks that updates the system, installs Nginx, creates the Consul directories, and deploys the configuration files.

### 3. Consul Configuration (`/consul-configs`)
*   **`consul.hcl`**: The main configuration for the Consul agent. It enables the Server mode, the Web UI, and—critically—script-based health checks.
*   **`backend.hcl`**: The service definition file. It tells Consul that an Nginx service is running on port 80 and provides a specific "Health Check" command to monitor it.

---

## 🔧 Deployment Steps

1.  **Infrastructure Provisioning**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Software Configuration**:
    Update the `inventory.ini` with your new IP and run:
    ```bash
    cd ../ansible
    ansible-playbook playbook.yml
    ```
3.  **Verification**:
    Access the Consul UI at `http://<YOUR_SERVER_IP>:8500`.

---

## 🚦 System Health Monitoring
As seen in the verification stage (referencing **image_2c281b.png**), the system provides real-time visibility into service health.

![Consul Dashboard](./images/image_2c281b.png)

*   **Green Checks**: Indicate that the Nginx service is responding correctly to the `curl` health check.
*   **Automatic Discovery**: Any other service in the network can now query Consul to find this backend without knowing its IP address beforehand.

---

## 🛡️ Key Technical Takeaways

*   **Infrastructure as Code (IaC)**: Using Terraform ensures that our network and servers are defined in version-controlled files.
*   **Security & Script Checks**: We manually enabled `enable_script_checks = true` in `consul.hcl`. This is a security requirement for running automated monitoring scripts.
*   **Dynamic Networking**: Setting the `bind_addr` to `0.0.0.0` allows the Consul agent to communicate across all network interfaces, which is essential for cloud-based virtual machines.

---

## 🛠️ Tech Stack
*   **Infrastructure**: Terraform
*   **Configuration**: Ansible
*   **Service Discovery**: HashiCorp Consul
*   **Web Server**: Nginx
*   **Operating System**: Ubuntu 24.04 LTSHere is the complete, professional `README.md` content in English, structured to explain every file and the overall purpose of the project based on the architecture in **image_3c2338.png**.

---

# 🚀 Enterprise Service Discovery Lab: Terraform, Ansible & Consul

## 📖 Project Overview
In modern cloud environments, services are dynamic and frequently change IP addresses. This project implements a **Service Discovery** ecosystem using **HashiCorp Consul**. The goal is to automate the entire lifecycle of a web service: from provisioning the virtual hardware to configuring the software and ensuring it is discoverable and healthy.

This project follows the industry-standard workflow:
1. **Provisioning**: Defining infrastructure as code.
2. **Configuration**: Automating software installation and setup.
3. **Registration**: Enabling services to announce their presence to a central registry.

---

## 🏗️ Architecture Workflow
The project is built around the architecture shown in **image_3c2338.png**:

![Architecture Diagram](./images/image_3c2338.png)

*   **Step 1 (Terraform)**: Provisions the EC2 instances and Security Groups in the cloud.
*   **Step 2 (Ansible)**: Configures the provisioned servers by installing Nginx and Consul.
*   **Step 3 (Consul)**: Acts as the "Source of Truth" (Service Registry), monitoring the health of the Nginx backend.

---

## 📂 File Explanations

### 1. Terraform Directory (`/terraform`)
*   **`main.tf`**: The core infrastructure file. It defines the AWS provider and creates the EC2 instances and Security Groups. It ensures ports 80 (Nginx), 8500 (Consul UI), and 22 (SSH) are open.
*   **`variables.tf`**: Stores configurable values like the AWS region and instance types to keep the code modular and reusable.
*   **`outputs.tf`**: Prints the public IP address of the server once it is created, which is needed for the Ansible inventory.

### 2. Ansible Directory (`/ansible`)
*   **`inventory.ini`**: A list of the server IPs that Ansible will manage.
*   **`playbook.yml`**: A set of automated tasks that updates the system, installs Nginx, creates the Consul directories, and deploys the configuration files.

### 3. Consul Configuration (`/consul-configs`)
*   **`consul.hcl`**: The main configuration for the Consul agent. It enables the Server mode, the Web UI, and—critically—script-based health checks.
*   **`backend.hcl`**: The service definition file. It tells Consul that an Nginx service is running on port 80 and provides a specific "Health Check" command to monitor it.

---

## 🔧 Deployment Steps

1.  **Infrastructure Provisioning**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Software Configuration**:
    Update the `inventory.ini` with your new IP and run:
    ```bash
    cd ../ansible
    ansible-playbook playbook.yml
    ```
3.  **Verification**:
    Access the Consul UI at `http://<YOUR_SERVER_IP>:8500`.

---

## 🚦 System Health Monitoring
As seen in the verification stage (referencing **image_2c281b.png**), the system provides real-time visibility into service health.

![Consul Dashboard](./images/image_2c281b.png)

*   **Green Checks**: Indicate that the Nginx service is responding correctly to the `curl` health check.
*   **Automatic Discovery**: Any other service in the network can now query Consul to find this backend without knowing its IP address beforehand.

---

## 🛡️ Key Technical Takeaways

*   **Infrastructure as Code (IaC)**: Using Terraform ensures that our network and servers are defined in version-controlled files.
*   **Security & Script Checks**: We manually enabled `enable_script_checks = true` in `consul.hcl`. This is a security requirement for running automated monitoring scripts.
*   **Dynamic Networking**: Setting the `bind_addr` to `0.0.0.0` allows the Consul agent to communicate across all network interfaces, which is essential for cloud-based virtual machines.

---

## 🛠️ Tech Stack
*   **Infrastructure**: Terraform
*   **Configuration**: Ansible
*   **Service Discovery**: HashiCorp Consul
*   **Web Server**: Nginx
*   **Operating System**: Ubuntu 24.04 LTS

---

##Here is the complete, professional `README.md` content in English, structured to explain every file and the overall purpose of the project based on the architecture in **image_3c2338.png**.

---

# 🚀 Enterprise Service Discovery Lab: Terraform, Ansible & Consul

## 📖 Project Overview
In modern cloud environments, services are dynamic and frequently change IP addresses. This project implements a **Service Discovery** ecosystem using **HashiCorp Consul**. The goal is to automate the entire lifecycle of a web service: from provisioning the virtual hardware to configuring the software and ensuring it is discoverable and healthy.

This project follows the industry-standard workflow:
1. **Provisioning**: Defining infrastructure as code.
2. **Configuration**: Automating software installation and setup.
3. **Registration**: Enabling services to announce their presence to a central registry.

---

## 🏗️ Architecture Workflow
The project is built around the architecture shown in **image_3c2338.png**:

![Architecture Diagram](./images/image_3c2338.png)

*   **Step 1 (Terraform)**: Provisions the EC2 instances and Security Groups in the cloud.
*   **Step 2 (Ansible)**: Configures the provisioned servers by installing Nginx and Consul.
*   **Step 3 (Consul)**: Acts as the "Source of Truth" (Service Registry), monitoring the health of the Nginx backend.

---

## 📂 File Explanations

### 1. Terraform Directory (`/terraform`)
*   **`main.tf`**: The core infrastructure file. It defines the AWS provider and creates the EC2 instances and Security Groups. It ensures ports 80 (Nginx), 8500 (Consul UI), and 22 (SSH) are open.
*   **`variables.tf`**: Stores configurable values like the AWS region and instance types to keep the code modular and reusable.
*   **`outputs.tf`**: Prints the public IP address of the server once it is created, which is needed for the Ansible inventory.

### 2. Ansible Directory (`/ansible`)
*   **`inventory.ini`**: A list of the server IPs that Ansible will manage.
*   **`playbook.yml`**: A set of automated tasks that updates the system, installs Nginx, creates the Consul directories, and deploys the configuration files.

### 3. Consul Configuration (`/consul-configs`)
*   **`consul.hcl`**: The main configuration for the Consul agent. It enables the Server mode, the Web UI, and—critically—script-based health checks.
*   **`backend.hcl`**: The service definition file. It tells Consul that an Nginx service is running on port 80 and provides a specific "Health Check" command to monitor it.

---

## 🔧 Deployment Steps

1.  **Infrastructure Provisioning**:
    ```bash
    cd terraform
    terraform init
    terraform apply
    ```
2.  **Software Configuration**:
    Update the `inventory.ini` with your new IP and run:
    ```bash
    cd ../ansible
    ansible-playbook playbook.yml
    ```
3.  **Verification**:
    Access the Consul UI at `http://<YOUR_SERVER_IP>:8500`.

---

## 🚦 System Health Monitoring
As seen in the verification stage (referencing **image_2c281b.png**), the system provides real-time visibility into service health.

![Consul Dashboard](./images/image_2c281b.png)

*   **Green Checks**: Indicate that the Nginx service is responding correctly to the `curl` health check.
*   **Automatic Discovery**: Any other service in the network can now query Consul to find this backend without knowing its IP address beforehand.

---

## 🛡️ Key Technical Takeaways

*   **Infrastructure as Code (IaC)**: Using Terraform ensures that our network and servers are defined in version-controlled files.
*   **Security & Script Checks**: We manually enabled `enable_script_checks = true` in `consul.hcl`. This is a security requirement for running automated monitoring scripts.
*   **Dynamic Networking**: Setting the `bind_addr` to `0.0.0.0` allows the Consul agent to communicate across all network interfaces, which is essential for cloud-based virtual machines.

---

## 🛠️ Tech Stack
*   **Infrastructure**: Terraform
*   **Configuration**: Ansible
*   **Service Discovery**: HashiCorp Consul
*   **Web Server**: Nginx
*   **Operating System**: Ubuntu 24.04 LTS

