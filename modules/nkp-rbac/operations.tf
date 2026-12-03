locals {
  
  nkp_operations = [
    "Create_Category",
    "Delete_Category",
    "View_Category",
    "Create_New_Virtual_Machine",
    "Delete_Existing_Virtual_Machine",
    "Power_On_Virtual_Machine",
    "Update_Virtual_Machine_Custom_Attributes",
    "View_Existing_Virtual_Machine",
    "View_Virtual_Machine_NIC",
    "Create_Virtual_Machine_NIC",
    "Update_Virtual_Machine_NIC",
    "View_Image",
    "Create_Image",
    "Delete_Image",
    "View_Nic_Profile",
    "View_Domain_Manager",
    "View_Project",
    "View_Subnet",
    "View_User",
    "View_Host",
    "View_Storage_Container",
    "Detach_Volume_Group_From_AHV_VM",
    "View_Cluster",
    "View_Cluster_Host",
    "View_Cluster_Pgpu_Profiles",
    "View_Cluster_Vgpu_Profiles",    
  ]

  nkp_operations_pc76 = [
    "Deploy_Virtual_Machine_From_VM_Profile",
    "View_Virtual_Machine_Profile",
    "View_Physical_Gpu_Profile",
    "View_Virtual_Gpu_Profile",
    "View_Resource_Groups"
  ]

  csi_operations = [
    "View_Existing_Virtual_Machine",
    "Create_Virtual_Machine_Disk",
    "Delete_Virtual_Machine_Disk",
    "View_Virtual_Machine",
    "View_Category",
    "Create_Category",
    "View_Cluster",
    "View_Domain_Manager",
    "View_Host",
    "View_External_iSCSI_Client",
    "Update_External_iSCSI_Client",
    "Create_Recovery_Point",
    "View_Recovery_Point",
    "Delete_Recovery_Point",
    "Restore_Recovery_Point",
    "Update_Container_Disks",
    "View_Storage_Container",
    "View_Task",
    "View_Volume_Group",
    "View_Volume_Group_Details",
    "Create_Volume_Group",
    "Delete_Volume_Group",
    "Update_Volume_Group_Details",
    "Update_Volume_Group_Categories",
    "View_Volume_Group_Disks",
    "Create_Volume_Group_Disk",
    "Update_Volume_Group_Virtual_Disks",
    "View_Volume_Group_iSCSI_Attachments",
    "Attach_Volume_Group_To_External_iSCSI_Client",
    "Detach_Volume_Group_From_External_iSCSI_Client",
    "View_Volume_Group_VM_Attachments",
    "Attach_Volume_Group_To_AHV_VM",
    "Detach_Volume_Group_From_AHV_VM",
    "View_File_Server",
    "View_File_Server_Share",
    "Create_File_Server_Share",
    "Update_File_Server_Share",
    "Delete_File_Server_Share",
    "Clone_File_Server_Share",
    "View_Snapshot_File_server_Share", # note weird case
    "Create_File_Server_Share_Snapshot",
    "Delete_Snapshot_File_server_Share", # note weird case
    "View_Project"
  ]

  csi_operations_pc76 = [
    "Get_Cluster_Network_Segment",
    "View_Resource_Groups"
  ]

  # Effective operation lists: the PC 7.6+ operations are only included when
  # var.enable_pc76_operations is true, as they do not exist on earlier versions.
  nkp_role_operations = distinct(concat(
    local.nkp_operations,
    var.enable_pc76_operations ? local.nkp_operations_pc76 : [],
  ))

  csi_role_operations = distinct(concat(
    local.csi_operations,
    var.enable_pc76_operations ? local.csi_operations_pc76 : [],
  ))
}

data "nutanix_operations_v2" "nkp" {
  for_each = toset(local.nkp_role_operations)
  filter   = "displayName eq '${each.value}'"
}

data "nutanix_operations_v2" "csi" {
  for_each = toset(local.csi_role_operations)
  filter   = "displayName eq '${each.value}'"
}
