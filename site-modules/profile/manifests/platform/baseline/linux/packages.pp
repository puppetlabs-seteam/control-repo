# @summary This profile installs unzip and git as part of the Linux baseline
#
# @param pkgs
#   Packages the baseline installs.
# @param sce_linux_pkgs
#   Packages that sce_linux declares itself (as plain package resources). The
#   baseline skips these when the sce_linux class is in the catalog, and installs
#   them itself otherwise. Classes assigned by the node classifier are added to the
#   catalog before any class is evaluated, so defined(Class['sce_linux']) does not
#   depend on whether the baseline or sce_linux is evaluated first.
class profile::platform::baseline::linux::packages (
  Array[String] $pkgs,
  Array[String] $sce_linux_pkgs = ['cron'],
){

  if $facts['os']['family'] == 'RedHat' {
    include ::epel
  }

  $baseline_pkgs = defined(Class['sce_linux']) ? {
    true    => $pkgs - $sce_linux_pkgs,
    default => $pkgs,
  }

  ensure_packages($baseline_pkgs, {ensure => installed})

  if defined(Class['servicenow_cmdb_integration']) {
    unless getvar('trusted.external.servicenow.u_enforced_packages').empty {
      $packages = parsejson($trusted['external']['servicenow']['u_enforced_packages'])
      $packages.each |$package,$ensure|{
        package { $package:
          ensure => $ensure
        }
      }
    }
  }
}
