variable "proxmox_api_url" {
  type        = string
}

variable "proxmox_api_token_id" {
  type        = string
}

variable "proxmox_api_token_secret" {
  type        = string
}

variable vm_configs{

  type = map(object({
    vm_id       =  number
    name        =  string
    clone       =  string
    memory      =  number
    cores       =  number
    sockets     =  number
    vm_state    =  string 
    bridge0     =  string
    bridge1     =  string
    ip_conf0    =  string
    ip_conf1    =  string
    network_tag0 =  number
    network_tag1 =  number
    start_at_node_boot =  bool
  }))

  default = {
    "pg-hap1" = { 
        vm_id       =  151
        name        =  "pg-hap1"
        clone       =  "Ubuntu2404-live-server"
        memory      =  2048
        cores       =  1
        sockets     =  1
        vm_state    =  "running" 
        bridge0     =  "vmbr0"
        ip_conf0    =  "ip=192.168.70.70/24,gw=192.168.70.1"
        network_tag0 =  0
        bridge1     =  "vmbr6"
        ip_conf1    =  "ip=10.10.60.70/24"
        network_tag1 =  0
        start_at_node_boot =  true
      }
    "pg-hap2" = { 
        vm_id       =  152
        name        =  "pg-hap2"
        clone       =  "Ubuntu2404-live-server"
        memory      =  2048
        cores       =  1
        sockets     =  1
        vm_state    =  "running" 
        bridge0     =  "vmbr0"
        ip_conf0    =  "ip=192.168.70.71/24,gw=192.168.70.1"
        network_tag0 =  0
        bridge1     =  "vmbr6"
        ip_conf1    =  "ip=10.10.60.71/24"
        network_tag1 =  0
        start_at_node_boot =  true
      }
    "pg-node1" = { 
        vm_id       =  153
        name        =  "pg-node1"
        clone       =  "Ubuntu2404-live-server"
        memory      =  2048
        cores       =  1
        sockets     =  1
        vm_state    =  "running" 
        bridge0     =  "vmbr0"
        ip_conf0    =  "ip=192.168.70.72/24,gw=192.168.70.1"
        network_tag0 =  0
        bridge1     =  "vmbr6"
        ip_conf1    =  "ip=10.10.60.72/24"
        network_tag1 =  0
        start_at_node_boot =  true
      } 
    "pg-node2" = { 
        vm_id       =  154
        name        =  "pg-node2"
        clone       =  "Ubuntu2404-live-server"
        memory      =  2048
        cores       =  1
        sockets     =  1
        vm_state    =  "running" 
        bridge0     =  "vmbr0"
        ip_conf0    =  "ip=192.168.70.73/24,gw=192.168.70.1"
        network_tag0 =  0
        bridge1     =  "vmbr6"
        ip_conf1    =  "ip=10.10.60.73/24"
        network_tag1 =  0
        start_at_node_boot =  true
      }  
    "pg-node3" = { 
        vm_id       =  155
        name        =  "pg-node3"
        clone       =  "Ubuntu2404-live-server"
        memory      =  2048
        cores       =  1
        sockets     =  1
        vm_state    =  "running" 
        bridge0     =  "vmbr0"
        ip_conf0    =  "ip=192.168.70.74/24,gw=192.168.70.1"
        network_tag0 =  0
        bridge1     =  "vmbr6"
        ip_conf1    =  "ip=10.10.60.74/24"
        network_tag1 =  0
        start_at_node_boot =  true
      } 
    "pg-pitr" = { 
        vm_id       =  156
        name        =  "pg-pitr"
        clone       =  "Ubuntu2404-live-server"
        memory      =  2048
        cores       =  1
        sockets     =  1
        vm_state    =  "running" 
        bridge0     =  "vmbr0"
        ip_conf0    =  "ip=192.168.70.75/24,gw=192.168.70.1"
        network_tag0 =  0
        bridge1     =  "vmbr6"
        ip_conf1    =  "ip=10.10.60.75/24"
        network_tag1 =  0
        start_at_node_boot =  true
      }    
  }   
}


