{
  config,
  lib,
  ...
} : {

    file.".local/share/orca/user-settings.conf" = ''
      {
          "general": {
              "orcaModifierKeys": [
                  "Insert",
                  "KP_Insert"
              ],
              "enableSpeech": true,
              "onlySpeakDisplayedText": false,
              "speechServerFactory": "speechdispatcherfactory",
              "speechServerInfo": null,
              "voices": {
                  "default": {
                      "established": false
                  },
                  "uppercase": {
                      "average-pitch": 7.0
                  },
                  "hyperlink": {
                      "established": false
                  },
                  "system": {
                      "established": false
                  }
              },
              "speechVerbosityLevel": 1,
              "readFullRowInGUITable": true,
              "readFullRowInDocumentTable": true,
              "readFullRowInSpreadSheet": false,
              "enableSpeechIndentation": false,
              "enableEchoByCharacter": false,
              "enableEchoByWord": false,
              "enableEchoBySentence": false,
              "enableKeyEcho": true,
              "enableAlphabeticKeys": true,
              "enableNumericKeys": true,
              "enablePunctuationKeys": true,
              "enableSpace": true,
              "enableModifierKeys": true,
              "enableFunctionKeys": true,
              "enableActionKeys": true,
              "enableNavigationKeys": false,
              "enableDiacriticalKeys": false,
              "enablePauseBreaks": true,
              "enableTutorialMessages": false,
              "enableMnemonicSpeaking": false,
              "enablePositionSpeaking": false,
              "enableBraille": true,
              "enableBrailleContext": true,
              "disableBrailleEOL": false,
              "brailleVerbosityLevel": 1,
              "brailleRolenameStyle": 1,
              "brailleSelectorIndicator": 192,
              "brailleLinkIndicator": 192,
              "enableSound": true,
              "soundVolume": 0.5,
              "playSoundForRole": false,
              "playSoundForState": false,
              "playSoundForPositionInSet": false,
              "playSoundForValue": false,
              "verbalizePunctuationStyle": 1,
              "presentToolTips": false,
              "sayAllStyle": 1,
              "keyboardLayout": 1,
              "speakBlankLines": true,
              "speakMultiCaseStringsAsWords": false,
              "speakNumbersAsDigits": false,
              "speakMisspelledIndicator": true,
              "enabledSpokenTextAttributes": "size:; family-name:; weight:400; indent:0; underline:none; strikethrough:false; justification:left; style:normal; paragraph-style:; text-spelling:none; fg-color:; bg-color:;",
              "enabledBrailledTextAttributes": "size:; family-name:; weight:400; indent:0; underline:none; strikethrough:false; justification:left; style:normal; text-spelling:none;",
              "textAttributesBrailleIndicator": 0,
              "profile": [
                  "Default",
                  "default"
              ],
              "speakProgressBarUpdates": true,
              "brailleProgressBarUpdates": false,
              "beepProgressBarUpdates": false,
              "progressBarUpdateInterval": 10,
              "progressBarVerbosity": 1,
              "ignoreStatusBarProgressBars": true,
              "enableBrailleWordWrap": false,
              "enableContractedBraille": false,
              "brailleContractionTable": "",
              "enableMouseReview": false,
              "speakCellCoordinates": true,
              "speakSpreadsheetCoordinates": true,
              "alwaysSpeakSelectedSpreadsheetRange": false,
              "speakCellSpan": true,
              "speakCellHeaders": true,
              "skipBlankCells": false,
              "largeObjectTextLength": 75,
              "structuralNavigationEnabled": true,
              "wrappedStructuralNavigation": true,
              "chatMessageVerbosity": 0,
              "chatSpeakRoomName": false,
              "chatAnnounceBuddyTyping": false,
              "chatRoomHistories": false,
              "enableFlashMessages": true,
              "brailleFlashTime": 5000,
              "flashIsPersistent": false,
              "flashIsDetailed": true,
              "messagesAreDetailed": true,
              "presentDateFormat": "%x",
              "presentTimeFormat": "%X",
              "activeProfile": [
                  "Default",
                  "default"
              ],
              "startingProfile": [
                  "Default",
                  "default"
              ],
              "spellcheckSpellError": true,
              "spellcheckSpellSuggestion": true,
              "spellcheckPresentContext": true,
              "useColorNames": true,
              "capitalizationStyle": "none",
              "findResultsVerbosity": 2,
              "findResultsMinimumLength": 4,
              "structNavTriggersFocusMode": false,
              "caretNavTriggersFocusMode": false,
              "layoutMode": true,
              "nativeNavTriggersFocusMode": true,
              "rewindAndFastForwardInSayAll": false,
              "structNavInSayAll": false,
              "speakDescription": true,
              "speakContextBlockquote": true,
              "speakContextPanel": true,
              "speakContextLandmark": true,
              "speakContextNonLandmarkForm": true,
              "speakContextList": true,
              "speakContextTable": true,
              "sayAllContextBlockquote": true,
              "sayAllContextPanel": true,
              "sayAllContextLandmark": true,
              "sayAllContextNonLandmarkForm": true,
              "sayAllContextList": true,
              "sayAllContextTable": true
          },
          "profiles": {
              "default": {
                  "speechServerFactory": "orca.speechdispatcherfactory",
                  "speechServerInfo": [
                      "pico",
                      "pico"
                  ],
                  "voices": {
                      "default": {
                          "established": true,
                          "rate": 79.0,
                          "average-pitch": 4.7,
                          "gain": 10.0,
                          "family": {
                              "name": "Standardr\u00f6st f\u00f6r pico",
                              "lang": "sv",
                              "dialect": "SE",
                              "variant": null
                          }
                      },
                      "uppercase": {
                          "average-pitch": 7.0,
                          "established": true,
                          "family": {
                              "name": "Standardr\u00f6st f\u00f6r flite",
                              "lang": "sv",
                              "dialect": "SE",
                              "variant": null
                          }
                      },
                      "hyperlink": {
                          "established": true,
                          "average-pitch": 4.7
                      },
                      "system": {
                          "established": true,
                          "family": {
                              "name": "Standardr\u00f6st f\u00f6r espeak-ng-mbrola",
                              "lang": "sv",
                              "dialect": "",
                              "variant": null
                          },
                          "average-pitch": 4.7
                      }
                  },
                  "speechVerbosityLevel": 0,
                  "readFullRowInDocumentTable": false,
                  "enableTutorialMessages": false,
                  "enableBrailleContext": true,
                  "verbalizePunctuationStyle": 0,
                  "presentToolTips": true,
                  "speakBlankLines": false,
                  "speakMultiCaseStringsAsWords": false,
                  "profile": [
                      "Default",
                      "default"
                  ],
                  "brailleContractionTable": "/nix/store/5525aj0shxrbsl13nqfxlhrw4dhyw5wl-liblouis-3.31.0/share/liblouis/tables/hu-hu-comp8.ctb",
                  "enableMouseReview": true,
                  "capitalizationStyle": "icon",
                  "pronunciations": {},
                  "keybindings": {}
              }
          },
          "pronunciations": {},
          "keybindings": {}
      }

    '';}
