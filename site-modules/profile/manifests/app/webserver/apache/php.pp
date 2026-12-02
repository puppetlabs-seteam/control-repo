class profile::app::webserver::apache::php {
  if $facts['os']['family'] == 'RedHat' and versioncmp($facts['os']['release']['major'], '8') >= 0 {
    # RHEL9 (technically 8...) and above don't use mod_php
  } elsif $facts['os']['name'] == 'Ubuntu' and versioncmp($facts['os']['release']['major'], '24.04') >= 0 {
    # Ubuntu 24.04 and above don't use mod_php
  } else {
    include ::apache::mod::php
  }
}
