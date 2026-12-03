{ pkgs, ... } :

{
  # Install firefox.
  # TODO: search for the "minimal" config for firefox on my main PC and use that
  programs.firefox = {
    enable = true;

    languagePacks = [ "en-GB" ];

    preferences = {
      # some stupid experiment
      "browser.mini-window.enabled" = false;

      # the new sidebar revamp which I do not want
      "sidebar.revamp" = false;
      "sidebar.verticalTabs" = false;

      # no AI baked into my browser pls
      "browser.ml.chat.enabled" = false;
      "browser.ml.chat.sidebar" = false;
      "browser.ml.chat.shortcuts" = false;
      "browser.ml.chat.menu" = false;
      "browser.ml.chat.page" = false;

      # hide the "Inspect Accessibility Properties" option from the right click
      # menu. This is clutter which starts showing up after you open the dev
      # console for the first time. I would prefer to not have this option in
      # such an easy to click spot, when I have never used it before.
      "devtools.accessibility.enabled" = false;

      # Real English everywhere
      "intl.locale.requested" = "en-GB";
      "intl.accept_languages" = "en-GB, en";
      "spellchecker.dictionary_path" = "${pkgs.hunspellDicts.en_GB-ise}/share/hunspell";
      "spellchecker.dictionary" = "en-GB";
    };

    policies = {
      DisableTelemetry = true;
      DisablePocket = true;

      DisableFirefoxAccounts = true;

      # disable the password manager and related functions
      PasswordManagerEnabled = false;
      OfferToSaveLogins = false;
      AutofillCreditCardEnabled = false;
      AutofillAddressEnabled = false;

      RequestedLocales = [ "en-GB" ];
    };
  };
}
