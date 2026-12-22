# Prototype:
- replace the experimental recipient-change hook with
  `compose.onComposeDetailsChanged`
- remove the `strict_max_version` limit and redundant `_dev.xpi` package

# v2.6.11:
- fix lifecycle issues of onRecipientsChanged

# v2.6.10:
- strict_max_version increased to 162.*

# v2.6.9:
- strict_max_version increased to 159.*

# v2.6.8:
- strict_max_version increased to 156.*

# v2.6.7:
- strict_max_version increased to 153.*

# v2.6.6:
- strict_max_version increased to 150.*

# v2.6.5:
- strict_max_version increased to 148.*

# v2.6.4:
- remove defaults from settings before writing to storage

# v2.6.3:
- strict_max_version changed to 140.*

# v2.6.2:
- strict_max_version increased to 141.*

# v2.6.1:
- strict_max_version increased to 138.*

# v2.6.0:
- fix support for Thunderbird version 136

# v2.5.3:
- use the original author for detection in forwarded messages

# v2.5.2:
- strict_max_version increased to 134.*
- add catch-all server support (use found matching address instead of an identity configured in Thunderbird)
- add mailinglist match feature
- revert configuration shortcut icon to SVG graphics
- minor bugfixes
- documentation updates (including a flowchart for the procedure, how the add-on determines the "from" address)

# v2.4.1:
- strict_max_version increased to 128.*

# v2.4.0:
- add adressbook match feature
- correct case insensitivity
- fix config page width adjustments
- strict_max_version increased to 126.*

# v2.3.2:
- use async / await where possible
- some lint warnings addressed (comma, semicolon placement)

# v2.3.1:
- fix issue with popup dialog on wrong display with multi-monitor setup
- fix issue after closing addon configuration tab
- add eslint.rc
- change German locales to use spelling "E-Mail"
- Thunderbird version 115 support
- remove no longer needed experiment APIs (still one remains)
- convert "var" to "let" where appropiate
- use template literals instead of string concatenation
- use "messenger" instead of "browser" as root for extension APIs
- remove configuration migration from version 1 addon
- allow changing sender identity during adding of recipients even if 
  sender identity was already changed by the addon when a "reply-to" 
  window was opened

# v2.2.1:
- add configuration shortcut icon to toolbar
- advanced SMTP header field configuration
- remove found identity from To and cc

# v2.1.1:
- min. version setting 91.3.1 is not valid, so chose 91.0
- some minor bugs fixed

# v2.1.0:
- support Thunderbird 102 (max. version setting 91.\* > 102.\*)
- use new API "relatedMessageId" to identify e.g. the message we reply-to.
  This is used to find the original recipients. Before, we used some heuristic
  correlation via subject content, which especially failed with UTF-8
  characters in the subject.
- some dialogs improved
- more language translations

# v2.0.1:
- initial version for Thunderbird >67 support
