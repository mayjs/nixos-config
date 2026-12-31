{
  pkgs,
  config,
  utils,
  ...
}: {
  # Fingerprint reader 06cb:009a (unsupported by libfprint); enroll with `fprintd-enroll`
  services.python-validity.enable = true;
  services.open-fprintd.enable = true;

  # The 0.7 tag still declares version 0.6 in setup.py, which nixpkgs' metadata check rejects
  nixpkgs.overlays = [
    (final: prev: {
      open-fprintd = prev.open-fprintd.overridePythonAttrs {dontCheckPythonMetadata = true;};
    })
  ];

  # open-fprintd forces services.fprintd.enable = false, so nixpkgs' GDM module skips its
  # gdm-fingerprint PAM service. GNOME's login and lock screen need it; mirrors the upstream definition.
  security.pam.services.gdm-fingerprint = {
    useDefaultRules = false;
    rules = {
      auth = utils.pam.autoOrderRules [
        {
          name = "shells";
          control = "required";
          modulePath = "${config.security.pam.package}/lib/security/pam_shells.so";
        }
        {
          name = "nologin";
          control = "requisite";
          modulePath = "${config.security.pam.package}/lib/security/pam_nologin.so";
        }
        {
          name = "fprintd";
          control = "required";
          modulePath = "${pkgs.fprintd}/lib/security/pam_fprintd.so";
        }
        {
          name = "env";
          control = "required";
          modulePath = "${config.security.pam.package}/lib/security/pam_env.so";
          settings.conffile = "/etc/pam/environment";
          settings.readenv = 0;
        }
      ];
      account = utils.pam.autoOrderRules [
        {
          name = "login";
          control = "include";
          modulePath = "login";
        }
      ];
      password = utils.pam.autoOrderRules [
        {
          name = "deny";
          control = "required";
          modulePath = "${config.security.pam.package}/lib/security/pam_deny.so";
        }
      ];
      session = utils.pam.autoOrderRules [
        {
          name = "login";
          control = "include";
          modulePath = "login";
        }
      ];
    };
  };

  # Fingerprint as a "sufficient" alternative; falls back to the password prompt
  security.pam.services.sudo.fprintAuth = true;
  security.pam.services.polkit-1.fprintAuth = true;
  # niri session: DMS greeter (greetd) and DMS lock screen (falls back to the login service)
  security.pam.services.greetd.fprintAuth = true;
  security.pam.services.login.fprintAuth = true;
}
