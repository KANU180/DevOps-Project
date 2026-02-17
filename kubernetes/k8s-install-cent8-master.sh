#!/bin/sh


API_SERVER_IP=$1
POD_IP=$2

# Script to run in worker nodes
# pre-requisite - Master node should be up and running
# Configure the local Ip tables to see the Bridged Traffic

lsmod | grep br_netfilter
modprobe br_netfilter

cat <<EOF | sudo tee /etc/modules-load.d/k8s.conf
br_netfilter
EOF

cat <<EOF | sudo tee /etc/sysctl.d/k8s.conf
net.bridge.bridge-nf-call-ip6tables = 1
net.bridge.bridge-nf-call-iptables = 1
EOF

echo 1 > /proc/sys/net/ipv4/ip_forward

sysctl --system

### Configure Yum utilities

yum install -y yum-utils

### Installing Container Runtime

export OS=CentOS_8
export VERSION=1.26

curl -L -o /etc/yum.repos.d/devel:kubic:libcontainers:stable.repo https://download.opensuse.org/repositories/devel:/kubic:/libcontainers:/stable/$OS/devel:kubic:libcontainers:stable.repo
curl -L -o /etc/yum.repos.d/devel:kubic:libcontainers:stable:cri-o:$VERSION.repo https://download.opensuse.org/repositories/devel:kubic:libcontainers:stable:cri-o:$VERSION/$OS/devel:kubic:libcontainers:stable:cri-o:$VERSION.repo

yum install -y cri-o

systemctl enable --now crio

### Install Kubernetes Components


cat <<EOF | sudo tee /etc/yum.repos.d/kubernetes.repo
[kubernetes]
name=Kubernetes
baseurl=https://packages.cloud.google.com/yum/repos/kubernetes-el7-\$basearch
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://packages.cloud.google.com/yum/doc/yum-key.gpg https://packages.cloud.google.com/yum/doc/rpm-package-key.gpg
exclude=kubelet kubeadm kubectl
EOF

# Set SELinux in permissive mode (effectively disabling it)

setenforce 0
sed -i 's/^SELINUX=enforcing$/SELINUX=permissive/' /etc/selinux/config

# Disable swap & Firewalld

swapoff -a
systemctl disable --now firewalld 


# Install K8s components 

yum install -y kubelet-1.26* kubeadm-1.26* kubectl-1.26* --disableexcludes=kubernetes

systemctl enable --now kubelet


##### Install the K8S Cluster #####

kubeadm init --pod-network-cidr=$POD_IP --apiserver-advertise-address=$API_SERVER_IP