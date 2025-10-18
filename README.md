# K8s Fleetman Project 

## EKS Tooling Setup Guide

This guide is for the k8s-script.sh utility. It installs the essential tools you'll need to work with Kubernetes and AWS EKS (Elastic Kubernetes Service).

## ✨ Essential Tools Installed

The script handles downloading and placing these core tools into /usr/local/bin so they're globally ready to use:

```

Tool             Version       Purpose

AWS CLI v2       Latest        The official tool for configuring your AWS credentials and interacting with EKS.

kubectl          v1.30.0       The standard Kubernetes command-line tool used to deploy and manage applications on Kubernetes clusters.

eksctl           Latest        A simple CLI tool for creating and managing EKS clusters on AWS. It handles bootstrapping and provisioning cluster resources.

```

## ⚙️ Prerequisites

Before running the installer script, ensure your system meets the following requirements:

Operating System: The script is designed to run on Linux (x86_64 or aarch64) and macOS (x86_64/Intel or arm64/M1/M2/M3).

Utilities: The following core utilities must be pre-installed and available in your shell:

curl

unzip

sudo

Permissions: You must have sudo permissions to install the binaries into the /usr/local/bin directory.

## 📝 Usage Instructions

### Follow these steps to execute the installation script on your local machine.

1. Download the Script

Assuming the script is named k8s-script.sh, you would download it (or copy it) to your desired directory.

2. Grant Execution Permissions

Make the script file executable:

chmod +x k8s-script.sh


3. Run the Installer

Execute the script. All output, including detailed steps and any potential warnings, will be logged to a timestamped file in the /tmp/ directory (e.g., /tmp/k8s_install_20240101_120000.log).

./k8s-script.sh


### The script will proceed with the installation of AWS CLI, then kubectl (checking for version compatibility), and finally eksctl.

## ⚠️ Important Notes for macOS Users

The automated installation of AWS CLI on macOS often requires manual intervention.

The script will successfully download the necessary installer package (.pkg) to a temporary location.

The script will then print a specific sudo installer -pkg ... command to the terminal and the log file.

Action Required: After the script finishes, you must manually run the printed sudo installer command to complete the AWS CLI setup.

### ✅ Verification and Next Steps

After the script completes, verify the successful installation of all tools using the following commands:

Tool       Verification     Command 
AWS CLI    aws --version

kubectl    kubectl version --client --short

eksctl     eksctl version


### Post-Installation Setup

Once verified, you are ready to configure your credentials:

AWS Configuration: Set up your AWS credentials for the CLI:

aws configure


EKS Kubeconfig: After creating an EKS cluster, use the AWS CLI to update your local kubeconfig file for cluster access:

aws eks update-kubeconfig --region <YOUR_REGION> --name <YOUR_CLUSTER_NAME>
