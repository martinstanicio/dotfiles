{...}: {
  i18n = {
    defaultLocale = "en_US.UTF-8";

    extraLocaleSettings = {
      LC_TIME = "es_AR.UTF-8";
      LC_MONETARY = "es_AR.UTF-8";
      LC_NUMERIC = "es_AR.UTF-8";
      LC_MEASUREMENT = "es_AR.UTF-8";
      LC_PAPER = "es_AR.UTF-8";
    };
  };

  time.timeZone = "America/Argentina/Buenos_Aires";
}
