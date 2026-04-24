(use-modules (gnu) (gnu system nss))
(use-service-modules desktop networking)
(use-package-modules certs xfce fonts gnuzilla)

(operating-system
  (host-name "guix")
  (timezone "Africa/Cairo")
  (locale "en_US.utf8")

  (bootloader (bootloader-configuration
                (bootloader grub-efi-bootloader)
                (targets '("/boot/efi"))))

  (file-systems (append
                  (list (file-system
                          (device "/dev/sda4")
                          (mount-point "/")
                          (type "btrfs")
                          (options "subvol=root"))
                        (file-system
                          (device "/dev/sda1")
                          (mount-point "/boot/efi")
                          (type "vfat")))
                  %base-file-systems))

  (users (cons (user-account
                 (name "ahmed")
                 (comment "linux pro")
                 (group "users")
                 (supplementary-groups '("wheel" "netdev" "audio" "video")))
               %base-user-accounts))

  (packages (append (list
                      xfce
                      xfce4-terminal
                      xfce4-whiskermenu-plugin
                      xfce4-battery-plugin
                      thunar
                      icecat)
                    %base-packages))

  (services (append (list (service xfce-desktop-service-type))
                    %desktop-services)))