### AnyKernel3 Ramdisk Mod Script
## BakaSU 35337 + SUSFS v2.4.0 Built-In Kernel for vivo iQOO Neo8 (PD2301 / V2301A)

### AnyKernel setup
# global properties
properties() { '
kernel.string=BakaSU 35337 + SUSFS v2.4.0 Built-In Kernel Linux 5.10.246-gki-g8c3d0d7851ff for vivo iQOO Neo8 (PD2301 / V2301A)
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=PD2301
device.name2=PD2301A
device.name3=V2301A
device.name4=
device.name5=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties


### AnyKernel install
## boot files attributes
boot_attributes() {
set_perm_recursive 0 0 755 644 $RAMDISK/*;
set_perm_recursive 0 0 750 750 $RAMDISK/init* $RAMDISK/sbin;
} # end attributes

# boot shell variables
BLOCK=boot;
IS_SLOT_DEVICE=auto;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh;

# boot install: kernel only (stock ramdisk stays untouched)
split_boot;
flash_boot;
## end boot install
