;; -*- mode: text; coding: utf-8 -*-
;;
;; Ported from the generated TeXInput.ahk script for AutoHotkey v2.
;;
;; Writing LaTeX glyphs with 
;; AutoHotKey (unicode versions only)
;;
;; Character table based on emacs quail package: 
;;   `TeX'.
;;
;; In emacs use `M-X set-input-method TeX' if you need the original 
;; (and more powerful) functionality.
;; 
;; The hotstrings are case sensitive (`C' option)
;; 
;; In GTK-Applications, the shortcut `C-S-u' followed by the hexadecimal
;; unicode ID can be used, while standard Alt+Numpad combinations 
;; fail, which is reflected in separate hotstrings.
;; 
;; Hotstrings are enabled on startup. Ctrl+Alt+Shift+U toggles them.
;;
;;

#Requires AutoHotkey v2.0
#SingleInstance Force
#Hotstring EndChars `n `t
#Hotstring C O ?

; Match Emacs and Gedit anywhere in the active title, ignoring case.
SetTitleMatchMode("RegEx")

; Enable this if you want these hotstrings in Emacs instead of using its TeX input method.
EmacsEnabled := false

Suspend(true)

#SuspendExempt
!^+u:: {
    Suspend(-1)
    ToolTip(A_IsSuspended ? "TeX input disabled" : "TeX input enabled")
    SetTimer(ToolTip, -1200)
}
#SuspendExempt False

;; ========= TABLE OF SYMBOLS ========================================
;; 
;;  [   U005B     91  \lbrack              LEFT SQUARE BRACKET
;;  \   U005C     92  \\                   REVERSE SOLIDUS
;;  \   U005C     92  \backslash           REVERSE SOLIDUS
;;  ]   U005D     93  \rbrack              RIGHT SQUARE BRACKET
;;  {   U007B    123  \lbrace              LEFT CURLY BRACKET
;;  |   U007C    124  \vert                VERTICAL LINE
;;  }   U007D    125  \rbrace              RIGHT CURLY BRACKET
;;  ¡   U00A1    161  !`                   INVERTED EXCLAMATION MARK
;;  ¢   U00A2    162  \cent                CENT SIGN
;;  £   U00A3    163  \pound               POUND SIGN
;;  £   U00A3    163  \pounds              POUND SIGN
;;  ¤   U00A4    164  \currency            CURRENCY SIGN
;;  ¥   U00A5    165  \yen                 YEN SIGN
;;  §   U00A7    167  \S                   SECTION SIGN
;;  §   U00A7    167  \section             SECTION SIGN
;;  ¨   U00A8    168  \"{}                 DIAERESIS
;;  ©   U00A9    169  \copyright           COPYRIGHT SIGN
;;  ª   U00AA    170  $^a$                 FEMININE ORDINAL INDICATOR
;;  ª   U00AA    170  \ordfeminine         FEMININE ORDINAL INDICATOR
;;  «   U00AB    171  \"<                  LEFT-POINTING DOUBLE ANGLE QUOTATION MARK
;;  «   U00AB    171  \flqq                LEFT-POINTING DOUBLE ANGLE QUOTATION MARK
;;  ¬   U00AC    172  \lnot                NOT SIGN
;;  ¬   U00AC    172  \neg                 NOT SIGN
;;  ­   U00AD    173  \-                   SOFT HYPHEN
;;  ®   U00AE    174  \circledR            REGISTERED SIGN
;;  ®   U00AE    174  \registered          REGISTERED SIGN
;;  ¯   U00AF    175  \={}                 MACRON
;;  °   U00B0    176  \degree              DEGREE SIGN
;;  ±   U00B1    177  $\pm$                PLUS-MINUS SIGN
;;  ±   U00B1    177  \pm                  PLUS-MINUS SIGN
;;  ²   U00B2    178  $^2$                 SUPERSCRIPT TWO
;;  ²   U00B2    178  ^2                   SUPERSCRIPT TWO
;;  ³   U00B3    179  $^3$                 SUPERSCRIPT THREE
;;  ³   U00B3    179  ^3                   SUPERSCRIPT THREE
;;  ´   U00B4    180  \'{}                 ACUTE ACCENT
;;  µ   U00B5    181  \micro               MICRO SIGN
;;  µ   U00B5    181  \textmu              MICRO SIGN
;;  ¶   U00B6    182  \P                   PILCROW SIGN
;;  ¶   U00B6    182  \paragraph           PILCROW SIGN
;;  ¶   U00B6    182  \pilcrow             PILCROW SIGN
;;  ·   U00B7    183  $\cdot$              MIDDLE DOT
;;  ·   U00B7    183  \cdot                MIDDLE DOT
;;  ·   U00B7    183  \centerdot           MIDDLE DOT
;;  ¸   U00B8    184  \c{}                 CEDILLA
;;  ¹   U00B9    185  $^1$                 SUPERSCRIPT ONE
;;  ¹   U00B9    185  ^1                   SUPERSCRIPT ONE
;;  º   U00BA    186  $^o$                 MASCULINE ORDINAL INDICATOR
;;  º   U00BA    186  \ordmasculine        MASCULINE ORDINAL INDICATOR
;;  º   U00BA    186  ^o_                  MASCULINE ORDINAL INDICATOR
;;  »   U00BB    187  \">                  RIGHT-POINTING DOUBLE ANGLE QUOTATION MARK
;;  »   U00BB    187  \frqq                RIGHT-POINTING DOUBLE ANGLE QUOTATION MARK
;;  ¼   U00BC    188  \frac14              VULGAR FRACTION ONE QUARTER
;;  ½   U00BD    189  \frac12              VULGAR FRACTION ONE HALF
;;  ¾   U00BE    190  \frac34              VULGAR FRACTION THREE QUARTERS
;;  ¿   U00BF    191  ?`                   INVERTED QUESTION MARK
;;  À   U00C0    192  \`A                  LATIN CAPITAL LETTER A WITH GRAVE
;;  À   U00C0    192  \`{A}                LATIN CAPITAL LETTER A WITH GRAVE
;;  Á   U00C1    193  \'A                  LATIN CAPITAL LETTER A WITH ACUTE
;;  Á   U00C1    193  \'{A}                LATIN CAPITAL LETTER A WITH ACUTE
;;  Â   U00C2    194  \^A                  LATIN CAPITAL LETTER A WITH CIRCUMFLEX
;;  Â   U00C2    194  \^{A}                LATIN CAPITAL LETTER A WITH CIRCUMFLEX
;;  Ã   U00C3    195  \~A                  LATIN CAPITAL LETTER A WITH TILDE
;;  Ã   U00C3    195  \~{A}                LATIN CAPITAL LETTER A WITH TILDE
;;  Ä   U00C4    196  \"A                  LATIN CAPITAL LETTER A WITH DIAERESIS
;;  Ä   U00C4    196  \"{A}                LATIN CAPITAL LETTER A WITH DIAERESIS
;;  Å   U00C5    197  \AA                  LATIN CAPITAL LETTER A WITH RING ABOVE
;;  Æ   U00C6    198  \AE                  LATIN CAPITAL LETTER AE
;;  Ç   U00C7    199  \cC                  LATIN CAPITAL LETTER C WITH CEDILLA
;;  Ç   U00C7    199  \c{C}                LATIN CAPITAL LETTER C WITH CEDILLA
;;  È   U00C8    200  \`E                  LATIN CAPITAL LETTER E WITH GRAVE
;;  È   U00C8    200  \`{E}                LATIN CAPITAL LETTER E WITH GRAVE
;;  É   U00C9    201  \'E                  LATIN CAPITAL LETTER E WITH ACUTE
;;  É   U00C9    201  \'{E}                LATIN CAPITAL LETTER E WITH ACUTE
;;  Ê   U00CA    202  \^E                  LATIN CAPITAL LETTER E WITH CIRCUMFLEX
;;  Ê   U00CA    202  \^{E}                LATIN CAPITAL LETTER E WITH CIRCUMFLEX
;;  Ë   U00CB    203  \"E                  LATIN CAPITAL LETTER E WITH DIAERESIS
;;  Ë   U00CB    203  \"{E}                LATIN CAPITAL LETTER E WITH DIAERESIS
;;  Ì   U00CC    204  \`I                  LATIN CAPITAL LETTER I WITH GRAVE
;;  Ì   U00CC    204  \`{I}                LATIN CAPITAL LETTER I WITH GRAVE
;;  Í   U00CD    205  \'I                  LATIN CAPITAL LETTER I WITH ACUTE
;;  Í   U00CD    205  \'{I}                LATIN CAPITAL LETTER I WITH ACUTE
;;  Î   U00CE    206  \^I                  LATIN CAPITAL LETTER I WITH CIRCUMFLEX
;;  Î   U00CE    206  \^{I}                LATIN CAPITAL LETTER I WITH CIRCUMFLEX
;;  Ï   U00CF    207  \"I                  LATIN CAPITAL LETTER I WITH DIAERESIS
;;  Ï   U00CF    207  \"{I}                LATIN CAPITAL LETTER I WITH DIAERESIS
;;  Ð   U00D0    208  \DH                  LATIN CAPITAL LETTER ETH
;;  Ñ   U00D1    209  \~N                  LATIN CAPITAL LETTER N WITH TILDE
;;  Ñ   U00D1    209  \~{N}                LATIN CAPITAL LETTER N WITH TILDE
;;  Ò   U00D2    210  \`O                  LATIN CAPITAL LETTER O WITH GRAVE
;;  Ò   U00D2    210  \`{O}                LATIN CAPITAL LETTER O WITH GRAVE
;;  Ó   U00D3    211  \'O                  LATIN CAPITAL LETTER O WITH ACUTE
;;  Ó   U00D3    211  \'{O}                LATIN CAPITAL LETTER O WITH ACUTE
;;  Ô   U00D4    212  \^O                  LATIN CAPITAL LETTER O WITH CIRCUMFLEX
;;  Ô   U00D4    212  \^{O}                LATIN CAPITAL LETTER O WITH CIRCUMFLEX
;;  Õ   U00D5    213  \~O                  LATIN CAPITAL LETTER O WITH TILDE
;;  Õ   U00D5    213  \~{O}                LATIN CAPITAL LETTER O WITH TILDE
;;  Ö   U00D6    214  \"O                  LATIN CAPITAL LETTER O WITH DIAERESIS
;;  Ö   U00D6    214  \"{O}                LATIN CAPITAL LETTER O WITH DIAERESIS
;;  ×   U00D7    215  $\times$             MULTIPLICATION SIGN
;;  ×   U00D7    215  \multiplication      MULTIPLICATION SIGN
;;  ×   U00D7    215  \times               MULTIPLICATION SIGN
;;  Ø   U00D8    216  \O                   LATIN CAPITAL LETTER O WITH STROKE
;;  Ù   U00D9    217  \`U                  LATIN CAPITAL LETTER U WITH GRAVE
;;  Ù   U00D9    217  \`{U}                LATIN CAPITAL LETTER U WITH GRAVE
;;  Ú   U00DA    218  \'U                  LATIN CAPITAL LETTER U WITH ACUTE
;;  Ú   U00DA    218  \'{U}                LATIN CAPITAL LETTER U WITH ACUTE
;;  Û   U00DB    219  \^U                  LATIN CAPITAL LETTER U WITH CIRCUMFLEX
;;  Û   U00DB    219  \^{U}                LATIN CAPITAL LETTER U WITH CIRCUMFLEX
;;  Ü   U00DC    220  \"U                  LATIN CAPITAL LETTER U WITH DIAERESIS
;;  Ü   U00DC    220  \"{U}                LATIN CAPITAL LETTER U WITH DIAERESIS
;;  Ý   U00DD    221  \'Y                  LATIN CAPITAL LETTER Y WITH ACUTE
;;  Ý   U00DD    221  \'{Y}                LATIN CAPITAL LETTER Y WITH ACUTE
;;  Þ   U00DE    222  \TH                  LATIN CAPITAL LETTER THORN
;;  ß   U00DF    223  \ss                  LATIN SMALL LETTER SHARP S
;;  à   U00E0    224  \`a                  LATIN SMALL LETTER A WITH GRAVE
;;  à   U00E0    224  \`{a}                LATIN SMALL LETTER A WITH GRAVE
;;  á   U00E1    225  \'a                  LATIN SMALL LETTER A WITH ACUTE
;;  á   U00E1    225  \'{a}                LATIN SMALL LETTER A WITH ACUTE
;;  â   U00E2    226  \^a                  LATIN SMALL LETTER A WITH CIRCUMFLEX
;;  â   U00E2    226  \^{a}                LATIN SMALL LETTER A WITH CIRCUMFLEX
;;  ã   U00E3    227  \~a                  LATIN SMALL LETTER A WITH TILDE
;;  ã   U00E3    227  \~{a}                LATIN SMALL LETTER A WITH TILDE
;;  ä   U00E4    228  \"a                  LATIN SMALL LETTER A WITH DIAERESIS
;;  ä   U00E4    228  \"{a}                LATIN SMALL LETTER A WITH DIAERESIS
;;  å   U00E5    229  \aa                  LATIN SMALL LETTER A WITH RING ABOVE
;;  æ   U00E6    230  \ae                  LATIN SMALL LETTER AE
;;  ç   U00E7    231  \cc                  LATIN SMALL LETTER C WITH CEDILLA
;;  ç   U00E7    231  \c{c}                LATIN SMALL LETTER C WITH CEDILLA
;;  è   U00E8    232  \`e                  LATIN SMALL LETTER E WITH GRAVE
;;  è   U00E8    232  \`{e}                LATIN SMALL LETTER E WITH GRAVE
;;  é   U00E9    233  \'e                  LATIN SMALL LETTER E WITH ACUTE
;;  é   U00E9    233  \'{e}                LATIN SMALL LETTER E WITH ACUTE
;;  ê   U00EA    234  \^e                  LATIN SMALL LETTER E WITH CIRCUMFLEX
;;  ê   U00EA    234  \^{e}                LATIN SMALL LETTER E WITH CIRCUMFLEX
;;  ë   U00EB    235  \"e                  LATIN SMALL LETTER E WITH DIAERESIS
;;  ë   U00EB    235  \"{e}                LATIN SMALL LETTER E WITH DIAERESIS
;;  ì   U00EC    236  \`i                  LATIN SMALL LETTER I WITH GRAVE
;;  ì   U00EC    236  \`{i}                LATIN SMALL LETTER I WITH GRAVE
;;  í   U00ED    237  \'i                  LATIN SMALL LETTER I WITH ACUTE
;;  í   U00ED    237  \'{i}                LATIN SMALL LETTER I WITH ACUTE
;;  î   U00EE    238  \^i                  LATIN SMALL LETTER I WITH CIRCUMFLEX
;;  î   U00EE    238  \^{i}                LATIN SMALL LETTER I WITH CIRCUMFLEX
;;  ï   U00EF    239  \"i                  LATIN SMALL LETTER I WITH DIAERESIS
;;  ï   U00EF    239  \"{i}                LATIN SMALL LETTER I WITH DIAERESIS
;;  ð   U00F0    240  \dh                  LATIN SMALL LETTER ETH
;;  ñ   U00F1    241  \~n                  LATIN SMALL LETTER N WITH TILDE
;;  ñ   U00F1    241  \~{n}                LATIN SMALL LETTER N WITH TILDE
;;  ò   U00F2    242  \`o                  LATIN SMALL LETTER O WITH GRAVE
;;  ò   U00F2    242  \`{o}                LATIN SMALL LETTER O WITH GRAVE
;;  ó   U00F3    243  \'o                  LATIN SMALL LETTER O WITH ACUTE
;;  ó   U00F3    243  \'{o}                LATIN SMALL LETTER O WITH ACUTE
;;  ô   U00F4    244  \^o                  LATIN SMALL LETTER O WITH CIRCUMFLEX
;;  ô   U00F4    244  \^{o}                LATIN SMALL LETTER O WITH CIRCUMFLEX
;;  õ   U00F5    245  \~o                  LATIN SMALL LETTER O WITH TILDE
;;  õ   U00F5    245  \~{o}                LATIN SMALL LETTER O WITH TILDE
;;  ö   U00F6    246  \"o                  LATIN SMALL LETTER O WITH DIAERESIS
;;  ö   U00F6    246  \"{o}                LATIN SMALL LETTER O WITH DIAERESIS
;;  ÷   U00F7    247  $\div$               DIVISION SIGN
;;  ÷   U00F7    247  \div                 DIVISION SIGN
;;  ÷   U00F7    247  \division            DIVISION SIGN
;;  ø   U00F8    248  \o                   LATIN SMALL LETTER O WITH STROKE
;;  ù   U00F9    249  \`u                  LATIN SMALL LETTER U WITH GRAVE
;;  ù   U00F9    249  \`{u}                LATIN SMALL LETTER U WITH GRAVE
;;  ú   U00FA    250  \'u                  LATIN SMALL LETTER U WITH ACUTE
;;  ú   U00FA    250  \'{u}                LATIN SMALL LETTER U WITH ACUTE
;;  û   U00FB    251  \^u                  LATIN SMALL LETTER U WITH CIRCUMFLEX
;;  û   U00FB    251  \^{u}                LATIN SMALL LETTER U WITH CIRCUMFLEX
;;  ü   U00FC    252  \"u                  LATIN SMALL LETTER U WITH DIAERESIS
;;  ü   U00FC    252  \"{u}                LATIN SMALL LETTER U WITH DIAERESIS
;;  ý   U00FD    253  \'y                  LATIN SMALL LETTER Y WITH ACUTE
;;  ý   U00FD    253  \'{y}                LATIN SMALL LETTER Y WITH ACUTE
;;  þ   U00FE    254  \th                  LATIN SMALL LETTER THORN
;;  ÿ   U00FF    255  \"y                  LATIN SMALL LETTER Y WITH DIAERESIS
;;  ÿ   U00FF    255  \"{y}                LATIN SMALL LETTER Y WITH DIAERESIS
;;  Ā   U0100    256  \=A                  LATIN CAPITAL LETTER A WITH MACRON
;;  Ā   U0100    256  \={A}                LATIN CAPITAL LETTER A WITH MACRON
;;  ā   U0101    257  \=a                  LATIN SMALL LETTER A WITH MACRON
;;  ā   U0101    257  \={a}                LATIN SMALL LETTER A WITH MACRON
;;  Ă   U0102    258  \uA                  LATIN CAPITAL LETTER A WITH BREVE
;;  Ă   U0102    258  \u{A}                LATIN CAPITAL LETTER A WITH BREVE
;;  ă   U0103    259  \ua                  LATIN SMALL LETTER A WITH BREVE
;;  ă   U0103    259  \u{a}                LATIN SMALL LETTER A WITH BREVE
;;  Ą   U0104    260  \kA                  LATIN CAPITAL LETTER A WITH OGONEK
;;  Ą   U0104    260  \k{A}                LATIN CAPITAL LETTER A WITH OGONEK
;;  ą   U0105    261  \ka                  LATIN SMALL LETTER A WITH OGONEK
;;  ą   U0105    261  \k{a}                LATIN SMALL LETTER A WITH OGONEK
;;  Ć   U0106    262  \'C                  LATIN CAPITAL LETTER C WITH ACUTE
;;  Ć   U0106    262  \'{C}                LATIN CAPITAL LETTER C WITH ACUTE
;;  ć   U0107    263  \'c                  LATIN SMALL LETTER C WITH ACUTE
;;  ć   U0107    263  \'{c}                LATIN SMALL LETTER C WITH ACUTE
;;  Ĉ   U0108    264  \^C                  LATIN CAPITAL LETTER C WITH CIRCUMFLEX
;;  Ĉ   U0108    264  \^{C}                LATIN CAPITAL LETTER C WITH CIRCUMFLEX
;;  ĉ   U0109    265  \^c                  LATIN SMALL LETTER C WITH CIRCUMFLEX
;;  ĉ   U0109    265  \^{c}                LATIN SMALL LETTER C WITH CIRCUMFLEX
;;  Ċ   U010A    266  \.C                  LATIN CAPITAL LETTER C WITH DOT ABOVE
;;  Ċ   U010A    266  \.{C}                LATIN CAPITAL LETTER C WITH DOT ABOVE
;;  ċ   U010B    267  \.c                  LATIN SMALL LETTER C WITH DOT ABOVE
;;  ċ   U010B    267  \.{c}                LATIN SMALL LETTER C WITH DOT ABOVE
;;  Č   U010C    268  \vC                  LATIN CAPITAL LETTER C WITH CARON
;;  Č   U010C    268  \v{C}                LATIN CAPITAL LETTER C WITH CARON
;;  č   U010D    269  \vc                  LATIN SMALL LETTER C WITH CARON
;;  č   U010D    269  \v{c}                LATIN SMALL LETTER C WITH CARON
;;  Ď   U010E    270  \vD                  LATIN CAPITAL LETTER D WITH CARON
;;  Ď   U010E    270  \v{D}                LATIN CAPITAL LETTER D WITH CARON
;;  ď   U010F    271  \vd                  LATIN SMALL LETTER D WITH CARON
;;  ď   U010F    271  \v{d}                LATIN SMALL LETTER D WITH CARON
;;  Ē   U0112    274  \=E                  LATIN CAPITAL LETTER E WITH MACRON
;;  Ē   U0112    274  \={E}                LATIN CAPITAL LETTER E WITH MACRON
;;  ē   U0113    275  \=e                  LATIN SMALL LETTER E WITH MACRON
;;  ē   U0113    275  \={e}                LATIN SMALL LETTER E WITH MACRON
;;  Ĕ   U0114    276  \uE                  LATIN CAPITAL LETTER E WITH BREVE
;;  Ĕ   U0114    276  \u{E}                LATIN CAPITAL LETTER E WITH BREVE
;;  ĕ   U0115    277  \ue                  LATIN SMALL LETTER E WITH BREVE
;;  ĕ   U0115    277  \u{e}                LATIN SMALL LETTER E WITH BREVE
;;  Ė   U0116    278  \.E                  LATIN CAPITAL LETTER E WITH DOT ABOVE
;;  Ė   U0116    278  \.{E}                LATIN CAPITAL LETTER E WITH DOT ABOVE
;;  ė   U0117    279  \.e                  LATIN SMALL LETTER E WITH DOT ABOVE
;;  ė   U0117    279  \.{e}                LATIN SMALL LETTER E WITH DOT ABOVE
;;  Ę   U0118    280  \kE                  LATIN CAPITAL LETTER E WITH OGONEK
;;  Ę   U0118    280  \k{E}                LATIN CAPITAL LETTER E WITH OGONEK
;;  ę   U0119    281  \ke                  LATIN SMALL LETTER E WITH OGONEK
;;  ę   U0119    281  \k{e}                LATIN SMALL LETTER E WITH OGONEK
;;  Ě   U011A    282  \vE                  LATIN CAPITAL LETTER E WITH CARON
;;  Ě   U011A    282  \v{E}                LATIN CAPITAL LETTER E WITH CARON
;;  ě   U011B    283  \ve                  LATIN SMALL LETTER E WITH CARON
;;  ě   U011B    283  \v{e}                LATIN SMALL LETTER E WITH CARON
;;  Ĝ   U011C    284  \^G                  LATIN CAPITAL LETTER G WITH CIRCUMFLEX
;;  Ĝ   U011C    284  \^{G}                LATIN CAPITAL LETTER G WITH CIRCUMFLEX
;;  ĝ   U011D    285  \^g                  LATIN SMALL LETTER G WITH CIRCUMFLEX
;;  ĝ   U011D    285  \^{g}                LATIN SMALL LETTER G WITH CIRCUMFLEX
;;  Ğ   U011E    286  \uG                  LATIN CAPITAL LETTER G WITH BREVE
;;  Ğ   U011E    286  \u{G}                LATIN CAPITAL LETTER G WITH BREVE
;;  ğ   U011F    287  \ug                  LATIN SMALL LETTER G WITH BREVE
;;  ğ   U011F    287  \u{g}                LATIN SMALL LETTER G WITH BREVE
;;  Ġ   U0120    288  \.G                  LATIN CAPITAL LETTER G WITH DOT ABOVE
;;  Ġ   U0120    288  \.{G}                LATIN CAPITAL LETTER G WITH DOT ABOVE
;;  ġ   U0121    289  \.g                  LATIN SMALL LETTER G WITH DOT ABOVE
;;  ġ   U0121    289  \.{g}                LATIN SMALL LETTER G WITH DOT ABOVE
;;  Ģ   U0122    290  \cG                  LATIN CAPITAL LETTER G WITH CEDILLA
;;  Ģ   U0122    290  \c{G}                LATIN CAPITAL LETTER G WITH CEDILLA
;;  ģ   U0123    291  \cg                  LATIN SMALL LETTER G WITH CEDILLA
;;  ģ   U0123    291  \c{g}                LATIN SMALL LETTER G WITH CEDILLA
;;  Ĥ   U0124    292  \^H                  LATIN CAPITAL LETTER H WITH CIRCUMFLEX
;;  Ĥ   U0124    292  \^{H}                LATIN CAPITAL LETTER H WITH CIRCUMFLEX
;;  ĥ   U0125    293  \^h                  LATIN SMALL LETTER H WITH CIRCUMFLEX
;;  ĥ   U0125    293  \^{h}                LATIN SMALL LETTER H WITH CIRCUMFLEX
;;  Ĩ   U0128    296  \~I                  LATIN CAPITAL LETTER I WITH TILDE
;;  Ĩ   U0128    296  \~{I}                LATIN CAPITAL LETTER I WITH TILDE
;;  ĩ   U0129    297  \~i                  LATIN SMALL LETTER I WITH TILDE
;;  ĩ   U0129    297  \~{\i}               LATIN SMALL LETTER I WITH TILDE
;;  ĩ   U0129    297  \~{i}                LATIN SMALL LETTER I WITH TILDE
;;  Ī   U012A    298  \=I                  LATIN CAPITAL LETTER I WITH MACRON
;;  Ī   U012A    298  \={I}                LATIN CAPITAL LETTER I WITH MACRON
;;  ī   U012B    299  \=i                  LATIN SMALL LETTER I WITH MACRON
;;  ī   U012B    299  \={\i}               LATIN SMALL LETTER I WITH MACRON
;;  ī   U012B    299  \={i}                LATIN SMALL LETTER I WITH MACRON
;;  Ĭ   U012C    300  \uI                  LATIN CAPITAL LETTER I WITH BREVE
;;  Ĭ   U012C    300  \u{I}                LATIN CAPITAL LETTER I WITH BREVE
;;  ĭ   U012D    301  \ui                  LATIN SMALL LETTER I WITH BREVE
;;  ĭ   U012D    301  \u{\i}               LATIN SMALL LETTER I WITH BREVE
;;  ĭ   U012D    301  \u{i}                LATIN SMALL LETTER I WITH BREVE
;;  Į   U012E    302  \kI                  LATIN CAPITAL LETTER I WITH OGONEK
;;  Į   U012E    302  \k{I}                LATIN CAPITAL LETTER I WITH OGONEK
;;  į   U012F    303  \ki                  LATIN SMALL LETTER I WITH OGONEK
;;  į   U012F    303  \k{i}                LATIN SMALL LETTER I WITH OGONEK
;;  İ   U0130    304  \.I                  LATIN CAPITAL LETTER I WITH DOT ABOVE
;;  İ   U0130    304  \.{I}                LATIN CAPITAL LETTER I WITH DOT ABOVE
;;  ı   U0131    305  \i                   LATIN SMALL LETTER DOTLESS I
;;  ı   U0131    305  \imath               LATIN SMALL LETTER DOTLESS I
;;  Ĵ   U0134    308  \^J                  LATIN CAPITAL LETTER J WITH CIRCUMFLEX
;;  Ĵ   U0134    308  \^{J}                LATIN CAPITAL LETTER J WITH CIRCUMFLEX
;;  ĵ   U0135    309  \^j                  LATIN SMALL LETTER J WITH CIRCUMFLEX
;;  ĵ   U0135    309  \^{\j}               LATIN SMALL LETTER J WITH CIRCUMFLEX
;;  ĵ   U0135    309  \^{j}                LATIN SMALL LETTER J WITH CIRCUMFLEX
;;  Ķ   U0136    310  \cK                  LATIN CAPITAL LETTER K WITH CEDILLA
;;  Ķ   U0136    310  \c{K}                LATIN CAPITAL LETTER K WITH CEDILLA
;;  ķ   U0137    311  \ck                  LATIN SMALL LETTER K WITH CEDILLA
;;  ķ   U0137    311  \c{k}                LATIN SMALL LETTER K WITH CEDILLA
;;  Ĺ   U0139    313  \'L                  LATIN CAPITAL LETTER L WITH ACUTE
;;  Ĺ   U0139    313  \'{L}                LATIN CAPITAL LETTER L WITH ACUTE
;;  ĺ   U013A    314  \'l                  LATIN SMALL LETTER L WITH ACUTE
;;  ĺ   U013A    314  \'{l}                LATIN SMALL LETTER L WITH ACUTE
;;  Ļ   U013B    315  \cL                  LATIN CAPITAL LETTER L WITH CEDILLA
;;  Ļ   U013B    315  \c{L}                LATIN CAPITAL LETTER L WITH CEDILLA
;;  ļ   U013C    316  \cl                  LATIN SMALL LETTER L WITH CEDILLA
;;  ļ   U013C    316  \c{l}                LATIN SMALL LETTER L WITH CEDILLA
;;  Ľ   U013D    317  \vL                  LATIN CAPITAL LETTER L WITH CARON
;;  Ľ   U013D    317  \v{L}                LATIN CAPITAL LETTER L WITH CARON
;;  ľ   U013E    318  \vl                  LATIN SMALL LETTER L WITH CARON
;;  ľ   U013E    318  \v{l}                LATIN SMALL LETTER L WITH CARON
;;  Ł   U0141    321  \L                   LATIN CAPITAL LETTER L WITH STROKE
;;  ł   U0142    322  \l                   LATIN SMALL LETTER L WITH STROKE
;;  Ń   U0143    323  \'N                  LATIN CAPITAL LETTER N WITH ACUTE
;;  Ń   U0143    323  \'{N}                LATIN CAPITAL LETTER N WITH ACUTE
;;  ń   U0144    324  \'n                  LATIN SMALL LETTER N WITH ACUTE
;;  ń   U0144    324  \'{n}                LATIN SMALL LETTER N WITH ACUTE
;;  Ņ   U0145    325  \cN                  LATIN CAPITAL LETTER N WITH CEDILLA
;;  Ņ   U0145    325  \c{N}                LATIN CAPITAL LETTER N WITH CEDILLA
;;  ņ   U0146    326  \cn                  LATIN SMALL LETTER N WITH CEDILLA
;;  ņ   U0146    326  \c{n}                LATIN SMALL LETTER N WITH CEDILLA
;;  Ň   U0147    327  \vN                  LATIN CAPITAL LETTER N WITH CARON
;;  Ň   U0147    327  \v{N}                LATIN CAPITAL LETTER N WITH CARON
;;  ň   U0148    328  \vn                  LATIN SMALL LETTER N WITH CARON
;;  ň   U0148    328  \v{n}                LATIN SMALL LETTER N WITH CARON
;;  Ō   U014C    332  \=O                  LATIN CAPITAL LETTER O WITH MACRON
;;  Ō   U014C    332  \={O}                LATIN CAPITAL LETTER O WITH MACRON
;;  ō   U014D    333  \=o                  LATIN SMALL LETTER O WITH MACRON
;;  ō   U014D    333  \={o}                LATIN SMALL LETTER O WITH MACRON
;;  Ŏ   U014E    334  \uO                  LATIN CAPITAL LETTER O WITH BREVE
;;  Ŏ   U014E    334  \u{O}                LATIN CAPITAL LETTER O WITH BREVE
;;  ŏ   U014F    335  \uo                  LATIN SMALL LETTER O WITH BREVE
;;  ŏ   U014F    335  \u{o}                LATIN SMALL LETTER O WITH BREVE
;;  Ő   U0150    336  \HO                  LATIN CAPITAL LETTER O WITH DOUBLE ACUTE
;;  Ő   U0150    336  \H{O}                LATIN CAPITAL LETTER O WITH DOUBLE ACUTE
;;  ő   U0151    337  \Ho                  LATIN SMALL LETTER O WITH DOUBLE ACUTE
;;  ő   U0151    337  \H{o}                LATIN SMALL LETTER O WITH DOUBLE ACUTE
;;  ő   U0151    337  \Uo                  LATIN SMALL LETTER O WITH DOUBLE ACUTE
;;  ő   U0151    337  \U{o}                LATIN SMALL LETTER O WITH DOUBLE ACUTE
;;  Œ   U0152    338  \OE                  LATIN CAPITAL LIGATURE OE
;;  œ   U0153    339  \oe                  LATIN SMALL LIGATURE OE
;;  Ŕ   U0154    340  \'R                  LATIN CAPITAL LETTER R WITH ACUTE
;;  Ŕ   U0154    340  \'{R}                LATIN CAPITAL LETTER R WITH ACUTE
;;  ŕ   U0155    341  \'r                  LATIN SMALL LETTER R WITH ACUTE
;;  ŕ   U0155    341  \'{r}                LATIN SMALL LETTER R WITH ACUTE
;;  Ŗ   U0156    342  \cR                  LATIN CAPITAL LETTER R WITH CEDILLA
;;  Ŗ   U0156    342  \c{R}                LATIN CAPITAL LETTER R WITH CEDILLA
;;  ŗ   U0157    343  \cr                  LATIN SMALL LETTER R WITH CEDILLA
;;  ŗ   U0157    343  \c{r}                LATIN SMALL LETTER R WITH CEDILLA
;;  Ř   U0158    344  \vR                  LATIN CAPITAL LETTER R WITH CARON
;;  Ř   U0158    344  \v{R}                LATIN CAPITAL LETTER R WITH CARON
;;  ř   U0159    345  \vr                  LATIN SMALL LETTER R WITH CARON
;;  ř   U0159    345  \v{r}                LATIN SMALL LETTER R WITH CARON
;;  Ś   U015A    346  \'S                  LATIN CAPITAL LETTER S WITH ACUTE
;;  Ś   U015A    346  \'{S}                LATIN CAPITAL LETTER S WITH ACUTE
;;  ś   U015B    347  \'s                  LATIN SMALL LETTER S WITH ACUTE
;;  ś   U015B    347  \'{s}                LATIN SMALL LETTER S WITH ACUTE
;;  Ŝ   U015C    348  \^S                  LATIN CAPITAL LETTER S WITH CIRCUMFLEX
;;  Ŝ   U015C    348  \^{S}                LATIN CAPITAL LETTER S WITH CIRCUMFLEX
;;  ŝ   U015D    349  \^s                  LATIN SMALL LETTER S WITH CIRCUMFLEX
;;  ŝ   U015D    349  \^{s}                LATIN SMALL LETTER S WITH CIRCUMFLEX
;;  Ş   U015E    350  \cS                  LATIN CAPITAL LETTER S WITH CEDILLA
;;  Ş   U015E    350  \c{S}                LATIN CAPITAL LETTER S WITH CEDILLA
;;  ş   U015F    351  \cs                  LATIN SMALL LETTER S WITH CEDILLA
;;  ş   U015F    351  \c{s}                LATIN SMALL LETTER S WITH CEDILLA
;;  Š   U0160    352  \vS                  LATIN CAPITAL LETTER S WITH CARON
;;  Š   U0160    352  \v{S}                LATIN CAPITAL LETTER S WITH CARON
;;  š   U0161    353  \vs                  LATIN SMALL LETTER S WITH CARON
;;  š   U0161    353  \v{s}                LATIN SMALL LETTER S WITH CARON
;;  Ţ   U0162    354  \cT                  LATIN CAPITAL LETTER T WITH CEDILLA
;;  Ţ   U0162    354  \c{T}                LATIN CAPITAL LETTER T WITH CEDILLA
;;  ţ   U0163    355  \ct                  LATIN SMALL LETTER T WITH CEDILLA
;;  ţ   U0163    355  \c{t}                LATIN SMALL LETTER T WITH CEDILLA
;;  Ť   U0164    356  \vT                  LATIN CAPITAL LETTER T WITH CARON
;;  Ť   U0164    356  \v{T}                LATIN CAPITAL LETTER T WITH CARON
;;  ť   U0165    357  \vt                  LATIN SMALL LETTER T WITH CARON
;;  ť   U0165    357  \v{t}                LATIN SMALL LETTER T WITH CARON
;;  Ũ   U0168    360  \~U                  LATIN CAPITAL LETTER U WITH TILDE
;;  Ũ   U0168    360  \~{U}                LATIN CAPITAL LETTER U WITH TILDE
;;  ũ   U0169    361  \~u                  LATIN SMALL LETTER U WITH TILDE
;;  ũ   U0169    361  \~{u}                LATIN SMALL LETTER U WITH TILDE
;;  Ū   U016A    362  \=U                  LATIN CAPITAL LETTER U WITH MACRON
;;  Ū   U016A    362  \={U}                LATIN CAPITAL LETTER U WITH MACRON
;;  ū   U016B    363  \=u                  LATIN SMALL LETTER U WITH MACRON
;;  ū   U016B    363  \={u}                LATIN SMALL LETTER U WITH MACRON
;;  Ŭ   U016C    364  \uU                  LATIN CAPITAL LETTER U WITH BREVE
;;  Ŭ   U016C    364  \u{U}                LATIN CAPITAL LETTER U WITH BREVE
;;  ŭ   U016D    365  \uu                  LATIN SMALL LETTER U WITH BREVE
;;  ŭ   U016D    365  \u{u}                LATIN SMALL LETTER U WITH BREVE
;;  Ű   U0170    368  \HU                  LATIN CAPITAL LETTER U WITH DOUBLE ACUTE
;;  Ű   U0170    368  \H{U}                LATIN CAPITAL LETTER U WITH DOUBLE ACUTE
;;  ű   U0171    369  \Hu                  LATIN SMALL LETTER U WITH DOUBLE ACUTE
;;  ű   U0171    369  \H{u}                LATIN SMALL LETTER U WITH DOUBLE ACUTE
;;  Ų   U0172    370  \kU                  LATIN CAPITAL LETTER U WITH OGONEK
;;  Ų   U0172    370  \k{U}                LATIN CAPITAL LETTER U WITH OGONEK
;;  ų   U0173    371  \ku                  LATIN SMALL LETTER U WITH OGONEK
;;  ų   U0173    371  \k{u}                LATIN SMALL LETTER U WITH OGONEK
;;  Ŵ   U0174    372  \^W                  LATIN CAPITAL LETTER W WITH CIRCUMFLEX
;;  Ŵ   U0174    372  \^{W}                LATIN CAPITAL LETTER W WITH CIRCUMFLEX
;;  ŵ   U0175    373  \^w                  LATIN SMALL LETTER W WITH CIRCUMFLEX
;;  ŵ   U0175    373  \^{w}                LATIN SMALL LETTER W WITH CIRCUMFLEX
;;  Ŷ   U0176    374  \^Y                  LATIN CAPITAL LETTER Y WITH CIRCUMFLEX
;;  Ŷ   U0176    374  \^{Y}                LATIN CAPITAL LETTER Y WITH CIRCUMFLEX
;;  ŷ   U0177    375  \^y                  LATIN SMALL LETTER Y WITH CIRCUMFLEX
;;  ŷ   U0177    375  \^{y}                LATIN SMALL LETTER Y WITH CIRCUMFLEX
;;  Ÿ   U0178    376  \"Y                  LATIN CAPITAL LETTER Y WITH DIAERESIS
;;  Ÿ   U0178    376  \"{Y}                LATIN CAPITAL LETTER Y WITH DIAERESIS
;;  Ź   U0179    377  \'Z                  LATIN CAPITAL LETTER Z WITH ACUTE
;;  Ź   U0179    377  \'{Z}                LATIN CAPITAL LETTER Z WITH ACUTE
;;  ź   U017A    378  \'z                  LATIN SMALL LETTER Z WITH ACUTE
;;  ź   U017A    378  \'{z}                LATIN SMALL LETTER Z WITH ACUTE
;;  Ż   U017B    379  \.Z                  LATIN CAPITAL LETTER Z WITH DOT ABOVE
;;  Ż   U017B    379  \.{Z}                LATIN CAPITAL LETTER Z WITH DOT ABOVE
;;  ż   U017C    380  \.z                  LATIN SMALL LETTER Z WITH DOT ABOVE
;;  ż   U017C    380  \.{z}                LATIN SMALL LETTER Z WITH DOT ABOVE
;;  Ž   U017D    381  \vZ                  LATIN CAPITAL LETTER Z WITH CARON
;;  Ž   U017D    381  \v{Z}                LATIN CAPITAL LETTER Z WITH CARON
;;  ž   U017E    382  \vz                  LATIN SMALL LETTER Z WITH CARON
;;  ž   U017E    382  \v{z}                LATIN SMALL LETTER Z WITH CARON
;;  ƛ   U019B    411  \lambdabar           LATIN SMALL LETTER LAMBDA WITH STROKE
;;  Ǎ   U01CD    461  \vA                  LATIN CAPITAL LETTER A WITH CARON
;;  Ǎ   U01CD    461  \v{A}                LATIN CAPITAL LETTER A WITH CARON
;;  ǎ   U01CE    462  \va                  LATIN SMALL LETTER A WITH CARON
;;  ǎ   U01CE    462  \v{a}                LATIN SMALL LETTER A WITH CARON
;;  Ǐ   U01CF    463  \vI                  LATIN CAPITAL LETTER I WITH CARON
;;  Ǐ   U01CF    463  \v{I}                LATIN CAPITAL LETTER I WITH CARON
;;  ǐ   U01D0    464  \vi                  LATIN SMALL LETTER I WITH CARON
;;  ǐ   U01D0    464  \v{\i}               LATIN SMALL LETTER I WITH CARON
;;  ǐ   U01D0    464  \v{i}                LATIN SMALL LETTER I WITH CARON
;;  Ǒ   U01D1    465  \vO                  LATIN CAPITAL LETTER O WITH CARON
;;  Ǒ   U01D1    465  \v{O}                LATIN CAPITAL LETTER O WITH CARON
;;  ǒ   U01D2    466  \vo                  LATIN SMALL LETTER O WITH CARON
;;  ǒ   U01D2    466  \v{o}                LATIN SMALL LETTER O WITH CARON
;;  Ǔ   U01D3    467  \vU                  LATIN CAPITAL LETTER U WITH CARON
;;  Ǔ   U01D3    467  \v{U}                LATIN CAPITAL LETTER U WITH CARON
;;  ǔ   U01D4    468  \vu                  LATIN SMALL LETTER U WITH CARON
;;  ǔ   U01D4    468  \v{u}                LATIN SMALL LETTER U WITH CARON
;;  Ǖ   U01D5    469  \"\=U                LATIN CAPITAL LETTER U WITH DIAERESIS AND MACRON
;;  Ǖ   U01D5    469  \"\={U}              LATIN CAPITAL LETTER U WITH DIAERESIS AND MACRON
;;  ǖ   U01D6    470  \"\=u                LATIN SMALL LETTER U WITH DIAERESIS AND MACRON
;;  ǖ   U01D6    470  \"\={u}              LATIN SMALL LETTER U WITH DIAERESIS AND MACRON
;;  Ǘ   U01D7    471  \"\'U                LATIN CAPITAL LETTER U WITH DIAERESIS AND ACUTE
;;  Ǘ   U01D7    471  \"\'{U}              LATIN CAPITAL LETTER U WITH DIAERESIS AND ACUTE
;;  ǘ   U01D8    472  \"\'u                LATIN SMALL LETTER U WITH DIAERESIS AND ACUTE
;;  ǘ   U01D8    472  \"\'{u}              LATIN SMALL LETTER U WITH DIAERESIS AND ACUTE
;;  Ǚ   U01D9    473  \"\vU                LATIN CAPITAL LETTER U WITH DIAERESIS AND CARON
;;  Ǚ   U01D9    473  \"\v{U}              LATIN CAPITAL LETTER U WITH DIAERESIS AND CARON
;;  ǚ   U01DA    474  \"\vu                LATIN SMALL LETTER U WITH DIAERESIS AND CARON
;;  ǚ   U01DA    474  \"\v{u}              LATIN SMALL LETTER U WITH DIAERESIS AND CARON
;;  Ǜ   U01DB    475  \"\`U                LATIN CAPITAL LETTER U WITH DIAERESIS AND GRAVE
;;  Ǜ   U01DB    475  \"\`{U}              LATIN CAPITAL LETTER U WITH DIAERESIS AND GRAVE
;;  ǜ   U01DC    476  \"\`u                LATIN SMALL LETTER U WITH DIAERESIS AND GRAVE
;;  ǜ   U01DC    476  \"\`{u}              LATIN SMALL LETTER U WITH DIAERESIS AND GRAVE
;;  Ǟ   U01DE    478  \"\=A                LATIN CAPITAL LETTER A WITH DIAERESIS AND MACRON
;;  Ǟ   U01DE    478  \"\={A}              LATIN CAPITAL LETTER A WITH DIAERESIS AND MACRON
;;  ǟ   U01DF    479  \"\=a                LATIN SMALL LETTER A WITH DIAERESIS AND MACRON
;;  ǟ   U01DF    479  \"\={a}              LATIN SMALL LETTER A WITH DIAERESIS AND MACRON
;;  Ǡ   U01E0    480  \.\=A                LATIN CAPITAL LETTER A WITH DOT ABOVE AND MACRON
;;  Ǡ   U01E0    480  \.\={A}              LATIN CAPITAL LETTER A WITH DOT ABOVE AND MACRON
;;  ǡ   U01E1    481  \.\=a                LATIN SMALL LETTER A WITH DOT ABOVE AND MACRON
;;  ǡ   U01E1    481  \.\={a}              LATIN SMALL LETTER A WITH DOT ABOVE AND MACRON
;;  Ǣ   U01E2    482  \=\AE                LATIN CAPITAL LETTER AE WITH MACRON
;;  Ǣ   U01E2    482  \={\AE}              LATIN CAPITAL LETTER AE WITH MACRON
;;  ǣ   U01E3    483  \=\ae                LATIN SMALL LETTER AE WITH MACRON
;;  ǣ   U01E3    483  \={\ae}              LATIN SMALL LETTER AE WITH MACRON
;;  Ǧ   U01E6    486  \vG                  LATIN CAPITAL LETTER G WITH CARON
;;  Ǧ   U01E6    486  \v{G}                LATIN CAPITAL LETTER G WITH CARON
;;  ǧ   U01E7    487  \vg                  LATIN SMALL LETTER G WITH CARON
;;  ǧ   U01E7    487  \v{g}                LATIN SMALL LETTER G WITH CARON
;;  Ǩ   U01E8    488  \vK                  LATIN CAPITAL LETTER K WITH CARON
;;  Ǩ   U01E8    488  \v{K}                LATIN CAPITAL LETTER K WITH CARON
;;  ǩ   U01E9    489  \vk                  LATIN SMALL LETTER K WITH CARON
;;  ǩ   U01E9    489  \v{k}                LATIN SMALL LETTER K WITH CARON
;;  Ǫ   U01EA    490  \kO                  LATIN CAPITAL LETTER O WITH OGONEK
;;  Ǫ   U01EA    490  \k{O}                LATIN CAPITAL LETTER O WITH OGONEK
;;  ǫ   U01EB    491  \ko                  LATIN SMALL LETTER O WITH OGONEK
;;  ǫ   U01EB    491  \k{o}                LATIN SMALL LETTER O WITH OGONEK
;;  Ǭ   U01EC    492  \k\=O                LATIN CAPITAL LETTER O WITH OGONEK AND MACRON
;;  Ǭ   U01EC    492  \k\={O}              LATIN CAPITAL LETTER O WITH OGONEK AND MACRON
;;  ǭ   U01ED    493  \k\=o                LATIN SMALL LETTER O WITH OGONEK AND MACRON
;;  ǭ   U01ED    493  \k\={o}              LATIN SMALL LETTER O WITH OGONEK AND MACRON
;;  ǰ   U01F0    496  \vj                  LATIN SMALL LETTER J WITH CARON
;;  ǰ   U01F0    496  \v{\j}               LATIN SMALL LETTER J WITH CARON
;;  ǰ   U01F0    496  \v{j}                LATIN SMALL LETTER J WITH CARON
;;  Ǵ   U01F4    500  \'G                  LATIN CAPITAL LETTER G WITH ACUTE
;;  Ǵ   U01F4    500  \'{G}                LATIN CAPITAL LETTER G WITH ACUTE
;;  ǵ   U01F5    501  \'g                  LATIN SMALL LETTER G WITH ACUTE
;;  ǵ   U01F5    501  \'{g}                LATIN SMALL LETTER G WITH ACUTE
;;  Ǹ   U01F8    504  \`N                  LATIN CAPITAL LETTER N WITH GRAVE
;;  Ǹ   U01F8    504  \`{N}                LATIN CAPITAL LETTER N WITH GRAVE
;;  ǹ   U01F9    505  \`n                  LATIN SMALL LETTER N WITH GRAVE
;;  ǹ   U01F9    505  \`{n}                LATIN SMALL LETTER N WITH GRAVE
;;  Ǽ   U01FC    508  \'\AE                LATIN CAPITAL LETTER AE WITH ACUTE
;;  Ǽ   U01FC    508  \'{\AE}              LATIN CAPITAL LETTER AE WITH ACUTE
;;  ǽ   U01FD    509  \'\ae                LATIN SMALL LETTER AE WITH ACUTE
;;  ǽ   U01FD    509  \'{\ae}              LATIN SMALL LETTER AE WITH ACUTE
;;  Ǿ   U01FE    510  \'\O                 LATIN CAPITAL LETTER O WITH STROKE AND ACUTE
;;  Ǿ   U01FE    510  \'{\O}               LATIN CAPITAL LETTER O WITH STROKE AND ACUTE
;;  ǿ   U01FF    511  \'\o                 LATIN SMALL LETTER O WITH STROKE AND ACUTE
;;  ǿ   U01FF    511  \'{\o}               LATIN SMALL LETTER O WITH STROKE AND ACUTE
;;  Ȟ   U021E    542  \vH                  LATIN CAPITAL LETTER H WITH CARON
;;  Ȟ   U021E    542  \v{H}                LATIN CAPITAL LETTER H WITH CARON
;;  ȟ   U021F    543  \vh                  LATIN SMALL LETTER H WITH CARON
;;  ȟ   U021F    543  \v{h}                LATIN SMALL LETTER H WITH CARON
;;  Ȧ   U0226    550  \.A                  LATIN CAPITAL LETTER A WITH DOT ABOVE
;;  Ȧ   U0226    550  \.{A}                LATIN CAPITAL LETTER A WITH DOT ABOVE
;;  ȧ   U0227    551  \.a                  LATIN SMALL LETTER A WITH DOT ABOVE
;;  ȧ   U0227    551  \.{a}                LATIN SMALL LETTER A WITH DOT ABOVE
;;  Ȩ   U0228    552  \cE                  LATIN CAPITAL LETTER E WITH CEDILLA
;;  Ȩ   U0228    552  \c{E}                LATIN CAPITAL LETTER E WITH CEDILLA
;;  ȩ   U0229    553  \ce                  LATIN SMALL LETTER E WITH CEDILLA
;;  ȩ   U0229    553  \c{e}                LATIN SMALL LETTER E WITH CEDILLA
;;  Ȫ   U022A    554  \"\=O                LATIN CAPITAL LETTER O WITH DIAERESIS AND MACRON
;;  Ȫ   U022A    554  \"\={O}              LATIN CAPITAL LETTER O WITH DIAERESIS AND MACRON
;;  ȫ   U022B    555  \"\=o                LATIN SMALL LETTER O WITH DIAERESIS AND MACRON
;;  ȫ   U022B    555  \"\={o}              LATIN SMALL LETTER O WITH DIAERESIS AND MACRON
;;  Ȭ   U022C    556  \~\=O                LATIN CAPITAL LETTER O WITH TILDE AND MACRON
;;  Ȭ   U022C    556  \~\={O}              LATIN CAPITAL LETTER O WITH TILDE AND MACRON
;;  ȭ   U022D    557  \~\=o                LATIN SMALL LETTER O WITH TILDE AND MACRON
;;  ȭ   U022D    557  \~\={o}              LATIN SMALL LETTER O WITH TILDE AND MACRON
;;  Ȯ   U022E    558  \.O                  LATIN CAPITAL LETTER O WITH DOT ABOVE
;;  Ȯ   U022E    558  \.{O}                LATIN CAPITAL LETTER O WITH DOT ABOVE
;;  ȯ   U022F    559  \.o                  LATIN SMALL LETTER O WITH DOT ABOVE
;;  ȯ   U022F    559  \.{o}                LATIN SMALL LETTER O WITH DOT ABOVE
;;  Ȱ   U0230    560  \.\=O                LATIN CAPITAL LETTER O WITH DOT ABOVE AND MACRON
;;  Ȱ   U0230    560  \.\={O}              LATIN CAPITAL LETTER O WITH DOT ABOVE AND MACRON
;;  ȱ   U0231    561  \.\=o                LATIN SMALL LETTER O WITH DOT ABOVE AND MACRON
;;  ȱ   U0231    561  \.\={o}              LATIN SMALL LETTER O WITH DOT ABOVE AND MACRON
;;  Ȳ   U0232    562  \=Y                  LATIN CAPITAL LETTER Y WITH MACRON
;;  Ȳ   U0232    562  \={Y}                LATIN CAPITAL LETTER Y WITH MACRON
;;  ȳ   U0233    563  \=y                  LATIN SMALL LETTER Y WITH MACRON
;;  ȳ   U0233    563  \={y}                LATIN SMALL LETTER Y WITH MACRON
;;  ʰ   U02B0    688  ^h                   MODIFIER LETTER SMALL H
;;  ʱ   U02B1    689  ^\h hook             MODIFIER LETTER SMALL H WITH HOOK
;;  ʱ   U02B1    689  ^\h with hook        MODIFIER LETTER SMALL H WITH HOOK
;;  ʲ   U02B2    690  ^j                   MODIFIER LETTER SMALL J
;;  ʳ   U02B3    691  ^r                   MODIFIER LETTER SMALL R
;;  ʴ   U02B4    692  ^\turned r           MODIFIER LETTER SMALL TURNED R
;;  ʵ   U02B5    693  ^\turned r hook      MODIFIER LETTER SMALL TURNED R WITH HOOK
;;  ʵ   U02B5    693  ^\turned r with hook MODIFIER LETTER SMALL TURNED R WITH HOOK
;;  ʶ   U02B6    694  ^\capital inverted r MODIFIER LETTER SMALL CAPITAL INVERTED R
;;  ʷ   U02B7    695  ^w                   MODIFIER LETTER SMALL W
;;  ʸ   U02B8    696  ^y                   MODIFIER LETTER SMALL Y
;;  ˇ   U02C7    711  \v{}                 CARON
;;  ˘   U02D8    728  \u{}                 BREVE
;;  ˙   U02D9    729  \.{}                 DOT ABOVE
;;  ˛   U02DB    731  \k{}                 OGONEK
;;  ˜   U02DC    732  \~{}                 SMALL TILDE
;;  ˝   U02DD    733  \H{}                 DOUBLE ACUTE ACCENT
;;  ˠ   U02E0    736  ^\gamma              MODIFIER LETTER SMALL GAMMA
;;  ˡ   U02E1    737  ^l                   MODIFIER LETTER SMALL L
;;  ˢ   U02E2    738  ^s                   MODIFIER LETTER SMALL S
;;  ˣ   U02E3    739  ^x                   MODIFIER LETTER SMALL X
;;  ˤ   U02E4    740  ^\reversed glottal stop MODIFIER LETTER SMALL REVERSED GLOTTAL STOP
;;  ̀    U0300    768  \`                   COMBINING GRAVE ACCENT
;;  ́    U0301    769  \'                   COMBINING ACUTE ACCENT
;;  ̂    U0302    770  \^                   COMBINING CIRCUMFLEX ACCENT
;;  ̃    U0303    771  \~                   COMBINING TILDE
;;  ̄    U0304    772  \=                   COMBINING MACRON
;;  ̆    U0306    774  \u                   COMBINING BREVE
;;  ̇    U0307    775  \.                   COMBINING DOT ABOVE
;;  ̈    U0308    776  \"                   COMBINING DIAERESIS
;;  ̋    U030B    779  \H                   COMBINING DOUBLE ACUTE ACCENT
;;  ̌    U030C    780  \v                   COMBINING CARON
;;  ̣    U0323    803  \d                   COMBINING DOT BELOW
;;  ̧    U0327    807  \c                   COMBINING CEDILLA
;;  ̨    U0328    808  \k                   COMBINING OGONEK
;;  ̱    U0331    817  \b                   COMBINING MACRON BELOW
;;  ̸    U0338    824  \not                 COMBINING LONG SOLIDUS OVERLAY
;;  Ͱ   U0370    880  \Heta                GREEK CAPITAL LETTER HETA
;;  ͱ   U0371    881  \heta                GREEK SMALL LETTER HETA
;;  Ϳ   U037F    895  \Yot                 GREEK CAPITAL LETTER YOT
;;  Α   U0391    913  \Alpha               GREEK CAPITAL LETTER ALPHA
;;  Β   U0392    914  \Beta                GREEK CAPITAL LETTER BETA
;;  Γ   U0393    915  \Gamma               GREEK CAPITAL LETTER GAMMA
;;  Δ   U0394    916  \Delta               GREEK CAPITAL LETTER DELTA
;;  Ε   U0395    917  \Epsilon             GREEK CAPITAL LETTER EPSILON
;;  Ζ   U0396    918  \Zeta                GREEK CAPITAL LETTER ZETA
;;  Η   U0397    919  \Eta                 GREEK CAPITAL LETTER ETA
;;  Θ   U0398    920  \Theta               GREEK CAPITAL LETTER THETA
;;  Ι   U0399    921  \Iota                GREEK CAPITAL LETTER IOTA
;;  Κ   U039A    922  \Kappa               GREEK CAPITAL LETTER KAPPA
;;  Λ   U039B    923  \Lambda              GREEK CAPITAL LETTER LAMDA
;;  Λ   U039B    923  \Lamda               GREEK CAPITAL LETTER LAMDA
;;  Μ   U039C    924  \Mu                  GREEK CAPITAL LETTER MU
;;  Ν   U039D    925  \Nu                  GREEK CAPITAL LETTER NU
;;  Ξ   U039E    926  \Xi                  GREEK CAPITAL LETTER XI
;;  Ο   U039F    927  \Omicron             GREEK CAPITAL LETTER OMICRON
;;  Π   U03A0    928  \Pi                  GREEK CAPITAL LETTER PI
;;  Ρ   U03A1    929  \Rho                 GREEK CAPITAL LETTER RHO
;;  Σ   U03A3    931  \Sigma               GREEK CAPITAL LETTER SIGMA
;;  Τ   U03A4    932  \Tau                 GREEK CAPITAL LETTER TAU
;;  Υ   U03A5    933  \Upsilon             GREEK CAPITAL LETTER UPSILON
;;  Φ   U03A6    934  \Phi                 GREEK CAPITAL LETTER PHI
;;  Χ   U03A7    935  \Chi                 GREEK CAPITAL LETTER CHI
;;  Ψ   U03A8    936  \Psi                 GREEK CAPITAL LETTER PSI
;;  Ω   U03A9    937  \Omega               GREEK CAPITAL LETTER OMEGA
;;  α   U03B1    945  \alpha               GREEK SMALL LETTER ALPHA
;;  β   U03B2    946  \beta                GREEK SMALL LETTER BETA
;;  γ   U03B3    947  \gamma               GREEK SMALL LETTER GAMMA
;;  δ   U03B4    948  \delta               GREEK SMALL LETTER DELTA
;;  ε   U03B5    949  \varepsilon          GREEK SMALL LETTER EPSILON
;;  ζ   U03B6    950  \zeta                GREEK SMALL LETTER ZETA
;;  η   U03B7    951  \eta                 GREEK SMALL LETTER ETA
;;  θ   U03B8    952  \theta               GREEK SMALL LETTER THETA
;;  ι   U03B9    953  \iota                GREEK SMALL LETTER IOTA
;;  κ   U03BA    954  \kappa               GREEK SMALL LETTER KAPPA
;;  λ   U03BB    955  \lambda              GREEK SMALL LETTER LAMDA
;;  λ   U03BB    955  \lamda               GREEK SMALL LETTER LAMDA
;;  μ   U03BC    956  \mu                  GREEK SMALL LETTER MU
;;  ν   U03BD    957  \nu                  GREEK SMALL LETTER NU
;;  ξ   U03BE    958  \xi                  GREEK SMALL LETTER XI
;;  ο   U03BF    959  \omicron             GREEK SMALL LETTER OMICRON
;;  π   U03C0    960  \pi                  GREEK SMALL LETTER PI
;;  ρ   U03C1    961  \rho                 GREEK SMALL LETTER RHO
;;  ς   U03C2    962  \varsigma            GREEK SMALL LETTER FINAL SIGMA
;;  σ   U03C3    963  \sigma               GREEK SMALL LETTER SIGMA
;;  τ   U03C4    964  \tau                 GREEK SMALL LETTER TAU
;;  υ   U03C5    965  \upsilon             GREEK SMALL LETTER UPSILON
;;  φ   U03C6    966  \phi                 GREEK SMALL LETTER PHI
;;  φ   U03C6    966  \straightphi         GREEK SMALL LETTER PHI
;;  χ   U03C7    967  \chi                 GREEK SMALL LETTER CHI
;;  ψ   U03C8    968  \psi                 GREEK SMALL LETTER PSI
;;  ω   U03C9    969  \omega               GREEK SMALL LETTER OMEGA
;;  ϐ   U03D0    976  \varbeta             GREEK BETA SYMBOL
;;  ϑ   U03D1    977  \vartheta            GREEK THETA SYMBOL
;;  ϕ   U03D5    981  \varphi              GREEK PHI SYMBOL
;;  ϖ   U03D6    982  \varpi               GREEK PI SYMBOL
;;  ϗ   U03D7    983  \varkai              GREEK KAI SYMBOL
;;  Ϛ   U03DA    986  \Stigma              GREEK LETTER STIGMA
;;  ϛ   U03DB    987  \stigma              GREEK SMALL LETTER STIGMA
;;  Ϝ   U03DC    988  \Digamma             GREEK LETTER DIGAMMA
;;  ϝ   U03DD    989  \digamma             GREEK SMALL LETTER DIGAMMA
;;  Ϟ   U03DE    990  \Koppa               GREEK LETTER KOPPA
;;  ϟ   U03DF    991  \koppa               GREEK SMALL LETTER KOPPA
;;  Ϡ   U03E0    992  \Sampi               GREEK LETTER SAMPI
;;  ϡ   U03E1    993  \sampi               GREEK SMALL LETTER SAMPI
;;  Ϣ   U03E2    994  \Shei                COPTIC CAPITAL LETTER SHEI
;;  ϣ   U03E3    995  \shei                COPTIC SMALL LETTER SHEI
;;  Ϥ   U03E4    996  \Fei                 COPTIC CAPITAL LETTER FEI
;;  ϥ   U03E5    997  \fei                 COPTIC SMALL LETTER FEI
;;  Ϧ   U03E6    998  \Khei                COPTIC CAPITAL LETTER KHEI
;;  ϧ   U03E7    999  \khei                COPTIC SMALL LETTER KHEI
;;  Ϩ   U03E8   1000  \Hori                COPTIC CAPITAL LETTER HORI
;;  ϩ   U03E9   1001  \hori                COPTIC SMALL LETTER HORI
;;  Ϫ   U03EA   1002  \Gangia              COPTIC CAPITAL LETTER GANGIA
;;  ϫ   U03EB   1003  \gangia              COPTIC SMALL LETTER GANGIA
;;  Ϭ   U03EC   1004  \Shima               COPTIC CAPITAL LETTER SHIMA
;;  ϭ   U03ED   1005  \shima               COPTIC SMALL LETTER SHIMA
;;  Ϯ   U03EE   1006  \Dei                 COPTIC CAPITAL LETTER DEI
;;  ϯ   U03EF   1007  \dei                 COPTIC SMALL LETTER DEI
;;  ϰ   U03F0   1008  \varkappa            GREEK KAPPA SYMBOL
;;  ϱ   U03F1   1009  \varrho              GREEK RHO SYMBOL
;;  ϵ   U03F5   1013  \epsilon             GREEK LUNATE EPSILON SYMBOL
;;  Ϸ   U03F7   1015  \Sho                 GREEK CAPITAL LETTER SHO
;;  ϸ   U03F8   1016  \sho                 GREEK SMALL LETTER SHO
;;  Ϻ   U03FA   1018  \San                 GREEK CAPITAL LETTER SAN
;;  ϻ   U03FB   1019  \san                 GREEK SMALL LETTER SAN
;;  ؋   U060B   1547  \afghani             AFGHANI SIGN
;;  ฿   U0E3F   3647  \textbaht            THAI CURRENCY SYMBOL BAHT
;;  ᴬ   U1D2C   7468  ^A                   MODIFIER LETTER CAPITAL A
;;  ᴭ   U1D2D   7469  ^\Ae                 MODIFIER LETTER CAPITAL AE
;;  ᴮ   U1D2E   7470  ^B                   MODIFIER LETTER CAPITAL B
;;  ᴯ   U1D2F   7471  ^\Barred B           MODIFIER LETTER CAPITAL BARRED B
;;  ᴰ   U1D30   7472  ^D                   MODIFIER LETTER CAPITAL D
;;  ᴱ   U1D31   7473  ^E                   MODIFIER LETTER CAPITAL E
;;  ᴲ   U1D32   7474  ^\Reversed E         MODIFIER LETTER CAPITAL REVERSED E
;;  ᴳ   U1D33   7475  ^G                   MODIFIER LETTER CAPITAL G
;;  ᴴ   U1D34   7476  ^H                   MODIFIER LETTER CAPITAL H
;;  ᴵ   U1D35   7477  ^I                   MODIFIER LETTER CAPITAL I
;;  ᴶ   U1D36   7478  ^J                   MODIFIER LETTER CAPITAL J
;;  ᴷ   U1D37   7479  ^K                   MODIFIER LETTER CAPITAL K
;;  ᴸ   U1D38   7480  ^L                   MODIFIER LETTER CAPITAL L
;;  ᴹ   U1D39   7481  ^M                   MODIFIER LETTER CAPITAL M
;;  ᴺ   U1D3A   7482  ^N                   MODIFIER LETTER CAPITAL N
;;  ᴻ   U1D3B   7483  ^\Reversed N         MODIFIER LETTER CAPITAL REVERSED N
;;  ᴼ   U1D3C   7484  ^O                   MODIFIER LETTER CAPITAL O
;;  ᴽ   U1D3D   7485  ^\Ou                 MODIFIER LETTER CAPITAL OU
;;  ᴾ   U1D3E   7486  ^P                   MODIFIER LETTER CAPITAL P
;;  ᴿ   U1D3F   7487  ^R                   MODIFIER LETTER CAPITAL R
;;  ᵀ   U1D40   7488  ^T                   MODIFIER LETTER CAPITAL T
;;  ᵁ   U1D41   7489  ^U                   MODIFIER LETTER CAPITAL U
;;  ᵂ   U1D42   7490  ^W                   MODIFIER LETTER CAPITAL W
;;  ᵃ   U1D43   7491  ^a                   MODIFIER LETTER SMALL A
;;  ᵄ   U1D44   7492  ^\turned a           MODIFIER LETTER SMALL TURNED A
;;  ᵅ   U1D45   7493  ^\alpha              MODIFIER LETTER SMALL ALPHA
;;  ᵆ   U1D46   7494  ^\turned ae          MODIFIER LETTER SMALL TURNED AE
;;  ᵇ   U1D47   7495  ^b                   MODIFIER LETTER SMALL B
;;  ᵈ   U1D48   7496  ^d                   MODIFIER LETTER SMALL D
;;  ᵉ   U1D49   7497  ^e                   MODIFIER LETTER SMALL E
;;  ᵊ   U1D4A   7498  ^\schwa              MODIFIER LETTER SMALL SCHWA
;;  ᵋ   U1D4B   7499  ^\open e             MODIFIER LETTER SMALL OPEN E
;;  ᵌ   U1D4C   7500  ^\turned open e      MODIFIER LETTER SMALL TURNED OPEN E
;;  ᵍ   U1D4D   7501  ^g                   MODIFIER LETTER SMALL G
;;  ᵎ   U1D4E   7502  ^\turned i           MODIFIER LETTER SMALL TURNED I
;;  ᵏ   U1D4F   7503  ^k                   MODIFIER LETTER SMALL K
;;  ᵐ   U1D50   7504  ^m                   MODIFIER LETTER SMALL M
;;  ᵑ   U1D51   7505  ^\eng                MODIFIER LETTER SMALL ENG
;;  ᵒ   U1D52   7506  ^o                   MODIFIER LETTER SMALL O
;;  ᵓ   U1D53   7507  ^\open o             MODIFIER LETTER SMALL OPEN O
;;  ᵔ   U1D54   7508  ^\top half o         MODIFIER LETTER SMALL TOP HALF O
;;  ᵕ   U1D55   7509  ^\bottom half o      MODIFIER LETTER SMALL BOTTOM HALF O
;;  ᵖ   U1D56   7510  ^p                   MODIFIER LETTER SMALL P
;;  ᵗ   U1D57   7511  ^t                   MODIFIER LETTER SMALL T
;;  ᵘ   U1D58   7512  ^u                   MODIFIER LETTER SMALL U
;;  ᵙ   U1D59   7513  ^\sideways u         MODIFIER LETTER SMALL SIDEWAYS U
;;  ᵚ   U1D5A   7514  ^\turned m           MODIFIER LETTER SMALL TURNED M
;;  ᵛ   U1D5B   7515  ^v                   MODIFIER LETTER SMALL V
;;  ᵜ   U1D5C   7516  ^\ain                MODIFIER LETTER SMALL AIN
;;  ᵝ   U1D5D   7517  ^\beta               MODIFIER LETTER SMALL BETA
;;  ᵞ   U1D5E   7518  ^\greek gamma        MODIFIER LETTER SMALL GREEK GAMMA
;;  ᵟ   U1D5F   7519  ^\delta              MODIFIER LETTER SMALL DELTA
;;  ᵠ   U1D60   7520  ^\greek phi          MODIFIER LETTER SMALL GREEK PHI
;;  ᵡ   U1D61   7521  ^\chi                MODIFIER LETTER SMALL CHI
;;  ᵢ   U1D62   7522  _i                   LATIN SUBSCRIPT SMALL LETTER I
;;  ᵣ   U1D63   7523  _r                   LATIN SUBSCRIPT SMALL LETTER R
;;  ᵤ   U1D64   7524  _u                   LATIN SUBSCRIPT SMALL LETTER U
;;  ᵥ   U1D65   7525  _v                   LATIN SUBSCRIPT SMALL LETTER V
;;  ᶛ   U1D9B   7579  ^\turned alpha       MODIFIER LETTER SMALL TURNED ALPHA
;;  ᶜ   U1D9C   7580  ^c                   MODIFIER LETTER SMALL C
;;  ᶝ   U1D9D   7581  ^\c with curl        MODIFIER LETTER SMALL C WITH CURL
;;  ᶞ   U1D9E   7582  ^\eth                MODIFIER LETTER SMALL ETH
;;  ᶟ   U1D9F   7583  ^\reversed open e    MODIFIER LETTER SMALL REVERSED OPEN E
;;  ᶠ   U1DA0   7584  ^f                   MODIFIER LETTER SMALL F
;;  ᶡ   U1DA1   7585  ^\dotless j with stroke MODIFIER LETTER SMALL DOTLESS J WITH STROKE
;;  ᶢ   U1DA2   7586  ^\script g           MODIFIER LETTER SMALL SCRIPT G
;;  ᶣ   U1DA3   7587  ^\turned h           MODIFIER LETTER SMALL TURNED H
;;  ᶤ   U1DA4   7588  ^\i with stroke      MODIFIER LETTER SMALL I WITH STROKE
;;  ᶥ   U1DA5   7589  ^\iota               MODIFIER LETTER SMALL IOTA
;;  ᶦ   U1DA6   7590  ^\capital i          MODIFIER LETTER SMALL CAPITAL I
;;  ᶧ   U1DA7   7591  ^\capital i with stroke MODIFIER LETTER SMALL CAPITAL I WITH STROKE
;;  ᶨ   U1DA8   7592  ^\j with crossed-tail MODIFIER LETTER SMALL J WITH CROSSED-TAIL
;;  ᶩ   U1DA9   7593  ^\l with retroflex hook MODIFIER LETTER SMALL L WITH RETROFLEX HOOK
;;  ᶪ   U1DAA   7594  ^\l with palatal hook MODIFIER LETTER SMALL L WITH PALATAL HOOK
;;  ᶫ   U1DAB   7595  ^\capital l          MODIFIER LETTER SMALL CAPITAL L
;;  ᶬ   U1DAC   7596  ^\m with hook        MODIFIER LETTER SMALL M WITH HOOK
;;  ᶭ   U1DAD   7597  ^\turned m with long leg MODIFIER LETTER SMALL TURNED M WITH LONG LEG
;;  ᶮ   U1DAE   7598  ^\n with left hook   MODIFIER LETTER SMALL N WITH LEFT HOOK
;;  ᶯ   U1DAF   7599  ^\n with retroflex hook MODIFIER LETTER SMALL N WITH RETROFLEX HOOK
;;  ᶰ   U1DB0   7600  ^\capital n          MODIFIER LETTER SMALL CAPITAL N
;;  ᶱ   U1DB1   7601  ^\barred o           MODIFIER LETTER SMALL BARRED O
;;  ᶲ   U1DB2   7602  ^\phi                MODIFIER LETTER SMALL PHI
;;  ᶳ   U1DB3   7603  ^\s with hook        MODIFIER LETTER SMALL S WITH HOOK
;;  ᶴ   U1DB4   7604  ^\esh                MODIFIER LETTER SMALL ESH
;;  ᶵ   U1DB5   7605  ^\t with palatal hook MODIFIER LETTER SMALL T WITH PALATAL HOOK
;;  ᶶ   U1DB6   7606  ^\u bar              MODIFIER LETTER SMALL U BAR
;;  ᶷ   U1DB7   7607  ^\upsilon            MODIFIER LETTER SMALL UPSILON
;;  ᶸ   U1DB8   7608  ^\capital u          MODIFIER LETTER SMALL CAPITAL U
;;  ᶹ   U1DB9   7609  ^\v with hook        MODIFIER LETTER SMALL V WITH HOOK
;;  ᶺ   U1DBA   7610  ^\turned v           MODIFIER LETTER SMALL TURNED V
;;  ᶻ   U1DBB   7611  ^z                   MODIFIER LETTER SMALL Z
;;  ᶼ   U1DBC   7612  ^\z with retroflex hook MODIFIER LETTER SMALL Z WITH RETROFLEX HOOK
;;  ᶽ   U1DBD   7613  ^\z with curl        MODIFIER LETTER SMALL Z WITH CURL
;;  ᶾ   U1DBE   7614  ^\ezh                MODIFIER LETTER SMALL EZH
;;  ᶿ   U1DBF   7615  ^\theta              MODIFIER LETTER SMALL THETA
;;  Ḃ   U1E02   7682  \.B                  LATIN CAPITAL LETTER B WITH DOT ABOVE
;;  Ḃ   U1E02   7682  \.{B}                LATIN CAPITAL LETTER B WITH DOT ABOVE
;;  ḃ   U1E03   7683  \.b                  LATIN SMALL LETTER B WITH DOT ABOVE
;;  ḃ   U1E03   7683  \.{b}                LATIN SMALL LETTER B WITH DOT ABOVE
;;  Ḅ   U1E04   7684  \d{B}                LATIN CAPITAL LETTER B WITH DOT BELOW
;;  ḅ   U1E05   7685  \d{b}                LATIN SMALL LETTER B WITH DOT BELOW
;;  Ḉ   U1E08   7688  \c\'C                LATIN CAPITAL LETTER C WITH CEDILLA AND ACUTE
;;  Ḉ   U1E08   7688  \c\'{C}              LATIN CAPITAL LETTER C WITH CEDILLA AND ACUTE
;;  ḉ   U1E09   7689  \c\'c                LATIN SMALL LETTER C WITH CEDILLA AND ACUTE
;;  ḉ   U1E09   7689  \c\'{c}              LATIN SMALL LETTER C WITH CEDILLA AND ACUTE
;;  Ḋ   U1E0A   7690  \.D                  LATIN CAPITAL LETTER D WITH DOT ABOVE
;;  Ḋ   U1E0A   7690  \.{D}                LATIN CAPITAL LETTER D WITH DOT ABOVE
;;  ḋ   U1E0B   7691  \.d                  LATIN SMALL LETTER D WITH DOT ABOVE
;;  ḋ   U1E0B   7691  \.{d}                LATIN SMALL LETTER D WITH DOT ABOVE
;;  Ḍ   U1E0C   7692  \d{D}                LATIN CAPITAL LETTER D WITH DOT BELOW
;;  ḍ   U1E0D   7693  \d{d}                LATIN SMALL LETTER D WITH DOT BELOW
;;  Ḑ   U1E10   7696  \cD                  LATIN CAPITAL LETTER D WITH CEDILLA
;;  Ḑ   U1E10   7696  \c{D}                LATIN CAPITAL LETTER D WITH CEDILLA
;;  ḑ   U1E11   7697  \cd                  LATIN SMALL LETTER D WITH CEDILLA
;;  ḑ   U1E11   7697  \c{d}                LATIN SMALL LETTER D WITH CEDILLA
;;  Ḕ   U1E14   7700  \=\`E                LATIN CAPITAL LETTER E WITH MACRON AND GRAVE
;;  Ḕ   U1E14   7700  \=\`{E}              LATIN CAPITAL LETTER E WITH MACRON AND GRAVE
;;  ḕ   U1E15   7701  \=\`e                LATIN SMALL LETTER E WITH MACRON AND GRAVE
;;  ḕ   U1E15   7701  \=\`{e}              LATIN SMALL LETTER E WITH MACRON AND GRAVE
;;  Ḗ   U1E16   7702  \=\'E                LATIN CAPITAL LETTER E WITH MACRON AND ACUTE
;;  Ḗ   U1E16   7702  \=\'{E}              LATIN CAPITAL LETTER E WITH MACRON AND ACUTE
;;  ḗ   U1E17   7703  \=\'e                LATIN SMALL LETTER E WITH MACRON AND ACUTE
;;  ḗ   U1E17   7703  \=\'{e}              LATIN SMALL LETTER E WITH MACRON AND ACUTE
;;  Ḝ   U1E1C   7708  \c\uE                LATIN CAPITAL LETTER E WITH CEDILLA AND BREVE
;;  Ḝ   U1E1C   7708  \c\u{E}              LATIN CAPITAL LETTER E WITH CEDILLA AND BREVE
;;  ḝ   U1E1D   7709  \c\ue                LATIN SMALL LETTER E WITH CEDILLA AND BREVE
;;  ḝ   U1E1D   7709  \c\u{e}              LATIN SMALL LETTER E WITH CEDILLA AND BREVE
;;  Ḟ   U1E1E   7710  \.F                  LATIN CAPITAL LETTER F WITH DOT ABOVE
;;  Ḟ   U1E1E   7710  \.{F}                LATIN CAPITAL LETTER F WITH DOT ABOVE
;;  ḟ   U1E1F   7711  \.f                  LATIN SMALL LETTER F WITH DOT ABOVE
;;  ḟ   U1E1F   7711  \.{f}                LATIN SMALL LETTER F WITH DOT ABOVE
;;  Ḡ   U1E20   7712  \=G                  LATIN CAPITAL LETTER G WITH MACRON
;;  Ḡ   U1E20   7712  \={G}                LATIN CAPITAL LETTER G WITH MACRON
;;  ḡ   U1E21   7713  \=g                  LATIN SMALL LETTER G WITH MACRON
;;  ḡ   U1E21   7713  \={g}                LATIN SMALL LETTER G WITH MACRON
;;  Ḣ   U1E22   7714  \.H                  LATIN CAPITAL LETTER H WITH DOT ABOVE
;;  Ḣ   U1E22   7714  \.{H}                LATIN CAPITAL LETTER H WITH DOT ABOVE
;;  ḣ   U1E23   7715  \.h                  LATIN SMALL LETTER H WITH DOT ABOVE
;;  ḣ   U1E23   7715  \.{h}                LATIN SMALL LETTER H WITH DOT ABOVE
;;  Ḥ   U1E24   7716  \d{H}                LATIN CAPITAL LETTER H WITH DOT BELOW
;;  ḥ   U1E25   7717  \d{h}                LATIN SMALL LETTER H WITH DOT BELOW
;;  Ḧ   U1E26   7718  \"H                  LATIN CAPITAL LETTER H WITH DIAERESIS
;;  Ḧ   U1E26   7718  \"{H}                LATIN CAPITAL LETTER H WITH DIAERESIS
;;  ḧ   U1E27   7719  \"h                  LATIN SMALL LETTER H WITH DIAERESIS
;;  ḧ   U1E27   7719  \"{h}                LATIN SMALL LETTER H WITH DIAERESIS
;;  Ḩ   U1E28   7720  \cH                  LATIN CAPITAL LETTER H WITH CEDILLA
;;  Ḩ   U1E28   7720  \c{H}                LATIN CAPITAL LETTER H WITH CEDILLA
;;  ḩ   U1E29   7721  \ch                  LATIN SMALL LETTER H WITH CEDILLA
;;  ḩ   U1E29   7721  \c{h}                LATIN SMALL LETTER H WITH CEDILLA
;;  Ḯ   U1E2E   7726  \"\'I                LATIN CAPITAL LETTER I WITH DIAERESIS AND ACUTE
;;  Ḯ   U1E2E   7726  \"\'{I}              LATIN CAPITAL LETTER I WITH DIAERESIS AND ACUTE
;;  ḯ   U1E2F   7727  \"\'i                LATIN SMALL LETTER I WITH DIAERESIS AND ACUTE
;;  ḯ   U1E2F   7727  \"\'{i}              LATIN SMALL LETTER I WITH DIAERESIS AND ACUTE
;;  Ḱ   U1E30   7728  \'K                  LATIN CAPITAL LETTER K WITH ACUTE
;;  Ḱ   U1E30   7728  \'{K}                LATIN CAPITAL LETTER K WITH ACUTE
;;  ḱ   U1E31   7729  \'k                  LATIN SMALL LETTER K WITH ACUTE
;;  ḱ   U1E31   7729  \'{k}                LATIN SMALL LETTER K WITH ACUTE
;;  Ḳ   U1E32   7730  \d{K}                LATIN CAPITAL LETTER K WITH DOT BELOW
;;  ḳ   U1E33   7731  \d{k}                LATIN SMALL LETTER K WITH DOT BELOW
;;  Ḷ   U1E36   7734  \d{L}                LATIN CAPITAL LETTER L WITH DOT BELOW
;;  ḷ   U1E37   7735  \d{l}                LATIN SMALL LETTER L WITH DOT BELOW
;;  Ḹ   U1E38   7736  \d\=L                LATIN CAPITAL LETTER L WITH DOT BELOW AND MACRON
;;  Ḹ   U1E38   7736  \d\={L}              LATIN CAPITAL LETTER L WITH DOT BELOW AND MACRON
;;  ḹ   U1E39   7737  \d\=l                LATIN SMALL LETTER L WITH DOT BELOW AND MACRON
;;  ḹ   U1E39   7737  \d\={l}              LATIN SMALL LETTER L WITH DOT BELOW AND MACRON
;;  Ḿ   U1E3E   7742  \'M                  LATIN CAPITAL LETTER M WITH ACUTE
;;  Ḿ   U1E3E   7742  \'{M}                LATIN CAPITAL LETTER M WITH ACUTE
;;  ḿ   U1E3F   7743  \'m                  LATIN SMALL LETTER M WITH ACUTE
;;  ḿ   U1E3F   7743  \'{m}                LATIN SMALL LETTER M WITH ACUTE
;;  Ṁ   U1E40   7744  \.M                  LATIN CAPITAL LETTER M WITH DOT ABOVE
;;  Ṁ   U1E40   7744  \.{M}                LATIN CAPITAL LETTER M WITH DOT ABOVE
;;  ṁ   U1E41   7745  \.m                  LATIN SMALL LETTER M WITH DOT ABOVE
;;  ṁ   U1E41   7745  \.{m}                LATIN SMALL LETTER M WITH DOT ABOVE
;;  Ṃ   U1E42   7746  \d{M}                LATIN CAPITAL LETTER M WITH DOT BELOW
;;  ṃ   U1E43   7747  \d{m}                LATIN SMALL LETTER M WITH DOT BELOW
;;  Ṅ   U1E44   7748  \.N                  LATIN CAPITAL LETTER N WITH DOT ABOVE
;;  Ṅ   U1E44   7748  \.{N}                LATIN CAPITAL LETTER N WITH DOT ABOVE
;;  ṅ   U1E45   7749  \.n                  LATIN SMALL LETTER N WITH DOT ABOVE
;;  ṅ   U1E45   7749  \.{n}                LATIN SMALL LETTER N WITH DOT ABOVE
;;  Ṇ   U1E46   7750  \d{N}                LATIN CAPITAL LETTER N WITH DOT BELOW
;;  ṇ   U1E47   7751  \d{n}                LATIN SMALL LETTER N WITH DOT BELOW
;;  Ṍ   U1E4C   7756  \~\'O                LATIN CAPITAL LETTER O WITH TILDE AND ACUTE
;;  Ṍ   U1E4C   7756  \~\'{O}              LATIN CAPITAL LETTER O WITH TILDE AND ACUTE
;;  ṍ   U1E4D   7757  \~\'o                LATIN SMALL LETTER O WITH TILDE AND ACUTE
;;  ṍ   U1E4D   7757  \~\'{o}              LATIN SMALL LETTER O WITH TILDE AND ACUTE
;;  Ṏ   U1E4E   7758  \~\"O                LATIN CAPITAL LETTER O WITH TILDE AND DIAERESIS
;;  Ṏ   U1E4E   7758  \~\"{O}              LATIN CAPITAL LETTER O WITH TILDE AND DIAERESIS
;;  ṏ   U1E4F   7759  \~\"o                LATIN SMALL LETTER O WITH TILDE AND DIAERESIS
;;  ṏ   U1E4F   7759  \~\"{o}              LATIN SMALL LETTER O WITH TILDE AND DIAERESIS
;;  Ṑ   U1E50   7760  \=\`O                LATIN CAPITAL LETTER O WITH MACRON AND GRAVE
;;  Ṑ   U1E50   7760  \=\`{O}              LATIN CAPITAL LETTER O WITH MACRON AND GRAVE
;;  ṑ   U1E51   7761  \=\`o                LATIN SMALL LETTER O WITH MACRON AND GRAVE
;;  ṑ   U1E51   7761  \=\`{o}              LATIN SMALL LETTER O WITH MACRON AND GRAVE
;;  Ṓ   U1E52   7762  \=\'O                LATIN CAPITAL LETTER O WITH MACRON AND ACUTE
;;  Ṓ   U1E52   7762  \=\'{O}              LATIN CAPITAL LETTER O WITH MACRON AND ACUTE
;;  ṓ   U1E53   7763  \=\'o                LATIN SMALL LETTER O WITH MACRON AND ACUTE
;;  ṓ   U1E53   7763  \=\'{o}              LATIN SMALL LETTER O WITH MACRON AND ACUTE
;;  Ṕ   U1E54   7764  \'P                  LATIN CAPITAL LETTER P WITH ACUTE
;;  Ṕ   U1E54   7764  \'{P}                LATIN CAPITAL LETTER P WITH ACUTE
;;  ṕ   U1E55   7765  \'p                  LATIN SMALL LETTER P WITH ACUTE
;;  ṕ   U1E55   7765  \'{p}                LATIN SMALL LETTER P WITH ACUTE
;;  Ṗ   U1E56   7766  \.P                  LATIN CAPITAL LETTER P WITH DOT ABOVE
;;  Ṗ   U1E56   7766  \.{P}                LATIN CAPITAL LETTER P WITH DOT ABOVE
;;  ṗ   U1E57   7767  \.p                  LATIN SMALL LETTER P WITH DOT ABOVE
;;  ṗ   U1E57   7767  \.{p}                LATIN SMALL LETTER P WITH DOT ABOVE
;;  Ṙ   U1E58   7768  \.R                  LATIN CAPITAL LETTER R WITH DOT ABOVE
;;  Ṙ   U1E58   7768  \.{R}                LATIN CAPITAL LETTER R WITH DOT ABOVE
;;  ṙ   U1E59   7769  \.r                  LATIN SMALL LETTER R WITH DOT ABOVE
;;  ṙ   U1E59   7769  \.{r}                LATIN SMALL LETTER R WITH DOT ABOVE
;;  q̇   U0307   7769  \.q                  LATIN SMALL LETTER Q WITH DOT ABOVE
;;  q̇   U0307   7769  \.{q}                LATIN SMALL LETTER Q WITH DOT ABOVE
;;  Ṛ   U1E5A   7770  \d{R}                LATIN CAPITAL LETTER R WITH DOT BELOW
;;  ṛ   U1E5B   7771  \d{r}                LATIN SMALL LETTER R WITH DOT BELOW
;;  Ṝ   U1E5C   7772  \d\=R                LATIN CAPITAL LETTER R WITH DOT BELOW AND MACRON
;;  Ṝ   U1E5C   7772  \d\={R}              LATIN CAPITAL LETTER R WITH DOT BELOW AND MACRON
;;  ṝ   U1E5D   7773  \d\=r                LATIN SMALL LETTER R WITH DOT BELOW AND MACRON
;;  ṝ   U1E5D   7773  \d\={r}              LATIN SMALL LETTER R WITH DOT BELOW AND MACRON
;;  Ṡ   U1E60   7776  \.S                  LATIN CAPITAL LETTER S WITH DOT ABOVE
;;  Ṡ   U1E60   7776  \.{S}                LATIN CAPITAL LETTER S WITH DOT ABOVE
;;  ṡ   U1E61   7777  \.s                  LATIN SMALL LETTER S WITH DOT ABOVE
;;  ṡ   U1E61   7777  \.{s}                LATIN SMALL LETTER S WITH DOT ABOVE
;;  Ṣ   U1E62   7778  \d{S}                LATIN CAPITAL LETTER S WITH DOT BELOW
;;  ṣ   U1E63   7779  \d{s}                LATIN SMALL LETTER S WITH DOT BELOW
;;  Ṥ   U1E64   7780  \'\.S                LATIN CAPITAL LETTER S WITH ACUTE AND DOT ABOVE
;;  Ṥ   U1E64   7780  \'\.{S}              LATIN CAPITAL LETTER S WITH ACUTE AND DOT ABOVE
;;  ṥ   U1E65   7781  \'\.s                LATIN SMALL LETTER S WITH ACUTE AND DOT ABOVE
;;  ṥ   U1E65   7781  \'\.{s}              LATIN SMALL LETTER S WITH ACUTE AND DOT ABOVE
;;  Ṧ   U1E66   7782  \v\.S                LATIN CAPITAL LETTER S WITH CARON AND DOT ABOVE
;;  Ṧ   U1E66   7782  \v\.{S}              LATIN CAPITAL LETTER S WITH CARON AND DOT ABOVE
;;  ṧ   U1E67   7783  \v\.s                LATIN SMALL LETTER S WITH CARON AND DOT ABOVE
;;  ṧ   U1E67   7783  \v\.{s}              LATIN SMALL LETTER S WITH CARON AND DOT ABOVE
;;  Ṩ   U1E68   7784  \d\.S                LATIN CAPITAL LETTER S WITH DOT BELOW AND DOT ABOVE
;;  Ṩ   U1E68   7784  \d\.{S}              LATIN CAPITAL LETTER S WITH DOT BELOW AND DOT ABOVE
;;  ṩ   U1E69   7785  \d\.s                LATIN SMALL LETTER S WITH DOT BELOW AND DOT ABOVE
;;  ṩ   U1E69   7785  \d\.{s}              LATIN SMALL LETTER S WITH DOT BELOW AND DOT ABOVE
;;  Ṫ   U1E6A   7786  \.T                  LATIN CAPITAL LETTER T WITH DOT ABOVE
;;  Ṫ   U1E6A   7786  \.{T}                LATIN CAPITAL LETTER T WITH DOT ABOVE
;;  ṫ   U1E6B   7787  \.t                  LATIN SMALL LETTER T WITH DOT ABOVE
;;  ṫ   U1E6B   7787  \.{t}                LATIN SMALL LETTER T WITH DOT ABOVE
;;  Ṭ   U1E6C   7788  \d{T}                LATIN CAPITAL LETTER T WITH DOT BELOW
;;  ṭ   U1E6D   7789  \d{t}                LATIN SMALL LETTER T WITH DOT BELOW
;;  Ṹ   U1E78   7800  \~\'U                LATIN CAPITAL LETTER U WITH TILDE AND ACUTE
;;  Ṹ   U1E78   7800  \~\'{U}              LATIN CAPITAL LETTER U WITH TILDE AND ACUTE
;;  ṹ   U1E79   7801  \~\'u                LATIN SMALL LETTER U WITH TILDE AND ACUTE
;;  ṹ   U1E79   7801  \~\'{u}              LATIN SMALL LETTER U WITH TILDE AND ACUTE
;;  Ṻ   U1E7A   7802  \=\"U                LATIN CAPITAL LETTER U WITH MACRON AND DIAERESIS
;;  Ṻ   U1E7A   7802  \=\"{U}              LATIN CAPITAL LETTER U WITH MACRON AND DIAERESIS
;;  ṻ   U1E7B   7803  \=\"u                LATIN SMALL LETTER U WITH MACRON AND DIAERESIS
;;  ṻ   U1E7B   7803  \=\"{u}              LATIN SMALL LETTER U WITH MACRON AND DIAERESIS
;;  Ṽ   U1E7C   7804  \~V                  LATIN CAPITAL LETTER V WITH TILDE
;;  Ṽ   U1E7C   7804  \~{V}                LATIN CAPITAL LETTER V WITH TILDE
;;  ṽ   U1E7D   7805  \~v                  LATIN SMALL LETTER V WITH TILDE
;;  ṽ   U1E7D   7805  \~{v}                LATIN SMALL LETTER V WITH TILDE
;;  Ṿ   U1E7E   7806  \d{V}                LATIN CAPITAL LETTER V WITH DOT BELOW
;;  ṿ   U1E7F   7807  \d{v}                LATIN SMALL LETTER V WITH DOT BELOW
;;  Ẁ   U1E80   7808  \`W                  LATIN CAPITAL LETTER W WITH GRAVE
;;  Ẁ   U1E80   7808  \`{W}                LATIN CAPITAL LETTER W WITH GRAVE
;;  ẁ   U1E81   7809  \`w                  LATIN SMALL LETTER W WITH GRAVE
;;  ẁ   U1E81   7809  \`{w}                LATIN SMALL LETTER W WITH GRAVE
;;  Ẃ   U1E82   7810  \'W                  LATIN CAPITAL LETTER W WITH ACUTE
;;  Ẃ   U1E82   7810  \'{W}                LATIN CAPITAL LETTER W WITH ACUTE
;;  ẃ   U1E83   7811  \'w                  LATIN SMALL LETTER W WITH ACUTE
;;  ẃ   U1E83   7811  \'{w}                LATIN SMALL LETTER W WITH ACUTE
;;  Ẅ   U1E84   7812  \"W                  LATIN CAPITAL LETTER W WITH DIAERESIS
;;  Ẅ   U1E84   7812  \"{W}                LATIN CAPITAL LETTER W WITH DIAERESIS
;;  ẅ   U1E85   7813  \"w                  LATIN SMALL LETTER W WITH DIAERESIS
;;  ẅ   U1E85   7813  \"{w}                LATIN SMALL LETTER W WITH DIAERESIS
;;  Ẇ   U1E86   7814  \.W                  LATIN CAPITAL LETTER W WITH DOT ABOVE
;;  Ẇ   U1E86   7814  \.{W}                LATIN CAPITAL LETTER W WITH DOT ABOVE
;;  ẇ   U1E87   7815  \.w                  LATIN SMALL LETTER W WITH DOT ABOVE
;;  ẇ   U1E87   7815  \.{w}                LATIN SMALL LETTER W WITH DOT ABOVE
;;  Ẉ   U1E88   7816  \d{W}                LATIN CAPITAL LETTER W WITH DOT BELOW
;;  ẉ   U1E89   7817  \d{w}                LATIN SMALL LETTER W WITH DOT BELOW
;;  Ẋ   U1E8A   7818  \.X                  LATIN CAPITAL LETTER X WITH DOT ABOVE
;;  Ẋ   U1E8A   7818  \.{X}                LATIN CAPITAL LETTER X WITH DOT ABOVE
;;  ẋ   U1E8B   7819  \.x                  LATIN SMALL LETTER X WITH DOT ABOVE
;;  ẋ   U1E8B   7819  \.{x}                LATIN SMALL LETTER X WITH DOT ABOVE
;;  Ẍ   U1E8C   7820  \"X                  LATIN CAPITAL LETTER X WITH DIAERESIS
;;  Ẍ   U1E8C   7820  \"{X}                LATIN CAPITAL LETTER X WITH DIAERESIS
;;  ẍ   U1E8D   7821  \"x                  LATIN SMALL LETTER X WITH DIAERESIS
;;  ẍ   U1E8D   7821  \"{x}                LATIN SMALL LETTER X WITH DIAERESIS
;;  Ẏ   U1E8E   7822  \.Y                  LATIN CAPITAL LETTER Y WITH DOT ABOVE
;;  Ẏ   U1E8E   7822  \.{Y}                LATIN CAPITAL LETTER Y WITH DOT ABOVE
;;  ẏ   U1E8F   7823  \.y                  LATIN SMALL LETTER Y WITH DOT ABOVE
;;  ẏ   U1E8F   7823  \.{y}                LATIN SMALL LETTER Y WITH DOT ABOVE
;;  Ẑ   U1E90   7824  \^Z                  LATIN CAPITAL LETTER Z WITH CIRCUMFLEX
;;  Ẑ   U1E90   7824  \^{Z}                LATIN CAPITAL LETTER Z WITH CIRCUMFLEX
;;  ẑ   U1E91   7825  \^z                  LATIN SMALL LETTER Z WITH CIRCUMFLEX
;;  ẑ   U1E91   7825  \^{z}                LATIN SMALL LETTER Z WITH CIRCUMFLEX
;;  Ẓ   U1E92   7826  \d{Z}                LATIN CAPITAL LETTER Z WITH DOT BELOW
;;  ẓ   U1E93   7827  \d{z}                LATIN SMALL LETTER Z WITH DOT BELOW
;;  ẗ   U1E97   7831  \"t                  LATIN SMALL LETTER T WITH DIAERESIS
;;  ẗ   U1E97   7831  \"{t}                LATIN SMALL LETTER T WITH DIAERESIS
;;  Ạ   U1EA0   7840  \d{A}                LATIN CAPITAL LETTER A WITH DOT BELOW
;;  ạ   U1EA1   7841  \d{a}                LATIN SMALL LETTER A WITH DOT BELOW
;;  Ấ   U1EA4   7844  \^\'A                LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND ACUTE
;;  Ấ   U1EA4   7844  \^\'{A}              LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND ACUTE
;;  ấ   U1EA5   7845  \^\'a                LATIN SMALL LETTER A WITH CIRCUMFLEX AND ACUTE
;;  ấ   U1EA5   7845  \^\'{a}              LATIN SMALL LETTER A WITH CIRCUMFLEX AND ACUTE
;;  Ầ   U1EA6   7846  \^\`A                LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND GRAVE
;;  Ầ   U1EA6   7846  \^\`{A}              LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND GRAVE
;;  ầ   U1EA7   7847  \^\`a                LATIN SMALL LETTER A WITH CIRCUMFLEX AND GRAVE
;;  ầ   U1EA7   7847  \^\`{a}              LATIN SMALL LETTER A WITH CIRCUMFLEX AND GRAVE
;;  Ẫ   U1EAA   7850  \^\~A                LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND TILDE
;;  Ẫ   U1EAA   7850  \^\~{A}              LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND TILDE
;;  ẫ   U1EAB   7851  \^\~a                LATIN SMALL LETTER A WITH CIRCUMFLEX AND TILDE
;;  ẫ   U1EAB   7851  \^\~{a}              LATIN SMALL LETTER A WITH CIRCUMFLEX AND TILDE
;;  Ậ   U1EAC   7852  \^\d{A}              LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND DOT BELOW
;;  ậ   U1EAD   7853  \^\d{a}              LATIN SMALL LETTER A WITH CIRCUMFLEX AND DOT BELOW
;;  Ắ   U1EAE   7854  \u\'A                LATIN CAPITAL LETTER A WITH BREVE AND ACUTE
;;  Ắ   U1EAE   7854  \u\'{A}              LATIN CAPITAL LETTER A WITH BREVE AND ACUTE
;;  ắ   U1EAF   7855  \u\'a                LATIN SMALL LETTER A WITH BREVE AND ACUTE
;;  ắ   U1EAF   7855  \u\'{a}              LATIN SMALL LETTER A WITH BREVE AND ACUTE
;;  Ằ   U1EB0   7856  \u\`A                LATIN CAPITAL LETTER A WITH BREVE AND GRAVE
;;  Ằ   U1EB0   7856  \u\`{A}              LATIN CAPITAL LETTER A WITH BREVE AND GRAVE
;;  ằ   U1EB1   7857  \u\`a                LATIN SMALL LETTER A WITH BREVE AND GRAVE
;;  ằ   U1EB1   7857  \u\`{a}              LATIN SMALL LETTER A WITH BREVE AND GRAVE
;;  Ẵ   U1EB4   7860  \u\~A                LATIN CAPITAL LETTER A WITH BREVE AND TILDE
;;  Ẵ   U1EB4   7860  \u\~{A}              LATIN CAPITAL LETTER A WITH BREVE AND TILDE
;;  ẵ   U1EB5   7861  \u\~a                LATIN SMALL LETTER A WITH BREVE AND TILDE
;;  ẵ   U1EB5   7861  \u\~{a}              LATIN SMALL LETTER A WITH BREVE AND TILDE
;;  Ặ   U1EB6   7862  \u\d{A}              LATIN CAPITAL LETTER A WITH BREVE AND DOT BELOW
;;  ặ   U1EB7   7863  \u\d{a}              LATIN SMALL LETTER A WITH BREVE AND DOT BELOW
;;  Ẹ   U1EB8   7864  \d{E}                LATIN CAPITAL LETTER E WITH DOT BELOW
;;  ẹ   U1EB9   7865  \d{e}                LATIN SMALL LETTER E WITH DOT BELOW
;;  Ẽ   U1EBC   7868  \~E                  LATIN CAPITAL LETTER E WITH TILDE
;;  Ẽ   U1EBC   7868  \~{E}                LATIN CAPITAL LETTER E WITH TILDE
;;  ẽ   U1EBD   7869  \~e                  LATIN SMALL LETTER E WITH TILDE
;;  ẽ   U1EBD   7869  \~{e}                LATIN SMALL LETTER E WITH TILDE
;;  Ế   U1EBE   7870  \^\'E                LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND ACUTE
;;  Ế   U1EBE   7870  \^\'{E}              LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND ACUTE
;;  ế   U1EBF   7871  \^\'e                LATIN SMALL LETTER E WITH CIRCUMFLEX AND ACUTE
;;  ế   U1EBF   7871  \^\'{e}              LATIN SMALL LETTER E WITH CIRCUMFLEX AND ACUTE
;;  Ề   U1EC0   7872  \^\`E                LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND GRAVE
;;  Ề   U1EC0   7872  \^\`{E}              LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND GRAVE
;;  ề   U1EC1   7873  \^\`e                LATIN SMALL LETTER E WITH CIRCUMFLEX AND GRAVE
;;  ề   U1EC1   7873  \^\`{e}              LATIN SMALL LETTER E WITH CIRCUMFLEX AND GRAVE
;;  Ễ   U1EC4   7876  \^\~E                LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND TILDE
;;  Ễ   U1EC4   7876  \^\~{E}              LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND TILDE
;;  ễ   U1EC5   7877  \^\~e                LATIN SMALL LETTER E WITH CIRCUMFLEX AND TILDE
;;  ễ   U1EC5   7877  \^\~{e}              LATIN SMALL LETTER E WITH CIRCUMFLEX AND TILDE
;;  Ệ   U1EC6   7878  \^\d{E}              LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND DOT BELOW
;;  ệ   U1EC7   7879  \^\d{e}              LATIN SMALL LETTER E WITH CIRCUMFLEX AND DOT BELOW
;;  Ị   U1ECA   7882  \d{I}                LATIN CAPITAL LETTER I WITH DOT BELOW
;;  ị   U1ECB   7883  \d{i}                LATIN SMALL LETTER I WITH DOT BELOW
;;  Ọ   U1ECC   7884  \d{O}                LATIN CAPITAL LETTER O WITH DOT BELOW
;;  ọ   U1ECD   7885  \d{o}                LATIN SMALL LETTER O WITH DOT BELOW
;;  Ố   U1ED0   7888  \^\'O                LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND ACUTE
;;  Ố   U1ED0   7888  \^\'{O}              LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND ACUTE
;;  ố   U1ED1   7889  \^\'o                LATIN SMALL LETTER O WITH CIRCUMFLEX AND ACUTE
;;  ố   U1ED1   7889  \^\'{o}              LATIN SMALL LETTER O WITH CIRCUMFLEX AND ACUTE
;;  Ồ   U1ED2   7890  \^\`O                LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND GRAVE
;;  Ồ   U1ED2   7890  \^\`{O}              LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND GRAVE
;;  ồ   U1ED3   7891  \^\`o                LATIN SMALL LETTER O WITH CIRCUMFLEX AND GRAVE
;;  ồ   U1ED3   7891  \^\`{o}              LATIN SMALL LETTER O WITH CIRCUMFLEX AND GRAVE
;;  Ỗ   U1ED6   7894  \^\~O                LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND TILDE
;;  Ỗ   U1ED6   7894  \^\~{O}              LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND TILDE
;;  ỗ   U1ED7   7895  \^\~o                LATIN SMALL LETTER O WITH CIRCUMFLEX AND TILDE
;;  ỗ   U1ED7   7895  \^\~{o}              LATIN SMALL LETTER O WITH CIRCUMFLEX AND TILDE
;;  Ộ   U1ED8   7896  \^\d{O}              LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND DOT BELOW
;;  ộ   U1ED9   7897  \^\d{o}              LATIN SMALL LETTER O WITH CIRCUMFLEX AND DOT BELOW
;;  Ụ   U1EE4   7908  \d{U}                LATIN CAPITAL LETTER U WITH DOT BELOW
;;  ụ   U1EE5   7909  \d{u}                LATIN SMALL LETTER U WITH DOT BELOW
;;  Ỳ   U1EF2   7922  \`Y                  LATIN CAPITAL LETTER Y WITH GRAVE
;;  Ỳ   U1EF2   7922  \`{Y}                LATIN CAPITAL LETTER Y WITH GRAVE
;;  ỳ   U1EF3   7923  \`y                  LATIN SMALL LETTER Y WITH GRAVE
;;  ỳ   U1EF3   7923  \`{y}                LATIN SMALL LETTER Y WITH GRAVE
;;  Ỵ   U1EF4   7924  \d{Y}                LATIN CAPITAL LETTER Y WITH DOT BELOW
;;  ỵ   U1EF5   7925  \d{y}                LATIN SMALL LETTER Y WITH DOT BELOW
;;  Ỹ   U1EF8   7928  \~Y                  LATIN CAPITAL LETTER Y WITH TILDE
;;  Ỹ   U1EF8   7928  \~{Y}                LATIN CAPITAL LETTER Y WITH TILDE
;;  ỹ   U1EF9   7929  \~y                  LATIN SMALL LETTER Y WITH TILDE
;;  ỹ   U1EF9   7929  \~{y}                LATIN SMALL LETTER Y WITH TILDE
;;      U2001   8193  \quad                EM QUAD
;;  ‌    U200C   8204  \/                   ZERO WIDTH NON-JOINER
;;  –   U2013   8211  --                   EN DASH
;;  —   U2014   8212  ---                  EM DASH
;;  ‖   U2016   8214  \Vert                DOUBLE VERTICAL LINE
;;  ‘   U2018   8216  \grq                 LEFT SINGLE QUOTATION MARK
;;  ‘   U2018   8216  \lq                  LEFT SINGLE QUOTATION MARK
;;  ’   U2019   8217  \rq                  RIGHT SINGLE QUOTATION MARK
;;  ‚   U201A   8218  \glq                 SINGLE LOW-9 QUOTATION MARK
;;  “   U201C   8220  \"'                  LEFT DOUBLE QUOTATION MARK
;;  “   U201C   8220  \grqq                LEFT DOUBLE QUOTATION MARK
;;  “   U201C   8220  \ldq                 LEFT DOUBLE QUOTATION MARK
;;  ”   U201D   8221  \rdq                 RIGHT DOUBLE QUOTATION MARK
;;  „   U201E   8222  \"`                  DOUBLE LOW-9 QUOTATION MARK
;;  „   U201E   8222  \glqq                DOUBLE LOW-9 QUOTATION MARK
;;  †   U2020   8224  \dag                 DAGGER
;;  †   U2020   8224  \dagger              DAGGER
;;  ‡   U2021   8225  \ddag                DOUBLE DAGGER
;;  ‡   U2021   8225  \ddagger             DOUBLE DAGGER
;;  •   U2022   8226  \bullet              BULLET
;;  …   U2026   8230  \ldots               HORIZONTAL ELLIPSIS
;;      U2028   8232  \newline             LINE SEPARATOR
;;      U2029   8233  \par                 PARAGRAPH SEPARATOR
;;      U202F   8239  \,                   NARROW NO-BREAK SPACE
;;  ‰   U2030   8240  \permil              PER MILLE SIGN
;;  ‱   U2031   8241  \textpertenthousand  PER TEN THOUSAND SIGN
;;  ′   U2032   8242  \prime               PRIME
;;  ′   U2032   8242  \varprime            PRIME
;;  ‵   U2035   8245  \backprime           REVERSED PRIME
;;  ‹   U2039   8249  \flq                 SINGLE LEFT-POINTING ANGLE QUOTATION MARK
;;  ›   U203A   8250  \frq                 SINGLE RIGHT-POINTING ANGLE QUOTATION MARK
;;  ※   U203B   8251  \textreferencemark   REFERENCE MARK
;;  ‽   U203D   8253  \textinterrobang     INTERROBANG
;;  ⁄   U2044   8260  \textfractionsolidus FRACTION SLASH
;;  ⁅   U2045   8261  \textlquill          LEFT SQUARE BRACKET WITH QUILL
;;  ⁆   U2046   8262  \textrquill          RIGHT SQUARE BRACKET WITH QUILL
;;  ⁒   U2052   8274  \textdiscount        COMMERCIAL MINUS SIGN
;;  ⁰   U2070   8304  ^0                   SUPERSCRIPT ZERO
;;  ⁱ   U2071   8305  ^i                   SUPERSCRIPT LATIN SMALL LETTER I
;;  ⁴   U2074   8308  ^4                   SUPERSCRIPT FOUR
;;  ⁵   U2075   8309  ^5                   SUPERSCRIPT FIVE
;;  ⁶   U2076   8310  ^6                   SUPERSCRIPT SIX
;;  ⁷   U2077   8311  ^7                   SUPERSCRIPT SEVEN
;;  ⁸   U2078   8312  ^8                   SUPERSCRIPT EIGHT
;;  ⁹   U2079   8313  ^9                   SUPERSCRIPT NINE
;;  ⁺   U207A   8314  ^+                   SUPERSCRIPT PLUS SIGN
;;  ⁻   U207B   8315  ^-                   SUPERSCRIPT MINUS
;;  ⁼   U207C   8316  ^=                   SUPERSCRIPT EQUALS SIGN
;;  ⁽   U207D   8317  ^(                   SUPERSCRIPT LEFT PARENTHESIS
;;  ⁾   U207E   8318  ^)                   SUPERSCRIPT RIGHT PARENTHESIS
;;  ⁿ   U207F   8319  ^n                   SUPERSCRIPT LATIN SMALL LETTER N
;;  ₀   U2080   8320  _0                   SUBSCRIPT ZERO
;;  ₁   U2081   8321  _1                   SUBSCRIPT ONE
;;  ₂   U2082   8322  _2                   SUBSCRIPT TWO
;;  ₃   U2083   8323  _3                   SUBSCRIPT THREE
;;  ₄   U2084   8324  _4                   SUBSCRIPT FOUR
;;  ₅   U2085   8325  _5                   SUBSCRIPT FIVE
;;  ₆   U2086   8326  _6                   SUBSCRIPT SIX
;;  ₇   U2087   8327  _7                   SUBSCRIPT SEVEN
;;  ₈   U2088   8328  _8                   SUBSCRIPT EIGHT
;;  ₉   U2089   8329  _9                   SUBSCRIPT NINE
;;  ₊   U208A   8330  _+                   SUBSCRIPT PLUS SIGN
;;  ₋   U208B   8331  _-                   SUBSCRIPT MINUS
;;  ₌   U208C   8332  _=                   SUBSCRIPT EQUALS SIGN
;;  ₍   U208D   8333  _(                   SUBSCRIPT LEFT PARENTHESIS
;;  ₎   U208E   8334  _)                   SUBSCRIPT RIGHT PARENTHESIS
;;  ₐ   U2090   8336  _a                   LATIN SUBSCRIPT SMALL LETTER A
;;  ₑ   U2091   8337  _e                   LATIN SUBSCRIPT SMALL LETTER E
;;  ₒ   U2092   8338  _o                   LATIN SUBSCRIPT SMALL LETTER O
;;  ₓ   U2093   8339  _x                   LATIN SUBSCRIPT SMALL LETTER X
;;  ₕ   U2095   8341  _h                   LATIN SUBSCRIPT SMALL LETTER H
;;  ₖ   U2096   8342  _k                   LATIN SUBSCRIPT SMALL LETTER K
;;  ₗ   U2097   8343  _l                   LATIN SUBSCRIPT SMALL LETTER L
;;  ₘ   U2098   8344  _m                   LATIN SUBSCRIPT SMALL LETTER M
;;  ₙ   U2099   8345  _n                   LATIN SUBSCRIPT SMALL LETTER N
;;  ₚ   U209A   8346  _p                   LATIN SUBSCRIPT SMALL LETTER P
;;  ₛ   U209B   8347  _s                   LATIN SUBSCRIPT SMALL LETTER S
;;  ₜ   U209C   8348  _t                   LATIN SUBSCRIPT SMALL LETTER T
;;  ₡   U20A1   8353  \colon               COLON SIGN
;;  ₡   U20A1   8353  \textcolonmonetary   COLON SIGN
;;  ₢   U20A2   8354  \cruzeiro            CRUZEIRO SIGN
;;  ₤   U20A4   8356  \lira                LIRA SIGN
;;  ₤   U20A4   8356  \textlira            LIRA SIGN
;;  ₥   U20A5   8357  \mill                MILL SIGN
;;  ₦   U20A6   8358  \naira               NAIRA SIGN
;;  ₦   U20A6   8358  \textnaira           NAIRA SIGN
;;  ₧   U20A7   8359  \peseta              PESETA SIGN
;;  ₨   U20A8   8360  \rupee               RUPEE SIGN
;;  ₩   U20A9   8361  \textwon             WON SIGN
;;  ₩   U20A9   8361  \won                 WON SIGN
;;  ₫   U20AB   8363  \dong                DONG SIGN
;;  €   U20AC   8364  \euro                EURO SIGN
;;  ₭   U20AD   8365  \kip                 KIP SIGN
;;  ₮   U20AE   8366  \tugrik              TUGRIK SIGN
;;  ₯   U20AF   8367  \drachma             DRACHMA SIGN
;;  ₱   U20B1   8369  \peso                PESO SIGN
;;  ₱   U20B1   8369  \textpeso            PESO SIGN
;;  ₲   U20B2   8370  \guarani             GUARANI SIGN
;;  ₳   U20B3   8371  \austral             AUSTRAL SIGN
;;  ₴   U20B4   8372  \hryvnia             HRYVNIA SIGN
;;  ₵   U20B5   8373  \cedi                CEDI SIGN
;;  ₷   U20B7   8375  \spesmilo            SPESMILO SIGN
;;  ₸   U20B8   8376  \tenge               TENGE SIGN
;;  ₼   U20BC   8380  \manat               MANAT SIGN
;;  ₽   U20BD   8381  \ruble               RUBLE SIGN
;;  ₾   U20BE   8382  \lari                LARI SIGN
;;  ⃗    U20D7   8407  \vec                 COMBINING RIGHT ARROW ABOVE
;;  ⃝    U20DD   8413  \textbigcircle       COMBINING ENCLOSING CIRCLE
;;  ℃   U2103   8451  \celsius             DEGREE CELSIUS
;;  ℏ   U210F   8463  \hbar                PLANCK CONSTANT OVER TWO PI
;;  ℐ   U2110   8464  \mathscr{I}          SCRIPT CAPITAL I
;;  ℑ   U2111   8465  \Im                  BLACK-LETTER CAPITAL I
;;  ℓ   U2113   8467  \ell                 SCRIPT SMALL L
;;  ℕ   U2115   8469  \Bbb{N}              DOUBLE-STRUCK CAPITAL N
;;  №   U2116   8470  \numero              NUMERO SIGN
;;  №   U2116   8470  \textnumero          NUMERO SIGN
;;  ℗   U2117   8471  \textcircledP        SOUND RECORDING COPYRIGHT
;;  ℘   U2118   8472  \wp                  SCRIPT CAPITAL P
;;  ℙ   U2119   8473  \Bbb{P}              DOUBLE-STRUCK CAPITAL P
;;  ℜ   U211C   8476  \Re                  BLACK-LETTER CAPITAL R
;;  ℝ   U211D   8477  \Bbb{R}              DOUBLE-STRUCK CAPITAL R
;;  ℞   U211E   8478  \textrecipe          PRESCRIPTION TAKE
;;  ℠   U2120   8480  ^{SM}                SERVICE MARK
;;  ℡   U2121   8481  \telephone           TELEPHONE SIGN
;;  ℡   U2121   8481  ^{TEL}               TELEPHONE SIGN
;;  ™   U2122   8482  ^{TM}                TRADE MARK SIGN
;;  ℤ   U2124   8484  \Bbb{Z}              DOUBLE-STRUCK CAPITAL Z
;;  ℥   U2125   8485  \ounce               OUNCE SIGN
;;  Ω   U2126   8486  \ohm                 OHM SIGN
;;  ℧   U2127   8487  \mho                 INVERTED OHM SIGN
;;  K   U212A   8490  \kelvin              KELVIN SIGN
;;  Å   U212B   8491  \angstrom            ANGSTROM SIGN
;;  ℮   U212E   8494  \textestimated       ESTIMATED SYMBOL
;;  ℵ   U2135   8501  \aleph               ALEF SYMBOL
;;  ℶ   U2136   8502  \beth                BET SYMBOL
;;  ℷ   U2137   8503  \gimel               GIMEL SYMBOL
;;  ℸ   U2138   8504  \daleth              DALET SYMBOL
;;  ℻   U213B   8507  \facsimile           FACSIMILE SIGN
;;  ⅌   U214C   8524  \per                 PER SIGN
;;  ⅓   U2153   8531  \frac13              VULGAR FRACTION ONE THIRD
;;  ⅔   U2154   8532  \frac23              VULGAR FRACTION TWO THIRDS
;;  ⅕   U2155   8533  \frac15              VULGAR FRACTION ONE FIFTH
;;  ⅖   U2156   8534  \frac25              VULGAR FRACTION TWO FIFTHS
;;  ⅗   U2157   8535  \frac35              VULGAR FRACTION THREE FIFTHS
;;  ⅘   U2158   8536  \frac45              VULGAR FRACTION FOUR FIFTHS
;;  ⅙   U2159   8537  \frac16              VULGAR FRACTION ONE SIXTH
;;  ⅚   U215A   8538  \frac56              VULGAR FRACTION FIVE SIXTHS
;;  ⅛   U215B   8539  \frac18              VULGAR FRACTION ONE EIGHTH
;;  ⅜   U215C   8540  \frac38              VULGAR FRACTION THREE EIGHTHS
;;  ⅝   U215D   8541  \frac58              VULGAR FRACTION FIVE EIGHTHS
;;  ⅞   U215E   8542  \frac78              VULGAR FRACTION SEVEN EIGHTHS
;;  ⅟   U215F   8543  \frac1               FRACTION NUMERATOR ONE
;;  ←   U2190   8592  \gets                LEFTWARDS ARROW
;;  ←   U2190   8592  \leftarrow           LEFTWARDS ARROW
;;  ←   U2190   8592  \longleftarrow       LEFTWARDS ARROW
;;  ↑   U2191   8593  \uparrow             UPWARDS ARROW
;;  →   U2192   8594  \longrightarrow      RIGHTWARDS ARROW
;;  →   U2192   8594  \rightarrow          RIGHTWARDS ARROW
;;  →   U2192   8594  \to                  RIGHTWARDS ARROW
;;  ↓   U2193   8595  \downarrow           DOWNWARDS ARROW
;;  ↔   U2194   8596  \leftrightarrow      LEFT RIGHT ARROW
;;  ↔   U2194   8596  \longleftrightarrow  LEFT RIGHT ARROW
;;  ↕   U2195   8597  \updownarrow         UP DOWN ARROW
;;  ↖   U2196   8598  \nwarrow             NORTH WEST ARROW
;;  ↗   U2197   8599  \nearrow             NORTH EAST ARROW
;;  ↘   U2198   8600  \searrow             SOUTH EAST ARROW
;;  ↙   U2199   8601  \swarrow             SOUTH WEST ARROW
;;  ↚   U219A   8602  \nleftarrow          LEFTWARDS ARROW WITH STROKE
;;  ↛   U219B   8603  \nrightarrow         RIGHTWARDS ARROW WITH STROKE
;;  ↝   U219D   8605  \leadsto             RIGHTWARDS WAVE ARROW
;;  ↞   U219E   8606  \twoheadleftarrow    LEFTWARDS TWO HEADED ARROW
;;  ↠   U21A0   8608  \twoheadrightarrow   RIGHTWARDS TWO HEADED ARROW
;;  ↢   U21A2   8610  \leftarrowtail       LEFTWARDS ARROW WITH TAIL
;;  ↣   U21A3   8611  \rightarrowtail      RIGHTWARDS ARROW WITH TAIL
;;  ↦   U21A6   8614  \longmapsto          RIGHTWARDS ARROW FROM BAR
;;  ↦   U21A6   8614  \mapsto              RIGHTWARDS ARROW FROM BAR
;;  ↩   U21A9   8617  \hookleftarrow       LEFTWARDS ARROW WITH HOOK
;;  ↪   U21AA   8618  \hookrightarrow      RIGHTWARDS ARROW WITH HOOK
;;  ↫   U21AB   8619  \looparrowleft       LEFTWARDS ARROW WITH LOOP
;;  ↬   U21AC   8620  \looparrowright      RIGHTWARDS ARROW WITH LOOP
;;  ↭   U21AD   8621  \leftrightsquigarrow LEFT RIGHT WAVE ARROW
;;  ↮   U21AE   8622  \nleftrightarrow     LEFT RIGHT ARROW WITH STROKE
;;  ↰   U21B0   8624  \Lsh                 UPWARDS ARROW WITH TIP LEFTWARDS
;;  ↱   U21B1   8625  \Rsh                 UPWARDS ARROW WITH TIP RIGHTWARDS
;;  ↶   U21B6   8630  \curvearrowleft      ANTICLOCKWISE TOP SEMICIRCLE ARROW
;;  ↷   U21B7   8631  \curvearrowright     CLOCKWISE TOP SEMICIRCLE ARROW
;;  ↺   U21BA   8634  \circlearrowleft     ANTICLOCKWISE OPEN CIRCLE ARROW
;;  ↻   U21BB   8635  \circlearrowright    CLOCKWISE OPEN CIRCLE ARROW
;;  ↼   U21BC   8636  \leftharpoonup       LEFTWARDS HARPOON WITH BARB UPWARDS
;;  ↽   U21BD   8637  \leftharpoondown     LEFTWARDS HARPOON WITH BARB DOWNWARDS
;;  ↾   U21BE   8638  \uprightharpoon      UPWARDS HARPOON WITH BARB RIGHTWARDS
;;  ↿   U21BF   8639  \upleftharpoon       UPWARDS HARPOON WITH BARB LEFTWARDS
;;  ⇀   U21C0   8640  \rightharpoonup      RIGHTWARDS HARPOON WITH BARB UPWARDS
;;  ⇁   U21C1   8641  \rightharpoondown    RIGHTWARDS HARPOON WITH BARB DOWNWARDS
;;  ⇂   U21C2   8642  \downrightharpoon    DOWNWARDS HARPOON WITH BARB RIGHTWARDS
;;  ⇃   U21C3   8643  \downleftharpoon     DOWNWARDS HARPOON WITH BARB LEFTWARDS
;;  ⇄   U21C4   8644  \rightleftarrows     RIGHTWARDS ARROW OVER LEFTWARDS ARROW
;;  ⇆   U21C6   8646  \leftrightarrows     LEFTWARDS ARROW OVER RIGHTWARDS ARROW
;;  ⇇   U21C7   8647  \leftleftarrows      LEFTWARDS PAIRED ARROWS
;;  ⇈   U21C8   8648  \upuparrows          UPWARDS PAIRED ARROWS
;;  ⇉   U21C9   8649  \rightrightarrows    RIGHTWARDS PAIRED ARROWS
;;  ⇊   U21CA   8650  \downdownarrows      DOWNWARDS PAIRED ARROWS
;;  ⇋   U21CB   8651  \leftrightharpoons   LEFTWARDS HARPOON OVER RIGHTWARDS HARPOON
;;  ⇌   U21CC   8652  \rightleftharpoons   RIGHTWARDS HARPOON OVER LEFTWARDS HARPOON
;;  ⇍   U21CD   8653  \nLeftarrow          LEFTWARDS DOUBLE ARROW WITH STROKE
;;  ⇎   U21CE   8654  \nLeftrightarrow     LEFT RIGHT DOUBLE ARROW WITH STROKE
;;  ⇏   U21CF   8655  \nRightarrow         RIGHTWARDS DOUBLE ARROW WITH STROKE
;;  ⇐   U21D0   8656  \Leftarrow           LEFTWARDS DOUBLE ARROW
;;  ⇐   U21D0   8656  \Longleftarrow       LEFTWARDS DOUBLE ARROW
;;  ⇑   U21D1   8657  \Uparrow             UPWARDS DOUBLE ARROW
;;  ⇒   U21D2   8658  \Longrightarrow      RIGHTWARDS DOUBLE ARROW
;;  ⇒   U21D2   8658  \Rightarrow          RIGHTWARDS DOUBLE ARROW
;;  ⇓   U21D3   8659  \Downarrow           DOWNWARDS DOUBLE ARROW
;;  ⇔   U21D4   8660  \Leftrightarrow      LEFT RIGHT DOUBLE ARROW
;;  ⇔   U21D4   8660  \Longleftrightarrow  LEFT RIGHT DOUBLE ARROW
;;  ⇔   U21D4   8660  \iff                 LEFT RIGHT DOUBLE ARROW
;;  ⇕   U21D5   8661  \Updownarrow         UP DOWN DOUBLE ARROW
;;  ⇚   U21DA   8666  \Lleftarrow          LEFTWARDS TRIPLE ARROW
;;  ⇛   U21DB   8667  \Rrightarrow         RIGHTWARDS TRIPLE ARROW
;;  ⇝   U21DD   8669  \squigarrowright     RIGHTWARDS SQUIGGLE ARROW
;;  ∀   U2200   8704  \forall              FOR ALL
;;  ∁   U2201   8705  \complement          COMPLEMENT
;;  ∂   U2202   8706  \partial             PARTIAL DIFFERENTIAL
;;  ∃   U2203   8707  \exists              THERE EXISTS
;;  ∄   U2204   8708  \nexists             THERE DOES NOT EXIST
;;  ∅   U2205   8709  \emptyset            EMPTY SET
;;  ∇   U2207   8711  \nabla               NABLA
;;  ∈   U2208   8712  \in                  ELEMENT OF
;;  ∉   U2209   8713  \notin               NOT AN ELEMENT OF
;;  ∋   U220B   8715  \ni                  CONTAINS AS MEMBER
;;  ∍   U220D   8717  \backepsilon         SMALL CONTAINS AS MEMBER
;;  ∎   U220E   8718  \qed                 END OF PROOF
;;  ∏   U220F   8719  \prod                N-ARY PRODUCT
;;  ∐   U2210   8720  \amalg               N-ARY COPRODUCT
;;  ∐   U2210   8720  \coprod              N-ARY COPRODUCT
;;  ∐   U2210   8720  \smallamalg          N-ARY COPRODUCT
;;  ∑   U2211   8721  \sum                 N-ARY SUMMATION
;;  −   U2212   8722  \minus               MINUS SIGN
;;  ∓   U2213   8723  \mp                  MINUS-OR-PLUS SIGN
;;  ∔   U2214   8724  \dotplus             DOT PLUS
;;  ∖   U2216   8726  \setminus            SET MINUS
;;  ∖   U2216   8726  \smallsetminus       SET MINUS
;;  ∗   U2217   8727  \ast                 ASTERISK OPERATOR
;;  ∘   U2218   8728  \circ                RING OPERATOR
;;  √   U221A   8730  \surd                SQUARE ROOT
;;  ∝   U221D   8733  \propto              PROPORTIONAL TO
;;  ∝   U221D   8733  \varpropto           PROPORTIONAL TO
;;  ∞   U221E   8734  \infty               INFINITY
;;  ∠   U2220   8736  \angle               ANGLE
;;  ∡   U2221   8737  \measuredangle       MEASURED ANGLE
;;  ∢   U2222   8738  \sphericalangle      SPHERICAL ANGLE
;;  ∣   U2223   8739  \mid                 DIVIDES
;;  ∣   U2223   8739  \shortmid            DIVIDES
;;  ∤   U2224   8740  \nmid                DOES NOT DIVIDE
;;  ∤   U2224   8740  \nshortmid           DOES NOT DIVIDE
;;  ∥   U2225   8741  \parallel            PARALLEL TO
;;  ∥   U2225   8741  \shortparallel       PARALLEL TO
;;  ∦   U2226   8742  \nparallel           NOT PARALLEL TO
;;  ∦   U2226   8742  \nshortparallel      NOT PARALLEL TO
;;  ∧   U2227   8743  \wedge               LOGICAL AND
;;  ∨   U2228   8744  \vee                 LOGICAL OR
;;  ∩   U2229   8745  \cap                 INTERSECTION
;;  ∪   U222A   8746  \cup                 UNION
;;  ∫   U222B   8747  \int                 INTEGRAL
;;  ∮   U222E   8750  \oint                CONTOUR INTEGRAL
;;  ∴   U2234   8756  \therefore           THEREFORE
;;  ∵   U2235   8757  \because             BECAUSE
;;  ∼   U223C   8764  \sim                 TILDE OPERATOR
;;  ∼   U223C   8764  \thicksim            TILDE OPERATOR
;;  ∽   U223D   8765  \backsim             REVERSED TILDE
;;  ≀   U2240   8768  \wr                  WREATH PRODUCT
;;  ≁   U2241   8769  \nsim                NOT TILDE
;;  ≃   U2243   8771  \simeq               ASYMPTOTICALLY EQUAL TO
;;  ≄   U2244   8772  \nsimeq              NOT ASYMPTOTICALLY EQUAL TO
;;  ≅   U2245   8773  \cong                APPROXIMATELY EQUAL TO
;;  ≇   U2247   8775  \ncong               NEITHER APPROXIMATELY NOR ACTUALLY EQUAL TO
;;  ≈   U2248   8776  \approx              ALMOST EQUAL TO
;;  ≈   U2248   8776  \thickapprox         ALMOST EQUAL TO
;;  ≉   U2249   8777  \napprox             NOT ALMOST EQUAL TO
;;  ≊   U224A   8778  \approxeq            ALMOST EQUAL OR EQUAL TO
;;  ≌   U224C   8780  \backcong            ALL EQUAL TO
;;  ≍   U224D   8781  \asymp               EQUIVALENT TO
;;  ≎   U224E   8782  \Bumpeq              GEOMETRICALLY EQUIVALENT TO
;;  ≏   U224F   8783  \bumpeq              DIFFERENCE BETWEEN
;;  ≐   U2250   8784  \doteq               APPROACHES THE LIMIT
;;  ≑   U2251   8785  \doteqdot            GEOMETRICALLY EQUAL TO
;;  ≒   U2252   8786  \fallingdotseq       APPROXIMATELY EQUAL TO OR THE IMAGE OF
;;  ≓   U2253   8787  \risingdotseq        IMAGE OF OR APPROXIMATELY EQUAL TO
;;  ≔   U2254   8788  \coloneq             COLON EQUALS
;;  ≕   U2255   8789  \eqcolon             EQUALS COLON
;;  ≖   U2256   8790  \eqcirc              RING IN EQUAL TO
;;  ≗   U2257   8791  \circeq              RING EQUAL TO
;;  ≙   U2259   8793  \defs                ESTIMATES
;;  ≜   U225C   8796  \triangleq           DELTA EQUAL TO
;;  ≠   U2260   8800  \ne                  NOT EQUAL TO
;;  ≠   U2260   8800  \neq                 NOT EQUAL TO
;;  ≡   U2261   8801  \equiv               IDENTICAL TO
;;  ≢   U2262   8802  \nequiv              NOT IDENTICAL TO
;;  ≤   U2264   8804  \le                  LESS-THAN OR EQUAL TO
;;  ≤   U2264   8804  \leq                 LESS-THAN OR EQUAL TO
;;  ≤   U2264   8804  \leqslant            LESS-THAN OR EQUAL TO
;;  ≥   U2265   8805  \ge                  GREATER-THAN OR EQUAL TO
;;  ≥   U2265   8805  \geq                 GREATER-THAN OR EQUAL TO
;;  ≥   U2265   8805  \geqslant            GREATER-THAN OR EQUAL TO
;;  ≦   U2266   8806  \leqq                LESS-THAN OVER EQUAL TO
;;  ≧   U2267   8807  \geqq                GREATER-THAN OVER EQUAL TO
;;  ≨   U2268   8808  \lneq                LESS-THAN BUT NOT EQUAL TO
;;  ≨   U2268   8808  \lneqq               LESS-THAN BUT NOT EQUAL TO
;;  ≨   U2268   8808  \lvertneqq           LESS-THAN BUT NOT EQUAL TO
;;  ≩   U2269   8809  \gneq                GREATER-THAN BUT NOT EQUAL TO
;;  ≩   U2269   8809  \gneqq               GREATER-THAN BUT NOT EQUAL TO
;;  ≩   U2269   8809  \gvertneqq           GREATER-THAN BUT NOT EQUAL TO
;;  ≪   U226A   8810  \ll                  MUCH LESS-THAN
;;  ≫   U226B   8811  \gg                  MUCH GREATER-THAN
;;  ≬   U226C   8812  \between             BETWEEN
;;  ≮   U226E   8814  \nless               NOT LESS-THAN
;;  ≯   U226F   8815  \ngtr                NOT GREATER-THAN
;;  ≰   U2270   8816  \nleq                NEITHER LESS-THAN NOR EQUAL TO
;;  ≰   U2270   8816  \nleqq               NEITHER LESS-THAN NOR EQUAL TO
;;  ≰   U2270   8816  \nleqslant           NEITHER LESS-THAN NOR EQUAL TO
;;  ≱   U2271   8817  \ngeq                NEITHER GREATER-THAN NOR EQUAL TO
;;  ≱   U2271   8817  \ngeqq               NEITHER GREATER-THAN NOR EQUAL TO
;;  ≱   U2271   8817  \ngeqslant           NEITHER GREATER-THAN NOR EQUAL TO
;;  ≲   U2272   8818  \lessapprox          LESS-THAN OR EQUIVALENT TO
;;  ≲   U2272   8818  \lesssim             LESS-THAN OR EQUIVALENT TO
;;  ≳   U2273   8819  \gtrapprox           GREATER-THAN OR EQUIVALENT TO
;;  ≳   U2273   8819  \gtrsim              GREATER-THAN OR EQUIVALENT TO
;;  ≶   U2276   8822  \lessgtr             LESS-THAN OR GREATER-THAN
;;  ≷   U2277   8823  \gtrless             GREATER-THAN OR LESS-THAN
;;  ≺   U227A   8826  \prec                PRECEDES
;;  ≻   U227B   8827  \succ                SUCCEEDS
;;  ≼   U227C   8828  \curlypreceq         PRECEDES OR EQUAL TO
;;  ≼   U227C   8828  \preceq              PRECEDES OR EQUAL TO
;;  ≽   U227D   8829  \succcurlyeq         SUCCEEDS OR EQUAL TO
;;  ≽   U227D   8829  \succeq              SUCCEEDS OR EQUAL TO
;;  ≾   U227E   8830  \precapprox          PRECEDES OR EQUIVALENT TO
;;  ≾   U227E   8830  \precsim             PRECEDES OR EQUIVALENT TO
;;  ≿   U227F   8831  \succapprox          SUCCEEDS OR EQUIVALENT TO
;;  ≿   U227F   8831  \succsim             SUCCEEDS OR EQUIVALENT TO
;;  ⊀   U2280   8832  \nprec               DOES NOT PRECEDE
;;  ⊁   U2281   8833  \nsucc               DOES NOT SUCCEED
;;  ⊂   U2282   8834  \subset              SUBSET OF
;;  ⊃   U2283   8835  \supset              SUPERSET OF
;;  ⊄   U2284   8836  \nsubset             NOT A SUBSET OF
;;  ⊅   U2285   8837  \nsupset             NOT A SUPERSET OF
;;  ⊆   U2286   8838  \subseteq            SUBSET OF OR EQUAL TO
;;  ⊆   U2286   8838  \subseteqq           SUBSET OF OR EQUAL TO
;;  ⊇   U2287   8839  \supseteq            SUPERSET OF OR EQUAL TO
;;  ⊇   U2287   8839  \supseteqq           SUPERSET OF OR EQUAL TO
;;  ⊈   U2288   8840  \nsubseteq           NEITHER A SUBSET OF NOR EQUAL TO
;;  ⊈   U2288   8840  \nsubseteqq          NEITHER A SUBSET OF NOR EQUAL TO
;;  ⊉   U2289   8841  \nsupseteq           NEITHER A SUPERSET OF NOR EQUAL TO
;;  ⊉   U2289   8841  \nsupseteqq          NEITHER A SUPERSET OF NOR EQUAL TO
;;  ⊊   U228A   8842  \subsetneq           SUBSET OF WITH NOT EQUAL TO
;;  ⊊   U228A   8842  \subsetneqq          SUBSET OF WITH NOT EQUAL TO
;;  ⊋   U228B   8843  \supsetneq           SUPERSET OF WITH NOT EQUAL TO
;;  ⊋   U228B   8843  \supsetneqq          SUPERSET OF WITH NOT EQUAL TO
;;  ⊎   U228E   8846  \uplus               MULTISET UNION
;;  ⊏   U228F   8847  \sqsubset            SQUARE IMAGE OF
;;  ⊐   U2290   8848  \sqsupset            SQUARE ORIGINAL OF
;;  ⊑   U2291   8849  \sqsubseteq          SQUARE IMAGE OF OR EQUAL TO
;;  ⊒   U2292   8850  \sqsupseteq          SQUARE ORIGINAL OF OR EQUAL TO
;;  ⊓   U2293   8851  \sqcap               SQUARE CAP
;;  ⊔   U2294   8852  \sqcup               SQUARE CUP
;;  ⊕   U2295   8853  \oplus               CIRCLED PLUS
;;  ⊖   U2296   8854  \ominus              CIRCLED MINUS
;;  ⊗   U2297   8855  \otimes              CIRCLED TIMES
;;  ⊘   U2298   8856  \oslash              CIRCLED DIVISION SLASH
;;  ⊙   U2299   8857  \odot                CIRCLED DOT OPERATOR
;;  ⊚   U229A   8858  \circledcirc         CIRCLED RING OPERATOR
;;  ⊛   U229B   8859  \circledast          CIRCLED ASTERISK OPERATOR
;;  ⊝   U229D   8861  \circleddash         CIRCLED DASH
;;  ⊞   U229E   8862  \boxplus             SQUARED PLUS
;;  ⊟   U229F   8863  \boxminus            SQUARED MINUS
;;  ⊠   U22A0   8864  \boxtimes            SQUARED TIMES
;;  ⊡   U22A1   8865  \dotsquare           SQUARED DOT OPERATOR
;;  ⊢   U22A2   8866  \vdash               RIGHT TACK
;;  ⊣   U22A3   8867  \dashv               LEFT TACK
;;  ⊤   U22A4   8868  \top                 DOWN TACK
;;  ⊥   U22A5   8869  \bot                 UP TACK
;;  ⊥   U22A5   8869  \perp                UP TACK
;;  ⊧   U22A7   8871  \models              MODELS
;;  ⊨   U22A8   8872  \vDash               TRUE
;;  ⊩   U22A9   8873  \Vdash               FORCES
;;  ⊪   U22AA   8874  \Vvdash              TRIPLE VERTICAL BAR RIGHT TURNSTILE
;;  ⊬   U22AC   8876  \nvdash              DOES NOT PROVE
;;  ⊭   U22AD   8877  \nvDash              NOT TRUE
;;  ⊮   U22AE   8878  \nVdash              DOES NOT FORCE
;;  ⊯   U22AF   8879  \nVDash              NEGATED DOUBLE VERTICAL BAR DOUBLE RIGHT TURNSTILE
;;  ⊲   U22B2   8882  \vartriangleleft     NORMAL SUBGROUP OF
;;  ⊳   U22B3   8883  \vartriangleright    CONTAINS AS NORMAL SUBGROUP
;;  ⊴   U22B4   8884  \trianglelefteq      NORMAL SUBGROUP OF OR EQUAL TO
;;  ⊵   U22B5   8885  \trianglerighteq     CONTAINS AS NORMAL SUBGROUP OR EQUAL TO
;;  ⊸   U22B8   8888  \multimap            MULTIMAP
;;  ⊺   U22BA   8890  \intercal            INTERCALATE
;;  ⊻   U22BB   8891  \veebar              XOR
;;  ⊼   U22BC   8892  \barwedge            NAND
;;  ⋀   U22C0   8896  \bigwedge            N-ARY LOGICAL AND
;;  ⋁   U22C1   8897  \bigvee              N-ARY LOGICAL OR
;;  ⋂   U22C2   8898  \bigcap              N-ARY INTERSECTION
;;  ⋃   U22C3   8899  \bigcup              N-ARY UNION
;;  ⋄   U22C4   8900  \diamond             DIAMOND OPERATOR
;;  ⋆   U22C6   8902  \star                STAR OPERATOR
;;  ⋇   U22C7   8903  \divideontimes       DIVISION TIMES
;;  ⋈   U22C8   8904  \Join                BOWTIE
;;  ⋈   U22C8   8904  \bowtie              BOWTIE
;;  ⋉   U22C9   8905  \ltimes              LEFT NORMAL FACTOR SEMIDIRECT PRODUCT
;;  ⋊   U22CA   8906  \rtimes              RIGHT NORMAL FACTOR SEMIDIRECT PRODUCT
;;  ⋋   U22CB   8907  \leftthreetimes      LEFT SEMIDIRECT PRODUCT
;;  ⋌   U22CC   8908  \rightthreetimes     RIGHT SEMIDIRECT PRODUCT
;;  ⋍   U22CD   8909  \backsimeq           REVERSED TILDE EQUALS
;;  ⋎   U22CE   8910  \curlyvee            CURLY LOGICAL OR
;;  ⋏   U22CF   8911  \curlywedge          CURLY LOGICAL AND
;;  ⋐   U22D0   8912  \Subset              DOUBLE SUBSET
;;  ⋑   U22D1   8913  \Supset              DOUBLE SUPERSET
;;  ⋒   U22D2   8914  \Cap                 DOUBLE INTERSECTION
;;  ⋓   U22D3   8915  \Cup                 DOUBLE UNION
;;  ⋔   U22D4   8916  \pitchfork           PITCHFORK
;;  ⋖   U22D6   8918  \lessdot             LESS-THAN WITH DOT
;;  ⋗   U22D7   8919  \gtrdot              GREATER-THAN WITH DOT
;;  ⋘   U22D8   8920  \Ll                  VERY MUCH LESS-THAN
;;  ⋙   U22D9   8921  \ggg                 VERY MUCH GREATER-THAN
;;  ⋚   U22DA   8922  \lesseqgtr           LESS-THAN EQUAL TO OR GREATER-THAN
;;  ⋚   U22DA   8922  \lesseqqgtr          LESS-THAN EQUAL TO OR GREATER-THAN
;;  ⋛   U22DB   8923  \gtreqless           GREATER-THAN EQUAL TO OR LESS-THAN
;;  ⋛   U22DB   8923  \gtreqqless          GREATER-THAN EQUAL TO OR LESS-THAN
;;  ⋜   U22DC   8924  \eqslantless         EQUAL TO OR LESS-THAN
;;  ⋝   U22DD   8925  \eqslantgtr          EQUAL TO OR GREATER-THAN
;;  ⋞   U22DE   8926  \curlyeqprec         EQUAL TO OR PRECEDES
;;  ⋟   U22DF   8927  \curlyeqsucc         EQUAL TO OR SUCCEEDS
;;  ⋠   U22E0   8928  \npreceq             DOES NOT PRECEDE OR EQUAL
;;  ⋡   U22E1   8929  \nsucceq             DOES NOT SUCCEED OR EQUAL
;;  ⋦   U22E6   8934  \lnapprox            LESS-THAN BUT NOT EQUIVALENT TO
;;  ⋦   U22E6   8934  \lnsim               LESS-THAN BUT NOT EQUIVALENT TO
;;  ⋧   U22E7   8935  \gnapprox            GREATER-THAN BUT NOT EQUIVALENT TO
;;  ⋧   U22E7   8935  \gnsim               GREATER-THAN BUT NOT EQUIVALENT TO
;;  ⋨   U22E8   8936  \precnapprox         PRECEDES BUT NOT EQUIVALENT TO
;;  ⋨   U22E8   8936  \precnsim            PRECEDES BUT NOT EQUIVALENT TO
;;  ⋩   U22E9   8937  \succnapprox         SUCCEEDS BUT NOT EQUIVALENT TO
;;  ⋩   U22E9   8937  \succnsim            SUCCEEDS BUT NOT EQUIVALENT TO
;;  ⋪   U22EA   8938  \ntriangleleft       NOT NORMAL SUBGROUP OF
;;  ⋫   U22EB   8939  \ntriangleright      DOES NOT CONTAIN AS NORMAL SUBGROUP
;;  ⋬   U22EC   8940  \ntrianglelefteq     NOT NORMAL SUBGROUP OF OR EQUAL TO
;;  ⋭   U22ED   8941  \ntrianglerighteq    DOES NOT CONTAIN AS NORMAL SUBGROUP OR EQUAL
;;  ⋮   U22EE   8942  \vdots               VERTICAL ELLIPSIS
;;  ⋯   U22EF   8943  \cdots               MIDLINE HORIZONTAL ELLIPSIS
;;  ⋱   U22F1   8945  \ddots               DOWN RIGHT DIAGONAL ELLIPSIS
;;  ⌀   U2300   8960  \diameter            DIAMETER SIGN
;;  ⌈   U2308   8968  \lceil               LEFT CEILING
;;  ⌉   U2309   8969  \rceil               RIGHT CEILING
;;  ⌊   U230A   8970  \lfloor              LEFT FLOOR
;;  ⌋   U230B   8971  \rfloor              RIGHT FLOOR
;;  ⌜   U231C   8988  \ulcorner            TOP LEFT CORNER
;;  ⌝   U231D   8989  \urcorner            TOP RIGHT CORNER
;;  ⌞   U231E   8990  \llcorner            BOTTOM LEFT CORNER
;;  ⌟   U231F   8991  \lrcorner            BOTTOM RIGHT CORNER
;;  ⌢   U2322   8994  \frown               FROWN
;;  ⌣   U2323   8995  \smallsmile          SMILE
;;  ⌣   U2323   8995  \smile               SMILE
;;  Ⓢ   U24C8   9416  \circledS            CIRCLED LATIN CAPITAL LETTER S
;;  □   U25A1   9633  \Box                 WHITE SQUARE
;;  □   U25A1   9633  \square              WHITE SQUARE
;;  ▪   U25AA   9642  \blacksquare         BLACK SMALL SQUARE
;;  △   U25B3   9651  \bigtriangleup       WHITE UP-POINTING TRIANGLE
;;  ▴   U25B4   9652  \blacktriangle       BLACK UP-POINTING SMALL TRIANGLE
;;  ▵   U25B5   9653  \triangle            WHITE UP-POINTING SMALL TRIANGLE
;;  ▷   U25B7   9655  \rhd                 WHITE RIGHT-POINTING TRIANGLE
;;  ▸   U25B8   9656  \blacktriangleright  BLACK RIGHT-POINTING SMALL TRIANGLE
;;  ▹   U25B9   9657  \triangleright       WHITE RIGHT-POINTING SMALL TRIANGLE
;;  ▽   U25BD   9661  \bigtriangledown     WHITE DOWN-POINTING TRIANGLE
;;  ▾   U25BE   9662  \blacktriangledown   BLACK DOWN-POINTING SMALL TRIANGLE
;;  ▿   U25BF   9663  \triangledown        WHITE DOWN-POINTING SMALL TRIANGLE
;;  ◁   U25C1   9665  \lhd                 WHITE LEFT-POINTING TRIANGLE
;;  ◂   U25C2   9666  \blacktriangleleft   BLACK LEFT-POINTING SMALL TRIANGLE
;;  ◃   U25C3   9667  \triangleleft        WHITE LEFT-POINTING SMALL TRIANGLE
;;  ◇   U25C7   9671  \Diamond             WHITE DIAMOND
;;  ◦   U25E6   9702  \textopenbullet      WHITE BULLET
;;  ◯   U25EF   9711  \bigcirc             LARGE CIRCLE
;;  ★   U2605   9733  \bigstar             BLACK STAR
;;  ☡   U2621   9761  \caution             CAUTION SIGN
;;  ☢   U2622   9762  \radioactive         RADIOACTIVE SIGN
;;  ☣   U2623   9763  \biohazard           BIOHAZARD SIGN
;;  ☹   U2639   9785  \Frowny              WHITE FROWNING FACE
;;  ☺   U263A   9786  \Smiley              WHITE SMILING FACE
;;  ☻   U263B   9787  \blacksmiley         BLACK SMILING FACE
;;  ♀   U2640   9792  \female              FEMALE SIGN
;;  ♂   U2642   9794  \male                MALE SIGN
;;  ♠   U2660   9824  \spadesuit           BLACK SPADE SUIT
;;  ♢   U2662   9826  \diamondsuit         WHITE DIAMOND SUIT
;;  ♣   U2663   9827  \clubsuit            BLACK CLUB SUIT
;;  ♥   U2665   9829  \heartsuit           BLACK HEART SUIT
;;  ♪   U266A   9834  \textmusicalnote     EIGHTH NOTE
;;  ♭   U266D   9837  \flat                MUSIC FLAT SIGN
;;  ♮   U266E   9838  \natural             MUSIC NATURAL SIGN
;;  ♯   U266F   9839  \sharp               MUSIC SHARP SIGN
;;  ⚠   U26A0   9888  \warning             WARNING SIGN
;;  ✉   U2709   9993  \Letter              ENVELOPE
;;  ✓   U2713  10003  \checkmark           CHECK MARK
;;  ✝   U271D  10013  \textdied            LATIN CROSS
;;  ✠   U2720  10016  \maltese             MALTESE CROSS
;;  ✦   U2726  10022  \blacklozenge        BLACK FOUR POINTED STAR
;;  ✧   U2727  10023  \lozenge             WHITE FOUR POINTED STAR
;;  ⟨   U27E8  10216  \langle              MATHEMATICAL LEFT ANGLE BRACKET
;;  ⟩   U27E9  10217  \rangle              MATHEMATICAL RIGHT ANGLE BRACKET
;;  ⯑   U2BD1  11217  \uncertainty         UNCERTAINTY SIGN
;;  ⱼ   U2C7C  11388  _j                   LATIN SUBSCRIPT SMALL LETTER J
;;  ⱽ   U2C7D  11389  ^V                   MODIFIER LETTER CAPITAL V
;;  《  U300A  12298  \ldata               LEFT DOUBLE ANGLE BRACKET
;;  》  U300B  12299  \rdata               RIGHT DOUBLE ANGLE BRACKET
;;  〚  U301A  12314  \llbracket           LEFT WHITE SQUARE BRACKET
;;  〛  U301B  12315  \rrbracket           RIGHT WHITE SQUARE BRACKET
;;  ㉐  U3250  12880  \partnership         PARTNERSHIP SIGN
;;  ꟸ   UA7F8  43000  ^\H With Stroke      MODIFIER LETTER CAPITAL H WITH STROKE
;;  ꟹ   UA7F9  43001  ^\ligature oe        MODIFIER LETTER SMALL LIGATURE OE
;;  ꭜ   UAB5C  43868  ^\heng               MODIFIER LETTER SMALL HENG
;;  ꭝ   UAB5D  43869  ^\l with inverted lazy s MODIFIER LETTER SMALL L WITH INVERTED LAZY S
;;  ꭞ   UAB5E  43870  ^\l with middle tilde MODIFIER LETTER SMALL L WITH MIDDLE TILDE
;;  ꭟ   UAB5F  43871  ^\u with left hook   MODIFIER LETTER SMALL U WITH LEFT HOOK
;;  ﷼   UFDFC  65020  \rial                RIAL SIGN
;;  ﹨  UFE68  65128  \sbs                 SMALL REVERSE SOLIDUS
;;  𐆎   U1018E  65934  \nomisma             NOMISMA SIGN
;;  🚧  U1F6A7  128679  \construction        CONSTRUCTION SIGN
;;  🛇   U1F6C7  128711  \prohibited          PROHIBITED SIGN
;;  🛑  U1F6D1  128721  \octagonal           OCTAGONAL SIGN


;; ========= THE HOTSTRING CODE ======================================

;; Glyph: '[' Descr: LEFT SQUARE BRACKET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lbrack::^x8{Enter}5b{Enter}

#HotIf WinActive("i)Gedit")
::\lbrack::^+u5b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lbrack::[


;; Glyph: '\' Descr: REVERSE SOLIDUS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\\::^x8{Enter}5c{Enter}

#HotIf WinActive("i)Gedit")
::\\::^+u5c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\\::\


;; Glyph: '\' Descr: REVERSE SOLIDUS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\backslash::^x8{Enter}5c{Enter}

#HotIf WinActive("i)Gedit")
::\backslash::^+u5c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\backslash::\


;; Glyph: ']' Descr: RIGHT SQUARE BRACKET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rbrack::^x8{Enter}5d{Enter}

#HotIf WinActive("i)Gedit")
::\rbrack::^+u5d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rbrack::]


;; Glyph: '{' Descr: LEFT CURLY BRACKET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lbrace::^x8{Enter}7b{Enter}

#HotIf WinActive("i)Gedit")
::\lbrace::^+u7b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lbrace::{


;; Glyph: '|' Descr: VERTICAL LINE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vert::^x8{Enter}7c{Enter}

#HotIf WinActive("i)Gedit")
::\vert::^+u7c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vert::|


;; Glyph: '}' Descr: RIGHT CURLY BRACKET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rbrace::^x8{Enter}7d{Enter}

#HotIf WinActive("i)Gedit")
::\rbrace::^+u7d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rbrace::}


;; Glyph: '¡' Descr: INVERTED EXCLAMATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::!``::^x8{Enter}a1{Enter}

#HotIf WinActive("i)Gedit")
::!``::^+ua1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:!``::¡


;; Glyph: '¢' Descr: CENT SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cent::^x8{Enter}a2{Enter}

#HotIf WinActive("i)Gedit")
::\cent::^+ua2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cent::¢


;; Glyph: '£' Descr: POUND SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\pound::^x8{Enter}a3{Enter}

#HotIf WinActive("i)Gedit")
::\pound::^+ua3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\pound::£


;; Glyph: '£' Descr: POUND SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\pounds::^x8{Enter}a3{Enter}

#HotIf WinActive("i)Gedit")
::\pounds::^+ua3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\pounds::£


;; Glyph: '¤' Descr: CURRENCY SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\currency::^x8{Enter}a4{Enter}

#HotIf WinActive("i)Gedit")
::\currency::^+ua4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\currency::¤


;; Glyph: '¥' Descr: YEN SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\yen::^x8{Enter}a5{Enter}

#HotIf WinActive("i)Gedit")
::\yen::^+ua5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\yen::¥


;; Glyph: '§' Descr: SECTION SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\S::^x8{Enter}a7{Enter}

#HotIf WinActive("i)Gedit")
::\S::^+ua7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\S::§


;; Glyph: '§' Descr: SECTION SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\section::^x8{Enter}a7{Enter}

#HotIf WinActive("i)Gedit")
::\section::^+ua7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\section::§


;; Glyph: '¨' Descr: DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{}::^x8{Enter}a8{Enter}

#HotIf WinActive("i)Gedit")
::\"{}::^+ua8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{}::¨


;; Glyph: '©' Descr: COPYRIGHT SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\copyright::^x8{Enter}a9{Enter}

#HotIf WinActive("i)Gedit")
::\copyright::^+ua9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\copyright::©


;; Glyph: 'ª' Descr: FEMININE ORDINAL INDICATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::$^a$::^x8{Enter}aa{Enter}

#HotIf WinActive("i)Gedit")
::$^a$::^+uaa{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:$^a$::ª


;; Glyph: 'ª' Descr: FEMININE ORDINAL INDICATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ordfeminine::^x8{Enter}aa{Enter}

#HotIf WinActive("i)Gedit")
::\ordfeminine::^+uaa{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ordfeminine::ª


;; Glyph: '«' Descr: LEFT-POINTING DOUBLE ANGLE QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"<::^x8{Enter}ab{Enter}

#HotIf WinActive("i)Gedit")
::\"<::^+uab{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"<::«


;; Glyph: '«' Descr: LEFT-POINTING DOUBLE ANGLE QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\flqq::^x8{Enter}ab{Enter}

#HotIf WinActive("i)Gedit")
::\flqq::^+uab{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\flqq::«


;; Glyph: '¬' Descr: NOT SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lnot::^x8{Enter}ac{Enter}

#HotIf WinActive("i)Gedit")
::\lnot::^+uac{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lnot::¬


;; Glyph: '¬' Descr: NOT SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\neg::^x8{Enter}ac{Enter}

#HotIf WinActive("i)Gedit")
::\neg::^+uac{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\neg::¬


;; Glyph: '­' Descr: SOFT HYPHEN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\-::^x8{Enter}ad{Enter}

#HotIf WinActive("i)Gedit")
::\-::^+uad{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\-::­


;; Glyph: '®' Descr: REGISTERED SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\circledR::^x8{Enter}ae{Enter}

#HotIf WinActive("i)Gedit")
::\circledR::^+uae{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\circledR::®


;; Glyph: '®' Descr: REGISTERED SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\registered::^x8{Enter}ae{Enter}

#HotIf WinActive("i)Gedit")
::\registered::^+uae{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\registered::®


;; Glyph: '¯' Descr: MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={}::^x8{Enter}af{Enter}

#HotIf WinActive("i)Gedit")
::\={}::^+uaf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={}::¯


;; Glyph: '°' Descr: DEGREE SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\degree::^x8{Enter}b0{Enter}

#HotIf WinActive("i)Gedit")
::\degree::^+ub0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\degree::°


;; Glyph: '±' Descr: PLUS-MINUS SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::$\pm$::^x8{Enter}b1{Enter}

#HotIf WinActive("i)Gedit")
::$\pm$::^+ub1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:$\pm$::±


;; Glyph: '±' Descr: PLUS-MINUS SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\pm::^x8{Enter}b1{Enter}

#HotIf WinActive("i)Gedit")
::\pm::^+ub1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\pm::±


;; Glyph: '²' Descr: SUPERSCRIPT TWO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::$^2$::^x8{Enter}b2{Enter}

#HotIf WinActive("i)Gedit")
::$^2$::^+ub2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:$^2$::²


;; Glyph: '²' Descr: SUPERSCRIPT TWO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^2::^x8{Enter}b2{Enter}

#HotIf WinActive("i)Gedit")
::^2::^+ub2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^2::²


;; Glyph: '³' Descr: SUPERSCRIPT THREE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::$^3$::^x8{Enter}b3{Enter}

#HotIf WinActive("i)Gedit")
::$^3$::^+ub3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:$^3$::³


;; Glyph: '³' Descr: SUPERSCRIPT THREE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^3::^x8{Enter}b3{Enter}

#HotIf WinActive("i)Gedit")
::^3::^+ub3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^3::³


;; Glyph: '´' Descr: ACUTE ACCENT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{}::^x8{Enter}b4{Enter}

#HotIf WinActive("i)Gedit")
::\'{}::^+ub4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{}::´


;; Glyph: 'µ' Descr: MICRO SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\micro::^x8{Enter}b5{Enter}

#HotIf WinActive("i)Gedit")
::\micro::^+ub5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\micro::µ


;; Glyph: 'µ' Descr: MICRO SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textmu::^x8{Enter}b5{Enter}

#HotIf WinActive("i)Gedit")
::\textmu::^+ub5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textmu::µ


;; Glyph: '¶' Descr: PILCROW SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\P::^x8{Enter}b6{Enter}

#HotIf WinActive("i)Gedit")
::\P::^+ub6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\P::¶


;; Glyph: '¶' Descr: PILCROW SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\paragraph::^x8{Enter}b6{Enter}

#HotIf WinActive("i)Gedit")
::\paragraph::^+ub6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\paragraph::¶


;; Glyph: '¶' Descr: PILCROW SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\pilcrow::^x8{Enter}b6{Enter}

#HotIf WinActive("i)Gedit")
::\pilcrow::^+ub6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\pilcrow::¶


;; Glyph: '·' Descr: MIDDLE DOT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::$\cdot$::^x8{Enter}b7{Enter}

#HotIf WinActive("i)Gedit")
::$\cdot$::^+ub7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:$\cdot$::·


;; Glyph: '·' Descr: MIDDLE DOT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cdot::^x8{Enter}b7{Enter}

#HotIf WinActive("i)Gedit")
::\cdot::^+ub7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cdot::·


;; Glyph: '·' Descr: MIDDLE DOT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\centerdot::^x8{Enter}b7{Enter}

#HotIf WinActive("i)Gedit")
::\centerdot::^+ub7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\centerdot::·


;; Glyph: '¸' Descr: CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{}::^x8{Enter}b8{Enter}

#HotIf WinActive("i)Gedit")
::\c{}::^+ub8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{}::¸


;; Glyph: '¹' Descr: SUPERSCRIPT ONE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::$^1$::^x8{Enter}b9{Enter}

#HotIf WinActive("i)Gedit")
::$^1$::^+ub9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:$^1$::¹


;; Glyph: '¹' Descr: SUPERSCRIPT ONE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^1::^x8{Enter}b9{Enter}

#HotIf WinActive("i)Gedit")
::^1::^+ub9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^1::¹


;; Glyph: 'º' Descr: MASCULINE ORDINAL INDICATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::$^o$::^x8{Enter}ba{Enter}

#HotIf WinActive("i)Gedit")
::$^o$::^+uba{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:$^o$::º


;; Glyph: 'º' Descr: MASCULINE ORDINAL INDICATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ordmasculine::^x8{Enter}ba{Enter}

#HotIf WinActive("i)Gedit")
::\ordmasculine::^+uba{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ordmasculine::º


;; Glyph: 'º' Descr: MASCULINE ORDINAL INDICATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^o_::^x8{Enter}ba{Enter}

#HotIf WinActive("i)Gedit")
::^o_::^+uba{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^o_::º


;; Glyph: '»' Descr: RIGHT-POINTING DOUBLE ANGLE QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\">::^x8{Enter}bb{Enter}

#HotIf WinActive("i)Gedit")
::\">::^+ubb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\">::»


;; Glyph: '»' Descr: RIGHT-POINTING DOUBLE ANGLE QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frqq::^x8{Enter}bb{Enter}

#HotIf WinActive("i)Gedit")
::\frqq::^+ubb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frqq::»


;; Glyph: '¼' Descr: VULGAR FRACTION ONE QUARTER

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac14::^x8{Enter}bc{Enter}

#HotIf WinActive("i)Gedit")
::\frac14::^+ubc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac14::¼


;; Glyph: '½' Descr: VULGAR FRACTION ONE HALF

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac12::^x8{Enter}bd{Enter}

#HotIf WinActive("i)Gedit")
::\frac12::^+ubd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac12::½


;; Glyph: '¾' Descr: VULGAR FRACTION THREE QUARTERS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac34::^x8{Enter}be{Enter}

#HotIf WinActive("i)Gedit")
::\frac34::^+ube{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac34::¾


;; Glyph: '¿' Descr: INVERTED QUESTION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::?``::^x8{Enter}bf{Enter}

#HotIf WinActive("i)Gedit")
::?``::^+ubf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:?``::¿


;; Glyph: 'À' Descr: LATIN CAPITAL LETTER A WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``A::^x8{Enter}c0{Enter}

#HotIf WinActive("i)Gedit")
::\``A::^+uc0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``A::À


;; Glyph: 'À' Descr: LATIN CAPITAL LETTER A WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{A}::^x8{Enter}c0{Enter}

#HotIf WinActive("i)Gedit")
::\``{A}::^+uc0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{A}::À


;; Glyph: 'Á' Descr: LATIN CAPITAL LETTER A WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'A::^x8{Enter}c1{Enter}

#HotIf WinActive("i)Gedit")
::\'A::^+uc1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'A::Á


;; Glyph: 'Á' Descr: LATIN CAPITAL LETTER A WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{A}::^x8{Enter}c1{Enter}

#HotIf WinActive("i)Gedit")
::\'{A}::^+uc1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{A}::Á


;; Glyph: 'Â' Descr: LATIN CAPITAL LETTER A WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^A::^x8{Enter}c2{Enter}

#HotIf WinActive("i)Gedit")
::\^A::^+uc2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^A::Â


;; Glyph: 'Â' Descr: LATIN CAPITAL LETTER A WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{A}::^x8{Enter}c2{Enter}

#HotIf WinActive("i)Gedit")
::\^{A}::^+uc2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{A}::Â


;; Glyph: 'Ã' Descr: LATIN CAPITAL LETTER A WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~A::^x8{Enter}c3{Enter}

#HotIf WinActive("i)Gedit")
::\~A::^+uc3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~A::Ã


;; Glyph: 'Ã' Descr: LATIN CAPITAL LETTER A WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{A}::^x8{Enter}c3{Enter}

#HotIf WinActive("i)Gedit")
::\~{A}::^+uc3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{A}::Ã


;; Glyph: 'Ä' Descr: LATIN CAPITAL LETTER A WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"A::^x8{Enter}c4{Enter}

#HotIf WinActive("i)Gedit")
::\"A::^+uc4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"A::Ä


;; Glyph: 'Ä' Descr: LATIN CAPITAL LETTER A WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{A}::^x8{Enter}c4{Enter}

#HotIf WinActive("i)Gedit")
::\"{A}::^+uc4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{A}::Ä


;; Glyph: 'Å' Descr: LATIN CAPITAL LETTER A WITH RING ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\AA::^x8{Enter}c5{Enter}

#HotIf WinActive("i)Gedit")
::\AA::^+uc5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\AA::Å


;; Glyph: 'Æ' Descr: LATIN CAPITAL LETTER AE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\AE::^x8{Enter}c6{Enter}

#HotIf WinActive("i)Gedit")
::\AE::^+uc6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\AE::Æ


;; Glyph: 'Ç' Descr: LATIN CAPITAL LETTER C WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cC::^x8{Enter}c7{Enter}

#HotIf WinActive("i)Gedit")
::\cC::^+uc7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cC::Ç


;; Glyph: 'Ç' Descr: LATIN CAPITAL LETTER C WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{C}::^x8{Enter}c7{Enter}

#HotIf WinActive("i)Gedit")
::\c{C}::^+uc7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{C}::Ç


;; Glyph: 'È' Descr: LATIN CAPITAL LETTER E WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``E::^x8{Enter}c8{Enter}

#HotIf WinActive("i)Gedit")
::\``E::^+uc8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``E::È


;; Glyph: 'È' Descr: LATIN CAPITAL LETTER E WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{E}::^x8{Enter}c8{Enter}

#HotIf WinActive("i)Gedit")
::\``{E}::^+uc8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{E}::È


;; Glyph: 'É' Descr: LATIN CAPITAL LETTER E WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'E::^x8{Enter}c9{Enter}

#HotIf WinActive("i)Gedit")
::\'E::^+uc9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'E::É


;; Glyph: 'É' Descr: LATIN CAPITAL LETTER E WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{E}::^x8{Enter}c9{Enter}

#HotIf WinActive("i)Gedit")
::\'{E}::^+uc9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{E}::É


;; Glyph: 'Ê' Descr: LATIN CAPITAL LETTER E WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^E::^x8{Enter}ca{Enter}

#HotIf WinActive("i)Gedit")
::\^E::^+uca{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^E::Ê


;; Glyph: 'Ê' Descr: LATIN CAPITAL LETTER E WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{E}::^x8{Enter}ca{Enter}

#HotIf WinActive("i)Gedit")
::\^{E}::^+uca{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{E}::Ê


;; Glyph: 'Ë' Descr: LATIN CAPITAL LETTER E WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"E::^x8{Enter}cb{Enter}

#HotIf WinActive("i)Gedit")
::\"E::^+ucb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"E::Ë


;; Glyph: 'Ë' Descr: LATIN CAPITAL LETTER E WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{E}::^x8{Enter}cb{Enter}

#HotIf WinActive("i)Gedit")
::\"{E}::^+ucb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{E}::Ë


;; Glyph: 'Ì' Descr: LATIN CAPITAL LETTER I WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``I::^x8{Enter}cc{Enter}

#HotIf WinActive("i)Gedit")
::\``I::^+ucc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``I::Ì


;; Glyph: 'Ì' Descr: LATIN CAPITAL LETTER I WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{I}::^x8{Enter}cc{Enter}

#HotIf WinActive("i)Gedit")
::\``{I}::^+ucc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{I}::Ì


;; Glyph: 'Í' Descr: LATIN CAPITAL LETTER I WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'I::^x8{Enter}cd{Enter}

#HotIf WinActive("i)Gedit")
::\'I::^+ucd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'I::Í


;; Glyph: 'Í' Descr: LATIN CAPITAL LETTER I WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{I}::^x8{Enter}cd{Enter}

#HotIf WinActive("i)Gedit")
::\'{I}::^+ucd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{I}::Í


;; Glyph: 'Î' Descr: LATIN CAPITAL LETTER I WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^I::^x8{Enter}ce{Enter}

#HotIf WinActive("i)Gedit")
::\^I::^+uce{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^I::Î


;; Glyph: 'Î' Descr: LATIN CAPITAL LETTER I WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{I}::^x8{Enter}ce{Enter}

#HotIf WinActive("i)Gedit")
::\^{I}::^+uce{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{I}::Î


;; Glyph: 'Ï' Descr: LATIN CAPITAL LETTER I WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"I::^x8{Enter}cf{Enter}

#HotIf WinActive("i)Gedit")
::\"I::^+ucf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"I::Ï


;; Glyph: 'Ï' Descr: LATIN CAPITAL LETTER I WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{I}::^x8{Enter}cf{Enter}

#HotIf WinActive("i)Gedit")
::\"{I}::^+ucf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{I}::Ï


;; Glyph: 'Ð' Descr: LATIN CAPITAL LETTER ETH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\DH::^x8{Enter}d0{Enter}

#HotIf WinActive("i)Gedit")
::\DH::^+ud0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\DH::Ð


;; Glyph: 'Ñ' Descr: LATIN CAPITAL LETTER N WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~N::^x8{Enter}d1{Enter}

#HotIf WinActive("i)Gedit")
::\~N::^+ud1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~N::Ñ


;; Glyph: 'Ñ' Descr: LATIN CAPITAL LETTER N WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{N}::^x8{Enter}d1{Enter}

#HotIf WinActive("i)Gedit")
::\~{N}::^+ud1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{N}::Ñ


;; Glyph: 'Ò' Descr: LATIN CAPITAL LETTER O WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``O::^x8{Enter}d2{Enter}

#HotIf WinActive("i)Gedit")
::\``O::^+ud2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``O::Ò


;; Glyph: 'Ò' Descr: LATIN CAPITAL LETTER O WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{O}::^x8{Enter}d2{Enter}

#HotIf WinActive("i)Gedit")
::\``{O}::^+ud2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{O}::Ò


;; Glyph: 'Ó' Descr: LATIN CAPITAL LETTER O WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'O::^x8{Enter}d3{Enter}

#HotIf WinActive("i)Gedit")
::\'O::^+ud3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'O::Ó


;; Glyph: 'Ó' Descr: LATIN CAPITAL LETTER O WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{O}::^x8{Enter}d3{Enter}

#HotIf WinActive("i)Gedit")
::\'{O}::^+ud3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{O}::Ó


;; Glyph: 'Ô' Descr: LATIN CAPITAL LETTER O WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^O::^x8{Enter}d4{Enter}

#HotIf WinActive("i)Gedit")
::\^O::^+ud4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^O::Ô


;; Glyph: 'Ô' Descr: LATIN CAPITAL LETTER O WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{O}::^x8{Enter}d4{Enter}

#HotIf WinActive("i)Gedit")
::\^{O}::^+ud4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{O}::Ô


;; Glyph: 'Õ' Descr: LATIN CAPITAL LETTER O WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~O::^x8{Enter}d5{Enter}

#HotIf WinActive("i)Gedit")
::\~O::^+ud5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~O::Õ


;; Glyph: 'Õ' Descr: LATIN CAPITAL LETTER O WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{O}::^x8{Enter}d5{Enter}

#HotIf WinActive("i)Gedit")
::\~{O}::^+ud5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{O}::Õ


;; Glyph: 'Ö' Descr: LATIN CAPITAL LETTER O WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"O::^x8{Enter}d6{Enter}

#HotIf WinActive("i)Gedit")
::\"O::^+ud6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"O::Ö


;; Glyph: 'Ö' Descr: LATIN CAPITAL LETTER O WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{O}::^x8{Enter}d6{Enter}

#HotIf WinActive("i)Gedit")
::\"{O}::^+ud6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{O}::Ö


;; Glyph: '×' Descr: MULTIPLICATION SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::$\times$::^x8{Enter}d7{Enter}

#HotIf WinActive("i)Gedit")
::$\times$::^+ud7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:$\times$::×


;; Glyph: '×' Descr: MULTIPLICATION SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\multiplication::^x8{Enter}d7{Enter}

#HotIf WinActive("i)Gedit")
::\multiplication::^+ud7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\multiplication::×


;; Glyph: '×' Descr: MULTIPLICATION SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\times::^x8{Enter}d7{Enter}

#HotIf WinActive("i)Gedit")
::\times::^+ud7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\times::×


;; Glyph: 'Ø' Descr: LATIN CAPITAL LETTER O WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\O::^x8{Enter}d8{Enter}

#HotIf WinActive("i)Gedit")
::\O::^+ud8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\O::Ø


;; Glyph: 'Ù' Descr: LATIN CAPITAL LETTER U WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``U::^x8{Enter}d9{Enter}

#HotIf WinActive("i)Gedit")
::\``U::^+ud9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``U::Ù


;; Glyph: 'Ù' Descr: LATIN CAPITAL LETTER U WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{U}::^x8{Enter}d9{Enter}

#HotIf WinActive("i)Gedit")
::\``{U}::^+ud9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{U}::Ù


;; Glyph: 'Ú' Descr: LATIN CAPITAL LETTER U WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'U::^x8{Enter}da{Enter}

#HotIf WinActive("i)Gedit")
::\'U::^+uda{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'U::Ú


;; Glyph: 'Ú' Descr: LATIN CAPITAL LETTER U WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{U}::^x8{Enter}da{Enter}

#HotIf WinActive("i)Gedit")
::\'{U}::^+uda{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{U}::Ú


;; Glyph: 'Û' Descr: LATIN CAPITAL LETTER U WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^U::^x8{Enter}db{Enter}

#HotIf WinActive("i)Gedit")
::\^U::^+udb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^U::Û


;; Glyph: 'Û' Descr: LATIN CAPITAL LETTER U WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{U}::^x8{Enter}db{Enter}

#HotIf WinActive("i)Gedit")
::\^{U}::^+udb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{U}::Û


;; Glyph: 'Ü' Descr: LATIN CAPITAL LETTER U WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"U::^x8{Enter}dc{Enter}

#HotIf WinActive("i)Gedit")
::\"U::^+udc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"U::Ü


;; Glyph: 'Ü' Descr: LATIN CAPITAL LETTER U WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{U}::^x8{Enter}dc{Enter}

#HotIf WinActive("i)Gedit")
::\"{U}::^+udc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{U}::Ü


;; Glyph: 'Ý' Descr: LATIN CAPITAL LETTER Y WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'Y::^x8{Enter}dd{Enter}

#HotIf WinActive("i)Gedit")
::\'Y::^+udd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'Y::Ý


;; Glyph: 'Ý' Descr: LATIN CAPITAL LETTER Y WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{Y}::^x8{Enter}dd{Enter}

#HotIf WinActive("i)Gedit")
::\'{Y}::^+udd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{Y}::Ý


;; Glyph: 'Þ' Descr: LATIN CAPITAL LETTER THORN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\TH::^x8{Enter}de{Enter}

#HotIf WinActive("i)Gedit")
::\TH::^+ude{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\TH::Þ


;; Glyph: 'ß' Descr: LATIN SMALL LETTER SHARP S

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ss::^x8{Enter}df{Enter}

#HotIf WinActive("i)Gedit")
::\ss::^+udf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ss::ß


;; Glyph: 'à' Descr: LATIN SMALL LETTER A WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``a::^x8{Enter}e0{Enter}

#HotIf WinActive("i)Gedit")
::\``a::^+ue0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``a::à


;; Glyph: 'à' Descr: LATIN SMALL LETTER A WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{a}::^x8{Enter}e0{Enter}

#HotIf WinActive("i)Gedit")
::\``{a}::^+ue0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{a}::à


;; Glyph: 'á' Descr: LATIN SMALL LETTER A WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'a::^x8{Enter}e1{Enter}

#HotIf WinActive("i)Gedit")
::\'a::^+ue1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'a::á


;; Glyph: 'á' Descr: LATIN SMALL LETTER A WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{a}::^x8{Enter}e1{Enter}

#HotIf WinActive("i)Gedit")
::\'{a}::^+ue1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{a}::á


;; Glyph: 'â' Descr: LATIN SMALL LETTER A WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^a::^x8{Enter}e2{Enter}

#HotIf WinActive("i)Gedit")
::\^a::^+ue2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^a::â


;; Glyph: 'â' Descr: LATIN SMALL LETTER A WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{a}::^x8{Enter}e2{Enter}

#HotIf WinActive("i)Gedit")
::\^{a}::^+ue2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{a}::â


;; Glyph: 'ã' Descr: LATIN SMALL LETTER A WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~a::^x8{Enter}e3{Enter}

#HotIf WinActive("i)Gedit")
::\~a::^+ue3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~a::ã


;; Glyph: 'ã' Descr: LATIN SMALL LETTER A WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{a}::^x8{Enter}e3{Enter}

#HotIf WinActive("i)Gedit")
::\~{a}::^+ue3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{a}::ã


;; Glyph: 'ä' Descr: LATIN SMALL LETTER A WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"a::^x8{Enter}e4{Enter}

#HotIf WinActive("i)Gedit")
::\"a::^+ue4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"a::ä


;; Glyph: 'ä' Descr: LATIN SMALL LETTER A WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{a}::^x8{Enter}e4{Enter}

#HotIf WinActive("i)Gedit")
::\"{a}::^+ue4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{a}::ä


;; Glyph: 'å' Descr: LATIN SMALL LETTER A WITH RING ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\aa::^x8{Enter}e5{Enter}

#HotIf WinActive("i)Gedit")
::\aa::^+ue5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\aa::å


;; Glyph: 'æ' Descr: LATIN SMALL LETTER AE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ae::^x8{Enter}e6{Enter}

#HotIf WinActive("i)Gedit")
::\ae::^+ue6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ae::æ


;; Glyph: 'ç' Descr: LATIN SMALL LETTER C WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cc::^x8{Enter}e7{Enter}

#HotIf WinActive("i)Gedit")
::\cc::^+ue7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cc::ç


;; Glyph: 'ç' Descr: LATIN SMALL LETTER C WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{c}::^x8{Enter}e7{Enter}

#HotIf WinActive("i)Gedit")
::\c{c}::^+ue7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{c}::ç


;; Glyph: 'è' Descr: LATIN SMALL LETTER E WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``e::^x8{Enter}e8{Enter}

#HotIf WinActive("i)Gedit")
::\``e::^+ue8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``e::è


;; Glyph: 'è' Descr: LATIN SMALL LETTER E WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{e}::^x8{Enter}e8{Enter}

#HotIf WinActive("i)Gedit")
::\``{e}::^+ue8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{e}::è


;; Glyph: 'é' Descr: LATIN SMALL LETTER E WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'e::^x8{Enter}e9{Enter}

#HotIf WinActive("i)Gedit")
::\'e::^+ue9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'e::é


;; Glyph: 'é' Descr: LATIN SMALL LETTER E WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{e}::^x8{Enter}e9{Enter}

#HotIf WinActive("i)Gedit")
::\'{e}::^+ue9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{e}::é


;; Glyph: 'ê' Descr: LATIN SMALL LETTER E WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^e::^x8{Enter}ea{Enter}

#HotIf WinActive("i)Gedit")
::\^e::^+uea{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^e::ê


;; Glyph: 'ê' Descr: LATIN SMALL LETTER E WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{e}::^x8{Enter}ea{Enter}

#HotIf WinActive("i)Gedit")
::\^{e}::^+uea{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{e}::ê


;; Glyph: 'ë' Descr: LATIN SMALL LETTER E WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"e::^x8{Enter}eb{Enter}

#HotIf WinActive("i)Gedit")
::\"e::^+ueb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"e::ë


;; Glyph: 'ë' Descr: LATIN SMALL LETTER E WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{e}::^x8{Enter}eb{Enter}

#HotIf WinActive("i)Gedit")
::\"{e}::^+ueb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{e}::ë


;; Glyph: 'ì' Descr: LATIN SMALL LETTER I WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``i::^x8{Enter}ec{Enter}

#HotIf WinActive("i)Gedit")
::\``i::^+uec{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``i::ì


;; Glyph: 'ì' Descr: LATIN SMALL LETTER I WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{i}::^x8{Enter}ec{Enter}

#HotIf WinActive("i)Gedit")
::\``{i}::^+uec{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{i}::ì


;; Glyph: 'í' Descr: LATIN SMALL LETTER I WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'i::^x8{Enter}ed{Enter}

#HotIf WinActive("i)Gedit")
::\'i::^+ued{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'i::í


;; Glyph: 'í' Descr: LATIN SMALL LETTER I WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{i}::^x8{Enter}ed{Enter}

#HotIf WinActive("i)Gedit")
::\'{i}::^+ued{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{i}::í


;; Glyph: 'î' Descr: LATIN SMALL LETTER I WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^i::^x8{Enter}ee{Enter}

#HotIf WinActive("i)Gedit")
::\^i::^+uee{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^i::î


;; Glyph: 'î' Descr: LATIN SMALL LETTER I WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{i}::^x8{Enter}ee{Enter}

#HotIf WinActive("i)Gedit")
::\^{i}::^+uee{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{i}::î


;; Glyph: 'ï' Descr: LATIN SMALL LETTER I WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"i::^x8{Enter}ef{Enter}

#HotIf WinActive("i)Gedit")
::\"i::^+uef{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"i::ï


;; Glyph: 'ï' Descr: LATIN SMALL LETTER I WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{i}::^x8{Enter}ef{Enter}

#HotIf WinActive("i)Gedit")
::\"{i}::^+uef{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{i}::ï


;; Glyph: 'ð' Descr: LATIN SMALL LETTER ETH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\dh::^x8{Enter}f0{Enter}

#HotIf WinActive("i)Gedit")
::\dh::^+uf0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\dh::ð


;; Glyph: 'ñ' Descr: LATIN SMALL LETTER N WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~n::^x8{Enter}f1{Enter}

#HotIf WinActive("i)Gedit")
::\~n::^+uf1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~n::ñ


;; Glyph: 'ñ' Descr: LATIN SMALL LETTER N WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{n}::^x8{Enter}f1{Enter}

#HotIf WinActive("i)Gedit")
::\~{n}::^+uf1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{n}::ñ


;; Glyph: 'ò' Descr: LATIN SMALL LETTER O WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``o::^x8{Enter}f2{Enter}

#HotIf WinActive("i)Gedit")
::\``o::^+uf2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``o::ò


;; Glyph: 'ò' Descr: LATIN SMALL LETTER O WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{o}::^x8{Enter}f2{Enter}

#HotIf WinActive("i)Gedit")
::\``{o}::^+uf2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{o}::ò


;; Glyph: 'ó' Descr: LATIN SMALL LETTER O WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'o::^x8{Enter}f3{Enter}

#HotIf WinActive("i)Gedit")
::\'o::^+uf3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'o::ó


;; Glyph: 'ó' Descr: LATIN SMALL LETTER O WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{o}::^x8{Enter}f3{Enter}

#HotIf WinActive("i)Gedit")
::\'{o}::^+uf3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{o}::ó


;; Glyph: 'ô' Descr: LATIN SMALL LETTER O WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^o::^x8{Enter}f4{Enter}

#HotIf WinActive("i)Gedit")
::\^o::^+uf4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^o::ô


;; Glyph: 'ô' Descr: LATIN SMALL LETTER O WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{o}::^x8{Enter}f4{Enter}

#HotIf WinActive("i)Gedit")
::\^{o}::^+uf4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{o}::ô


;; Glyph: 'õ' Descr: LATIN SMALL LETTER O WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~o::^x8{Enter}f5{Enter}

#HotIf WinActive("i)Gedit")
::\~o::^+uf5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~o::õ


;; Glyph: 'õ' Descr: LATIN SMALL LETTER O WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{o}::^x8{Enter}f5{Enter}

#HotIf WinActive("i)Gedit")
::\~{o}::^+uf5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{o}::õ


;; Glyph: 'ö' Descr: LATIN SMALL LETTER O WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"o::^x8{Enter}f6{Enter}

#HotIf WinActive("i)Gedit")
::\"o::^+uf6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"o::ö


;; Glyph: 'ö' Descr: LATIN SMALL LETTER O WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{o}::^x8{Enter}f6{Enter}

#HotIf WinActive("i)Gedit")
::\"{o}::^+uf6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{o}::ö


;; Glyph: '÷' Descr: DIVISION SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::$\div$::^x8{Enter}f7{Enter}

#HotIf WinActive("i)Gedit")
::$\div$::^+uf7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:$\div$::÷


;; Glyph: '÷' Descr: DIVISION SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\div::^x8{Enter}f7{Enter}

#HotIf WinActive("i)Gedit")
::\div::^+uf7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\div::÷


;; Glyph: '÷' Descr: DIVISION SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\division::^x8{Enter}f7{Enter}

#HotIf WinActive("i)Gedit")
::\division::^+uf7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\division::÷


;; Glyph: 'ø' Descr: LATIN SMALL LETTER O WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\o::^x8{Enter}f8{Enter}

#HotIf WinActive("i)Gedit")
::\o::^+uf8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\o::ø


;; Glyph: 'ù' Descr: LATIN SMALL LETTER U WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``u::^x8{Enter}f9{Enter}

#HotIf WinActive("i)Gedit")
::\``u::^+uf9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``u::ù


;; Glyph: 'ù' Descr: LATIN SMALL LETTER U WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{u}::^x8{Enter}f9{Enter}

#HotIf WinActive("i)Gedit")
::\``{u}::^+uf9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{u}::ù


;; Glyph: 'ú' Descr: LATIN SMALL LETTER U WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'u::^x8{Enter}fa{Enter}

#HotIf WinActive("i)Gedit")
::\'u::^+ufa{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'u::ú


;; Glyph: 'ú' Descr: LATIN SMALL LETTER U WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{u}::^x8{Enter}fa{Enter}

#HotIf WinActive("i)Gedit")
::\'{u}::^+ufa{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{u}::ú


;; Glyph: 'û' Descr: LATIN SMALL LETTER U WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^u::^x8{Enter}fb{Enter}

#HotIf WinActive("i)Gedit")
::\^u::^+ufb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^u::û


;; Glyph: 'û' Descr: LATIN SMALL LETTER U WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{u}::^x8{Enter}fb{Enter}

#HotIf WinActive("i)Gedit")
::\^{u}::^+ufb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{u}::û


;; Glyph: 'ü' Descr: LATIN SMALL LETTER U WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"u::^x8{Enter}fc{Enter}

#HotIf WinActive("i)Gedit")
::\"u::^+ufc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"u::ü


;; Glyph: 'ü' Descr: LATIN SMALL LETTER U WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{u}::^x8{Enter}fc{Enter}

#HotIf WinActive("i)Gedit")
::\"{u}::^+ufc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{u}::ü


;; Glyph: 'ý' Descr: LATIN SMALL LETTER Y WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'y::^x8{Enter}fd{Enter}

#HotIf WinActive("i)Gedit")
::\'y::^+ufd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'y::ý


;; Glyph: 'ý' Descr: LATIN SMALL LETTER Y WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{y}::^x8{Enter}fd{Enter}

#HotIf WinActive("i)Gedit")
::\'{y}::^+ufd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{y}::ý


;; Glyph: 'þ' Descr: LATIN SMALL LETTER THORN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\th::^x8{Enter}fe{Enter}

#HotIf WinActive("i)Gedit")
::\th::^+ufe{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\th::þ


;; Glyph: 'ÿ' Descr: LATIN SMALL LETTER Y WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"y::^x8{Enter}ff{Enter}

#HotIf WinActive("i)Gedit")
::\"y::^+uff{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"y::ÿ


;; Glyph: 'ÿ' Descr: LATIN SMALL LETTER Y WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{y}::^x8{Enter}ff{Enter}

#HotIf WinActive("i)Gedit")
::\"{y}::^+uff{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{y}::ÿ


;; Glyph: 'Ā' Descr: LATIN CAPITAL LETTER A WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=A::^x8{Enter}100{Enter}

#HotIf WinActive("i)Gedit")
::\=A::^+u100{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=A::Ā


;; Glyph: 'Ā' Descr: LATIN CAPITAL LETTER A WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={A}::^x8{Enter}100{Enter}

#HotIf WinActive("i)Gedit")
::\={A}::^+u100{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={A}::Ā


;; Glyph: 'ā' Descr: LATIN SMALL LETTER A WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=a::^x8{Enter}101{Enter}

#HotIf WinActive("i)Gedit")
::\=a::^+u101{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=a::ā


;; Glyph: 'ā' Descr: LATIN SMALL LETTER A WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={a}::^x8{Enter}101{Enter}

#HotIf WinActive("i)Gedit")
::\={a}::^+u101{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={a}::ā


;; Glyph: 'Ă' Descr: LATIN CAPITAL LETTER A WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\uA::^x8{Enter}102{Enter}

#HotIf WinActive("i)Gedit")
::\uA::^+u102{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\uA::Ă


;; Glyph: 'Ă' Descr: LATIN CAPITAL LETTER A WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{A}::^x8{Enter}102{Enter}

#HotIf WinActive("i)Gedit")
::\u{A}::^+u102{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{A}::Ă


;; Glyph: 'ă' Descr: LATIN SMALL LETTER A WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ua::^x8{Enter}103{Enter}

#HotIf WinActive("i)Gedit")
::\ua::^+u103{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ua::ă


;; Glyph: 'ă' Descr: LATIN SMALL LETTER A WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{a}::^x8{Enter}103{Enter}

#HotIf WinActive("i)Gedit")
::\u{a}::^+u103{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{a}::ă


;; Glyph: 'Ą' Descr: LATIN CAPITAL LETTER A WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\kA::^x8{Enter}104{Enter}

#HotIf WinActive("i)Gedit")
::\kA::^+u104{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\kA::Ą


;; Glyph: 'Ą' Descr: LATIN CAPITAL LETTER A WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k{A}::^x8{Enter}104{Enter}

#HotIf WinActive("i)Gedit")
::\k{A}::^+u104{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k{A}::Ą


;; Glyph: 'ą' Descr: LATIN SMALL LETTER A WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ka::^x8{Enter}105{Enter}

#HotIf WinActive("i)Gedit")
::\ka::^+u105{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ka::ą


;; Glyph: 'ą' Descr: LATIN SMALL LETTER A WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k{a}::^x8{Enter}105{Enter}

#HotIf WinActive("i)Gedit")
::\k{a}::^+u105{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k{a}::ą


;; Glyph: 'Ć' Descr: LATIN CAPITAL LETTER C WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'C::^x8{Enter}106{Enter}

#HotIf WinActive("i)Gedit")
::\'C::^+u106{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'C::Ć


;; Glyph: 'Ć' Descr: LATIN CAPITAL LETTER C WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{C}::^x8{Enter}106{Enter}

#HotIf WinActive("i)Gedit")
::\'{C}::^+u106{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{C}::Ć


;; Glyph: 'ć' Descr: LATIN SMALL LETTER C WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'c::^x8{Enter}107{Enter}

#HotIf WinActive("i)Gedit")
::\'c::^+u107{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'c::ć


;; Glyph: 'ć' Descr: LATIN SMALL LETTER C WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{c}::^x8{Enter}107{Enter}

#HotIf WinActive("i)Gedit")
::\'{c}::^+u107{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{c}::ć


;; Glyph: 'Ĉ' Descr: LATIN CAPITAL LETTER C WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^C::^x8{Enter}108{Enter}

#HotIf WinActive("i)Gedit")
::\^C::^+u108{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^C::Ĉ


;; Glyph: 'Ĉ' Descr: LATIN CAPITAL LETTER C WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{C}::^x8{Enter}108{Enter}

#HotIf WinActive("i)Gedit")
::\^{C}::^+u108{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{C}::Ĉ


;; Glyph: 'ĉ' Descr: LATIN SMALL LETTER C WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^c::^x8{Enter}109{Enter}

#HotIf WinActive("i)Gedit")
::\^c::^+u109{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^c::ĉ


;; Glyph: 'ĉ' Descr: LATIN SMALL LETTER C WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{c}::^x8{Enter}109{Enter}

#HotIf WinActive("i)Gedit")
::\^{c}::^+u109{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{c}::ĉ


;; Glyph: 'Ċ' Descr: LATIN CAPITAL LETTER C WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.C::^x8{Enter}10a{Enter}

#HotIf WinActive("i)Gedit")
::\.C::^+u10a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.C::Ċ


;; Glyph: 'Ċ' Descr: LATIN CAPITAL LETTER C WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{C}::^x8{Enter}10a{Enter}

#HotIf WinActive("i)Gedit")
::\.{C}::^+u10a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{C}::Ċ


;; Glyph: 'ċ' Descr: LATIN SMALL LETTER C WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.c::^x8{Enter}10b{Enter}

#HotIf WinActive("i)Gedit")
::\.c::^+u10b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.c::ċ


;; Glyph: 'ċ' Descr: LATIN SMALL LETTER C WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{c}::^x8{Enter}10b{Enter}

#HotIf WinActive("i)Gedit")
::\.{c}::^+u10b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{c}::ċ


;; Glyph: 'Č' Descr: LATIN CAPITAL LETTER C WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vC::^x8{Enter}10c{Enter}

#HotIf WinActive("i)Gedit")
::\vC::^+u10c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vC::Č


;; Glyph: 'Č' Descr: LATIN CAPITAL LETTER C WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{C}::^x8{Enter}10c{Enter}

#HotIf WinActive("i)Gedit")
::\v{C}::^+u10c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{C}::Č


;; Glyph: 'č' Descr: LATIN SMALL LETTER C WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vc::^x8{Enter}10d{Enter}

#HotIf WinActive("i)Gedit")
::\vc::^+u10d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vc::č


;; Glyph: 'č' Descr: LATIN SMALL LETTER C WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{c}::^x8{Enter}10d{Enter}

#HotIf WinActive("i)Gedit")
::\v{c}::^+u10d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{c}::č


;; Glyph: 'Ď' Descr: LATIN CAPITAL LETTER D WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vD::^x8{Enter}10e{Enter}

#HotIf WinActive("i)Gedit")
::\vD::^+u10e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vD::Ď


;; Glyph: 'Ď' Descr: LATIN CAPITAL LETTER D WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{D}::^x8{Enter}10e{Enter}

#HotIf WinActive("i)Gedit")
::\v{D}::^+u10e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{D}::Ď


;; Glyph: 'ď' Descr: LATIN SMALL LETTER D WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vd::^x8{Enter}10f{Enter}

#HotIf WinActive("i)Gedit")
::\vd::^+u10f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vd::ď


;; Glyph: 'ď' Descr: LATIN SMALL LETTER D WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{d}::^x8{Enter}10f{Enter}

#HotIf WinActive("i)Gedit")
::\v{d}::^+u10f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{d}::ď


;; Glyph: 'Ē' Descr: LATIN CAPITAL LETTER E WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=E::^x8{Enter}112{Enter}

#HotIf WinActive("i)Gedit")
::\=E::^+u112{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=E::Ē


;; Glyph: 'Ē' Descr: LATIN CAPITAL LETTER E WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={E}::^x8{Enter}112{Enter}

#HotIf WinActive("i)Gedit")
::\={E}::^+u112{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={E}::Ē


;; Glyph: 'ē' Descr: LATIN SMALL LETTER E WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=e::^x8{Enter}113{Enter}

#HotIf WinActive("i)Gedit")
::\=e::^+u113{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=e::ē


;; Glyph: 'ē' Descr: LATIN SMALL LETTER E WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={e}::^x8{Enter}113{Enter}

#HotIf WinActive("i)Gedit")
::\={e}::^+u113{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={e}::ē


;; Glyph: 'Ĕ' Descr: LATIN CAPITAL LETTER E WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\uE::^x8{Enter}114{Enter}

#HotIf WinActive("i)Gedit")
::\uE::^+u114{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\uE::Ĕ


;; Glyph: 'Ĕ' Descr: LATIN CAPITAL LETTER E WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{E}::^x8{Enter}114{Enter}

#HotIf WinActive("i)Gedit")
::\u{E}::^+u114{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{E}::Ĕ


;; Glyph: 'ĕ' Descr: LATIN SMALL LETTER E WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ue::^x8{Enter}115{Enter}

#HotIf WinActive("i)Gedit")
::\ue::^+u115{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ue::ĕ


;; Glyph: 'ĕ' Descr: LATIN SMALL LETTER E WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{e}::^x8{Enter}115{Enter}

#HotIf WinActive("i)Gedit")
::\u{e}::^+u115{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{e}::ĕ


;; Glyph: 'Ė' Descr: LATIN CAPITAL LETTER E WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.E::^x8{Enter}116{Enter}

#HotIf WinActive("i)Gedit")
::\.E::^+u116{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.E::Ė


;; Glyph: 'Ė' Descr: LATIN CAPITAL LETTER E WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{E}::^x8{Enter}116{Enter}

#HotIf WinActive("i)Gedit")
::\.{E}::^+u116{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{E}::Ė


;; Glyph: 'ė' Descr: LATIN SMALL LETTER E WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.e::^x8{Enter}117{Enter}

#HotIf WinActive("i)Gedit")
::\.e::^+u117{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.e::ė


;; Glyph: 'ė' Descr: LATIN SMALL LETTER E WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{e}::^x8{Enter}117{Enter}

#HotIf WinActive("i)Gedit")
::\.{e}::^+u117{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{e}::ė


;; Glyph: 'Ę' Descr: LATIN CAPITAL LETTER E WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\kE::^x8{Enter}118{Enter}

#HotIf WinActive("i)Gedit")
::\kE::^+u118{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\kE::Ę


;; Glyph: 'Ę' Descr: LATIN CAPITAL LETTER E WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k{E}::^x8{Enter}118{Enter}

#HotIf WinActive("i)Gedit")
::\k{E}::^+u118{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k{E}::Ę


;; Glyph: 'ę' Descr: LATIN SMALL LETTER E WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ke::^x8{Enter}119{Enter}

#HotIf WinActive("i)Gedit")
::\ke::^+u119{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ke::ę


;; Glyph: 'ę' Descr: LATIN SMALL LETTER E WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k{e}::^x8{Enter}119{Enter}

#HotIf WinActive("i)Gedit")
::\k{e}::^+u119{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k{e}::ę


;; Glyph: 'Ě' Descr: LATIN CAPITAL LETTER E WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vE::^x8{Enter}11a{Enter}

#HotIf WinActive("i)Gedit")
::\vE::^+u11a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vE::Ě


;; Glyph: 'Ě' Descr: LATIN CAPITAL LETTER E WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{E}::^x8{Enter}11a{Enter}

#HotIf WinActive("i)Gedit")
::\v{E}::^+u11a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{E}::Ě


;; Glyph: 'ě' Descr: LATIN SMALL LETTER E WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ve::^x8{Enter}11b{Enter}

#HotIf WinActive("i)Gedit")
::\ve::^+u11b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ve::ě


;; Glyph: 'ě' Descr: LATIN SMALL LETTER E WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{e}::^x8{Enter}11b{Enter}

#HotIf WinActive("i)Gedit")
::\v{e}::^+u11b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{e}::ě


;; Glyph: 'Ĝ' Descr: LATIN CAPITAL LETTER G WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^G::^x8{Enter}11c{Enter}

#HotIf WinActive("i)Gedit")
::\^G::^+u11c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^G::Ĝ


;; Glyph: 'Ĝ' Descr: LATIN CAPITAL LETTER G WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{G}::^x8{Enter}11c{Enter}

#HotIf WinActive("i)Gedit")
::\^{G}::^+u11c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{G}::Ĝ


;; Glyph: 'ĝ' Descr: LATIN SMALL LETTER G WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^g::^x8{Enter}11d{Enter}

#HotIf WinActive("i)Gedit")
::\^g::^+u11d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^g::ĝ


;; Glyph: 'ĝ' Descr: LATIN SMALL LETTER G WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{g}::^x8{Enter}11d{Enter}

#HotIf WinActive("i)Gedit")
::\^{g}::^+u11d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{g}::ĝ


;; Glyph: 'Ğ' Descr: LATIN CAPITAL LETTER G WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\uG::^x8{Enter}11e{Enter}

#HotIf WinActive("i)Gedit")
::\uG::^+u11e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\uG::Ğ


;; Glyph: 'Ğ' Descr: LATIN CAPITAL LETTER G WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{G}::^x8{Enter}11e{Enter}

#HotIf WinActive("i)Gedit")
::\u{G}::^+u11e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{G}::Ğ


;; Glyph: 'ğ' Descr: LATIN SMALL LETTER G WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ug::^x8{Enter}11f{Enter}

#HotIf WinActive("i)Gedit")
::\ug::^+u11f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ug::ğ


;; Glyph: 'ğ' Descr: LATIN SMALL LETTER G WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{g}::^x8{Enter}11f{Enter}

#HotIf WinActive("i)Gedit")
::\u{g}::^+u11f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{g}::ğ


;; Glyph: 'Ġ' Descr: LATIN CAPITAL LETTER G WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.G::^x8{Enter}120{Enter}

#HotIf WinActive("i)Gedit")
::\.G::^+u120{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.G::Ġ


;; Glyph: 'Ġ' Descr: LATIN CAPITAL LETTER G WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{G}::^x8{Enter}120{Enter}

#HotIf WinActive("i)Gedit")
::\.{G}::^+u120{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{G}::Ġ


;; Glyph: 'ġ' Descr: LATIN SMALL LETTER G WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.g::^x8{Enter}121{Enter}

#HotIf WinActive("i)Gedit")
::\.g::^+u121{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.g::ġ


;; Glyph: 'ġ' Descr: LATIN SMALL LETTER G WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{g}::^x8{Enter}121{Enter}

#HotIf WinActive("i)Gedit")
::\.{g}::^+u121{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{g}::ġ


;; Glyph: 'Ģ' Descr: LATIN CAPITAL LETTER G WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cG::^x8{Enter}122{Enter}

#HotIf WinActive("i)Gedit")
::\cG::^+u122{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cG::Ģ


;; Glyph: 'Ģ' Descr: LATIN CAPITAL LETTER G WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{G}::^x8{Enter}122{Enter}

#HotIf WinActive("i)Gedit")
::\c{G}::^+u122{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{G}::Ģ


;; Glyph: 'ģ' Descr: LATIN SMALL LETTER G WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cg::^x8{Enter}123{Enter}

#HotIf WinActive("i)Gedit")
::\cg::^+u123{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cg::ģ


;; Glyph: 'ģ' Descr: LATIN SMALL LETTER G WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{g}::^x8{Enter}123{Enter}

#HotIf WinActive("i)Gedit")
::\c{g}::^+u123{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{g}::ģ


;; Glyph: 'Ĥ' Descr: LATIN CAPITAL LETTER H WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^H::^x8{Enter}124{Enter}

#HotIf WinActive("i)Gedit")
::\^H::^+u124{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^H::Ĥ


;; Glyph: 'Ĥ' Descr: LATIN CAPITAL LETTER H WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{H}::^x8{Enter}124{Enter}

#HotIf WinActive("i)Gedit")
::\^{H}::^+u124{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{H}::Ĥ


;; Glyph: 'ĥ' Descr: LATIN SMALL LETTER H WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^h::^x8{Enter}125{Enter}

#HotIf WinActive("i)Gedit")
::\^h::^+u125{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^h::ĥ


;; Glyph: 'ĥ' Descr: LATIN SMALL LETTER H WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{h}::^x8{Enter}125{Enter}

#HotIf WinActive("i)Gedit")
::\^{h}::^+u125{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{h}::ĥ


;; Glyph: 'Ĩ' Descr: LATIN CAPITAL LETTER I WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~I::^x8{Enter}128{Enter}

#HotIf WinActive("i)Gedit")
::\~I::^+u128{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~I::Ĩ


;; Glyph: 'Ĩ' Descr: LATIN CAPITAL LETTER I WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{I}::^x8{Enter}128{Enter}

#HotIf WinActive("i)Gedit")
::\~{I}::^+u128{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{I}::Ĩ


;; Glyph: 'ĩ' Descr: LATIN SMALL LETTER I WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~i::^x8{Enter}129{Enter}

#HotIf WinActive("i)Gedit")
::\~i::^+u129{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~i::ĩ


;; Glyph: 'ĩ' Descr: LATIN SMALL LETTER I WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{\i}::^x8{Enter}129{Enter}

#HotIf WinActive("i)Gedit")
::\~{\i}::^+u129{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{\i}::ĩ


;; Glyph: 'ĩ' Descr: LATIN SMALL LETTER I WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{i}::^x8{Enter}129{Enter}

#HotIf WinActive("i)Gedit")
::\~{i}::^+u129{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{i}::ĩ


;; Glyph: 'Ī' Descr: LATIN CAPITAL LETTER I WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=I::^x8{Enter}12a{Enter}

#HotIf WinActive("i)Gedit")
::\=I::^+u12a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=I::Ī


;; Glyph: 'Ī' Descr: LATIN CAPITAL LETTER I WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={I}::^x8{Enter}12a{Enter}

#HotIf WinActive("i)Gedit")
::\={I}::^+u12a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={I}::Ī


;; Glyph: 'ī' Descr: LATIN SMALL LETTER I WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=i::^x8{Enter}12b{Enter}

#HotIf WinActive("i)Gedit")
::\=i::^+u12b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=i::ī


;; Glyph: 'ī' Descr: LATIN SMALL LETTER I WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={\i}::^x8{Enter}12b{Enter}

#HotIf WinActive("i)Gedit")
::\={\i}::^+u12b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={\i}::ī


;; Glyph: 'ī' Descr: LATIN SMALL LETTER I WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={i}::^x8{Enter}12b{Enter}

#HotIf WinActive("i)Gedit")
::\={i}::^+u12b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={i}::ī


;; Glyph: 'Ĭ' Descr: LATIN CAPITAL LETTER I WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\uI::^x8{Enter}12c{Enter}

#HotIf WinActive("i)Gedit")
::\uI::^+u12c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\uI::Ĭ


;; Glyph: 'Ĭ' Descr: LATIN CAPITAL LETTER I WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{I}::^x8{Enter}12c{Enter}

#HotIf WinActive("i)Gedit")
::\u{I}::^+u12c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{I}::Ĭ


;; Glyph: 'ĭ' Descr: LATIN SMALL LETTER I WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ui::^x8{Enter}12d{Enter}

#HotIf WinActive("i)Gedit")
::\ui::^+u12d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ui::ĭ


;; Glyph: 'ĭ' Descr: LATIN SMALL LETTER I WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{\i}::^x8{Enter}12d{Enter}

#HotIf WinActive("i)Gedit")
::\u{\i}::^+u12d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{\i}::ĭ


;; Glyph: 'ĭ' Descr: LATIN SMALL LETTER I WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{i}::^x8{Enter}12d{Enter}

#HotIf WinActive("i)Gedit")
::\u{i}::^+u12d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{i}::ĭ


;; Glyph: 'Į' Descr: LATIN CAPITAL LETTER I WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\kI::^x8{Enter}12e{Enter}

#HotIf WinActive("i)Gedit")
::\kI::^+u12e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\kI::Į


;; Glyph: 'Į' Descr: LATIN CAPITAL LETTER I WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k{I}::^x8{Enter}12e{Enter}

#HotIf WinActive("i)Gedit")
::\k{I}::^+u12e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k{I}::Į


;; Glyph: 'į' Descr: LATIN SMALL LETTER I WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ki::^x8{Enter}12f{Enter}

#HotIf WinActive("i)Gedit")
::\ki::^+u12f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ki::į


;; Glyph: 'į' Descr: LATIN SMALL LETTER I WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k{i}::^x8{Enter}12f{Enter}

#HotIf WinActive("i)Gedit")
::\k{i}::^+u12f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k{i}::į


;; Glyph: 'İ' Descr: LATIN CAPITAL LETTER I WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.I::^x8{Enter}130{Enter}

#HotIf WinActive("i)Gedit")
::\.I::^+u130{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.I::İ


;; Glyph: 'İ' Descr: LATIN CAPITAL LETTER I WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{I}::^x8{Enter}130{Enter}

#HotIf WinActive("i)Gedit")
::\.{I}::^+u130{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{I}::İ


;; Glyph: 'ı' Descr: LATIN SMALL LETTER DOTLESS I

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\i::^x8{Enter}131{Enter}

#HotIf WinActive("i)Gedit")
::\i::^+u131{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\i::ı


;; Glyph: 'ı' Descr: LATIN SMALL LETTER DOTLESS I

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\imath::^x8{Enter}131{Enter}

#HotIf WinActive("i)Gedit")
::\imath::^+u131{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\imath::ı


;; Glyph: 'Ĵ' Descr: LATIN CAPITAL LETTER J WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^J::^x8{Enter}134{Enter}

#HotIf WinActive("i)Gedit")
::\^J::^+u134{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^J::Ĵ


;; Glyph: 'Ĵ' Descr: LATIN CAPITAL LETTER J WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{J}::^x8{Enter}134{Enter}

#HotIf WinActive("i)Gedit")
::\^{J}::^+u134{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{J}::Ĵ


;; Glyph: 'ĵ' Descr: LATIN SMALL LETTER J WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^j::^x8{Enter}135{Enter}

#HotIf WinActive("i)Gedit")
::\^j::^+u135{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^j::ĵ


;; Glyph: 'ĵ' Descr: LATIN SMALL LETTER J WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{\j}::^x8{Enter}135{Enter}

#HotIf WinActive("i)Gedit")
::\^{\j}::^+u135{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{\j}::ĵ


;; Glyph: 'ĵ' Descr: LATIN SMALL LETTER J WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{j}::^x8{Enter}135{Enter}

#HotIf WinActive("i)Gedit")
::\^{j}::^+u135{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{j}::ĵ


;; Glyph: 'Ķ' Descr: LATIN CAPITAL LETTER K WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cK::^x8{Enter}136{Enter}

#HotIf WinActive("i)Gedit")
::\cK::^+u136{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cK::Ķ


;; Glyph: 'Ķ' Descr: LATIN CAPITAL LETTER K WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{K}::^x8{Enter}136{Enter}

#HotIf WinActive("i)Gedit")
::\c{K}::^+u136{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{K}::Ķ


;; Glyph: 'ķ' Descr: LATIN SMALL LETTER K WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ck::^x8{Enter}137{Enter}

#HotIf WinActive("i)Gedit")
::\ck::^+u137{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ck::ķ


;; Glyph: 'ķ' Descr: LATIN SMALL LETTER K WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{k}::^x8{Enter}137{Enter}

#HotIf WinActive("i)Gedit")
::\c{k}::^+u137{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{k}::ķ


;; Glyph: 'Ĺ' Descr: LATIN CAPITAL LETTER L WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'L::^x8{Enter}139{Enter}

#HotIf WinActive("i)Gedit")
::\'L::^+u139{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'L::Ĺ


;; Glyph: 'Ĺ' Descr: LATIN CAPITAL LETTER L WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{L}::^x8{Enter}139{Enter}

#HotIf WinActive("i)Gedit")
::\'{L}::^+u139{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{L}::Ĺ


;; Glyph: 'ĺ' Descr: LATIN SMALL LETTER L WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'l::^x8{Enter}13a{Enter}

#HotIf WinActive("i)Gedit")
::\'l::^+u13a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'l::ĺ


;; Glyph: 'ĺ' Descr: LATIN SMALL LETTER L WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{l}::^x8{Enter}13a{Enter}

#HotIf WinActive("i)Gedit")
::\'{l}::^+u13a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{l}::ĺ


;; Glyph: 'Ļ' Descr: LATIN CAPITAL LETTER L WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cL::^x8{Enter}13b{Enter}

#HotIf WinActive("i)Gedit")
::\cL::^+u13b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cL::Ļ


;; Glyph: 'Ļ' Descr: LATIN CAPITAL LETTER L WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{L}::^x8{Enter}13b{Enter}

#HotIf WinActive("i)Gedit")
::\c{L}::^+u13b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{L}::Ļ


;; Glyph: 'ļ' Descr: LATIN SMALL LETTER L WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cl::^x8{Enter}13c{Enter}

#HotIf WinActive("i)Gedit")
::\cl::^+u13c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cl::ļ


;; Glyph: 'ļ' Descr: LATIN SMALL LETTER L WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{l}::^x8{Enter}13c{Enter}

#HotIf WinActive("i)Gedit")
::\c{l}::^+u13c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{l}::ļ


;; Glyph: 'Ľ' Descr: LATIN CAPITAL LETTER L WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vL::^x8{Enter}13d{Enter}

#HotIf WinActive("i)Gedit")
::\vL::^+u13d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vL::Ľ


;; Glyph: 'Ľ' Descr: LATIN CAPITAL LETTER L WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{L}::^x8{Enter}13d{Enter}

#HotIf WinActive("i)Gedit")
::\v{L}::^+u13d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{L}::Ľ


;; Glyph: 'ľ' Descr: LATIN SMALL LETTER L WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vl::^x8{Enter}13e{Enter}

#HotIf WinActive("i)Gedit")
::\vl::^+u13e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vl::ľ


;; Glyph: 'ľ' Descr: LATIN SMALL LETTER L WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{l}::^x8{Enter}13e{Enter}

#HotIf WinActive("i)Gedit")
::\v{l}::^+u13e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{l}::ľ


;; Glyph: 'Ł' Descr: LATIN CAPITAL LETTER L WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\L::^x8{Enter}141{Enter}

#HotIf WinActive("i)Gedit")
::\L::^+u141{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\L::Ł


;; Glyph: 'ł' Descr: LATIN SMALL LETTER L WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\l::^x8{Enter}142{Enter}

#HotIf WinActive("i)Gedit")
::\l::^+u142{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\l::ł


;; Glyph: 'Ń' Descr: LATIN CAPITAL LETTER N WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'N::^x8{Enter}143{Enter}

#HotIf WinActive("i)Gedit")
::\'N::^+u143{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'N::Ń


;; Glyph: 'Ń' Descr: LATIN CAPITAL LETTER N WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{N}::^x8{Enter}143{Enter}

#HotIf WinActive("i)Gedit")
::\'{N}::^+u143{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{N}::Ń


;; Glyph: 'ń' Descr: LATIN SMALL LETTER N WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'n::^x8{Enter}144{Enter}

#HotIf WinActive("i)Gedit")
::\'n::^+u144{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'n::ń


;; Glyph: 'ń' Descr: LATIN SMALL LETTER N WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{n}::^x8{Enter}144{Enter}

#HotIf WinActive("i)Gedit")
::\'{n}::^+u144{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{n}::ń


;; Glyph: 'Ņ' Descr: LATIN CAPITAL LETTER N WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cN::^x8{Enter}145{Enter}

#HotIf WinActive("i)Gedit")
::\cN::^+u145{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cN::Ņ


;; Glyph: 'Ņ' Descr: LATIN CAPITAL LETTER N WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{N}::^x8{Enter}145{Enter}

#HotIf WinActive("i)Gedit")
::\c{N}::^+u145{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{N}::Ņ


;; Glyph: 'ņ' Descr: LATIN SMALL LETTER N WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cn::^x8{Enter}146{Enter}

#HotIf WinActive("i)Gedit")
::\cn::^+u146{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cn::ņ


;; Glyph: 'ņ' Descr: LATIN SMALL LETTER N WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{n}::^x8{Enter}146{Enter}

#HotIf WinActive("i)Gedit")
::\c{n}::^+u146{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{n}::ņ


;; Glyph: 'Ň' Descr: LATIN CAPITAL LETTER N WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vN::^x8{Enter}147{Enter}

#HotIf WinActive("i)Gedit")
::\vN::^+u147{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vN::Ň


;; Glyph: 'Ň' Descr: LATIN CAPITAL LETTER N WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{N}::^x8{Enter}147{Enter}

#HotIf WinActive("i)Gedit")
::\v{N}::^+u147{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{N}::Ň


;; Glyph: 'ň' Descr: LATIN SMALL LETTER N WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vn::^x8{Enter}148{Enter}

#HotIf WinActive("i)Gedit")
::\vn::^+u148{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vn::ň


;; Glyph: 'ň' Descr: LATIN SMALL LETTER N WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{n}::^x8{Enter}148{Enter}

#HotIf WinActive("i)Gedit")
::\v{n}::^+u148{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{n}::ň


;; Glyph: 'Ō' Descr: LATIN CAPITAL LETTER O WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=O::^x8{Enter}14c{Enter}

#HotIf WinActive("i)Gedit")
::\=O::^+u14c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=O::Ō


;; Glyph: 'Ō' Descr: LATIN CAPITAL LETTER O WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={O}::^x8{Enter}14c{Enter}

#HotIf WinActive("i)Gedit")
::\={O}::^+u14c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={O}::Ō


;; Glyph: 'ō' Descr: LATIN SMALL LETTER O WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=o::^x8{Enter}14d{Enter}

#HotIf WinActive("i)Gedit")
::\=o::^+u14d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=o::ō


;; Glyph: 'ō' Descr: LATIN SMALL LETTER O WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={o}::^x8{Enter}14d{Enter}

#HotIf WinActive("i)Gedit")
::\={o}::^+u14d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={o}::ō


;; Glyph: 'Ŏ' Descr: LATIN CAPITAL LETTER O WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\uO::^x8{Enter}14e{Enter}

#HotIf WinActive("i)Gedit")
::\uO::^+u14e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\uO::Ŏ


;; Glyph: 'Ŏ' Descr: LATIN CAPITAL LETTER O WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{O}::^x8{Enter}14e{Enter}

#HotIf WinActive("i)Gedit")
::\u{O}::^+u14e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{O}::Ŏ


;; Glyph: 'ŏ' Descr: LATIN SMALL LETTER O WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\uo::^x8{Enter}14f{Enter}

#HotIf WinActive("i)Gedit")
::\uo::^+u14f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\uo::ŏ


;; Glyph: 'ŏ' Descr: LATIN SMALL LETTER O WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{o}::^x8{Enter}14f{Enter}

#HotIf WinActive("i)Gedit")
::\u{o}::^+u14f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{o}::ŏ


;; Glyph: 'Ő' Descr: LATIN CAPITAL LETTER O WITH DOUBLE ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\HO::^x8{Enter}150{Enter}

#HotIf WinActive("i)Gedit")
::\HO::^+u150{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\HO::Ő


;; Glyph: 'Ő' Descr: LATIN CAPITAL LETTER O WITH DOUBLE ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\H{O}::^x8{Enter}150{Enter}

#HotIf WinActive("i)Gedit")
::\H{O}::^+u150{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\H{O}::Ő


;; Glyph: 'ő' Descr: LATIN SMALL LETTER O WITH DOUBLE ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Ho::^x8{Enter}151{Enter}

#HotIf WinActive("i)Gedit")
::\Ho::^+u151{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Ho::ő


;; Glyph: 'ő' Descr: LATIN SMALL LETTER O WITH DOUBLE ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\H{o}::^x8{Enter}151{Enter}

#HotIf WinActive("i)Gedit")
::\H{o}::^+u151{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\H{o}::ő


;; Glyph: 'ő' Descr: LATIN SMALL LETTER O WITH DOUBLE ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Uo::^x8{Enter}151{Enter}

#HotIf WinActive("i)Gedit")
::\Uo::^+u151{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Uo::ő


;; Glyph: 'ő' Descr: LATIN SMALL LETTER O WITH DOUBLE ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\U{o}::^x8{Enter}151{Enter}

#HotIf WinActive("i)Gedit")
::\U{o}::^+u151{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\U{o}::ő


;; Glyph: 'Œ' Descr: LATIN CAPITAL LIGATURE OE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\OE::^x8{Enter}152{Enter}

#HotIf WinActive("i)Gedit")
::\OE::^+u152{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\OE::Œ


;; Glyph: 'œ' Descr: LATIN SMALL LIGATURE OE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\oe::^x8{Enter}153{Enter}

#HotIf WinActive("i)Gedit")
::\oe::^+u153{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\oe::œ


;; Glyph: 'Ŕ' Descr: LATIN CAPITAL LETTER R WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'R::^x8{Enter}154{Enter}

#HotIf WinActive("i)Gedit")
::\'R::^+u154{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'R::Ŕ


;; Glyph: 'Ŕ' Descr: LATIN CAPITAL LETTER R WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{R}::^x8{Enter}154{Enter}

#HotIf WinActive("i)Gedit")
::\'{R}::^+u154{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{R}::Ŕ


;; Glyph: 'ŕ' Descr: LATIN SMALL LETTER R WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'r::^x8{Enter}155{Enter}

#HotIf WinActive("i)Gedit")
::\'r::^+u155{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'r::ŕ


;; Glyph: 'ŕ' Descr: LATIN SMALL LETTER R WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{r}::^x8{Enter}155{Enter}

#HotIf WinActive("i)Gedit")
::\'{r}::^+u155{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{r}::ŕ


;; Glyph: 'Ŗ' Descr: LATIN CAPITAL LETTER R WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cR::^x8{Enter}156{Enter}

#HotIf WinActive("i)Gedit")
::\cR::^+u156{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cR::Ŗ


;; Glyph: 'Ŗ' Descr: LATIN CAPITAL LETTER R WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{R}::^x8{Enter}156{Enter}

#HotIf WinActive("i)Gedit")
::\c{R}::^+u156{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{R}::Ŗ


;; Glyph: 'ŗ' Descr: LATIN SMALL LETTER R WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cr::^x8{Enter}157{Enter}

#HotIf WinActive("i)Gedit")
::\cr::^+u157{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cr::ŗ


;; Glyph: 'ŗ' Descr: LATIN SMALL LETTER R WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{r}::^x8{Enter}157{Enter}

#HotIf WinActive("i)Gedit")
::\c{r}::^+u157{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{r}::ŗ


;; Glyph: 'Ř' Descr: LATIN CAPITAL LETTER R WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vR::^x8{Enter}158{Enter}

#HotIf WinActive("i)Gedit")
::\vR::^+u158{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vR::Ř


;; Glyph: 'Ř' Descr: LATIN CAPITAL LETTER R WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{R}::^x8{Enter}158{Enter}

#HotIf WinActive("i)Gedit")
::\v{R}::^+u158{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{R}::Ř


;; Glyph: 'ř' Descr: LATIN SMALL LETTER R WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vr::^x8{Enter}159{Enter}

#HotIf WinActive("i)Gedit")
::\vr::^+u159{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vr::ř


;; Glyph: 'ř' Descr: LATIN SMALL LETTER R WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{r}::^x8{Enter}159{Enter}

#HotIf WinActive("i)Gedit")
::\v{r}::^+u159{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{r}::ř


;; Glyph: 'Ś' Descr: LATIN CAPITAL LETTER S WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'S::^x8{Enter}15a{Enter}

#HotIf WinActive("i)Gedit")
::\'S::^+u15a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'S::Ś


;; Glyph: 'Ś' Descr: LATIN CAPITAL LETTER S WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{S}::^x8{Enter}15a{Enter}

#HotIf WinActive("i)Gedit")
::\'{S}::^+u15a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{S}::Ś


;; Glyph: 'ś' Descr: LATIN SMALL LETTER S WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'s::^x8{Enter}15b{Enter}

#HotIf WinActive("i)Gedit")
::\'s::^+u15b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'s::ś


;; Glyph: 'ś' Descr: LATIN SMALL LETTER S WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{s}::^x8{Enter}15b{Enter}

#HotIf WinActive("i)Gedit")
::\'{s}::^+u15b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{s}::ś


;; Glyph: 'Ŝ' Descr: LATIN CAPITAL LETTER S WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^S::^x8{Enter}15c{Enter}

#HotIf WinActive("i)Gedit")
::\^S::^+u15c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^S::Ŝ


;; Glyph: 'Ŝ' Descr: LATIN CAPITAL LETTER S WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{S}::^x8{Enter}15c{Enter}

#HotIf WinActive("i)Gedit")
::\^{S}::^+u15c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{S}::Ŝ


;; Glyph: 'ŝ' Descr: LATIN SMALL LETTER S WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^s::^x8{Enter}15d{Enter}

#HotIf WinActive("i)Gedit")
::\^s::^+u15d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^s::ŝ


;; Glyph: 'ŝ' Descr: LATIN SMALL LETTER S WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{s}::^x8{Enter}15d{Enter}

#HotIf WinActive("i)Gedit")
::\^{s}::^+u15d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{s}::ŝ


;; Glyph: 'Ş' Descr: LATIN CAPITAL LETTER S WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cS::^x8{Enter}15e{Enter}

#HotIf WinActive("i)Gedit")
::\cS::^+u15e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cS::Ş


;; Glyph: 'Ş' Descr: LATIN CAPITAL LETTER S WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{S}::^x8{Enter}15e{Enter}

#HotIf WinActive("i)Gedit")
::\c{S}::^+u15e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{S}::Ş


;; Glyph: 'ş' Descr: LATIN SMALL LETTER S WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cs::^x8{Enter}15f{Enter}

#HotIf WinActive("i)Gedit")
::\cs::^+u15f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cs::ş


;; Glyph: 'ş' Descr: LATIN SMALL LETTER S WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{s}::^x8{Enter}15f{Enter}

#HotIf WinActive("i)Gedit")
::\c{s}::^+u15f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{s}::ş


;; Glyph: 'Ș' Descr: LATIN CAPITAL LETTER S WITH COMMA BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\CS::^x8{Enter}218{Enter}

#HotIf WinActive("i)Gedit")
::\CS::^+u218{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\CS::Ș


;; Glyph: 'Ș' Descr: LATIN CAPITAL LETTER S WITH COMMA BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\C{S}::^x8{Enter}218{Enter}

#HotIf WinActive("i)Gedit")
::\C{S}::^+u218{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\C{S}::Ș


;; Glyph: 'ș' Descr: LATIN SMALL LETTER S WITH COMMA BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Cs::^x8{Enter}219{Enter}

#HotIf WinActive("i)Gedit")
::\Cs::^+u219{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Cs::ș


;; Glyph: 'ș' Descr: LATIN SMALL LETTER S WITH COMMA BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\C{s}::^x8{Enter}219{Enter}

#HotIf WinActive("i)Gedit")
::\C{s}::^+u219{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\C{s}::ș


;; Glyph: 'Š' Descr: LATIN CAPITAL LETTER S WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vS::^x8{Enter}160{Enter}

#HotIf WinActive("i)Gedit")
::\vS::^+u160{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vS::Š


;; Glyph: 'Š' Descr: LATIN CAPITAL LETTER S WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{S}::^x8{Enter}160{Enter}

#HotIf WinActive("i)Gedit")
::\v{S}::^+u160{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{S}::Š


;; Glyph: 'š' Descr: LATIN SMALL LETTER S WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vs::^x8{Enter}161{Enter}

#HotIf WinActive("i)Gedit")
::\vs::^+u161{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vs::š


;; Glyph: 'š' Descr: LATIN SMALL LETTER S WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{s}::^x8{Enter}161{Enter}

#HotIf WinActive("i)Gedit")
::\v{s}::^+u161{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{s}::š


;; Glyph: 'Ţ' Descr: LATIN CAPITAL LETTER T WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cT::^x8{Enter}162{Enter}

#HotIf WinActive("i)Gedit")
::\cT::^+u162{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cT::Ţ


;; Glyph: 'Ţ' Descr: LATIN CAPITAL LETTER T WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{T}::^x8{Enter}162{Enter}

#HotIf WinActive("i)Gedit")
::\c{T}::^+u162{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{T}::Ţ


;; Glyph: 'ţ' Descr: LATIN SMALL LETTER T WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ct::^x8{Enter}163{Enter}

#HotIf WinActive("i)Gedit")
::\ct::^+u163{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ct::ţ


;; Glyph: 'ţ' Descr: LATIN SMALL LETTER T WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{t}::^x8{Enter}163{Enter}

#HotIf WinActive("i)Gedit")
::\c{t}::^+u163{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{t}::ţ


;; Glyph: 'Ț' Descr: LATIN CAPITAL LETTER T WITH COMMA BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\CT::^x8{Enter}21a{Enter}

#HotIf WinActive("i)Gedit")
::\CT::^+u21a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\CT::Ț


;; Glyph: 'Ț' Descr: LATIN CAPITAL LETTER T WITH COMMA BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\C{T}::^x8{Enter}21a{Enter}

#HotIf WinActive("i)Gedit")
::\C{T}::^+u21a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\C{T}::Ț


;; Glyph: 'ț' Descr: LATIN SMALL LETTER T WITH COMMA BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Ct::^x8{Enter}21b{Enter}

#HotIf WinActive("i)Gedit")
::\Ct::^+u21b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Ct::ț


;; Glyph: 'ț' Descr: LATIN SMALL LETTER T WITH COMMA BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\C{t}::^x8{Enter}21b{Enter}

#HotIf WinActive("i)Gedit")
::\C{t}::^+u21b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\C{t}::ț


;; Glyph: 'Ť' Descr: LATIN CAPITAL LETTER T WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vT::^x8{Enter}164{Enter}

#HotIf WinActive("i)Gedit")
::\vT::^+u164{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vT::Ť


;; Glyph: 'Ť' Descr: LATIN CAPITAL LETTER T WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{T}::^x8{Enter}164{Enter}

#HotIf WinActive("i)Gedit")
::\v{T}::^+u164{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{T}::Ť


;; Glyph: 'ť' Descr: LATIN SMALL LETTER T WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vt::^x8{Enter}165{Enter}

#HotIf WinActive("i)Gedit")
::\vt::^+u165{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vt::ť


;; Glyph: 'ť' Descr: LATIN SMALL LETTER T WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{t}::^x8{Enter}165{Enter}

#HotIf WinActive("i)Gedit")
::\v{t}::^+u165{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{t}::ť


;; Glyph: 'Ũ' Descr: LATIN CAPITAL LETTER U WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~U::^x8{Enter}168{Enter}

#HotIf WinActive("i)Gedit")
::\~U::^+u168{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~U::Ũ


;; Glyph: 'Ũ' Descr: LATIN CAPITAL LETTER U WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{U}::^x8{Enter}168{Enter}

#HotIf WinActive("i)Gedit")
::\~{U}::^+u168{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{U}::Ũ


;; Glyph: 'ũ' Descr: LATIN SMALL LETTER U WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~u::^x8{Enter}169{Enter}

#HotIf WinActive("i)Gedit")
::\~u::^+u169{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~u::ũ


;; Glyph: 'ũ' Descr: LATIN SMALL LETTER U WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{u}::^x8{Enter}169{Enter}

#HotIf WinActive("i)Gedit")
::\~{u}::^+u169{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{u}::ũ


;; Glyph: 'Ū' Descr: LATIN CAPITAL LETTER U WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=U::^x8{Enter}16a{Enter}

#HotIf WinActive("i)Gedit")
::\=U::^+u16a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=U::Ū


;; Glyph: 'Ū' Descr: LATIN CAPITAL LETTER U WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={U}::^x8{Enter}16a{Enter}

#HotIf WinActive("i)Gedit")
::\={U}::^+u16a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={U}::Ū


;; Glyph: 'ū' Descr: LATIN SMALL LETTER U WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=u::^x8{Enter}16b{Enter}

#HotIf WinActive("i)Gedit")
::\=u::^+u16b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=u::ū


;; Glyph: 'ū' Descr: LATIN SMALL LETTER U WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={u}::^x8{Enter}16b{Enter}

#HotIf WinActive("i)Gedit")
::\={u}::^+u16b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={u}::ū


;; Glyph: 'Ŭ' Descr: LATIN CAPITAL LETTER U WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\uU::^x8{Enter}16c{Enter}

#HotIf WinActive("i)Gedit")
::\uU::^+u16c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\uU::Ŭ


;; Glyph: 'Ŭ' Descr: LATIN CAPITAL LETTER U WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{U}::^x8{Enter}16c{Enter}

#HotIf WinActive("i)Gedit")
::\u{U}::^+u16c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{U}::Ŭ


;; Glyph: 'ŭ' Descr: LATIN SMALL LETTER U WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\uu::^x8{Enter}16d{Enter}

#HotIf WinActive("i)Gedit")
::\uu::^+u16d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\uu::ŭ


;; Glyph: 'ŭ' Descr: LATIN SMALL LETTER U WITH BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{u}::^x8{Enter}16d{Enter}

#HotIf WinActive("i)Gedit")
::\u{u}::^+u16d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{u}::ŭ


;; Glyph: 'Ű' Descr: LATIN CAPITAL LETTER U WITH DOUBLE ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\HU::^x8{Enter}170{Enter}

#HotIf WinActive("i)Gedit")
::\HU::^+u170{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\HU::Ű


;; Glyph: 'Ű' Descr: LATIN CAPITAL LETTER U WITH DOUBLE ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\H{U}::^x8{Enter}170{Enter}

#HotIf WinActive("i)Gedit")
::\H{U}::^+u170{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\H{U}::Ű


;; Glyph: 'ű' Descr: LATIN SMALL LETTER U WITH DOUBLE ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Hu::^x8{Enter}171{Enter}

#HotIf WinActive("i)Gedit")
::\Hu::^+u171{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Hu::ű


;; Glyph: 'ű' Descr: LATIN SMALL LETTER U WITH DOUBLE ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\H{u}::^x8{Enter}171{Enter}

#HotIf WinActive("i)Gedit")
::\H{u}::^+u171{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\H{u}::ű


;; Glyph: 'Ų' Descr: LATIN CAPITAL LETTER U WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\kU::^x8{Enter}172{Enter}

#HotIf WinActive("i)Gedit")
::\kU::^+u172{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\kU::Ų


;; Glyph: 'Ų' Descr: LATIN CAPITAL LETTER U WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k{U}::^x8{Enter}172{Enter}

#HotIf WinActive("i)Gedit")
::\k{U}::^+u172{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k{U}::Ų


;; Glyph: 'ų' Descr: LATIN SMALL LETTER U WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ku::^x8{Enter}173{Enter}

#HotIf WinActive("i)Gedit")
::\ku::^+u173{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ku::ų


;; Glyph: 'ų' Descr: LATIN SMALL LETTER U WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k{u}::^x8{Enter}173{Enter}

#HotIf WinActive("i)Gedit")
::\k{u}::^+u173{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k{u}::ų


;; Glyph: 'Ŵ' Descr: LATIN CAPITAL LETTER W WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^W::^x8{Enter}174{Enter}

#HotIf WinActive("i)Gedit")
::\^W::^+u174{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^W::Ŵ


;; Glyph: 'Ŵ' Descr: LATIN CAPITAL LETTER W WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{W}::^x8{Enter}174{Enter}

#HotIf WinActive("i)Gedit")
::\^{W}::^+u174{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{W}::Ŵ


;; Glyph: 'ŵ' Descr: LATIN SMALL LETTER W WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^w::^x8{Enter}175{Enter}

#HotIf WinActive("i)Gedit")
::\^w::^+u175{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^w::ŵ


;; Glyph: 'ŵ' Descr: LATIN SMALL LETTER W WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{w}::^x8{Enter}175{Enter}

#HotIf WinActive("i)Gedit")
::\^{w}::^+u175{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{w}::ŵ


;; Glyph: 'Ŷ' Descr: LATIN CAPITAL LETTER Y WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^Y::^x8{Enter}176{Enter}

#HotIf WinActive("i)Gedit")
::\^Y::^+u176{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^Y::Ŷ


;; Glyph: 'Ŷ' Descr: LATIN CAPITAL LETTER Y WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{Y}::^x8{Enter}176{Enter}

#HotIf WinActive("i)Gedit")
::\^{Y}::^+u176{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{Y}::Ŷ


;; Glyph: 'ŷ' Descr: LATIN SMALL LETTER Y WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^y::^x8{Enter}177{Enter}

#HotIf WinActive("i)Gedit")
::\^y::^+u177{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^y::ŷ


;; Glyph: 'ŷ' Descr: LATIN SMALL LETTER Y WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{y}::^x8{Enter}177{Enter}

#HotIf WinActive("i)Gedit")
::\^{y}::^+u177{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{y}::ŷ


;; Glyph: 'Ÿ' Descr: LATIN CAPITAL LETTER Y WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"Y::^x8{Enter}178{Enter}

#HotIf WinActive("i)Gedit")
::\"Y::^+u178{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"Y::Ÿ


;; Glyph: 'Ÿ' Descr: LATIN CAPITAL LETTER Y WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{Y}::^x8{Enter}178{Enter}

#HotIf WinActive("i)Gedit")
::\"{Y}::^+u178{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{Y}::Ÿ


;; Glyph: 'Ź' Descr: LATIN CAPITAL LETTER Z WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'Z::^x8{Enter}179{Enter}

#HotIf WinActive("i)Gedit")
::\'Z::^+u179{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'Z::Ź


;; Glyph: 'Ź' Descr: LATIN CAPITAL LETTER Z WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{Z}::^x8{Enter}179{Enter}

#HotIf WinActive("i)Gedit")
::\'{Z}::^+u179{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{Z}::Ź


;; Glyph: 'ź' Descr: LATIN SMALL LETTER Z WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'z::^x8{Enter}17a{Enter}

#HotIf WinActive("i)Gedit")
::\'z::^+u17a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'z::ź


;; Glyph: 'ź' Descr: LATIN SMALL LETTER Z WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{z}::^x8{Enter}17a{Enter}

#HotIf WinActive("i)Gedit")
::\'{z}::^+u17a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{z}::ź


;; Glyph: 'Ż' Descr: LATIN CAPITAL LETTER Z WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.Z::^x8{Enter}17b{Enter}

#HotIf WinActive("i)Gedit")
::\.Z::^+u17b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.Z::Ż


;; Glyph: 'Ż' Descr: LATIN CAPITAL LETTER Z WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{Z}::^x8{Enter}17b{Enter}

#HotIf WinActive("i)Gedit")
::\.{Z}::^+u17b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{Z}::Ż


;; Glyph: 'ż' Descr: LATIN SMALL LETTER Z WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.z::^x8{Enter}17c{Enter}

#HotIf WinActive("i)Gedit")
::\.z::^+u17c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.z::ż


;; Glyph: 'ż' Descr: LATIN SMALL LETTER Z WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{z}::^x8{Enter}17c{Enter}

#HotIf WinActive("i)Gedit")
::\.{z}::^+u17c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{z}::ż


;; Glyph: 'Ž' Descr: LATIN CAPITAL LETTER Z WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vZ::^x8{Enter}17d{Enter}

#HotIf WinActive("i)Gedit")
::\vZ::^+u17d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vZ::Ž


;; Glyph: 'Ž' Descr: LATIN CAPITAL LETTER Z WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{Z}::^x8{Enter}17d{Enter}

#HotIf WinActive("i)Gedit")
::\v{Z}::^+u17d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{Z}::Ž


;; Glyph: 'ž' Descr: LATIN SMALL LETTER Z WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vz::^x8{Enter}17e{Enter}

#HotIf WinActive("i)Gedit")
::\vz::^+u17e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vz::ž


;; Glyph: 'ž' Descr: LATIN SMALL LETTER Z WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{z}::^x8{Enter}17e{Enter}

#HotIf WinActive("i)Gedit")
::\v{z}::^+u17e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{z}::ž


;; Glyph: 'ƛ' Descr: LATIN SMALL LETTER LAMBDA WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lambdabar::^x8{Enter}19b{Enter}

#HotIf WinActive("i)Gedit")
::\lambdabar::^+u19b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lambdabar::ƛ


;; Glyph: 'Ǎ' Descr: LATIN CAPITAL LETTER A WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vA::^x8{Enter}1cd{Enter}

#HotIf WinActive("i)Gedit")
::\vA::^+u1cd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vA::Ǎ


;; Glyph: 'Ǎ' Descr: LATIN CAPITAL LETTER A WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{A}::^x8{Enter}1cd{Enter}

#HotIf WinActive("i)Gedit")
::\v{A}::^+u1cd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{A}::Ǎ


;; Glyph: 'ǎ' Descr: LATIN SMALL LETTER A WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\va::^x8{Enter}1ce{Enter}

#HotIf WinActive("i)Gedit")
::\va::^+u1ce{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\va::ǎ


;; Glyph: 'ǎ' Descr: LATIN SMALL LETTER A WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{a}::^x8{Enter}1ce{Enter}

#HotIf WinActive("i)Gedit")
::\v{a}::^+u1ce{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{a}::ǎ


;; Glyph: 'Ǐ' Descr: LATIN CAPITAL LETTER I WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vI::^x8{Enter}1cf{Enter}

#HotIf WinActive("i)Gedit")
::\vI::^+u1cf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vI::Ǐ


;; Glyph: 'Ǐ' Descr: LATIN CAPITAL LETTER I WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{I}::^x8{Enter}1cf{Enter}

#HotIf WinActive("i)Gedit")
::\v{I}::^+u1cf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{I}::Ǐ


;; Glyph: 'ǐ' Descr: LATIN SMALL LETTER I WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vi::^x8{Enter}1d0{Enter}

#HotIf WinActive("i)Gedit")
::\vi::^+u1d0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vi::ǐ


;; Glyph: 'ǐ' Descr: LATIN SMALL LETTER I WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{\i}::^x8{Enter}1d0{Enter}

#HotIf WinActive("i)Gedit")
::\v{\i}::^+u1d0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{\i}::ǐ


;; Glyph: 'ǐ' Descr: LATIN SMALL LETTER I WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{i}::^x8{Enter}1d0{Enter}

#HotIf WinActive("i)Gedit")
::\v{i}::^+u1d0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{i}::ǐ


;; Glyph: 'Ǒ' Descr: LATIN CAPITAL LETTER O WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vO::^x8{Enter}1d1{Enter}

#HotIf WinActive("i)Gedit")
::\vO::^+u1d1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vO::Ǒ


;; Glyph: 'Ǒ' Descr: LATIN CAPITAL LETTER O WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{O}::^x8{Enter}1d1{Enter}

#HotIf WinActive("i)Gedit")
::\v{O}::^+u1d1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{O}::Ǒ


;; Glyph: 'ǒ' Descr: LATIN SMALL LETTER O WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vo::^x8{Enter}1d2{Enter}

#HotIf WinActive("i)Gedit")
::\vo::^+u1d2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vo::ǒ


;; Glyph: 'ǒ' Descr: LATIN SMALL LETTER O WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{o}::^x8{Enter}1d2{Enter}

#HotIf WinActive("i)Gedit")
::\v{o}::^+u1d2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{o}::ǒ


;; Glyph: 'Ǔ' Descr: LATIN CAPITAL LETTER U WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vU::^x8{Enter}1d3{Enter}

#HotIf WinActive("i)Gedit")
::\vU::^+u1d3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vU::Ǔ


;; Glyph: 'Ǔ' Descr: LATIN CAPITAL LETTER U WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{U}::^x8{Enter}1d3{Enter}

#HotIf WinActive("i)Gedit")
::\v{U}::^+u1d3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{U}::Ǔ


;; Glyph: 'ǔ' Descr: LATIN SMALL LETTER U WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vu::^x8{Enter}1d4{Enter}

#HotIf WinActive("i)Gedit")
::\vu::^+u1d4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vu::ǔ


;; Glyph: 'ǔ' Descr: LATIN SMALL LETTER U WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{u}::^x8{Enter}1d4{Enter}

#HotIf WinActive("i)Gedit")
::\v{u}::^+u1d4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{u}::ǔ


;; Glyph: 'Ǖ' Descr: LATIN CAPITAL LETTER U WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\=U::^x8{Enter}1d5{Enter}

#HotIf WinActive("i)Gedit")
::\"\=U::^+u1d5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\=U::Ǖ


;; Glyph: 'Ǖ' Descr: LATIN CAPITAL LETTER U WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\={U}::^x8{Enter}1d5{Enter}

#HotIf WinActive("i)Gedit")
::\"\={U}::^+u1d5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\={U}::Ǖ

;; Glyph: 'Ǖ' Descr: LATIN CAPITAL LETTER U WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"=U::^x8{Enter}1d5{Enter}

#HotIf WinActive("i)Gedit")
::\"=U::^+u1d5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"=U::Ǖ


;; Glyph: 'ǖ' Descr: LATIN SMALL LETTER U WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\=u::^x8{Enter}1d6{Enter}

#HotIf WinActive("i)Gedit")
::\"\=u::^+u1d6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\=u::ǖ


;; Glyph: 'ǖ' Descr: LATIN SMALL LETTER U WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\={u}::^x8{Enter}1d6{Enter}

#HotIf WinActive("i)Gedit")
::\"\={u}::^+u1d6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\={u}::ǖ

;; Glyph: 'ǖ' Descr: LATIN SMALL LETTER U WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"=u::^x8{Enter}1d6{Enter}

#HotIf WinActive("i)Gedit")
::\"=u::^+u1d6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"=u::ǖ


;; Glyph: 'Ǘ' Descr: LATIN CAPITAL LETTER U WITH DIAERESIS AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\'U::^x8{Enter}1d7{Enter}

#HotIf WinActive("i)Gedit")
::\"\'U::^+u1d7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\'U::Ǘ

;; Glyph: 'Ǘ' Descr: LATIN CAPITAL LETTER U WITH DIAERESIS AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"'U::^x8{Enter}1d7{Enter}

#HotIf WinActive("i)Gedit")
::\"'U::^+u1d7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"'U::Ǘ


;; Glyph: 'Ǘ' Descr: LATIN CAPITAL LETTER U WITH DIAERESIS AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\'{U}::^x8{Enter}1d7{Enter}

#HotIf WinActive("i)Gedit")
::\"\'{U}::^+u1d7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\'{U}::Ǘ


;; Glyph: 'ǘ' Descr: LATIN SMALL LETTER U WITH DIAERESIS AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\'u::^x8{Enter}1d8{Enter}

#HotIf WinActive("i)Gedit")
::\"\'u::^+u1d8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\'u::ǘ

;; Glyph: 'ǘ' Descr: LATIN SMALL LETTER U WITH DIAERESIS AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"'u::^x8{Enter}1d8{Enter}

#HotIf WinActive("i)Gedit")
::\"'u::^+u1d8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"'u::ǘ


;; Glyph: 'ǘ' Descr: LATIN SMALL LETTER U WITH DIAERESIS AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\'{u}::^x8{Enter}1d8{Enter}

#HotIf WinActive("i)Gedit")
::\"\'{u}::^+u1d8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\'{u}::ǘ


;; Glyph: 'Ǚ' Descr: LATIN CAPITAL LETTER U WITH DIAERESIS AND CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\vU::^x8{Enter}1d9{Enter}

#HotIf WinActive("i)Gedit")
::\"\vU::^+u1d9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\vU::Ǚ


#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"vU::^x8{Enter}1d9{Enter}

#HotIf WinActive("i)Gedit")
::\"vU::^+u1d9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"vU::Ǚ

;; Glyph: 'Ǚ' Descr: LATIN CAPITAL LETTER U WITH DIAERESIS AND CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\v{U}::^x8{Enter}1d9{Enter}

#HotIf WinActive("i)Gedit")
::\"\v{U}::^+u1d9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\v{U}::Ǚ


;; Glyph: 'ǚ' Descr: LATIN SMALL LETTER U WITH DIAERESIS AND CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\vu::^x8{Enter}1da{Enter}

#HotIf WinActive("i)Gedit")
::\"\vu::^+u1da{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\vu::ǚ

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"vu::^x8{Enter}1da{Enter}

#HotIf WinActive("i)Gedit")
::\"vu::^+u1da{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"vu::ǚ


;; Glyph: 'ǚ' Descr: LATIN SMALL LETTER U WITH DIAERESIS AND CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\v{u}::^x8{Enter}1da{Enter}

#HotIf WinActive("i)Gedit")
::\"\v{u}::^+u1da{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\v{u}::ǚ


;; Glyph: 'Ǜ' Descr: LATIN CAPITAL LETTER U WITH DIAERESIS AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\``U::^x8{Enter}1db{Enter}

#HotIf WinActive("i)Gedit")
::\"\``U::^+u1db{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\``U::Ǜ

;; Glyph: 'Ǜ' Descr: LATIN CAPITAL LETTER U WITH DIAERESIS AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"``U::^x8{Enter}1db{Enter}

#HotIf WinActive("i)Gedit")
::\"``U::^+u1db{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"``U::Ǜ


;; Glyph: 'Ǜ' Descr: LATIN CAPITAL LETTER U WITH DIAERESIS AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\``{U}::^x8{Enter}1db{Enter}

#HotIf WinActive("i)Gedit")
::\"\``{U}::^+u1db{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\``{U}::Ǜ


;; Glyph: 'ǜ' Descr: LATIN SMALL LETTER U WITH DIAERESIS AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\``u::^x8{Enter}1dc{Enter}

#HotIf WinActive("i)Gedit")
::\"\``u::^+u1dc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\``u::ǜ


;; Glyph: 'ǜ' Descr: LATIN SMALL LETTER U WITH DIAERESIS AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"``u::^x8{Enter}1dc{Enter}

#HotIf WinActive("i)Gedit")
::\"``u::^+u1dc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"``u::ǜ


;; Glyph: 'ǜ' Descr: LATIN SMALL LETTER U WITH DIAERESIS AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\``{u}::^x8{Enter}1dc{Enter}

#HotIf WinActive("i)Gedit")
::\"\``{u}::^+u1dc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\``{u}::ǜ


;; Glyph: 'Ǟ' Descr: LATIN CAPITAL LETTER A WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\=A::^x8{Enter}1de{Enter}

#HotIf WinActive("i)Gedit")
::\"\=A::^+u1de{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\=A::Ǟ


;; Glyph: 'Ǟ' Descr: LATIN CAPITAL LETTER A WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"=A::^x8{Enter}1de{Enter}

#HotIf WinActive("i)Gedit")
::\"=A::^+u1de{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"=A::Ǟ


;; Glyph: 'Ǟ' Descr: LATIN CAPITAL LETTER A WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\={A}::^x8{Enter}1de{Enter}

#HotIf WinActive("i)Gedit")
::\"\={A}::^+u1de{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\={A}::Ǟ


;; Glyph: 'ǟ' Descr: LATIN SMALL LETTER A WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\=a::^x8{Enter}1df{Enter}

#HotIf WinActive("i)Gedit")
::\"\=a::^+u1df{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\=a::ǟ


;; Glyph: 'ǟ' Descr: LATIN SMALL LETTER A WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"=a::^x8{Enter}1df{Enter}

#HotIf WinActive("i)Gedit")
::\"=a::^+u1df{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"=a::ǟ

;; Glyph: 'ǟ' Descr: LATIN SMALL LETTER A WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\={a}::^x8{Enter}1df{Enter}

#HotIf WinActive("i)Gedit")
::\"\={a}::^+u1df{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\={a}::ǟ


;; Glyph: 'Ǡ' Descr: LATIN CAPITAL LETTER A WITH DOT ABOVE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.\=A::^x8{Enter}1e0{Enter}

#HotIf WinActive("i)Gedit")
::\.\=A::^+u1e0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.\=A::Ǡ


;; Glyph: 'Ǡ' Descr: LATIN CAPITAL LETTER A WITH DOT ABOVE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.=A::^x8{Enter}1e0{Enter}

#HotIf WinActive("i)Gedit")
::\.=A::^+u1e0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.=A::Ǡ

;; Glyph: 'Ǡ' Descr: LATIN CAPITAL LETTER A WITH DOT ABOVE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.\={A}::^x8{Enter}1e0{Enter}

#HotIf WinActive("i)Gedit")
::\.\={A}::^+u1e0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.\={A}::Ǡ


;; Glyph: 'ǡ' Descr: LATIN SMALL LETTER A WITH DOT ABOVE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.\=a::^x8{Enter}1e1{Enter}

#HotIf WinActive("i)Gedit")
::\.\=a::^+u1e1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.\=a::ǡ


;; Glyph: 'ǡ' Descr: LATIN SMALL LETTER A WITH DOT ABOVE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.=a::^x8{Enter}1e1{Enter}

#HotIf WinActive("i)Gedit")
::\.=a::^+u1e1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.=a::ǡ


;; Glyph: 'ǡ' Descr: LATIN SMALL LETTER A WITH DOT ABOVE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.\={a}::^x8{Enter}1e1{Enter}

#HotIf WinActive("i)Gedit")
::\.\={a}::^+u1e1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.\={a}::ǡ


;; Glyph: 'Ǣ' Descr: LATIN CAPITAL LETTER AE WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\AE::^x8{Enter}1e2{Enter}

#HotIf WinActive("i)Gedit")
::\=\AE::^+u1e2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\AE::Ǣ

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=AE::^x8{Enter}1e2{Enter}

#HotIf WinActive("i)Gedit")
::\=AE::^+u1e2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=AE::Ǣ


;; Glyph: 'Ǣ' Descr: LATIN CAPITAL LETTER AE WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={\AE}::^x8{Enter}1e2{Enter}

#HotIf WinActive("i)Gedit")
::\={\AE}::^+u1e2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={\AE}::Ǣ


;; Glyph: 'ǣ' Descr: LATIN SMALL LETTER AE WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\ae::^x8{Enter}1e3{Enter}

#HotIf WinActive("i)Gedit")
::\=\ae::^+u1e3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\ae::ǣ

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=ae::^x8{Enter}1e3{Enter}

#HotIf WinActive("i)Gedit")
::\=ae::^+u1e3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=ae::ǣ

;; Glyph: 'ǣ' Descr: LATIN SMALL LETTER AE WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={\ae}::^x8{Enter}1e3{Enter}

#HotIf WinActive("i)Gedit")
::\={\ae}::^+u1e3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={\ae}::ǣ


;; Glyph: 'Ǧ' Descr: LATIN CAPITAL LETTER G WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vG::^x8{Enter}1e6{Enter}

#HotIf WinActive("i)Gedit")
::\vG::^+u1e6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vG::Ǧ


;; Glyph: 'Ǧ' Descr: LATIN CAPITAL LETTER G WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{G}::^x8{Enter}1e6{Enter}

#HotIf WinActive("i)Gedit")
::\v{G}::^+u1e6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{G}::Ǧ


;; Glyph: 'ǧ' Descr: LATIN SMALL LETTER G WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vg::^x8{Enter}1e7{Enter}

#HotIf WinActive("i)Gedit")
::\vg::^+u1e7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vg::ǧ


;; Glyph: 'ǧ' Descr: LATIN SMALL LETTER G WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{g}::^x8{Enter}1e7{Enter}

#HotIf WinActive("i)Gedit")
::\v{g}::^+u1e7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{g}::ǧ


;; Glyph: 'Ǩ' Descr: LATIN CAPITAL LETTER K WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vK::^x8{Enter}1e8{Enter}

#HotIf WinActive("i)Gedit")
::\vK::^+u1e8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vK::Ǩ


;; Glyph: 'Ǩ' Descr: LATIN CAPITAL LETTER K WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{K}::^x8{Enter}1e8{Enter}

#HotIf WinActive("i)Gedit")
::\v{K}::^+u1e8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{K}::Ǩ


;; Glyph: 'ǩ' Descr: LATIN SMALL LETTER K WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vk::^x8{Enter}1e9{Enter}

#HotIf WinActive("i)Gedit")
::\vk::^+u1e9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vk::ǩ


;; Glyph: 'ǩ' Descr: LATIN SMALL LETTER K WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{k}::^x8{Enter}1e9{Enter}

#HotIf WinActive("i)Gedit")
::\v{k}::^+u1e9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{k}::ǩ


;; Glyph: 'Ǫ' Descr: LATIN CAPITAL LETTER O WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\kO::^x8{Enter}1ea{Enter}

#HotIf WinActive("i)Gedit")
::\kO::^+u1ea{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\kO::Ǫ


;; Glyph: 'Ǫ' Descr: LATIN CAPITAL LETTER O WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k{O}::^x8{Enter}1ea{Enter}

#HotIf WinActive("i)Gedit")
::\k{O}::^+u1ea{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k{O}::Ǫ


;; Glyph: 'ǫ' Descr: LATIN SMALL LETTER O WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ko::^x8{Enter}1eb{Enter}

#HotIf WinActive("i)Gedit")
::\ko::^+u1eb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ko::ǫ


;; Glyph: 'ǫ' Descr: LATIN SMALL LETTER O WITH OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k{o}::^x8{Enter}1eb{Enter}

#HotIf WinActive("i)Gedit")
::\k{o}::^+u1eb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k{o}::ǫ


;; Glyph: 'Ǭ' Descr: LATIN CAPITAL LETTER O WITH OGONEK AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k\=O::^x8{Enter}1ec{Enter}

#HotIf WinActive("i)Gedit")
::\k\=O::^+u1ec{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k\=O::Ǭ


;; Glyph: 'Ǭ' Descr: LATIN CAPITAL LETTER O WITH OGONEK AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k\={O}::^x8{Enter}1ec{Enter}

#HotIf WinActive("i)Gedit")
::\k\={O}::^+u1ec{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k\={O}::Ǭ


;; Glyph: 'ǭ' Descr: LATIN SMALL LETTER O WITH OGONEK AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k\=o::^x8{Enter}1ed{Enter}

#HotIf WinActive("i)Gedit")
::\k\=o::^+u1ed{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k\=o::ǭ


;; Glyph: 'ǭ' Descr: LATIN SMALL LETTER O WITH OGONEK AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k\={o}::^x8{Enter}1ed{Enter}

#HotIf WinActive("i)Gedit")
::\k\={o}::^+u1ed{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k\={o}::ǭ


;; Glyph: 'ǰ' Descr: LATIN SMALL LETTER J WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vj::^x8{Enter}1f0{Enter}

#HotIf WinActive("i)Gedit")
::\vj::^+u1f0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vj::ǰ


;; Glyph: 'ǰ' Descr: LATIN SMALL LETTER J WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{\j}::^x8{Enter}1f0{Enter}

#HotIf WinActive("i)Gedit")
::\v{\j}::^+u1f0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{\j}::ǰ


;; Glyph: 'ǰ' Descr: LATIN SMALL LETTER J WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{j}::^x8{Enter}1f0{Enter}

#HotIf WinActive("i)Gedit")
::\v{j}::^+u1f0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{j}::ǰ


;; Glyph: 'Ǵ' Descr: LATIN CAPITAL LETTER G WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'G::^x8{Enter}1f4{Enter}

#HotIf WinActive("i)Gedit")
::\'G::^+u1f4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'G::Ǵ


;; Glyph: 'Ǵ' Descr: LATIN CAPITAL LETTER G WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{G}::^x8{Enter}1f4{Enter}

#HotIf WinActive("i)Gedit")
::\'{G}::^+u1f4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{G}::Ǵ


;; Glyph: 'ǵ' Descr: LATIN SMALL LETTER G WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'g::^x8{Enter}1f5{Enter}

#HotIf WinActive("i)Gedit")
::\'g::^+u1f5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'g::ǵ


;; Glyph: 'ǵ' Descr: LATIN SMALL LETTER G WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{g}::^x8{Enter}1f5{Enter}

#HotIf WinActive("i)Gedit")
::\'{g}::^+u1f5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{g}::ǵ


;; Glyph: 'Ǹ' Descr: LATIN CAPITAL LETTER N WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``N::^x8{Enter}1f8{Enter}

#HotIf WinActive("i)Gedit")
::\``N::^+u1f8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``N::Ǹ


;; Glyph: 'Ǹ' Descr: LATIN CAPITAL LETTER N WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{N}::^x8{Enter}1f8{Enter}

#HotIf WinActive("i)Gedit")
::\``{N}::^+u1f8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{N}::Ǹ


;; Glyph: 'ǹ' Descr: LATIN SMALL LETTER N WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``n::^x8{Enter}1f9{Enter}

#HotIf WinActive("i)Gedit")
::\``n::^+u1f9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``n::ǹ


;; Glyph: 'ǹ' Descr: LATIN SMALL LETTER N WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{n}::^x8{Enter}1f9{Enter}

#HotIf WinActive("i)Gedit")
::\``{n}::^+u1f9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{n}::ǹ


;; Glyph: 'Ǽ' Descr: LATIN CAPITAL LETTER AE WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'\AE::^x8{Enter}1fc{Enter}

#HotIf WinActive("i)Gedit")
::\'\AE::^+u1fc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'\AE::Ǽ


;; Glyph: 'Ǽ' Descr: LATIN CAPITAL LETTER AE WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{\AE}::^x8{Enter}1fc{Enter}

#HotIf WinActive("i)Gedit")
::\'{\AE}::^+u1fc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{\AE}::Ǽ


;; Glyph: 'ǽ' Descr: LATIN SMALL LETTER AE WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'\ae::^x8{Enter}1fd{Enter}

#HotIf WinActive("i)Gedit")
::\'\ae::^+u1fd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'\ae::ǽ


;; Glyph: 'ǽ' Descr: LATIN SMALL LETTER AE WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{\ae}::^x8{Enter}1fd{Enter}

#HotIf WinActive("i)Gedit")
::\'{\ae}::^+u1fd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{\ae}::ǽ


;; Glyph: 'Ǿ' Descr: LATIN CAPITAL LETTER O WITH STROKE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'\O::^x8{Enter}1fe{Enter}

#HotIf WinActive("i)Gedit")
::\'\O::^+u1fe{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'\O::Ǿ


;; Glyph: 'Ǿ' Descr: LATIN CAPITAL LETTER O WITH STROKE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{\O}::^x8{Enter}1fe{Enter}

#HotIf WinActive("i)Gedit")
::\'{\O}::^+u1fe{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{\O}::Ǿ


;; Glyph: 'ǿ' Descr: LATIN SMALL LETTER O WITH STROKE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'\o::^x8{Enter}1ff{Enter}

#HotIf WinActive("i)Gedit")
::\'\o::^+u1ff{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'\o::ǿ


;; Glyph: 'ǿ' Descr: LATIN SMALL LETTER O WITH STROKE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{\o}::^x8{Enter}1ff{Enter}

#HotIf WinActive("i)Gedit")
::\'{\o}::^+u1ff{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{\o}::ǿ


;; Glyph: 'Ȟ' Descr: LATIN CAPITAL LETTER H WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vH::^x8{Enter}21e{Enter}

#HotIf WinActive("i)Gedit")
::\vH::^+u21e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vH::Ȟ


;; Glyph: 'Ȟ' Descr: LATIN CAPITAL LETTER H WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{H}::^x8{Enter}21e{Enter}

#HotIf WinActive("i)Gedit")
::\v{H}::^+u21e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{H}::Ȟ


;; Glyph: 'ȟ' Descr: LATIN SMALL LETTER H WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vh::^x8{Enter}21f{Enter}

#HotIf WinActive("i)Gedit")
::\vh::^+u21f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vh::ȟ


;; Glyph: 'ȟ' Descr: LATIN SMALL LETTER H WITH CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{h}::^x8{Enter}21f{Enter}

#HotIf WinActive("i)Gedit")
::\v{h}::^+u21f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{h}::ȟ


;; Glyph: 'Ȧ' Descr: LATIN CAPITAL LETTER A WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.A::^x8{Enter}226{Enter}

#HotIf WinActive("i)Gedit")
::\.A::^+u226{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.A::Ȧ


;; Glyph: 'Ȧ' Descr: LATIN CAPITAL LETTER A WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{A}::^x8{Enter}226{Enter}

#HotIf WinActive("i)Gedit")
::\.{A}::^+u226{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{A}::Ȧ


;; Glyph: 'ȧ' Descr: LATIN SMALL LETTER A WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.a::^x8{Enter}227{Enter}

#HotIf WinActive("i)Gedit")
::\.a::^+u227{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.a::ȧ


;; Glyph: 'ȧ' Descr: LATIN SMALL LETTER A WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{a}::^x8{Enter}227{Enter}

#HotIf WinActive("i)Gedit")
::\.{a}::^+u227{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{a}::ȧ


;; Glyph: 'Ȩ' Descr: LATIN CAPITAL LETTER E WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cE::^x8{Enter}228{Enter}

#HotIf WinActive("i)Gedit")
::\cE::^+u228{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cE::Ȩ


;; Glyph: 'Ȩ' Descr: LATIN CAPITAL LETTER E WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{E}::^x8{Enter}228{Enter}

#HotIf WinActive("i)Gedit")
::\c{E}::^+u228{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{E}::Ȩ


;; Glyph: 'ȩ' Descr: LATIN SMALL LETTER E WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ce::^x8{Enter}229{Enter}

#HotIf WinActive("i)Gedit")
::\ce::^+u229{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ce::ȩ


;; Glyph: 'ȩ' Descr: LATIN SMALL LETTER E WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{e}::^x8{Enter}229{Enter}

#HotIf WinActive("i)Gedit")
::\c{e}::^+u229{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{e}::ȩ


;; Glyph: 'Ȫ' Descr: LATIN CAPITAL LETTER O WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\=O::^x8{Enter}22a{Enter}

#HotIf WinActive("i)Gedit")
::\"\=O::^+u22a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\=O::Ȫ


;; Glyph: 'Ȫ' Descr: LATIN CAPITAL LETTER O WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\={O}::^x8{Enter}22a{Enter}

#HotIf WinActive("i)Gedit")
::\"\={O}::^+u22a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\={O}::Ȫ


;; Glyph: 'ȫ' Descr: LATIN SMALL LETTER O WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\=o::^x8{Enter}22b{Enter}

#HotIf WinActive("i)Gedit")
::\"\=o::^+u22b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\=o::ȫ


;; Glyph: 'ȫ' Descr: LATIN SMALL LETTER O WITH DIAERESIS AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\={o}::^x8{Enter}22b{Enter}

#HotIf WinActive("i)Gedit")
::\"\={o}::^+u22b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\={o}::ȫ


;; Glyph: 'Ȭ' Descr: LATIN CAPITAL LETTER O WITH TILDE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\=O::^x8{Enter}22c{Enter}

#HotIf WinActive("i)Gedit")
::\~\=O::^+u22c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\=O::Ȭ


;; Glyph: 'Ȭ' Descr: LATIN CAPITAL LETTER O WITH TILDE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\={O}::^x8{Enter}22c{Enter}

#HotIf WinActive("i)Gedit")
::\~\={O}::^+u22c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\={O}::Ȭ


;; Glyph: 'ȭ' Descr: LATIN SMALL LETTER O WITH TILDE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\=o::^x8{Enter}22d{Enter}

#HotIf WinActive("i)Gedit")
::\~\=o::^+u22d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\=o::ȭ


;; Glyph: 'ȭ' Descr: LATIN SMALL LETTER O WITH TILDE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\={o}::^x8{Enter}22d{Enter}

#HotIf WinActive("i)Gedit")
::\~\={o}::^+u22d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\={o}::ȭ


;; Glyph: 'Ȯ' Descr: LATIN CAPITAL LETTER O WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.O::^x8{Enter}22e{Enter}

#HotIf WinActive("i)Gedit")
::\.O::^+u22e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.O::Ȯ


;; Glyph: 'Ȯ' Descr: LATIN CAPITAL LETTER O WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{O}::^x8{Enter}22e{Enter}

#HotIf WinActive("i)Gedit")
::\.{O}::^+u22e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{O}::Ȯ


;; Glyph: 'ȯ' Descr: LATIN SMALL LETTER O WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.o::^x8{Enter}22f{Enter}

#HotIf WinActive("i)Gedit")
::\.o::^+u22f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.o::ȯ


;; Glyph: 'ȯ' Descr: LATIN SMALL LETTER O WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{o}::^x8{Enter}22f{Enter}

#HotIf WinActive("i)Gedit")
::\.{o}::^+u22f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{o}::ȯ


;; Glyph: 'Ȱ' Descr: LATIN CAPITAL LETTER O WITH DOT ABOVE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.\=O::^x8{Enter}230{Enter}

#HotIf WinActive("i)Gedit")
::\.\=O::^+u230{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.\=O::Ȱ


;; Glyph: 'Ȱ' Descr: LATIN CAPITAL LETTER O WITH DOT ABOVE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.\={O}::^x8{Enter}230{Enter}

#HotIf WinActive("i)Gedit")
::\.\={O}::^+u230{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.\={O}::Ȱ


;; Glyph: 'ȱ' Descr: LATIN SMALL LETTER O WITH DOT ABOVE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.\=o::^x8{Enter}231{Enter}

#HotIf WinActive("i)Gedit")
::\.\=o::^+u231{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.\=o::ȱ


;; Glyph: 'ȱ' Descr: LATIN SMALL LETTER O WITH DOT ABOVE AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.\={o}::^x8{Enter}231{Enter}

#HotIf WinActive("i)Gedit")
::\.\={o}::^+u231{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.\={o}::ȱ


;; Glyph: 'Ȳ' Descr: LATIN CAPITAL LETTER Y WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=Y::^x8{Enter}232{Enter}

#HotIf WinActive("i)Gedit")
::\=Y::^+u232{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=Y::Ȳ


;; Glyph: 'Ȳ' Descr: LATIN CAPITAL LETTER Y WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={Y}::^x8{Enter}232{Enter}

#HotIf WinActive("i)Gedit")
::\={Y}::^+u232{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={Y}::Ȳ


;; Glyph: 'ȳ' Descr: LATIN SMALL LETTER Y WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=y::^x8{Enter}233{Enter}

#HotIf WinActive("i)Gedit")
::\=y::^+u233{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=y::ȳ


;; Glyph: 'ȳ' Descr: LATIN SMALL LETTER Y WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={y}::^x8{Enter}233{Enter}

#HotIf WinActive("i)Gedit")
::\={y}::^+u233{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={y}::ȳ


;; Glyph: 'ʰ' Descr: MODIFIER LETTER SMALL H

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^h::^x8{Enter}2b0{Enter}

#HotIf WinActive("i)Gedit")
::^h::^+u2b0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^h::ʰ


;; Glyph: 'ʱ' Descr: MODIFIER LETTER SMALL H WITH HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\h hook::^x8{Enter}2b1{Enter}

#HotIf WinActive("i)Gedit")
::^\h hook::^+u2b1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\h hook::ʱ


;; Glyph: 'ʱ' Descr: MODIFIER LETTER SMALL H WITH HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\h with hook::^x8{Enter}2b1{Enter}

#HotIf WinActive("i)Gedit")
::^\h with hook::^+u2b1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\h with hook::ʱ


;; Glyph: 'ʲ' Descr: MODIFIER LETTER SMALL J

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^j::^x8{Enter}2b2{Enter}

#HotIf WinActive("i)Gedit")
::^j::^+u2b2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^j::ʲ


;; Glyph: 'ʳ' Descr: MODIFIER LETTER SMALL R

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^r::^x8{Enter}2b3{Enter}

#HotIf WinActive("i)Gedit")
::^r::^+u2b3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^r::ʳ


;; Glyph: 'ʴ' Descr: MODIFIER LETTER SMALL TURNED R

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\turned r::^x8{Enter}2b4{Enter}

#HotIf WinActive("i)Gedit")
::^\turned r::^+u2b4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\turned r::ʴ


;; Glyph: 'ʵ' Descr: MODIFIER LETTER SMALL TURNED R WITH HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\turned r hook::^x8{Enter}2b5{Enter}

#HotIf WinActive("i)Gedit")
::^\turned r hook::^+u2b5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\turned r hook::ʵ


;; Glyph: 'ʵ' Descr: MODIFIER LETTER SMALL TURNED R WITH HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\turned r with hook::^x8{Enter}2b5{Enter}

#HotIf WinActive("i)Gedit")
::^\turned r with hook::^+u2b5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\turned r with hook::ʵ


;; Glyph: 'ʶ' Descr: MODIFIER LETTER SMALL CAPITAL INVERTED R

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\capital inverted r::^x8{Enter}2b6{Enter}

#HotIf WinActive("i)Gedit")
::^\capital inverted r::^+u2b6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\capital inverted r::ʶ


;; Glyph: 'ʷ' Descr: MODIFIER LETTER SMALL W

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^w::^x8{Enter}2b7{Enter}

#HotIf WinActive("i)Gedit")
::^w::^+u2b7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^w::ʷ


;; Glyph: 'ʸ' Descr: MODIFIER LETTER SMALL Y

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^y::^x8{Enter}2b8{Enter}

#HotIf WinActive("i)Gedit")
::^y::^+u2b8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^y::ʸ


;; Glyph: 'ˇ' Descr: CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v{}::^x8{Enter}2c7{Enter}

#HotIf WinActive("i)Gedit")
::\v{}::^+u2c7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v{}::ˇ


;; Glyph: '˘' Descr: BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u{}::^x8{Enter}2d8{Enter}

#HotIf WinActive("i)Gedit")
::\u{}::^+u2d8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u{}::˘


;; Glyph: '˙' Descr: DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{}::^x8{Enter}2d9{Enter}

#HotIf WinActive("i)Gedit")
::\.{}::^+u2d9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{}::˙


;; Glyph: '˛' Descr: OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k{}::^x8{Enter}2db{Enter}

#HotIf WinActive("i)Gedit")
::\k{}::^+u2db{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k{}::˛


;; Glyph: '˜' Descr: SMALL TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{}::^x8{Enter}2dc{Enter}

#HotIf WinActive("i)Gedit")
::\~{}::^+u2dc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{}::˜


;; Glyph: '˝' Descr: DOUBLE ACUTE ACCENT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\H{}::^x8{Enter}2dd{Enter}

#HotIf WinActive("i)Gedit")
::\H{}::^+u2dd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\H{}::˝


;; Glyph: 'ˠ' Descr: MODIFIER LETTER SMALL GAMMA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\gamma::^x8{Enter}2e0{Enter}

#HotIf WinActive("i)Gedit")
::^\gamma::^+u2e0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\gamma::ˠ


;; Glyph: 'ˡ' Descr: MODIFIER LETTER SMALL L

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^l::^x8{Enter}2e1{Enter}

#HotIf WinActive("i)Gedit")
::^l::^+u2e1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^l::ˡ


;; Glyph: 'ˢ' Descr: MODIFIER LETTER SMALL S

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^s::^x8{Enter}2e2{Enter}

#HotIf WinActive("i)Gedit")
::^s::^+u2e2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^s::ˢ


;; Glyph: 'ˣ' Descr: MODIFIER LETTER SMALL X

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^x::^x8{Enter}2e3{Enter}

#HotIf WinActive("i)Gedit")
::^x::^+u2e3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^x::ˣ


;; Glyph: 'ˤ' Descr: MODIFIER LETTER SMALL REVERSED GLOTTAL STOP

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\reversed glottal stop::^x8{Enter}2e4{Enter}

#HotIf WinActive("i)Gedit")
::^\reversed glottal stop::^+u2e4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\reversed glottal stop::ˤ


;; Glyph: '̀' Descr: COMBINING GRAVE ACCENT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``::^x8{Enter}300{Enter}

#HotIf WinActive("i)Gedit")
::\``::^+u300{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``::̀


;; Glyph: '́' Descr: COMBINING ACUTE ACCENT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'::^x8{Enter}301{Enter}

#HotIf WinActive("i)Gedit")
::\'::^+u301{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'::́


;; Glyph: '̂' Descr: COMBINING CIRCUMFLEX ACCENT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^::^x8{Enter}302{Enter}

#HotIf WinActive("i)Gedit")
::\^::^+u302{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^::̂


;; Glyph: '̃' Descr: COMBINING TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~::^x8{Enter}303{Enter}

#HotIf WinActive("i)Gedit")
::\~::^+u303{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~::̃


;; Glyph: '̄' Descr: COMBINING MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=::^x8{Enter}304{Enter}

#HotIf WinActive("i)Gedit")
::\=::^+u304{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=::̄


;; Glyph: '̆' Descr: COMBINING BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u::^x8{Enter}306{Enter}

#HotIf WinActive("i)Gedit")
::\u::^+u306{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u::̆


;; Glyph: '̇' Descr: COMBINING DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.::^x8{Enter}307{Enter}

#HotIf WinActive("i)Gedit")
::\.::^+u307{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.::̇


;; Glyph: '̈' Descr: COMBINING DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"::^x8{Enter}308{Enter}

#HotIf WinActive("i)Gedit")
::\"::^+u308{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"::̈


;; Glyph: '̋' Descr: COMBINING DOUBLE ACUTE ACCENT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\H::^x8{Enter}30b{Enter}

#HotIf WinActive("i)Gedit")
::\H::^+u30b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\H::̋


;; Glyph: '̌' Descr: COMBINING CARON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v::^x8{Enter}30c{Enter}

#HotIf WinActive("i)Gedit")
::\v::^+u30c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v::̌


;; Glyph: '̣' Descr: COMBINING DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d::^x8{Enter}323{Enter}

#HotIf WinActive("i)Gedit")
::\d::^+u323{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d::̣


;; Glyph: '̧' Descr: COMBINING CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c::^x8{Enter}327{Enter}

#HotIf WinActive("i)Gedit")
::\c::^+u327{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c::̧


;; Glyph: '̨' Descr: COMBINING OGONEK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\k::^x8{Enter}328{Enter}

#HotIf WinActive("i)Gedit")
::\k::^+u328{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\k::̨


;; Glyph: '̱' Descr: COMBINING MACRON BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\b::^x8{Enter}331{Enter}

#HotIf WinActive("i)Gedit")
::\b::^+u331{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\b::̱


;; Glyph: '̸' Descr: COMBINING LONG SOLIDUS OVERLAY

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\not::^x8{Enter}338{Enter}

#HotIf WinActive("i)Gedit")
::\not::^+u338{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\not::̸


;; Glyph: 'Ͱ' Descr: GREEK CAPITAL LETTER HETA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Heta::^x8{Enter}370{Enter}

#HotIf WinActive("i)Gedit")
::\Heta::^+u370{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Heta::Ͱ


;; Glyph: 'ͱ' Descr: GREEK SMALL LETTER HETA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\heta::^x8{Enter}371{Enter}

#HotIf WinActive("i)Gedit")
::\heta::^+u371{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\heta::ͱ


;; Glyph: 'Ϳ' Descr: GREEK CAPITAL LETTER YOT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Yot::^x8{Enter}37f{Enter}

#HotIf WinActive("i)Gedit")
::\Yot::^+u37f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Yot::Ϳ


;; Glyph: 'Α' Descr: GREEK CAPITAL LETTER ALPHA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Alpha::^x8{Enter}391{Enter}

#HotIf WinActive("i)Gedit")
::\Alpha::^+u391{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Alpha::Α


;; Glyph: 'Β' Descr: GREEK CAPITAL LETTER BETA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Beta::^x8{Enter}392{Enter}

#HotIf WinActive("i)Gedit")
::\Beta::^+u392{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Beta::Β


;; Glyph: 'Γ' Descr: GREEK CAPITAL LETTER GAMMA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Gamma::^x8{Enter}393{Enter}

#HotIf WinActive("i)Gedit")
::\Gamma::^+u393{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Gamma::Γ


;; Glyph: 'Δ' Descr: GREEK CAPITAL LETTER DELTA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Delta::^x8{Enter}394{Enter}

#HotIf WinActive("i)Gedit")
::\Delta::^+u394{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Delta::Δ


;; Glyph: 'Ε' Descr: GREEK CAPITAL LETTER EPSILON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Epsilon::^x8{Enter}395{Enter}

#HotIf WinActive("i)Gedit")
::\Epsilon::^+u395{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Epsilon::Ε


;; Glyph: 'Ζ' Descr: GREEK CAPITAL LETTER ZETA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Zeta::^x8{Enter}396{Enter}

#HotIf WinActive("i)Gedit")
::\Zeta::^+u396{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Zeta::Ζ


;; Glyph: 'Η' Descr: GREEK CAPITAL LETTER ETA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Eta::^x8{Enter}397{Enter}

#HotIf WinActive("i)Gedit")
::\Eta::^+u397{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Eta::Η


;; Glyph: 'Θ' Descr: GREEK CAPITAL LETTER THETA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Theta::^x8{Enter}398{Enter}

#HotIf WinActive("i)Gedit")
::\Theta::^+u398{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Theta::Θ


;; Glyph: 'Ι' Descr: GREEK CAPITAL LETTER IOTA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Iota::^x8{Enter}399{Enter}

#HotIf WinActive("i)Gedit")
::\Iota::^+u399{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Iota::Ι


;; Glyph: 'Κ' Descr: GREEK CAPITAL LETTER KAPPA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Kappa::^x8{Enter}39a{Enter}

#HotIf WinActive("i)Gedit")
::\Kappa::^+u39a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Kappa::Κ


;; Glyph: 'Λ' Descr: GREEK CAPITAL LETTER LAMDA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Lambda::^x8{Enter}39b{Enter}

#HotIf WinActive("i)Gedit")
::\Lambda::^+u39b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Lambda::Λ


;; Glyph: 'Λ' Descr: GREEK CAPITAL LETTER LAMDA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Lamda::^x8{Enter}39b{Enter}

#HotIf WinActive("i)Gedit")
::\Lamda::^+u39b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Lamda::Λ


;; Glyph: 'Μ' Descr: GREEK CAPITAL LETTER MU

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Mu::^x8{Enter}39c{Enter}

#HotIf WinActive("i)Gedit")
::\Mu::^+u39c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Mu::Μ


;; Glyph: 'Ν' Descr: GREEK CAPITAL LETTER NU

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Nu::^x8{Enter}39d{Enter}

#HotIf WinActive("i)Gedit")
::\Nu::^+u39d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Nu::Ν


;; Glyph: 'Ξ' Descr: GREEK CAPITAL LETTER XI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Xi::^x8{Enter}39e{Enter}

#HotIf WinActive("i)Gedit")
::\Xi::^+u39e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Xi::Ξ


;; Glyph: 'Ο' Descr: GREEK CAPITAL LETTER OMICRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Omicron::^x8{Enter}39f{Enter}

#HotIf WinActive("i)Gedit")
::\Omicron::^+u39f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Omicron::Ο


;; Glyph: 'Π' Descr: GREEK CAPITAL LETTER PI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Pi::^x8{Enter}3a0{Enter}

#HotIf WinActive("i)Gedit")
::\Pi::^+u3a0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Pi::Π


;; Glyph: 'Ρ' Descr: GREEK CAPITAL LETTER RHO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Rho::^x8{Enter}3a1{Enter}

#HotIf WinActive("i)Gedit")
::\Rho::^+u3a1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Rho::Ρ


;; Glyph: 'Σ' Descr: GREEK CAPITAL LETTER SIGMA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Sigma::^x8{Enter}3a3{Enter}

#HotIf WinActive("i)Gedit")
::\Sigma::^+u3a3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Sigma::Σ


;; Glyph: 'Τ' Descr: GREEK CAPITAL LETTER TAU

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Tau::^x8{Enter}3a4{Enter}

#HotIf WinActive("i)Gedit")
::\Tau::^+u3a4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Tau::Τ


;; Glyph: 'Υ' Descr: GREEK CAPITAL LETTER UPSILON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Upsilon::^x8{Enter}3a5{Enter}

#HotIf WinActive("i)Gedit")
::\Upsilon::^+u3a5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Upsilon::Υ


;; Glyph: 'Φ' Descr: GREEK CAPITAL LETTER PHI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Phi::^x8{Enter}3a6{Enter}

#HotIf WinActive("i)Gedit")
::\Phi::^+u3a6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Phi::Φ


;; Glyph: 'Χ' Descr: GREEK CAPITAL LETTER CHI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Chi::^x8{Enter}3a7{Enter}

#HotIf WinActive("i)Gedit")
::\Chi::^+u3a7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Chi::Χ


;; Glyph: 'Ψ' Descr: GREEK CAPITAL LETTER PSI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Psi::^x8{Enter}3a8{Enter}

#HotIf WinActive("i)Gedit")
::\Psi::^+u3a8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Psi::Ψ


;; Glyph: 'Ω' Descr: GREEK CAPITAL LETTER OMEGA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Omega::^x8{Enter}3a9{Enter}

#HotIf WinActive("i)Gedit")
::\Omega::^+u3a9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Omega::Ω


;; Glyph: 'α' Descr: GREEK SMALL LETTER ALPHA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\alpha::^x8{Enter}3b1{Enter}

#HotIf WinActive("i)Gedit")
::\alpha::^+u3b1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\alpha::α


;; Glyph: 'β' Descr: GREEK SMALL LETTER BETA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\beta::^x8{Enter}3b2{Enter}

#HotIf WinActive("i)Gedit")
::\beta::^+u3b2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\beta::β


;; Glyph: 'γ' Descr: GREEK SMALL LETTER GAMMA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gamma::^x8{Enter}3b3{Enter}

#HotIf WinActive("i)Gedit")
::\gamma::^+u3b3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gamma::γ


;; Glyph: 'δ' Descr: GREEK SMALL LETTER DELTA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\delta::^x8{Enter}3b4{Enter}

#HotIf WinActive("i)Gedit")
::\delta::^+u3b4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\delta::δ


;; Glyph: 'ε' Descr: GREEK SMALL LETTER EPSILON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\varepsilon::^x8{Enter}3b5{Enter}

#HotIf WinActive("i)Gedit")
::\varepsilon::^+u3b5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\varepsilon::ε


;; Glyph: 'ζ' Descr: GREEK SMALL LETTER ZETA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\zeta::^x8{Enter}3b6{Enter}

#HotIf WinActive("i)Gedit")
::\zeta::^+u3b6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\zeta::ζ


;; Glyph: 'η' Descr: GREEK SMALL LETTER ETA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\eta::^x8{Enter}3b7{Enter}

#HotIf WinActive("i)Gedit")
::\eta::^+u3b7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\eta::η


;; Glyph: 'θ' Descr: GREEK SMALL LETTER THETA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\theta::^x8{Enter}3b8{Enter}

#HotIf WinActive("i)Gedit")
::\theta::^+u3b8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\theta::θ


;; Glyph: 'ι' Descr: GREEK SMALL LETTER IOTA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\iota::^x8{Enter}3b9{Enter}

#HotIf WinActive("i)Gedit")
::\iota::^+u3b9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\iota::ι


;; Glyph: 'κ' Descr: GREEK SMALL LETTER KAPPA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\kappa::^x8{Enter}3ba{Enter}

#HotIf WinActive("i)Gedit")
::\kappa::^+u3ba{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\kappa::κ


;; Glyph: 'λ' Descr: GREEK SMALL LETTER LAMDA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lambda::^x8{Enter}3bb{Enter}

#HotIf WinActive("i)Gedit")
::\lambda::^+u3bb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lambda::λ


;; Glyph: 'λ' Descr: GREEK SMALL LETTER LAMDA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lamda::^x8{Enter}3bb{Enter}

#HotIf WinActive("i)Gedit")
::\lamda::^+u3bb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lamda::λ


;; Glyph: 'μ' Descr: GREEK SMALL LETTER MU

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\mu::^x8{Enter}3bc{Enter}

#HotIf WinActive("i)Gedit")
::\mu::^+u3bc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\mu::μ


;; Glyph: 'ν' Descr: GREEK SMALL LETTER NU

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nu::^x8{Enter}3bd{Enter}

#HotIf WinActive("i)Gedit")
::\nu::^+u3bd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nu::ν


;; Glyph: 'ξ' Descr: GREEK SMALL LETTER XI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\xi::^x8{Enter}3be{Enter}

#HotIf WinActive("i)Gedit")
::\xi::^+u3be{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\xi::ξ


;; Glyph: 'ο' Descr: GREEK SMALL LETTER OMICRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\omicron::^x8{Enter}3bf{Enter}

#HotIf WinActive("i)Gedit")
::\omicron::^+u3bf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\omicron::ο


;; Glyph: 'π' Descr: GREEK SMALL LETTER PI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\pi::^x8{Enter}3c0{Enter}

#HotIf WinActive("i)Gedit")
::\pi::^+u3c0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\pi::π


;; Glyph: 'ρ' Descr: GREEK SMALL LETTER RHO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rho::^x8{Enter}3c1{Enter}

#HotIf WinActive("i)Gedit")
::\rho::^+u3c1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rho::ρ


;; Glyph: 'ς' Descr: GREEK SMALL LETTER FINAL SIGMA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\varsigma::^x8{Enter}3c2{Enter}

#HotIf WinActive("i)Gedit")
::\varsigma::^+u3c2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\varsigma::ς


;; Glyph: 'σ' Descr: GREEK SMALL LETTER SIGMA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sigma::^x8{Enter}3c3{Enter}

#HotIf WinActive("i)Gedit")
::\sigma::^+u3c3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sigma::σ


;; Glyph: 'τ' Descr: GREEK SMALL LETTER TAU

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\tau::^x8{Enter}3c4{Enter}

#HotIf WinActive("i)Gedit")
::\tau::^+u3c4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\tau::τ


;; Glyph: 'υ' Descr: GREEK SMALL LETTER UPSILON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\upsilon::^x8{Enter}3c5{Enter}

#HotIf WinActive("i)Gedit")
::\upsilon::^+u3c5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\upsilon::υ


;; Glyph: 'φ' Descr: GREEK SMALL LETTER PHI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\phi::^x8{Enter}3c6{Enter}

#HotIf WinActive("i)Gedit")
::\phi::^+u3c6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\phi::φ


;; Glyph: 'φ' Descr: GREEK SMALL LETTER PHI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\straightphi::^x8{Enter}3c6{Enter}

#HotIf WinActive("i)Gedit")
::\straightphi::^+u3c6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\straightphi::φ


;; Glyph: 'χ' Descr: GREEK SMALL LETTER CHI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\chi::^x8{Enter}3c7{Enter}

#HotIf WinActive("i)Gedit")
::\chi::^+u3c7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\chi::χ


;; Glyph: 'ψ' Descr: GREEK SMALL LETTER PSI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\psi::^x8{Enter}3c8{Enter}

#HotIf WinActive("i)Gedit")
::\psi::^+u3c8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\psi::ψ


;; Glyph: 'ω' Descr: GREEK SMALL LETTER OMEGA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\omega::^x8{Enter}3c9{Enter}

#HotIf WinActive("i)Gedit")
::\omega::^+u3c9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\omega::ω


;; Glyph: 'ϐ' Descr: GREEK BETA SYMBOL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\varbeta::^x8{Enter}3d0{Enter}

#HotIf WinActive("i)Gedit")
::\varbeta::^+u3d0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\varbeta::ϐ


;; Glyph: 'ϑ' Descr: GREEK THETA SYMBOL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vartheta::^x8{Enter}3d1{Enter}

#HotIf WinActive("i)Gedit")
::\vartheta::^+u3d1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vartheta::ϑ


;; Glyph: 'ϕ' Descr: GREEK PHI SYMBOL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\varphi::^x8{Enter}3d5{Enter}

#HotIf WinActive("i)Gedit")
::\varphi::^+u3d5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\varphi::ϕ


;; Glyph: 'ϖ' Descr: GREEK PI SYMBOL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\varpi::^x8{Enter}3d6{Enter}

#HotIf WinActive("i)Gedit")
::\varpi::^+u3d6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\varpi::ϖ


;; Glyph: 'ϗ' Descr: GREEK KAI SYMBOL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\varkai::^x8{Enter}3d7{Enter}

#HotIf WinActive("i)Gedit")
::\varkai::^+u3d7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\varkai::ϗ


;; Glyph: 'Ϛ' Descr: GREEK LETTER STIGMA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Stigma::^x8{Enter}3da{Enter}

#HotIf WinActive("i)Gedit")
::\Stigma::^+u3da{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Stigma::Ϛ


;; Glyph: 'ϛ' Descr: GREEK SMALL LETTER STIGMA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\stigma::^x8{Enter}3db{Enter}

#HotIf WinActive("i)Gedit")
::\stigma::^+u3db{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\stigma::ϛ


;; Glyph: 'Ϝ' Descr: GREEK LETTER DIGAMMA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Digamma::^x8{Enter}3dc{Enter}

#HotIf WinActive("i)Gedit")
::\Digamma::^+u3dc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Digamma::Ϝ


;; Glyph: 'ϝ' Descr: GREEK SMALL LETTER DIGAMMA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\digamma::^x8{Enter}3dd{Enter}

#HotIf WinActive("i)Gedit")
::\digamma::^+u3dd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\digamma::ϝ


;; Glyph: 'Ϟ' Descr: GREEK LETTER KOPPA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Koppa::^x8{Enter}3de{Enter}

#HotIf WinActive("i)Gedit")
::\Koppa::^+u3de{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Koppa::Ϟ


;; Glyph: 'ϟ' Descr: GREEK SMALL LETTER KOPPA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\koppa::^x8{Enter}3df{Enter}

#HotIf WinActive("i)Gedit")
::\koppa::^+u3df{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\koppa::ϟ


;; Glyph: 'Ϡ' Descr: GREEK LETTER SAMPI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Sampi::^x8{Enter}3e0{Enter}

#HotIf WinActive("i)Gedit")
::\Sampi::^+u3e0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Sampi::Ϡ


;; Glyph: 'ϡ' Descr: GREEK SMALL LETTER SAMPI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sampi::^x8{Enter}3e1{Enter}

#HotIf WinActive("i)Gedit")
::\sampi::^+u3e1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sampi::ϡ


;; Glyph: 'Ϣ' Descr: COPTIC CAPITAL LETTER SHEI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Shei::^x8{Enter}3e2{Enter}

#HotIf WinActive("i)Gedit")
::\Shei::^+u3e2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Shei::Ϣ


;; Glyph: 'ϣ' Descr: COPTIC SMALL LETTER SHEI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\shei::^x8{Enter}3e3{Enter}

#HotIf WinActive("i)Gedit")
::\shei::^+u3e3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\shei::ϣ


;; Glyph: 'Ϥ' Descr: COPTIC CAPITAL LETTER FEI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Fei::^x8{Enter}3e4{Enter}

#HotIf WinActive("i)Gedit")
::\Fei::^+u3e4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Fei::Ϥ


;; Glyph: 'ϥ' Descr: COPTIC SMALL LETTER FEI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\fei::^x8{Enter}3e5{Enter}

#HotIf WinActive("i)Gedit")
::\fei::^+u3e5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\fei::ϥ


;; Glyph: 'Ϧ' Descr: COPTIC CAPITAL LETTER KHEI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Khei::^x8{Enter}3e6{Enter}

#HotIf WinActive("i)Gedit")
::\Khei::^+u3e6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Khei::Ϧ


;; Glyph: 'ϧ' Descr: COPTIC SMALL LETTER KHEI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\khei::^x8{Enter}3e7{Enter}

#HotIf WinActive("i)Gedit")
::\khei::^+u3e7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\khei::ϧ


;; Glyph: 'Ϩ' Descr: COPTIC CAPITAL LETTER HORI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Hori::^x8{Enter}3e8{Enter}

#HotIf WinActive("i)Gedit")
::\Hori::^+u3e8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Hori::Ϩ


;; Glyph: 'ϩ' Descr: COPTIC SMALL LETTER HORI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\hori::^x8{Enter}3e9{Enter}

#HotIf WinActive("i)Gedit")
::\hori::^+u3e9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\hori::ϩ


;; Glyph: 'Ϫ' Descr: COPTIC CAPITAL LETTER GANGIA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Gangia::^x8{Enter}3ea{Enter}

#HotIf WinActive("i)Gedit")
::\Gangia::^+u3ea{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Gangia::Ϫ


;; Glyph: 'ϫ' Descr: COPTIC SMALL LETTER GANGIA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gangia::^x8{Enter}3eb{Enter}

#HotIf WinActive("i)Gedit")
::\gangia::^+u3eb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gangia::ϫ


;; Glyph: 'Ϭ' Descr: COPTIC CAPITAL LETTER SHIMA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Shima::^x8{Enter}3ec{Enter}

#HotIf WinActive("i)Gedit")
::\Shima::^+u3ec{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Shima::Ϭ


;; Glyph: 'ϭ' Descr: COPTIC SMALL LETTER SHIMA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\shima::^x8{Enter}3ed{Enter}

#HotIf WinActive("i)Gedit")
::\shima::^+u3ed{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\shima::ϭ


;; Glyph: 'Ϯ' Descr: COPTIC CAPITAL LETTER DEI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Dei::^x8{Enter}3ee{Enter}

#HotIf WinActive("i)Gedit")
::\Dei::^+u3ee{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Dei::Ϯ


;; Glyph: 'ϯ' Descr: COPTIC SMALL LETTER DEI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\dei::^x8{Enter}3ef{Enter}

#HotIf WinActive("i)Gedit")
::\dei::^+u3ef{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\dei::ϯ


;; Glyph: 'ϰ' Descr: GREEK KAPPA SYMBOL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\varkappa::^x8{Enter}3f0{Enter}

#HotIf WinActive("i)Gedit")
::\varkappa::^+u3f0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\varkappa::ϰ


;; Glyph: 'ϱ' Descr: GREEK RHO SYMBOL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\varrho::^x8{Enter}3f1{Enter}

#HotIf WinActive("i)Gedit")
::\varrho::^+u3f1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\varrho::ϱ


;; Glyph: 'ϵ' Descr: GREEK LUNATE EPSILON SYMBOL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\epsilon::^x8{Enter}3f5{Enter}

#HotIf WinActive("i)Gedit")
::\epsilon::^+u3f5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\epsilon::ϵ


;; Glyph: 'Ϸ' Descr: GREEK CAPITAL LETTER SHO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Sho::^x8{Enter}3f7{Enter}

#HotIf WinActive("i)Gedit")
::\Sho::^+u3f7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Sho::Ϸ


;; Glyph: 'ϸ' Descr: GREEK SMALL LETTER SHO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sho::^x8{Enter}3f8{Enter}

#HotIf WinActive("i)Gedit")
::\sho::^+u3f8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sho::ϸ


;; Glyph: 'Ϻ' Descr: GREEK CAPITAL LETTER SAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\San::^x8{Enter}3fa{Enter}

#HotIf WinActive("i)Gedit")
::\San::^+u3fa{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\San::Ϻ


;; Glyph: 'ϻ' Descr: GREEK SMALL LETTER SAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\san::^x8{Enter}3fb{Enter}

#HotIf WinActive("i)Gedit")
::\san::^+u3fb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\san::ϻ


;; Glyph: '؋' Descr: AFGHANI SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\afghani::^x8{Enter}60b{Enter}

#HotIf WinActive("i)Gedit")
::\afghani::^+u60b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\afghani::؋


;; Glyph: '฿' Descr: THAI CURRENCY SYMBOL BAHT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textbaht::^x8{Enter}e3f{Enter}

#HotIf WinActive("i)Gedit")
::\textbaht::^+ue3f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textbaht::฿


;; Glyph: 'ᴬ' Descr: MODIFIER LETTER CAPITAL A

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^A::^x8{Enter}1d2c{Enter}

#HotIf WinActive("i)Gedit")
::^A::^+u1d2c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^A::ᴬ


;; Glyph: 'ᴭ' Descr: MODIFIER LETTER CAPITAL AE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\Ae::^x8{Enter}1d2d{Enter}

#HotIf WinActive("i)Gedit")
::^\Ae::^+u1d2d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\Ae::ᴭ


;; Glyph: 'ᴮ' Descr: MODIFIER LETTER CAPITAL B

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^B::^x8{Enter}1d2e{Enter}

#HotIf WinActive("i)Gedit")
::^B::^+u1d2e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^B::ᴮ


;; Glyph: 'ᴯ' Descr: MODIFIER LETTER CAPITAL BARRED B

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\Barred B::^x8{Enter}1d2f{Enter}

#HotIf WinActive("i)Gedit")
::^\Barred B::^+u1d2f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\Barred B::ᴯ


;; Glyph: 'ᴰ' Descr: MODIFIER LETTER CAPITAL D

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^D::^x8{Enter}1d30{Enter}

#HotIf WinActive("i)Gedit")
::^D::^+u1d30{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^D::ᴰ


;; Glyph: 'ᴱ' Descr: MODIFIER LETTER CAPITAL E

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^E::^x8{Enter}1d31{Enter}

#HotIf WinActive("i)Gedit")
::^E::^+u1d31{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^E::ᴱ


;; Glyph: 'ᴲ' Descr: MODIFIER LETTER CAPITAL REVERSED E

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\Reversed E::^x8{Enter}1d32{Enter}

#HotIf WinActive("i)Gedit")
::^\Reversed E::^+u1d32{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\Reversed E::ᴲ


;; Glyph: 'ᴳ' Descr: MODIFIER LETTER CAPITAL G

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^G::^x8{Enter}1d33{Enter}

#HotIf WinActive("i)Gedit")
::^G::^+u1d33{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^G::ᴳ


;; Glyph: 'ᴴ' Descr: MODIFIER LETTER CAPITAL H

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^H::^x8{Enter}1d34{Enter}

#HotIf WinActive("i)Gedit")
::^H::^+u1d34{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^H::ᴴ


;; Glyph: 'ᴵ' Descr: MODIFIER LETTER CAPITAL I

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^I::^x8{Enter}1d35{Enter}

#HotIf WinActive("i)Gedit")
::^I::^+u1d35{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^I::ᴵ


;; Glyph: 'ᴶ' Descr: MODIFIER LETTER CAPITAL J

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^J::^x8{Enter}1d36{Enter}

#HotIf WinActive("i)Gedit")
::^J::^+u1d36{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^J::ᴶ


;; Glyph: 'ᴷ' Descr: MODIFIER LETTER CAPITAL K

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^K::^x8{Enter}1d37{Enter}

#HotIf WinActive("i)Gedit")
::^K::^+u1d37{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^K::ᴷ


;; Glyph: 'ᴸ' Descr: MODIFIER LETTER CAPITAL L

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^L::^x8{Enter}1d38{Enter}

#HotIf WinActive("i)Gedit")
::^L::^+u1d38{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^L::ᴸ


;; Glyph: 'ᴹ' Descr: MODIFIER LETTER CAPITAL M

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^M::^x8{Enter}1d39{Enter}

#HotIf WinActive("i)Gedit")
::^M::^+u1d39{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^M::ᴹ


;; Glyph: 'ᴺ' Descr: MODIFIER LETTER CAPITAL N

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^N::^x8{Enter}1d3a{Enter}

#HotIf WinActive("i)Gedit")
::^N::^+u1d3a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^N::ᴺ


;; Glyph: 'ᴻ' Descr: MODIFIER LETTER CAPITAL REVERSED N

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\Reversed N::^x8{Enter}1d3b{Enter}

#HotIf WinActive("i)Gedit")
::^\Reversed N::^+u1d3b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\Reversed N::ᴻ


;; Glyph: 'ᴼ' Descr: MODIFIER LETTER CAPITAL O

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^O::^x8{Enter}1d3c{Enter}

#HotIf WinActive("i)Gedit")
::^O::^+u1d3c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^O::ᴼ


;; Glyph: 'ᴽ' Descr: MODIFIER LETTER CAPITAL OU

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\Ou::^x8{Enter}1d3d{Enter}

#HotIf WinActive("i)Gedit")
::^\Ou::^+u1d3d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\Ou::ᴽ


;; Glyph: 'ᴾ' Descr: MODIFIER LETTER CAPITAL P

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^P::^x8{Enter}1d3e{Enter}

#HotIf WinActive("i)Gedit")
::^P::^+u1d3e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^P::ᴾ


;; Glyph: 'ᴿ' Descr: MODIFIER LETTER CAPITAL R

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^R::^x8{Enter}1d3f{Enter}

#HotIf WinActive("i)Gedit")
::^R::^+u1d3f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^R::ᴿ


;; Glyph: 'ᵀ' Descr: MODIFIER LETTER CAPITAL T

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^T::^x8{Enter}1d40{Enter}

#HotIf WinActive("i)Gedit")
::^T::^+u1d40{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^T::ᵀ


;; Glyph: 'ᵁ' Descr: MODIFIER LETTER CAPITAL U

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^U::^x8{Enter}1d41{Enter}

#HotIf WinActive("i)Gedit")
::^U::^+u1d41{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^U::ᵁ


;; Glyph: 'ᵂ' Descr: MODIFIER LETTER CAPITAL W

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^W::^x8{Enter}1d42{Enter}

#HotIf WinActive("i)Gedit")
::^W::^+u1d42{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^W::ᵂ


;; Glyph: 'ᵃ' Descr: MODIFIER LETTER SMALL A

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^a::^x8{Enter}1d43{Enter}

#HotIf WinActive("i)Gedit")
::^a::^+u1d43{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^a::ᵃ


;; Glyph: 'ᵄ' Descr: MODIFIER LETTER SMALL TURNED A

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\turned a::^x8{Enter}1d44{Enter}

#HotIf WinActive("i)Gedit")
::^\turned a::^+u1d44{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\turned a::ᵄ


;; Glyph: 'ᵅ' Descr: MODIFIER LETTER SMALL ALPHA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\alpha::^x8{Enter}1d45{Enter}

#HotIf WinActive("i)Gedit")
::^\alpha::^+u1d45{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\alpha::ᵅ


;; Glyph: 'ᵆ' Descr: MODIFIER LETTER SMALL TURNED AE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\turned ae::^x8{Enter}1d46{Enter}

#HotIf WinActive("i)Gedit")
::^\turned ae::^+u1d46{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\turned ae::ᵆ


;; Glyph: 'ᵇ' Descr: MODIFIER LETTER SMALL B

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^b::^x8{Enter}1d47{Enter}

#HotIf WinActive("i)Gedit")
::^b::^+u1d47{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^b::ᵇ


;; Glyph: 'ᵈ' Descr: MODIFIER LETTER SMALL D

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^d::^x8{Enter}1d48{Enter}

#HotIf WinActive("i)Gedit")
::^d::^+u1d48{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^d::ᵈ


;; Glyph: 'ᵉ' Descr: MODIFIER LETTER SMALL E

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^e::^x8{Enter}1d49{Enter}

#HotIf WinActive("i)Gedit")
::^e::^+u1d49{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^e::ᵉ


;; Glyph: 'ᵊ' Descr: MODIFIER LETTER SMALL SCHWA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\schwa::^x8{Enter}1d4a{Enter}

#HotIf WinActive("i)Gedit")
::^\schwa::^+u1d4a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\schwa::ᵊ


;; Glyph: 'ᵋ' Descr: MODIFIER LETTER SMALL OPEN E

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\open e::^x8{Enter}1d4b{Enter}

#HotIf WinActive("i)Gedit")
::^\open e::^+u1d4b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\open e::ᵋ


;; Glyph: 'ᵌ' Descr: MODIFIER LETTER SMALL TURNED OPEN E

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\turned open e::^x8{Enter}1d4c{Enter}

#HotIf WinActive("i)Gedit")
::^\turned open e::^+u1d4c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\turned open e::ᵌ


;; Glyph: 'ᵍ' Descr: MODIFIER LETTER SMALL G

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^g::^x8{Enter}1d4d{Enter}

#HotIf WinActive("i)Gedit")
::^g::^+u1d4d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^g::ᵍ


;; Glyph: 'ᵎ' Descr: MODIFIER LETTER SMALL TURNED I

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\turned i::^x8{Enter}1d4e{Enter}

#HotIf WinActive("i)Gedit")
::^\turned i::^+u1d4e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\turned i::ᵎ


;; Glyph: 'ᵏ' Descr: MODIFIER LETTER SMALL K

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^k::^x8{Enter}1d4f{Enter}

#HotIf WinActive("i)Gedit")
::^k::^+u1d4f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^k::ᵏ


;; Glyph: 'ᵐ' Descr: MODIFIER LETTER SMALL M

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^m::^x8{Enter}1d50{Enter}

#HotIf WinActive("i)Gedit")
::^m::^+u1d50{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^m::ᵐ


;; Glyph: 'ᵑ' Descr: MODIFIER LETTER SMALL ENG

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\eng::^x8{Enter}1d51{Enter}

#HotIf WinActive("i)Gedit")
::^\eng::^+u1d51{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\eng::ᵑ


;; Glyph: 'ᵒ' Descr: MODIFIER LETTER SMALL O

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^o::^x8{Enter}1d52{Enter}

#HotIf WinActive("i)Gedit")
::^o::^+u1d52{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^o::ᵒ


;; Glyph: 'ᵓ' Descr: MODIFIER LETTER SMALL OPEN O

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\open o::^x8{Enter}1d53{Enter}

#HotIf WinActive("i)Gedit")
::^\open o::^+u1d53{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\open o::ᵓ


;; Glyph: 'ᵔ' Descr: MODIFIER LETTER SMALL TOP HALF O

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\top half o::^x8{Enter}1d54{Enter}

#HotIf WinActive("i)Gedit")
::^\top half o::^+u1d54{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\top half o::ᵔ


;; Glyph: 'ᵕ' Descr: MODIFIER LETTER SMALL BOTTOM HALF O

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\bottom half o::^x8{Enter}1d55{Enter}

#HotIf WinActive("i)Gedit")
::^\bottom half o::^+u1d55{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\bottom half o::ᵕ


;; Glyph: 'ᵖ' Descr: MODIFIER LETTER SMALL P

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^p::^x8{Enter}1d56{Enter}

#HotIf WinActive("i)Gedit")
::^p::^+u1d56{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^p::ᵖ


;; Glyph: 'ᵗ' Descr: MODIFIER LETTER SMALL T

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^t::^x8{Enter}1d57{Enter}

#HotIf WinActive("i)Gedit")
::^t::^+u1d57{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^t::ᵗ


;; Glyph: 'ᵘ' Descr: MODIFIER LETTER SMALL U

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^u::^x8{Enter}1d58{Enter}

#HotIf WinActive("i)Gedit")
::^u::^+u1d58{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^u::ᵘ


;; Glyph: 'ᵙ' Descr: MODIFIER LETTER SMALL SIDEWAYS U

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\sideways u::^x8{Enter}1d59{Enter}

#HotIf WinActive("i)Gedit")
::^\sideways u::^+u1d59{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\sideways u::ᵙ


;; Glyph: 'ᵚ' Descr: MODIFIER LETTER SMALL TURNED M

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\turned m::^x8{Enter}1d5a{Enter}

#HotIf WinActive("i)Gedit")
::^\turned m::^+u1d5a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\turned m::ᵚ


;; Glyph: 'ᵛ' Descr: MODIFIER LETTER SMALL V

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^v::^x8{Enter}1d5b{Enter}

#HotIf WinActive("i)Gedit")
::^v::^+u1d5b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^v::ᵛ


;; Glyph: 'ᵜ' Descr: MODIFIER LETTER SMALL AIN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\ain::^x8{Enter}1d5c{Enter}

#HotIf WinActive("i)Gedit")
::^\ain::^+u1d5c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\ain::ᵜ


;; Glyph: 'ᵝ' Descr: MODIFIER LETTER SMALL BETA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\beta::^x8{Enter}1d5d{Enter}

#HotIf WinActive("i)Gedit")
::^\beta::^+u1d5d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\beta::ᵝ


;; Glyph: 'ᵞ' Descr: MODIFIER LETTER SMALL GREEK GAMMA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\greek gamma::^x8{Enter}1d5e{Enter}

#HotIf WinActive("i)Gedit")
::^\greek gamma::^+u1d5e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\greek gamma::ᵞ


;; Glyph: 'ᵟ' Descr: MODIFIER LETTER SMALL DELTA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\delta::^x8{Enter}1d5f{Enter}

#HotIf WinActive("i)Gedit")
::^\delta::^+u1d5f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\delta::ᵟ


;; Glyph: 'ᵠ' Descr: MODIFIER LETTER SMALL GREEK PHI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\greek phi::^x8{Enter}1d60{Enter}

#HotIf WinActive("i)Gedit")
::^\greek phi::^+u1d60{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\greek phi::ᵠ


;; Glyph: 'ᵡ' Descr: MODIFIER LETTER SMALL CHI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\chi::^x8{Enter}1d61{Enter}

#HotIf WinActive("i)Gedit")
::^\chi::^+u1d61{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\chi::ᵡ


;; Glyph: 'ᵢ' Descr: LATIN SUBSCRIPT SMALL LETTER I

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_i::^x8{Enter}1d62{Enter}

#HotIf WinActive("i)Gedit")
::_i::^+u1d62{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_i::ᵢ


;; Glyph: 'ᵣ' Descr: LATIN SUBSCRIPT SMALL LETTER R

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_r::^x8{Enter}1d63{Enter}

#HotIf WinActive("i)Gedit")
::_r::^+u1d63{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_r::ᵣ


;; Glyph: 'ᵤ' Descr: LATIN SUBSCRIPT SMALL LETTER U

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_u::^x8{Enter}1d64{Enter}

#HotIf WinActive("i)Gedit")
::_u::^+u1d64{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_u::ᵤ


;; Glyph: 'ᵥ' Descr: LATIN SUBSCRIPT SMALL LETTER V

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_v::^x8{Enter}1d65{Enter}

#HotIf WinActive("i)Gedit")
::_v::^+u1d65{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_v::ᵥ


;; Glyph: 'ᶛ' Descr: MODIFIER LETTER SMALL TURNED ALPHA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\turned alpha::^x8{Enter}1d9b{Enter}

#HotIf WinActive("i)Gedit")
::^\turned alpha::^+u1d9b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\turned alpha::ᶛ


;; Glyph: 'ᶜ' Descr: MODIFIER LETTER SMALL C

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^c::^x8{Enter}1d9c{Enter}

#HotIf WinActive("i)Gedit")
::^c::^+u1d9c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^c::ᶜ


;; Glyph: 'ᶝ' Descr: MODIFIER LETTER SMALL C WITH CURL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\c with curl::^x8{Enter}1d9d{Enter}

#HotIf WinActive("i)Gedit")
::^\c with curl::^+u1d9d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\c with curl::ᶝ


;; Glyph: 'ᶞ' Descr: MODIFIER LETTER SMALL ETH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\eth::^x8{Enter}1d9e{Enter}

#HotIf WinActive("i)Gedit")
::^\eth::^+u1d9e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\eth::ᶞ


;; Glyph: 'ᶟ' Descr: MODIFIER LETTER SMALL REVERSED OPEN E

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\reversed open e::^x8{Enter}1d9f{Enter}

#HotIf WinActive("i)Gedit")
::^\reversed open e::^+u1d9f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\reversed open e::ᶟ


;; Glyph: 'ᶠ' Descr: MODIFIER LETTER SMALL F

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^f::^x8{Enter}1da0{Enter}

#HotIf WinActive("i)Gedit")
::^f::^+u1da0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^f::ᶠ


;; Glyph: 'ᶡ' Descr: MODIFIER LETTER SMALL DOTLESS J WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\dotless j with stroke::^x8{Enter}1da1{Enter}

#HotIf WinActive("i)Gedit")
::^\dotless j with stroke::^+u1da1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\dotless j with stroke::ᶡ


;; Glyph: 'ᶢ' Descr: MODIFIER LETTER SMALL SCRIPT G

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\script g::^x8{Enter}1da2{Enter}

#HotIf WinActive("i)Gedit")
::^\script g::^+u1da2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\script g::ᶢ


;; Glyph: 'ᶣ' Descr: MODIFIER LETTER SMALL TURNED H

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\turned h::^x8{Enter}1da3{Enter}

#HotIf WinActive("i)Gedit")
::^\turned h::^+u1da3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\turned h::ᶣ


;; Glyph: 'ᶤ' Descr: MODIFIER LETTER SMALL I WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\i with stroke::^x8{Enter}1da4{Enter}

#HotIf WinActive("i)Gedit")
::^\i with stroke::^+u1da4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\i with stroke::ᶤ


;; Glyph: 'ᶥ' Descr: MODIFIER LETTER SMALL IOTA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\iota::^x8{Enter}1da5{Enter}

#HotIf WinActive("i)Gedit")
::^\iota::^+u1da5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\iota::ᶥ


;; Glyph: 'ᶦ' Descr: MODIFIER LETTER SMALL CAPITAL I

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\capital i::^x8{Enter}1da6{Enter}

#HotIf WinActive("i)Gedit")
::^\capital i::^+u1da6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\capital i::ᶦ


;; Glyph: 'ᶧ' Descr: MODIFIER LETTER SMALL CAPITAL I WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\capital i with stroke::^x8{Enter}1da7{Enter}

#HotIf WinActive("i)Gedit")
::^\capital i with stroke::^+u1da7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\capital i with stroke::ᶧ


;; Glyph: 'ᶨ' Descr: MODIFIER LETTER SMALL J WITH CROSSED-TAIL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\j with crossed-tail::^x8{Enter}1da8{Enter}

#HotIf WinActive("i)Gedit")
::^\j with crossed-tail::^+u1da8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\j with crossed-tail::ᶨ


;; Glyph: 'ᶩ' Descr: MODIFIER LETTER SMALL L WITH RETROFLEX HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\l with retroflex hook::^x8{Enter}1da9{Enter}

#HotIf WinActive("i)Gedit")
::^\l with retroflex hook::^+u1da9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\l with retroflex hook::ᶩ


;; Glyph: 'ᶪ' Descr: MODIFIER LETTER SMALL L WITH PALATAL HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\l with palatal hook::^x8{Enter}1daa{Enter}

#HotIf WinActive("i)Gedit")
::^\l with palatal hook::^+u1daa{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\l with palatal hook::ᶪ


;; Glyph: 'ᶫ' Descr: MODIFIER LETTER SMALL CAPITAL L

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\capital l::^x8{Enter}1dab{Enter}

#HotIf WinActive("i)Gedit")
::^\capital l::^+u1dab{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\capital l::ᶫ


;; Glyph: 'ᶬ' Descr: MODIFIER LETTER SMALL M WITH HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\m with hook::^x8{Enter}1dac{Enter}

#HotIf WinActive("i)Gedit")
::^\m with hook::^+u1dac{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\m with hook::ᶬ


;; Glyph: 'ᶭ' Descr: MODIFIER LETTER SMALL TURNED M WITH LONG LEG

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\turned m with long leg::^x8{Enter}1dad{Enter}

#HotIf WinActive("i)Gedit")
::^\turned m with long leg::^+u1dad{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\turned m with long leg::ᶭ


;; Glyph: 'ᶮ' Descr: MODIFIER LETTER SMALL N WITH LEFT HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\n with left hook::^x8{Enter}1dae{Enter}

#HotIf WinActive("i)Gedit")
::^\n with left hook::^+u1dae{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\n with left hook::ᶮ


;; Glyph: 'ᶯ' Descr: MODIFIER LETTER SMALL N WITH RETROFLEX HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\n with retroflex hook::^x8{Enter}1daf{Enter}

#HotIf WinActive("i)Gedit")
::^\n with retroflex hook::^+u1daf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\n with retroflex hook::ᶯ


;; Glyph: 'ᶰ' Descr: MODIFIER LETTER SMALL CAPITAL N

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\capital n::^x8{Enter}1db0{Enter}

#HotIf WinActive("i)Gedit")
::^\capital n::^+u1db0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\capital n::ᶰ


;; Glyph: 'ᶱ' Descr: MODIFIER LETTER SMALL BARRED O

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\barred o::^x8{Enter}1db1{Enter}

#HotIf WinActive("i)Gedit")
::^\barred o::^+u1db1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\barred o::ᶱ


;; Glyph: 'ᶲ' Descr: MODIFIER LETTER SMALL PHI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\phi::^x8{Enter}1db2{Enter}

#HotIf WinActive("i)Gedit")
::^\phi::^+u1db2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\phi::ᶲ


;; Glyph: 'ᶳ' Descr: MODIFIER LETTER SMALL S WITH HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\s with hook::^x8{Enter}1db3{Enter}

#HotIf WinActive("i)Gedit")
::^\s with hook::^+u1db3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\s with hook::ᶳ


;; Glyph: 'ᶴ' Descr: MODIFIER LETTER SMALL ESH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\esh::^x8{Enter}1db4{Enter}

#HotIf WinActive("i)Gedit")
::^\esh::^+u1db4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\esh::ᶴ


;; Glyph: 'ᶵ' Descr: MODIFIER LETTER SMALL T WITH PALATAL HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\t with palatal hook::^x8{Enter}1db5{Enter}

#HotIf WinActive("i)Gedit")
::^\t with palatal hook::^+u1db5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\t with palatal hook::ᶵ


;; Glyph: 'ᶶ' Descr: MODIFIER LETTER SMALL U BAR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\u bar::^x8{Enter}1db6{Enter}

#HotIf WinActive("i)Gedit")
::^\u bar::^+u1db6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\u bar::ᶶ


;; Glyph: 'ᶷ' Descr: MODIFIER LETTER SMALL UPSILON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\upsilon::^x8{Enter}1db7{Enter}

#HotIf WinActive("i)Gedit")
::^\upsilon::^+u1db7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\upsilon::ᶷ


;; Glyph: 'ᶸ' Descr: MODIFIER LETTER SMALL CAPITAL U

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\capital u::^x8{Enter}1db8{Enter}

#HotIf WinActive("i)Gedit")
::^\capital u::^+u1db8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\capital u::ᶸ


;; Glyph: 'ᶹ' Descr: MODIFIER LETTER SMALL V WITH HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\v with hook::^x8{Enter}1db9{Enter}

#HotIf WinActive("i)Gedit")
::^\v with hook::^+u1db9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\v with hook::ᶹ


;; Glyph: 'ᶺ' Descr: MODIFIER LETTER SMALL TURNED V

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\turned v::^x8{Enter}1dba{Enter}

#HotIf WinActive("i)Gedit")
::^\turned v::^+u1dba{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\turned v::ᶺ


;; Glyph: 'ᶻ' Descr: MODIFIER LETTER SMALL Z

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^z::^x8{Enter}1dbb{Enter}

#HotIf WinActive("i)Gedit")
::^z::^+u1dbb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^z::ᶻ


;; Glyph: 'ᶼ' Descr: MODIFIER LETTER SMALL Z WITH RETROFLEX HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\z with retroflex hook::^x8{Enter}1dbc{Enter}

#HotIf WinActive("i)Gedit")
::^\z with retroflex hook::^+u1dbc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\z with retroflex hook::ᶼ


;; Glyph: 'ᶽ' Descr: MODIFIER LETTER SMALL Z WITH CURL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\z with curl::^x8{Enter}1dbd{Enter}

#HotIf WinActive("i)Gedit")
::^\z with curl::^+u1dbd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\z with curl::ᶽ


;; Glyph: 'ᶾ' Descr: MODIFIER LETTER SMALL EZH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\ezh::^x8{Enter}1dbe{Enter}

#HotIf WinActive("i)Gedit")
::^\ezh::^+u1dbe{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\ezh::ᶾ


;; Glyph: 'ᶿ' Descr: MODIFIER LETTER SMALL THETA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\theta::^x8{Enter}1dbf{Enter}

#HotIf WinActive("i)Gedit")
::^\theta::^+u1dbf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\theta::ᶿ


;; Glyph: 'Ḃ' Descr: LATIN CAPITAL LETTER B WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.B::^x8{Enter}1e02{Enter}

#HotIf WinActive("i)Gedit")
::\.B::^+u1e02{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.B::Ḃ


;; Glyph: 'Ḃ' Descr: LATIN CAPITAL LETTER B WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{B}::^x8{Enter}1e02{Enter}

#HotIf WinActive("i)Gedit")
::\.{B}::^+u1e02{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{B}::Ḃ


;; Glyph: 'ḃ' Descr: LATIN SMALL LETTER B WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.b::^x8{Enter}1e03{Enter}

#HotIf WinActive("i)Gedit")
::\.b::^+u1e03{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.b::ḃ


;; Glyph: 'ḃ' Descr: LATIN SMALL LETTER B WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{b}::^x8{Enter}1e03{Enter}

#HotIf WinActive("i)Gedit")
::\.{b}::^+u1e03{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{b}::ḃ


;; Glyph: 'Ḅ' Descr: LATIN CAPITAL LETTER B WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{B}::^x8{Enter}1e04{Enter}

#HotIf WinActive("i)Gedit")
::\d{B}::^+u1e04{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{B}::Ḅ


;; Glyph: 'ḅ' Descr: LATIN SMALL LETTER B WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{b}::^x8{Enter}1e05{Enter}

#HotIf WinActive("i)Gedit")
::\d{b}::^+u1e05{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{b}::ḅ


;; Glyph: 'Ḉ' Descr: LATIN CAPITAL LETTER C WITH CEDILLA AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c\'C::^x8{Enter}1e08{Enter}

#HotIf WinActive("i)Gedit")
::\c\'C::^+u1e08{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c\'C::Ḉ


;; Glyph: 'Ḉ' Descr: LATIN CAPITAL LETTER C WITH CEDILLA AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c\'{C}::^x8{Enter}1e08{Enter}

#HotIf WinActive("i)Gedit")
::\c\'{C}::^+u1e08{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c\'{C}::Ḉ


;; Glyph: 'ḉ' Descr: LATIN SMALL LETTER C WITH CEDILLA AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c\'c::^x8{Enter}1e09{Enter}

#HotIf WinActive("i)Gedit")
::\c\'c::^+u1e09{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c\'c::ḉ


;; Glyph: 'ḉ' Descr: LATIN SMALL LETTER C WITH CEDILLA AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c\'{c}::^x8{Enter}1e09{Enter}

#HotIf WinActive("i)Gedit")
::\c\'{c}::^+u1e09{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c\'{c}::ḉ


;; Glyph: 'Ḋ' Descr: LATIN CAPITAL LETTER D WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.D::^x8{Enter}1e0a{Enter}

#HotIf WinActive("i)Gedit")
::\.D::^+u1e0a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.D::Ḋ


;; Glyph: 'Ḋ' Descr: LATIN CAPITAL LETTER D WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{D}::^x8{Enter}1e0a{Enter}

#HotIf WinActive("i)Gedit")
::\.{D}::^+u1e0a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{D}::Ḋ


;; Glyph: 'ḋ' Descr: LATIN SMALL LETTER D WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.d::^x8{Enter}1e0b{Enter}

#HotIf WinActive("i)Gedit")
::\.d::^+u1e0b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.d::ḋ


;; Glyph: 'ḋ' Descr: LATIN SMALL LETTER D WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{d}::^x8{Enter}1e0b{Enter}

#HotIf WinActive("i)Gedit")
::\.{d}::^+u1e0b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{d}::ḋ


;; Glyph: 'Ḍ' Descr: LATIN CAPITAL LETTER D WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{D}::^x8{Enter}1e0c{Enter}

#HotIf WinActive("i)Gedit")
::\d{D}::^+u1e0c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{D}::Ḍ


;; Glyph: 'ḍ' Descr: LATIN SMALL LETTER D WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{d}::^x8{Enter}1e0d{Enter}

#HotIf WinActive("i)Gedit")
::\d{d}::^+u1e0d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{d}::ḍ


;; Glyph: 'Ḑ' Descr: LATIN CAPITAL LETTER D WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cD::^x8{Enter}1e10{Enter}

#HotIf WinActive("i)Gedit")
::\cD::^+u1e10{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cD::Ḑ


;; Glyph: 'Ḑ' Descr: LATIN CAPITAL LETTER D WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{D}::^x8{Enter}1e10{Enter}

#HotIf WinActive("i)Gedit")
::\c{D}::^+u1e10{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{D}::Ḑ


;; Glyph: 'ḑ' Descr: LATIN SMALL LETTER D WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cd::^x8{Enter}1e11{Enter}

#HotIf WinActive("i)Gedit")
::\cd::^+u1e11{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cd::ḑ


;; Glyph: 'ḑ' Descr: LATIN SMALL LETTER D WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{d}::^x8{Enter}1e11{Enter}

#HotIf WinActive("i)Gedit")
::\c{d}::^+u1e11{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{d}::ḑ


;; Glyph: 'Ḕ' Descr: LATIN CAPITAL LETTER E WITH MACRON AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\``E::^x8{Enter}1e14{Enter}

#HotIf WinActive("i)Gedit")
::\=\``E::^+u1e14{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\``E::Ḕ


;; Glyph: 'Ḕ' Descr: LATIN CAPITAL LETTER E WITH MACRON AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\``{E}::^x8{Enter}1e14{Enter}

#HotIf WinActive("i)Gedit")
::\=\``{E}::^+u1e14{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\``{E}::Ḕ


;; Glyph: 'ḕ' Descr: LATIN SMALL LETTER E WITH MACRON AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\``e::^x8{Enter}1e15{Enter}

#HotIf WinActive("i)Gedit")
::\=\``e::^+u1e15{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\``e::ḕ


;; Glyph: 'ḕ' Descr: LATIN SMALL LETTER E WITH MACRON AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\``{e}::^x8{Enter}1e15{Enter}

#HotIf WinActive("i)Gedit")
::\=\``{e}::^+u1e15{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\``{e}::ḕ


;; Glyph: 'Ḗ' Descr: LATIN CAPITAL LETTER E WITH MACRON AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\'E::^x8{Enter}1e16{Enter}

#HotIf WinActive("i)Gedit")
::\=\'E::^+u1e16{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\'E::Ḗ


;; Glyph: 'Ḗ' Descr: LATIN CAPITAL LETTER E WITH MACRON AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\'{E}::^x8{Enter}1e16{Enter}

#HotIf WinActive("i)Gedit")
::\=\'{E}::^+u1e16{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\'{E}::Ḗ


;; Glyph: 'ḗ' Descr: LATIN SMALL LETTER E WITH MACRON AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\'e::^x8{Enter}1e17{Enter}

#HotIf WinActive("i)Gedit")
::\=\'e::^+u1e17{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\'e::ḗ


;; Glyph: 'ḗ' Descr: LATIN SMALL LETTER E WITH MACRON AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\'{e}::^x8{Enter}1e17{Enter}

#HotIf WinActive("i)Gedit")
::\=\'{e}::^+u1e17{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\'{e}::ḗ


;; Glyph: 'Ḝ' Descr: LATIN CAPITAL LETTER E WITH CEDILLA AND BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c\uE::^x8{Enter}1e1c{Enter}

#HotIf WinActive("i)Gedit")
::\c\uE::^+u1e1c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c\uE::Ḝ


;; Glyph: 'Ḝ' Descr: LATIN CAPITAL LETTER E WITH CEDILLA AND BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c\u{E}::^x8{Enter}1e1c{Enter}

#HotIf WinActive("i)Gedit")
::\c\u{E}::^+u1e1c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c\u{E}::Ḝ


;; Glyph: 'ḝ' Descr: LATIN SMALL LETTER E WITH CEDILLA AND BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c\ue::^x8{Enter}1e1d{Enter}

#HotIf WinActive("i)Gedit")
::\c\ue::^+u1e1d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c\ue::ḝ


;; Glyph: 'ḝ' Descr: LATIN SMALL LETTER E WITH CEDILLA AND BREVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c\u{e}::^x8{Enter}1e1d{Enter}

#HotIf WinActive("i)Gedit")
::\c\u{e}::^+u1e1d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c\u{e}::ḝ


;; Glyph: 'Ḟ' Descr: LATIN CAPITAL LETTER F WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.F::^x8{Enter}1e1e{Enter}

#HotIf WinActive("i)Gedit")
::\.F::^+u1e1e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.F::Ḟ


;; Glyph: 'Ḟ' Descr: LATIN CAPITAL LETTER F WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{F}::^x8{Enter}1e1e{Enter}

#HotIf WinActive("i)Gedit")
::\.{F}::^+u1e1e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{F}::Ḟ


;; Glyph: 'ḟ' Descr: LATIN SMALL LETTER F WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.f::^x8{Enter}1e1f{Enter}

#HotIf WinActive("i)Gedit")
::\.f::^+u1e1f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.f::ḟ


;; Glyph: 'ḟ' Descr: LATIN SMALL LETTER F WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{f}::^x8{Enter}1e1f{Enter}

#HotIf WinActive("i)Gedit")
::\.{f}::^+u1e1f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{f}::ḟ


;; Glyph: 'Ḡ' Descr: LATIN CAPITAL LETTER G WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=G::^x8{Enter}1e20{Enter}

#HotIf WinActive("i)Gedit")
::\=G::^+u1e20{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=G::Ḡ


;; Glyph: 'Ḡ' Descr: LATIN CAPITAL LETTER G WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={G}::^x8{Enter}1e20{Enter}

#HotIf WinActive("i)Gedit")
::\={G}::^+u1e20{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={G}::Ḡ


;; Glyph: 'ḡ' Descr: LATIN SMALL LETTER G WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=g::^x8{Enter}1e21{Enter}

#HotIf WinActive("i)Gedit")
::\=g::^+u1e21{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=g::ḡ


;; Glyph: 'ḡ' Descr: LATIN SMALL LETTER G WITH MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\={g}::^x8{Enter}1e21{Enter}

#HotIf WinActive("i)Gedit")
::\={g}::^+u1e21{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\={g}::ḡ


;; Glyph: 'Ḣ' Descr: LATIN CAPITAL LETTER H WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.H::^x8{Enter}1e22{Enter}

#HotIf WinActive("i)Gedit")
::\.H::^+u1e22{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.H::Ḣ


;; Glyph: 'Ḣ' Descr: LATIN CAPITAL LETTER H WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{H}::^x8{Enter}1e22{Enter}

#HotIf WinActive("i)Gedit")
::\.{H}::^+u1e22{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{H}::Ḣ


;; Glyph: 'ḣ' Descr: LATIN SMALL LETTER H WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.h::^x8{Enter}1e23{Enter}

#HotIf WinActive("i)Gedit")
::\.h::^+u1e23{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.h::ḣ


;; Glyph: 'ḣ' Descr: LATIN SMALL LETTER H WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{h}::^x8{Enter}1e23{Enter}

#HotIf WinActive("i)Gedit")
::\.{h}::^+u1e23{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{h}::ḣ


;; Glyph: 'Ḥ' Descr: LATIN CAPITAL LETTER H WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{H}::^x8{Enter}1e24{Enter}

#HotIf WinActive("i)Gedit")
::\d{H}::^+u1e24{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{H}::Ḥ


;; Glyph: 'ḥ' Descr: LATIN SMALL LETTER H WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{h}::^x8{Enter}1e25{Enter}

#HotIf WinActive("i)Gedit")
::\d{h}::^+u1e25{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{h}::ḥ


;; Glyph: 'Ḧ' Descr: LATIN CAPITAL LETTER H WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"H::^x8{Enter}1e26{Enter}

#HotIf WinActive("i)Gedit")
::\"H::^+u1e26{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"H::Ḧ


;; Glyph: 'Ḧ' Descr: LATIN CAPITAL LETTER H WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{H}::^x8{Enter}1e26{Enter}

#HotIf WinActive("i)Gedit")
::\"{H}::^+u1e26{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{H}::Ḧ


;; Glyph: 'ḧ' Descr: LATIN SMALL LETTER H WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"h::^x8{Enter}1e27{Enter}

#HotIf WinActive("i)Gedit")
::\"h::^+u1e27{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"h::ḧ


;; Glyph: 'ḧ' Descr: LATIN SMALL LETTER H WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{h}::^x8{Enter}1e27{Enter}

#HotIf WinActive("i)Gedit")
::\"{h}::^+u1e27{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{h}::ḧ


;; Glyph: 'Ḩ' Descr: LATIN CAPITAL LETTER H WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cH::^x8{Enter}1e28{Enter}

#HotIf WinActive("i)Gedit")
::\cH::^+u1e28{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cH::Ḩ


;; Glyph: 'Ḩ' Descr: LATIN CAPITAL LETTER H WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{H}::^x8{Enter}1e28{Enter}

#HotIf WinActive("i)Gedit")
::\c{H}::^+u1e28{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{H}::Ḩ


;; Glyph: 'ḩ' Descr: LATIN SMALL LETTER H WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ch::^x8{Enter}1e29{Enter}

#HotIf WinActive("i)Gedit")
::\ch::^+u1e29{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ch::ḩ


;; Glyph: 'ḩ' Descr: LATIN SMALL LETTER H WITH CEDILLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\c{h}::^x8{Enter}1e29{Enter}

#HotIf WinActive("i)Gedit")
::\c{h}::^+u1e29{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\c{h}::ḩ


;; Glyph: 'Ḯ' Descr: LATIN CAPITAL LETTER I WITH DIAERESIS AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\'I::^x8{Enter}1e2e{Enter}

#HotIf WinActive("i)Gedit")
::\"\'I::^+u1e2e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\'I::Ḯ


;; Glyph: 'Ḯ' Descr: LATIN CAPITAL LETTER I WITH DIAERESIS AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\'{I}::^x8{Enter}1e2e{Enter}

#HotIf WinActive("i)Gedit")
::\"\'{I}::^+u1e2e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\'{I}::Ḯ


;; Glyph: 'ḯ' Descr: LATIN SMALL LETTER I WITH DIAERESIS AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\'i::^x8{Enter}1e2f{Enter}

#HotIf WinActive("i)Gedit")
::\"\'i::^+u1e2f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\'i::ḯ


;; Glyph: 'ḯ' Descr: LATIN SMALL LETTER I WITH DIAERESIS AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"\'{i}::^x8{Enter}1e2f{Enter}

#HotIf WinActive("i)Gedit")
::\"\'{i}::^+u1e2f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"\'{i}::ḯ


;; Glyph: 'Ḱ' Descr: LATIN CAPITAL LETTER K WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'K::^x8{Enter}1e30{Enter}

#HotIf WinActive("i)Gedit")
::\'K::^+u1e30{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'K::Ḱ


;; Glyph: 'Ḱ' Descr: LATIN CAPITAL LETTER K WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{K}::^x8{Enter}1e30{Enter}

#HotIf WinActive("i)Gedit")
::\'{K}::^+u1e30{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{K}::Ḱ


;; Glyph: 'ḱ' Descr: LATIN SMALL LETTER K WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'k::^x8{Enter}1e31{Enter}

#HotIf WinActive("i)Gedit")
::\'k::^+u1e31{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'k::ḱ


;; Glyph: 'ḱ' Descr: LATIN SMALL LETTER K WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{k}::^x8{Enter}1e31{Enter}

#HotIf WinActive("i)Gedit")
::\'{k}::^+u1e31{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{k}::ḱ


;; Glyph: 'Ḳ' Descr: LATIN CAPITAL LETTER K WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{K}::^x8{Enter}1e32{Enter}

#HotIf WinActive("i)Gedit")
::\d{K}::^+u1e32{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{K}::Ḳ


;; Glyph: 'ḳ' Descr: LATIN SMALL LETTER K WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{k}::^x8{Enter}1e33{Enter}

#HotIf WinActive("i)Gedit")
::\d{k}::^+u1e33{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{k}::ḳ


;; Glyph: 'Ḷ' Descr: LATIN CAPITAL LETTER L WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{L}::^x8{Enter}1e36{Enter}

#HotIf WinActive("i)Gedit")
::\d{L}::^+u1e36{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{L}::Ḷ


;; Glyph: 'ḷ' Descr: LATIN SMALL LETTER L WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{l}::^x8{Enter}1e37{Enter}

#HotIf WinActive("i)Gedit")
::\d{l}::^+u1e37{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{l}::ḷ


;; Glyph: 'Ḹ' Descr: LATIN CAPITAL LETTER L WITH DOT BELOW AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d\=L::^x8{Enter}1e38{Enter}

#HotIf WinActive("i)Gedit")
::\d\=L::^+u1e38{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d\=L::Ḹ


;; Glyph: 'Ḹ' Descr: LATIN CAPITAL LETTER L WITH DOT BELOW AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d\={L}::^x8{Enter}1e38{Enter}

#HotIf WinActive("i)Gedit")
::\d\={L}::^+u1e38{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d\={L}::Ḹ


;; Glyph: 'ḹ' Descr: LATIN SMALL LETTER L WITH DOT BELOW AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d\=l::^x8{Enter}1e39{Enter}

#HotIf WinActive("i)Gedit")
::\d\=l::^+u1e39{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d\=l::ḹ


;; Glyph: 'ḹ' Descr: LATIN SMALL LETTER L WITH DOT BELOW AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d\={l}::^x8{Enter}1e39{Enter}

#HotIf WinActive("i)Gedit")
::\d\={l}::^+u1e39{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d\={l}::ḹ


;; Glyph: 'Ḿ' Descr: LATIN CAPITAL LETTER M WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'M::^x8{Enter}1e3e{Enter}

#HotIf WinActive("i)Gedit")
::\'M::^+u1e3e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'M::Ḿ


;; Glyph: 'Ḿ' Descr: LATIN CAPITAL LETTER M WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{M}::^x8{Enter}1e3e{Enter}

#HotIf WinActive("i)Gedit")
::\'{M}::^+u1e3e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{M}::Ḿ


;; Glyph: 'ḿ' Descr: LATIN SMALL LETTER M WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'m::^x8{Enter}1e3f{Enter}

#HotIf WinActive("i)Gedit")
::\'m::^+u1e3f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'m::ḿ


;; Glyph: 'ḿ' Descr: LATIN SMALL LETTER M WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{m}::^x8{Enter}1e3f{Enter}

#HotIf WinActive("i)Gedit")
::\'{m}::^+u1e3f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{m}::ḿ


;; Glyph: 'Ṁ' Descr: LATIN CAPITAL LETTER M WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.M::^x8{Enter}1e40{Enter}

#HotIf WinActive("i)Gedit")
::\.M::^+u1e40{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.M::Ṁ


;; Glyph: 'Ṁ' Descr: LATIN CAPITAL LETTER M WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{M}::^x8{Enter}1e40{Enter}

#HotIf WinActive("i)Gedit")
::\.{M}::^+u1e40{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{M}::Ṁ


;; Glyph: 'ṁ' Descr: LATIN SMALL LETTER M WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.m::^x8{Enter}1e41{Enter}

#HotIf WinActive("i)Gedit")
::\.m::^+u1e41{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.m::ṁ


;; Glyph: 'ṁ' Descr: LATIN SMALL LETTER M WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{m}::^x8{Enter}1e41{Enter}

#HotIf WinActive("i)Gedit")
::\.{m}::^+u1e41{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{m}::ṁ


;; Glyph: 'Ṃ' Descr: LATIN CAPITAL LETTER M WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{M}::^x8{Enter}1e42{Enter}

#HotIf WinActive("i)Gedit")
::\d{M}::^+u1e42{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{M}::Ṃ


;; Glyph: 'ṃ' Descr: LATIN SMALL LETTER M WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{m}::^x8{Enter}1e43{Enter}

#HotIf WinActive("i)Gedit")
::\d{m}::^+u1e43{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{m}::ṃ


;; Glyph: 'Ṅ' Descr: LATIN CAPITAL LETTER N WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.N::^x8{Enter}1e44{Enter}

#HotIf WinActive("i)Gedit")
::\.N::^+u1e44{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.N::Ṅ


;; Glyph: 'Ṅ' Descr: LATIN CAPITAL LETTER N WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{N}::^x8{Enter}1e44{Enter}

#HotIf WinActive("i)Gedit")
::\.{N}::^+u1e44{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{N}::Ṅ


;; Glyph: 'ṅ' Descr: LATIN SMALL LETTER N WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.n::^x8{Enter}1e45{Enter}

#HotIf WinActive("i)Gedit")
::\.n::^+u1e45{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.n::ṅ


;; Glyph: 'ṅ' Descr: LATIN SMALL LETTER N WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{n}::^x8{Enter}1e45{Enter}

#HotIf WinActive("i)Gedit")
::\.{n}::^+u1e45{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{n}::ṅ


;; Glyph: 'Ṇ' Descr: LATIN CAPITAL LETTER N WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{N}::^x8{Enter}1e46{Enter}

#HotIf WinActive("i)Gedit")
::\d{N}::^+u1e46{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{N}::Ṇ


;; Glyph: 'ṇ' Descr: LATIN SMALL LETTER N WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{n}::^x8{Enter}1e47{Enter}

#HotIf WinActive("i)Gedit")
::\d{n}::^+u1e47{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{n}::ṇ


;; Glyph: 'Ṍ' Descr: LATIN CAPITAL LETTER O WITH TILDE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\'O::^x8{Enter}1e4c{Enter}

#HotIf WinActive("i)Gedit")
::\~\'O::^+u1e4c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\'O::Ṍ


;; Glyph: 'Ṍ' Descr: LATIN CAPITAL LETTER O WITH TILDE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\'{O}::^x8{Enter}1e4c{Enter}

#HotIf WinActive("i)Gedit")
::\~\'{O}::^+u1e4c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\'{O}::Ṍ


;; Glyph: 'ṍ' Descr: LATIN SMALL LETTER O WITH TILDE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\'o::^x8{Enter}1e4d{Enter}

#HotIf WinActive("i)Gedit")
::\~\'o::^+u1e4d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\'o::ṍ


;; Glyph: 'ṍ' Descr: LATIN SMALL LETTER O WITH TILDE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\'{o}::^x8{Enter}1e4d{Enter}

#HotIf WinActive("i)Gedit")
::\~\'{o}::^+u1e4d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\'{o}::ṍ


;; Glyph: 'Ṏ' Descr: LATIN CAPITAL LETTER O WITH TILDE AND DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\"O::^x8{Enter}1e4e{Enter}

#HotIf WinActive("i)Gedit")
::\~\"O::^+u1e4e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\"O::Ṏ


;; Glyph: 'Ṏ' Descr: LATIN CAPITAL LETTER O WITH TILDE AND DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\"{O}::^x8{Enter}1e4e{Enter}

#HotIf WinActive("i)Gedit")
::\~\"{O}::^+u1e4e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\"{O}::Ṏ


;; Glyph: 'ṏ' Descr: LATIN SMALL LETTER O WITH TILDE AND DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\"o::^x8{Enter}1e4f{Enter}

#HotIf WinActive("i)Gedit")
::\~\"o::^+u1e4f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\"o::ṏ


;; Glyph: 'ṏ' Descr: LATIN SMALL LETTER O WITH TILDE AND DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\"{o}::^x8{Enter}1e4f{Enter}

#HotIf WinActive("i)Gedit")
::\~\"{o}::^+u1e4f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\"{o}::ṏ


;; Glyph: 'Ṑ' Descr: LATIN CAPITAL LETTER O WITH MACRON AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\``O::^x8{Enter}1e50{Enter}

#HotIf WinActive("i)Gedit")
::\=\``O::^+u1e50{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\``O::Ṑ


;; Glyph: 'Ṑ' Descr: LATIN CAPITAL LETTER O WITH MACRON AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\``{O}::^x8{Enter}1e50{Enter}

#HotIf WinActive("i)Gedit")
::\=\``{O}::^+u1e50{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\``{O}::Ṑ


;; Glyph: 'ṑ' Descr: LATIN SMALL LETTER O WITH MACRON AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\``o::^x8{Enter}1e51{Enter}

#HotIf WinActive("i)Gedit")
::\=\``o::^+u1e51{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\``o::ṑ


;; Glyph: 'ṑ' Descr: LATIN SMALL LETTER O WITH MACRON AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\``{o}::^x8{Enter}1e51{Enter}

#HotIf WinActive("i)Gedit")
::\=\``{o}::^+u1e51{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\``{o}::ṑ


;; Glyph: 'Ṓ' Descr: LATIN CAPITAL LETTER O WITH MACRON AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\'O::^x8{Enter}1e52{Enter}

#HotIf WinActive("i)Gedit")
::\=\'O::^+u1e52{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\'O::Ṓ


;; Glyph: 'Ṓ' Descr: LATIN CAPITAL LETTER O WITH MACRON AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\'{O}::^x8{Enter}1e52{Enter}

#HotIf WinActive("i)Gedit")
::\=\'{O}::^+u1e52{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\'{O}::Ṓ


;; Glyph: 'ṓ' Descr: LATIN SMALL LETTER O WITH MACRON AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\'o::^x8{Enter}1e53{Enter}

#HotIf WinActive("i)Gedit")
::\=\'o::^+u1e53{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\'o::ṓ


;; Glyph: 'ṓ' Descr: LATIN SMALL LETTER O WITH MACRON AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\'{o}::^x8{Enter}1e53{Enter}

#HotIf WinActive("i)Gedit")
::\=\'{o}::^+u1e53{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\'{o}::ṓ


;; Glyph: 'Ṕ' Descr: LATIN CAPITAL LETTER P WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'P::^x8{Enter}1e54{Enter}

#HotIf WinActive("i)Gedit")
::\'P::^+u1e54{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'P::Ṕ


;; Glyph: 'Ṕ' Descr: LATIN CAPITAL LETTER P WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{P}::^x8{Enter}1e54{Enter}

#HotIf WinActive("i)Gedit")
::\'{P}::^+u1e54{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{P}::Ṕ


;; Glyph: 'ṕ' Descr: LATIN SMALL LETTER P WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'p::^x8{Enter}1e55{Enter}

#HotIf WinActive("i)Gedit")
::\'p::^+u1e55{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'p::ṕ


;; Glyph: 'ṕ' Descr: LATIN SMALL LETTER P WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{p}::^x8{Enter}1e55{Enter}

#HotIf WinActive("i)Gedit")
::\'{p}::^+u1e55{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{p}::ṕ


;; Glyph: 'Ṗ' Descr: LATIN CAPITAL LETTER P WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.P::^x8{Enter}1e56{Enter}

#HotIf WinActive("i)Gedit")
::\.P::^+u1e56{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.P::Ṗ


;; Glyph: 'Ṗ' Descr: LATIN CAPITAL LETTER P WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{P}::^x8{Enter}1e56{Enter}

#HotIf WinActive("i)Gedit")
::\.{P}::^+u1e56{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{P}::Ṗ


;; Glyph: 'ṗ' Descr: LATIN SMALL LETTER P WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.p::^x8{Enter}1e57{Enter}

#HotIf WinActive("i)Gedit")
::\.p::^+u1e57{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.p::ṗ


;; Glyph: 'ṗ' Descr: LATIN SMALL LETTER P WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{p}::^x8{Enter}1e57{Enter}

#HotIf WinActive("i)Gedit")
::\.{p}::^+u1e57{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{p}::ṗ


;; Glyph: 'Ṙ' Descr: LATIN CAPITAL LETTER R WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.R::^x8{Enter}1e58{Enter}

#HotIf WinActive("i)Gedit")
::\.R::^+u1e58{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.R::Ṙ


;; Glyph: 'Ṙ' Descr: LATIN CAPITAL LETTER R WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{R}::^x8{Enter}1e58{Enter}

#HotIf WinActive("i)Gedit")
::\.{R}::^+u1e58{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{R}::Ṙ


;; Glyph: 'ṙ' Descr: LATIN SMALL LETTER R WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.r::^x8{Enter}1e59{Enter}

#HotIf WinActive("i)Gedit")
::\.r::^+u1e59{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.r::ṙ


;; Glyph: 'ṙ' Descr: LATIN SMALL LETTER R WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{r}::^x8{Enter}1e59{Enter}

#HotIf WinActive("i)Gedit")
::\.{r}::^+u1e59{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{r}::ṙ

;; Glyph: 'q̇' Descr: LATIN SMALL LETTER Q WITH COMBINING DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.q::^x8{Enter}71{Enter}^x8{Enter}307{Enter}

#HotIf WinActive("i)Gedit")
::\.q::^+u71{Enter}^+u307{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.q::q̇

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{q}::^x8{Enter}71{Enter}^x8{Enter}307{Enter}

#HotIf WinActive("i)Gedit")
::\.{q}::^+u71{Enter}^+u307{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{q}::q̇

;; Glyph: 'Ṛ' Descr: LATIN CAPITAL LETTER R WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{R}::^x8{Enter}1e5a{Enter}

#HotIf WinActive("i)Gedit")
::\d{R}::^+u1e5a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{R}::Ṛ


;; Glyph: 'ṛ' Descr: LATIN SMALL LETTER R WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{r}::^x8{Enter}1e5b{Enter}

#HotIf WinActive("i)Gedit")
::\d{r}::^+u1e5b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{r}::ṛ


;; Glyph: 'Ṝ' Descr: LATIN CAPITAL LETTER R WITH DOT BELOW AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d\=R::^x8{Enter}1e5c{Enter}

#HotIf WinActive("i)Gedit")
::\d\=R::^+u1e5c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d\=R::Ṝ


;; Glyph: 'Ṝ' Descr: LATIN CAPITAL LETTER R WITH DOT BELOW AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d\={R}::^x8{Enter}1e5c{Enter}

#HotIf WinActive("i)Gedit")
::\d\={R}::^+u1e5c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d\={R}::Ṝ


;; Glyph: 'ṝ' Descr: LATIN SMALL LETTER R WITH DOT BELOW AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d\=r::^x8{Enter}1e5d{Enter}

#HotIf WinActive("i)Gedit")
::\d\=r::^+u1e5d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d\=r::ṝ


;; Glyph: 'ṝ' Descr: LATIN SMALL LETTER R WITH DOT BELOW AND MACRON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d\={r}::^x8{Enter}1e5d{Enter}

#HotIf WinActive("i)Gedit")
::\d\={r}::^+u1e5d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d\={r}::ṝ


;; Glyph: 'Ṡ' Descr: LATIN CAPITAL LETTER S WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.S::^x8{Enter}1e60{Enter}

#HotIf WinActive("i)Gedit")
::\.S::^+u1e60{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.S::Ṡ


;; Glyph: 'Ṡ' Descr: LATIN CAPITAL LETTER S WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{S}::^x8{Enter}1e60{Enter}

#HotIf WinActive("i)Gedit")
::\.{S}::^+u1e60{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{S}::Ṡ


;; Glyph: 'ṡ' Descr: LATIN SMALL LETTER S WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.s::^x8{Enter}1e61{Enter}

#HotIf WinActive("i)Gedit")
::\.s::^+u1e61{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.s::ṡ


;; Glyph: 'ṡ' Descr: LATIN SMALL LETTER S WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{s}::^x8{Enter}1e61{Enter}

#HotIf WinActive("i)Gedit")
::\.{s}::^+u1e61{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{s}::ṡ


;; Glyph: 'Ṣ' Descr: LATIN CAPITAL LETTER S WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{S}::^x8{Enter}1e62{Enter}

#HotIf WinActive("i)Gedit")
::\d{S}::^+u1e62{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{S}::Ṣ


;; Glyph: 'ṣ' Descr: LATIN SMALL LETTER S WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{s}::^x8{Enter}1e63{Enter}

#HotIf WinActive("i)Gedit")
::\d{s}::^+u1e63{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{s}::ṣ


;; Glyph: 'Ṥ' Descr: LATIN CAPITAL LETTER S WITH ACUTE AND DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'\.S::^x8{Enter}1e64{Enter}

#HotIf WinActive("i)Gedit")
::\'\.S::^+u1e64{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'\.S::Ṥ


;; Glyph: 'Ṥ' Descr: LATIN CAPITAL LETTER S WITH ACUTE AND DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'\.{S}::^x8{Enter}1e64{Enter}

#HotIf WinActive("i)Gedit")
::\'\.{S}::^+u1e64{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'\.{S}::Ṥ


;; Glyph: 'ṥ' Descr: LATIN SMALL LETTER S WITH ACUTE AND DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'\.s::^x8{Enter}1e65{Enter}

#HotIf WinActive("i)Gedit")
::\'\.s::^+u1e65{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'\.s::ṥ


;; Glyph: 'ṥ' Descr: LATIN SMALL LETTER S WITH ACUTE AND DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'\.{s}::^x8{Enter}1e65{Enter}

#HotIf WinActive("i)Gedit")
::\'\.{s}::^+u1e65{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'\.{s}::ṥ


;; Glyph: 'Ṧ' Descr: LATIN CAPITAL LETTER S WITH CARON AND DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v\.S::^x8{Enter}1e66{Enter}

#HotIf WinActive("i)Gedit")
::\v\.S::^+u1e66{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v\.S::Ṧ


;; Glyph: 'Ṧ' Descr: LATIN CAPITAL LETTER S WITH CARON AND DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v\.{S}::^x8{Enter}1e66{Enter}

#HotIf WinActive("i)Gedit")
::\v\.{S}::^+u1e66{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v\.{S}::Ṧ


;; Glyph: 'ṧ' Descr: LATIN SMALL LETTER S WITH CARON AND DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v\.s::^x8{Enter}1e67{Enter}

#HotIf WinActive("i)Gedit")
::\v\.s::^+u1e67{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v\.s::ṧ


;; Glyph: 'ṧ' Descr: LATIN SMALL LETTER S WITH CARON AND DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\v\.{s}::^x8{Enter}1e67{Enter}

#HotIf WinActive("i)Gedit")
::\v\.{s}::^+u1e67{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\v\.{s}::ṧ


;; Glyph: 'Ṩ' Descr: LATIN CAPITAL LETTER S WITH DOT BELOW AND DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d\.S::^x8{Enter}1e68{Enter}

#HotIf WinActive("i)Gedit")
::\d\.S::^+u1e68{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d\.S::Ṩ


;; Glyph: 'Ṩ' Descr: LATIN CAPITAL LETTER S WITH DOT BELOW AND DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d\.{S}::^x8{Enter}1e68{Enter}

#HotIf WinActive("i)Gedit")
::\d\.{S}::^+u1e68{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d\.{S}::Ṩ


;; Glyph: 'ṩ' Descr: LATIN SMALL LETTER S WITH DOT BELOW AND DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d\.s::^x8{Enter}1e69{Enter}

#HotIf WinActive("i)Gedit")
::\d\.s::^+u1e69{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d\.s::ṩ


;; Glyph: 'ṩ' Descr: LATIN SMALL LETTER S WITH DOT BELOW AND DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d\.{s}::^x8{Enter}1e69{Enter}

#HotIf WinActive("i)Gedit")
::\d\.{s}::^+u1e69{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d\.{s}::ṩ


;; Glyph: 'Ṫ' Descr: LATIN CAPITAL LETTER T WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.T::^x8{Enter}1e6a{Enter}

#HotIf WinActive("i)Gedit")
::\.T::^+u1e6a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.T::Ṫ


;; Glyph: 'Ṫ' Descr: LATIN CAPITAL LETTER T WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{T}::^x8{Enter}1e6a{Enter}

#HotIf WinActive("i)Gedit")
::\.{T}::^+u1e6a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{T}::Ṫ


;; Glyph: 'ṫ' Descr: LATIN SMALL LETTER T WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.t::^x8{Enter}1e6b{Enter}

#HotIf WinActive("i)Gedit")
::\.t::^+u1e6b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.t::ṫ


;; Glyph: 'ṫ' Descr: LATIN SMALL LETTER T WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{t}::^x8{Enter}1e6b{Enter}

#HotIf WinActive("i)Gedit")
::\.{t}::^+u1e6b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{t}::ṫ


;; Glyph: 'Ṭ' Descr: LATIN CAPITAL LETTER T WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{T}::^x8{Enter}1e6c{Enter}

#HotIf WinActive("i)Gedit")
::\d{T}::^+u1e6c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{T}::Ṭ


;; Glyph: 'ṭ' Descr: LATIN SMALL LETTER T WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{t}::^x8{Enter}1e6d{Enter}

#HotIf WinActive("i)Gedit")
::\d{t}::^+u1e6d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{t}::ṭ


;; Glyph: 'Ṹ' Descr: LATIN CAPITAL LETTER U WITH TILDE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\'U::^x8{Enter}1e78{Enter}

#HotIf WinActive("i)Gedit")
::\~\'U::^+u1e78{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\'U::Ṹ


;; Glyph: 'Ṹ' Descr: LATIN CAPITAL LETTER U WITH TILDE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\'{U}::^x8{Enter}1e78{Enter}

#HotIf WinActive("i)Gedit")
::\~\'{U}::^+u1e78{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\'{U}::Ṹ


;; Glyph: 'ṹ' Descr: LATIN SMALL LETTER U WITH TILDE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\'u::^x8{Enter}1e79{Enter}

#HotIf WinActive("i)Gedit")
::\~\'u::^+u1e79{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\'u::ṹ


;; Glyph: 'ṹ' Descr: LATIN SMALL LETTER U WITH TILDE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~\'{u}::^x8{Enter}1e79{Enter}

#HotIf WinActive("i)Gedit")
::\~\'{u}::^+u1e79{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~\'{u}::ṹ


;; Glyph: 'Ṻ' Descr: LATIN CAPITAL LETTER U WITH MACRON AND DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\"U::^x8{Enter}1e7a{Enter}

#HotIf WinActive("i)Gedit")
::\=\"U::^+u1e7a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\"U::Ṻ


;; Glyph: 'Ṻ' Descr: LATIN CAPITAL LETTER U WITH MACRON AND DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\"{U}::^x8{Enter}1e7a{Enter}

#HotIf WinActive("i)Gedit")
::\=\"{U}::^+u1e7a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\"{U}::Ṻ


;; Glyph: 'ṻ' Descr: LATIN SMALL LETTER U WITH MACRON AND DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\"u::^x8{Enter}1e7b{Enter}

#HotIf WinActive("i)Gedit")
::\=\"u::^+u1e7b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\"u::ṻ


;; Glyph: 'ṻ' Descr: LATIN SMALL LETTER U WITH MACRON AND DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\=\"{u}::^x8{Enter}1e7b{Enter}

#HotIf WinActive("i)Gedit")
::\=\"{u}::^+u1e7b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\=\"{u}::ṻ


;; Glyph: 'Ṽ' Descr: LATIN CAPITAL LETTER V WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~V::^x8{Enter}1e7c{Enter}

#HotIf WinActive("i)Gedit")
::\~V::^+u1e7c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~V::Ṽ


;; Glyph: 'Ṽ' Descr: LATIN CAPITAL LETTER V WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{V}::^x8{Enter}1e7c{Enter}

#HotIf WinActive("i)Gedit")
::\~{V}::^+u1e7c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{V}::Ṽ


;; Glyph: 'ṽ' Descr: LATIN SMALL LETTER V WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~v::^x8{Enter}1e7d{Enter}

#HotIf WinActive("i)Gedit")
::\~v::^+u1e7d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~v::ṽ


;; Glyph: 'ṽ' Descr: LATIN SMALL LETTER V WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{v}::^x8{Enter}1e7d{Enter}

#HotIf WinActive("i)Gedit")
::\~{v}::^+u1e7d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{v}::ṽ


;; Glyph: 'Ṿ' Descr: LATIN CAPITAL LETTER V WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{V}::^x8{Enter}1e7e{Enter}

#HotIf WinActive("i)Gedit")
::\d{V}::^+u1e7e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{V}::Ṿ


;; Glyph: 'ṿ' Descr: LATIN SMALL LETTER V WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{v}::^x8{Enter}1e7f{Enter}

#HotIf WinActive("i)Gedit")
::\d{v}::^+u1e7f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{v}::ṿ


;; Glyph: 'Ẁ' Descr: LATIN CAPITAL LETTER W WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``W::^x8{Enter}1e80{Enter}

#HotIf WinActive("i)Gedit")
::\``W::^+u1e80{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``W::Ẁ


;; Glyph: 'Ẁ' Descr: LATIN CAPITAL LETTER W WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{W}::^x8{Enter}1e80{Enter}

#HotIf WinActive("i)Gedit")
::\``{W}::^+u1e80{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{W}::Ẁ


;; Glyph: 'ẁ' Descr: LATIN SMALL LETTER W WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``w::^x8{Enter}1e81{Enter}

#HotIf WinActive("i)Gedit")
::\``w::^+u1e81{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``w::ẁ


;; Glyph: 'ẁ' Descr: LATIN SMALL LETTER W WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{w}::^x8{Enter}1e81{Enter}

#HotIf WinActive("i)Gedit")
::\``{w}::^+u1e81{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{w}::ẁ


;; Glyph: 'Ẃ' Descr: LATIN CAPITAL LETTER W WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'W::^x8{Enter}1e82{Enter}

#HotIf WinActive("i)Gedit")
::\'W::^+u1e82{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'W::Ẃ


;; Glyph: 'Ẃ' Descr: LATIN CAPITAL LETTER W WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{W}::^x8{Enter}1e82{Enter}

#HotIf WinActive("i)Gedit")
::\'{W}::^+u1e82{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{W}::Ẃ


;; Glyph: 'ẃ' Descr: LATIN SMALL LETTER W WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'w::^x8{Enter}1e83{Enter}

#HotIf WinActive("i)Gedit")
::\'w::^+u1e83{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'w::ẃ


;; Glyph: 'ẃ' Descr: LATIN SMALL LETTER W WITH ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\'{w}::^x8{Enter}1e83{Enter}

#HotIf WinActive("i)Gedit")
::\'{w}::^+u1e83{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\'{w}::ẃ


;; Glyph: 'Ẅ' Descr: LATIN CAPITAL LETTER W WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"W::^x8{Enter}1e84{Enter}

#HotIf WinActive("i)Gedit")
::\"W::^+u1e84{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"W::Ẅ


;; Glyph: 'Ẅ' Descr: LATIN CAPITAL LETTER W WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{W}::^x8{Enter}1e84{Enter}

#HotIf WinActive("i)Gedit")
::\"{W}::^+u1e84{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{W}::Ẅ


;; Glyph: 'ẅ' Descr: LATIN SMALL LETTER W WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"w::^x8{Enter}1e85{Enter}

#HotIf WinActive("i)Gedit")
::\"w::^+u1e85{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"w::ẅ


;; Glyph: 'ẅ' Descr: LATIN SMALL LETTER W WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{w}::^x8{Enter}1e85{Enter}

#HotIf WinActive("i)Gedit")
::\"{w}::^+u1e85{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{w}::ẅ


;; Glyph: 'Ẇ' Descr: LATIN CAPITAL LETTER W WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.W::^x8{Enter}1e86{Enter}

#HotIf WinActive("i)Gedit")
::\.W::^+u1e86{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.W::Ẇ


;; Glyph: 'Ẇ' Descr: LATIN CAPITAL LETTER W WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{W}::^x8{Enter}1e86{Enter}

#HotIf WinActive("i)Gedit")
::\.{W}::^+u1e86{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{W}::Ẇ


;; Glyph: 'ẇ' Descr: LATIN SMALL LETTER W WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.w::^x8{Enter}1e87{Enter}

#HotIf WinActive("i)Gedit")
::\.w::^+u1e87{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.w::ẇ


;; Glyph: 'ẇ' Descr: LATIN SMALL LETTER W WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{w}::^x8{Enter}1e87{Enter}

#HotIf WinActive("i)Gedit")
::\.{w}::^+u1e87{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{w}::ẇ


;; Glyph: 'Ẉ' Descr: LATIN CAPITAL LETTER W WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{W}::^x8{Enter}1e88{Enter}

#HotIf WinActive("i)Gedit")
::\d{W}::^+u1e88{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{W}::Ẉ


;; Glyph: 'ẉ' Descr: LATIN SMALL LETTER W WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{w}::^x8{Enter}1e89{Enter}

#HotIf WinActive("i)Gedit")
::\d{w}::^+u1e89{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{w}::ẉ


;; Glyph: 'Ẋ' Descr: LATIN CAPITAL LETTER X WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.X::^x8{Enter}1e8a{Enter}

#HotIf WinActive("i)Gedit")
::\.X::^+u1e8a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.X::Ẋ


;; Glyph: 'Ẋ' Descr: LATIN CAPITAL LETTER X WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{X}::^x8{Enter}1e8a{Enter}

#HotIf WinActive("i)Gedit")
::\.{X}::^+u1e8a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{X}::Ẋ


;; Glyph: 'ẋ' Descr: LATIN SMALL LETTER X WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.x::^x8{Enter}1e8b{Enter}

#HotIf WinActive("i)Gedit")
::\.x::^+u1e8b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.x::ẋ


;; Glyph: 'ẋ' Descr: LATIN SMALL LETTER X WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{x}::^x8{Enter}1e8b{Enter}

#HotIf WinActive("i)Gedit")
::\.{x}::^+u1e8b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{x}::ẋ


;; Glyph: 'Ẍ' Descr: LATIN CAPITAL LETTER X WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"X::^x8{Enter}1e8c{Enter}

#HotIf WinActive("i)Gedit")
::\"X::^+u1e8c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"X::Ẍ


;; Glyph: 'Ẍ' Descr: LATIN CAPITAL LETTER X WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{X}::^x8{Enter}1e8c{Enter}

#HotIf WinActive("i)Gedit")
::\"{X}::^+u1e8c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{X}::Ẍ


;; Glyph: 'ẍ' Descr: LATIN SMALL LETTER X WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"x::^x8{Enter}1e8d{Enter}

#HotIf WinActive("i)Gedit")
::\"x::^+u1e8d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"x::ẍ


;; Glyph: 'ẍ' Descr: LATIN SMALL LETTER X WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{x}::^x8{Enter}1e8d{Enter}

#HotIf WinActive("i)Gedit")
::\"{x}::^+u1e8d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{x}::ẍ


;; Glyph: 'Ẏ' Descr: LATIN CAPITAL LETTER Y WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.Y::^x8{Enter}1e8e{Enter}

#HotIf WinActive("i)Gedit")
::\.Y::^+u1e8e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.Y::Ẏ


;; Glyph: 'Ẏ' Descr: LATIN CAPITAL LETTER Y WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{Y}::^x8{Enter}1e8e{Enter}

#HotIf WinActive("i)Gedit")
::\.{Y}::^+u1e8e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{Y}::Ẏ


;; Glyph: 'ẏ' Descr: LATIN SMALL LETTER Y WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.y::^x8{Enter}1e8f{Enter}

#HotIf WinActive("i)Gedit")
::\.y::^+u1e8f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.y::ẏ


;; Glyph: 'ẏ' Descr: LATIN SMALL LETTER Y WITH DOT ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\.{y}::^x8{Enter}1e8f{Enter}

#HotIf WinActive("i)Gedit")
::\.{y}::^+u1e8f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\.{y}::ẏ


;; Glyph: 'Ẑ' Descr: LATIN CAPITAL LETTER Z WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^Z::^x8{Enter}1e90{Enter}

#HotIf WinActive("i)Gedit")
::\^Z::^+u1e90{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^Z::Ẑ


;; Glyph: 'Ẑ' Descr: LATIN CAPITAL LETTER Z WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{Z}::^x8{Enter}1e90{Enter}

#HotIf WinActive("i)Gedit")
::\^{Z}::^+u1e90{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{Z}::Ẑ


;; Glyph: 'ẑ' Descr: LATIN SMALL LETTER Z WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^z::^x8{Enter}1e91{Enter}

#HotIf WinActive("i)Gedit")
::\^z::^+u1e91{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^z::ẑ


;; Glyph: 'ẑ' Descr: LATIN SMALL LETTER Z WITH CIRCUMFLEX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^{z}::^x8{Enter}1e91{Enter}

#HotIf WinActive("i)Gedit")
::\^{z}::^+u1e91{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^{z}::ẑ


;; Glyph: 'Ẓ' Descr: LATIN CAPITAL LETTER Z WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{Z}::^x8{Enter}1e92{Enter}

#HotIf WinActive("i)Gedit")
::\d{Z}::^+u1e92{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{Z}::Ẓ


;; Glyph: 'ẓ' Descr: LATIN SMALL LETTER Z WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{z}::^x8{Enter}1e93{Enter}

#HotIf WinActive("i)Gedit")
::\d{z}::^+u1e93{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{z}::ẓ


;; Glyph: 'ẗ' Descr: LATIN SMALL LETTER T WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"t::^x8{Enter}1e97{Enter}

#HotIf WinActive("i)Gedit")
::\"t::^+u1e97{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"t::ẗ


;; Glyph: 'ẗ' Descr: LATIN SMALL LETTER T WITH DIAERESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"{t}::^x8{Enter}1e97{Enter}

#HotIf WinActive("i)Gedit")
::\"{t}::^+u1e97{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"{t}::ẗ


;; Glyph: 'Ạ' Descr: LATIN CAPITAL LETTER A WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{A}::^x8{Enter}1ea0{Enter}

#HotIf WinActive("i)Gedit")
::\d{A}::^+u1ea0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{A}::Ạ


;; Glyph: 'ạ' Descr: LATIN SMALL LETTER A WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{a}::^x8{Enter}1ea1{Enter}

#HotIf WinActive("i)Gedit")
::\d{a}::^+u1ea1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{a}::ạ


;; Glyph: 'Ấ' Descr: LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\'A::^x8{Enter}1ea4{Enter}

#HotIf WinActive("i)Gedit")
::\^\'A::^+u1ea4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\'A::Ấ


;; Glyph: 'Ấ' Descr: LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\'{A}::^x8{Enter}1ea4{Enter}

#HotIf WinActive("i)Gedit")
::\^\'{A}::^+u1ea4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\'{A}::Ấ


;; Glyph: 'ấ' Descr: LATIN SMALL LETTER A WITH CIRCUMFLEX AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\'a::^x8{Enter}1ea5{Enter}

#HotIf WinActive("i)Gedit")
::\^\'a::^+u1ea5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\'a::ấ


;; Glyph: 'ấ' Descr: LATIN SMALL LETTER A WITH CIRCUMFLEX AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\'{a}::^x8{Enter}1ea5{Enter}

#HotIf WinActive("i)Gedit")
::\^\'{a}::^+u1ea5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\'{a}::ấ


;; Glyph: 'Ầ' Descr: LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\``A::^x8{Enter}1ea6{Enter}

#HotIf WinActive("i)Gedit")
::\^\``A::^+u1ea6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\``A::Ầ


;; Glyph: 'Ầ' Descr: LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\``{A}::^x8{Enter}1ea6{Enter}

#HotIf WinActive("i)Gedit")
::\^\``{A}::^+u1ea6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\``{A}::Ầ


;; Glyph: 'ầ' Descr: LATIN SMALL LETTER A WITH CIRCUMFLEX AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\``a::^x8{Enter}1ea7{Enter}

#HotIf WinActive("i)Gedit")
::\^\``a::^+u1ea7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\``a::ầ


;; Glyph: 'ầ' Descr: LATIN SMALL LETTER A WITH CIRCUMFLEX AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\``{a}::^x8{Enter}1ea7{Enter}

#HotIf WinActive("i)Gedit")
::\^\``{a}::^+u1ea7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\``{a}::ầ


;; Glyph: 'Ẫ' Descr: LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\~A::^x8{Enter}1eaa{Enter}

#HotIf WinActive("i)Gedit")
::\^\~A::^+u1eaa{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\~A::Ẫ


;; Glyph: 'Ẫ' Descr: LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\~{A}::^x8{Enter}1eaa{Enter}

#HotIf WinActive("i)Gedit")
::\^\~{A}::^+u1eaa{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\~{A}::Ẫ


;; Glyph: 'ẫ' Descr: LATIN SMALL LETTER A WITH CIRCUMFLEX AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\~a::^x8{Enter}1eab{Enter}

#HotIf WinActive("i)Gedit")
::\^\~a::^+u1eab{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\~a::ẫ


;; Glyph: 'ẫ' Descr: LATIN SMALL LETTER A WITH CIRCUMFLEX AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\~{a}::^x8{Enter}1eab{Enter}

#HotIf WinActive("i)Gedit")
::\^\~{a}::^+u1eab{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\~{a}::ẫ


;; Glyph: 'Ậ' Descr: LATIN CAPITAL LETTER A WITH CIRCUMFLEX AND DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\d{A}::^x8{Enter}1eac{Enter}

#HotIf WinActive("i)Gedit")
::\^\d{A}::^+u1eac{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\d{A}::Ậ


;; Glyph: 'ậ' Descr: LATIN SMALL LETTER A WITH CIRCUMFLEX AND DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\d{a}::^x8{Enter}1ead{Enter}

#HotIf WinActive("i)Gedit")
::\^\d{a}::^+u1ead{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\d{a}::ậ


;; Glyph: 'Ắ' Descr: LATIN CAPITAL LETTER A WITH BREVE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\'A::^x8{Enter}1eae{Enter}

#HotIf WinActive("i)Gedit")
::\u\'A::^+u1eae{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\'A::Ắ


;; Glyph: 'Ắ' Descr: LATIN CAPITAL LETTER A WITH BREVE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\'{A}::^x8{Enter}1eae{Enter}

#HotIf WinActive("i)Gedit")
::\u\'{A}::^+u1eae{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\'{A}::Ắ


;; Glyph: 'ắ' Descr: LATIN SMALL LETTER A WITH BREVE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\'a::^x8{Enter}1eaf{Enter}

#HotIf WinActive("i)Gedit")
::\u\'a::^+u1eaf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\'a::ắ


;; Glyph: 'ắ' Descr: LATIN SMALL LETTER A WITH BREVE AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\'{a}::^x8{Enter}1eaf{Enter}

#HotIf WinActive("i)Gedit")
::\u\'{a}::^+u1eaf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\'{a}::ắ


;; Glyph: 'Ằ' Descr: LATIN CAPITAL LETTER A WITH BREVE AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\``A::^x8{Enter}1eb0{Enter}

#HotIf WinActive("i)Gedit")
::\u\``A::^+u1eb0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\``A::Ằ


;; Glyph: 'Ằ' Descr: LATIN CAPITAL LETTER A WITH BREVE AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\``{A}::^x8{Enter}1eb0{Enter}

#HotIf WinActive("i)Gedit")
::\u\``{A}::^+u1eb0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\``{A}::Ằ


;; Glyph: 'ằ' Descr: LATIN SMALL LETTER A WITH BREVE AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\``a::^x8{Enter}1eb1{Enter}

#HotIf WinActive("i)Gedit")
::\u\``a::^+u1eb1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\``a::ằ


;; Glyph: 'ằ' Descr: LATIN SMALL LETTER A WITH BREVE AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\``{a}::^x8{Enter}1eb1{Enter}

#HotIf WinActive("i)Gedit")
::\u\``{a}::^+u1eb1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\``{a}::ằ


;; Glyph: 'Ẵ' Descr: LATIN CAPITAL LETTER A WITH BREVE AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\~A::^x8{Enter}1eb4{Enter}

#HotIf WinActive("i)Gedit")
::\u\~A::^+u1eb4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\~A::Ẵ


;; Glyph: 'Ẵ' Descr: LATIN CAPITAL LETTER A WITH BREVE AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\~{A}::^x8{Enter}1eb4{Enter}

#HotIf WinActive("i)Gedit")
::\u\~{A}::^+u1eb4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\~{A}::Ẵ


;; Glyph: 'ẵ' Descr: LATIN SMALL LETTER A WITH BREVE AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\~a::^x8{Enter}1eb5{Enter}

#HotIf WinActive("i)Gedit")
::\u\~a::^+u1eb5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\~a::ẵ


;; Glyph: 'ẵ' Descr: LATIN SMALL LETTER A WITH BREVE AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\~{a}::^x8{Enter}1eb5{Enter}

#HotIf WinActive("i)Gedit")
::\u\~{a}::^+u1eb5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\~{a}::ẵ


;; Glyph: 'Ặ' Descr: LATIN CAPITAL LETTER A WITH BREVE AND DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\d{A}::^x8{Enter}1eb6{Enter}

#HotIf WinActive("i)Gedit")
::\u\d{A}::^+u1eb6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\d{A}::Ặ


;; Glyph: 'ặ' Descr: LATIN SMALL LETTER A WITH BREVE AND DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\u\d{a}::^x8{Enter}1eb7{Enter}

#HotIf WinActive("i)Gedit")
::\u\d{a}::^+u1eb7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\u\d{a}::ặ


;; Glyph: 'Ẹ' Descr: LATIN CAPITAL LETTER E WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{E}::^x8{Enter}1eb8{Enter}

#HotIf WinActive("i)Gedit")
::\d{E}::^+u1eb8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{E}::Ẹ


;; Glyph: 'ẹ' Descr: LATIN SMALL LETTER E WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{e}::^x8{Enter}1eb9{Enter}

#HotIf WinActive("i)Gedit")
::\d{e}::^+u1eb9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{e}::ẹ


;; Glyph: 'Ẽ' Descr: LATIN CAPITAL LETTER E WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~E::^x8{Enter}1ebc{Enter}

#HotIf WinActive("i)Gedit")
::\~E::^+u1ebc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~E::Ẽ


;; Glyph: 'Ẽ' Descr: LATIN CAPITAL LETTER E WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{E}::^x8{Enter}1ebc{Enter}

#HotIf WinActive("i)Gedit")
::\~{E}::^+u1ebc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{E}::Ẽ


;; Glyph: 'ẽ' Descr: LATIN SMALL LETTER E WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~e::^x8{Enter}1ebd{Enter}

#HotIf WinActive("i)Gedit")
::\~e::^+u1ebd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~e::ẽ


;; Glyph: 'ẽ' Descr: LATIN SMALL LETTER E WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{e}::^x8{Enter}1ebd{Enter}

#HotIf WinActive("i)Gedit")
::\~{e}::^+u1ebd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{e}::ẽ


;; Glyph: 'Ế' Descr: LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\'E::^x8{Enter}1ebe{Enter}

#HotIf WinActive("i)Gedit")
::\^\'E::^+u1ebe{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\'E::Ế


;; Glyph: 'Ế' Descr: LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\'{E}::^x8{Enter}1ebe{Enter}

#HotIf WinActive("i)Gedit")
::\^\'{E}::^+u1ebe{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\'{E}::Ế


;; Glyph: 'ế' Descr: LATIN SMALL LETTER E WITH CIRCUMFLEX AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\'e::^x8{Enter}1ebf{Enter}

#HotIf WinActive("i)Gedit")
::\^\'e::^+u1ebf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\'e::ế


;; Glyph: 'ế' Descr: LATIN SMALL LETTER E WITH CIRCUMFLEX AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\'{e}::^x8{Enter}1ebf{Enter}

#HotIf WinActive("i)Gedit")
::\^\'{e}::^+u1ebf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\'{e}::ế


;; Glyph: 'Ề' Descr: LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\``E::^x8{Enter}1ec0{Enter}

#HotIf WinActive("i)Gedit")
::\^\``E::^+u1ec0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\``E::Ề


;; Glyph: 'Ề' Descr: LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\``{E}::^x8{Enter}1ec0{Enter}

#HotIf WinActive("i)Gedit")
::\^\``{E}::^+u1ec0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\``{E}::Ề


;; Glyph: 'ề' Descr: LATIN SMALL LETTER E WITH CIRCUMFLEX AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\``e::^x8{Enter}1ec1{Enter}

#HotIf WinActive("i)Gedit")
::\^\``e::^+u1ec1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\``e::ề


;; Glyph: 'ề' Descr: LATIN SMALL LETTER E WITH CIRCUMFLEX AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\``{e}::^x8{Enter}1ec1{Enter}

#HotIf WinActive("i)Gedit")
::\^\``{e}::^+u1ec1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\``{e}::ề


;; Glyph: 'Ễ' Descr: LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\~E::^x8{Enter}1ec4{Enter}

#HotIf WinActive("i)Gedit")
::\^\~E::^+u1ec4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\~E::Ễ


;; Glyph: 'Ễ' Descr: LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\~{E}::^x8{Enter}1ec4{Enter}

#HotIf WinActive("i)Gedit")
::\^\~{E}::^+u1ec4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\~{E}::Ễ


;; Glyph: 'ễ' Descr: LATIN SMALL LETTER E WITH CIRCUMFLEX AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\~e::^x8{Enter}1ec5{Enter}

#HotIf WinActive("i)Gedit")
::\^\~e::^+u1ec5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\~e::ễ


;; Glyph: 'ễ' Descr: LATIN SMALL LETTER E WITH CIRCUMFLEX AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\~{e}::^x8{Enter}1ec5{Enter}

#HotIf WinActive("i)Gedit")
::\^\~{e}::^+u1ec5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\~{e}::ễ


;; Glyph: 'Ệ' Descr: LATIN CAPITAL LETTER E WITH CIRCUMFLEX AND DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\d{E}::^x8{Enter}1ec6{Enter}

#HotIf WinActive("i)Gedit")
::\^\d{E}::^+u1ec6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\d{E}::Ệ


;; Glyph: 'ệ' Descr: LATIN SMALL LETTER E WITH CIRCUMFLEX AND DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\d{e}::^x8{Enter}1ec7{Enter}

#HotIf WinActive("i)Gedit")
::\^\d{e}::^+u1ec7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\d{e}::ệ


;; Glyph: 'Ị' Descr: LATIN CAPITAL LETTER I WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{I}::^x8{Enter}1eca{Enter}

#HotIf WinActive("i)Gedit")
::\d{I}::^+u1eca{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{I}::Ị


;; Glyph: 'ị' Descr: LATIN SMALL LETTER I WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{i}::^x8{Enter}1ecb{Enter}

#HotIf WinActive("i)Gedit")
::\d{i}::^+u1ecb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{i}::ị


;; Glyph: 'Ọ' Descr: LATIN CAPITAL LETTER O WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{O}::^x8{Enter}1ecc{Enter}

#HotIf WinActive("i)Gedit")
::\d{O}::^+u1ecc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{O}::Ọ


;; Glyph: 'ọ' Descr: LATIN SMALL LETTER O WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{o}::^x8{Enter}1ecd{Enter}

#HotIf WinActive("i)Gedit")
::\d{o}::^+u1ecd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{o}::ọ


;; Glyph: 'Ố' Descr: LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\'O::^x8{Enter}1ed0{Enter}

#HotIf WinActive("i)Gedit")
::\^\'O::^+u1ed0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\'O::Ố


;; Glyph: 'Ố' Descr: LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\'{O}::^x8{Enter}1ed0{Enter}

#HotIf WinActive("i)Gedit")
::\^\'{O}::^+u1ed0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\'{O}::Ố


;; Glyph: 'ố' Descr: LATIN SMALL LETTER O WITH CIRCUMFLEX AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\'o::^x8{Enter}1ed1{Enter}

#HotIf WinActive("i)Gedit")
::\^\'o::^+u1ed1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\'o::ố


;; Glyph: 'ố' Descr: LATIN SMALL LETTER O WITH CIRCUMFLEX AND ACUTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\'{o}::^x8{Enter}1ed1{Enter}

#HotIf WinActive("i)Gedit")
::\^\'{o}::^+u1ed1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\'{o}::ố


;; Glyph: 'Ồ' Descr: LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\``O::^x8{Enter}1ed2{Enter}

#HotIf WinActive("i)Gedit")
::\^\``O::^+u1ed2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\``O::Ồ


;; Glyph: 'Ồ' Descr: LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\``{O}::^x8{Enter}1ed2{Enter}

#HotIf WinActive("i)Gedit")
::\^\``{O}::^+u1ed2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\``{O}::Ồ


;; Glyph: 'ồ' Descr: LATIN SMALL LETTER O WITH CIRCUMFLEX AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\``o::^x8{Enter}1ed3{Enter}

#HotIf WinActive("i)Gedit")
::\^\``o::^+u1ed3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\``o::ồ


;; Glyph: 'ồ' Descr: LATIN SMALL LETTER O WITH CIRCUMFLEX AND GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\``{o}::^x8{Enter}1ed3{Enter}

#HotIf WinActive("i)Gedit")
::\^\``{o}::^+u1ed3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\``{o}::ồ


;; Glyph: 'Ỗ' Descr: LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\~O::^x8{Enter}1ed6{Enter}

#HotIf WinActive("i)Gedit")
::\^\~O::^+u1ed6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\~O::Ỗ


;; Glyph: 'Ỗ' Descr: LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\~{O}::^x8{Enter}1ed6{Enter}

#HotIf WinActive("i)Gedit")
::\^\~{O}::^+u1ed6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\~{O}::Ỗ


;; Glyph: 'ỗ' Descr: LATIN SMALL LETTER O WITH CIRCUMFLEX AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\~o::^x8{Enter}1ed7{Enter}

#HotIf WinActive("i)Gedit")
::\^\~o::^+u1ed7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\~o::ỗ


;; Glyph: 'ỗ' Descr: LATIN SMALL LETTER O WITH CIRCUMFLEX AND TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\~{o}::^x8{Enter}1ed7{Enter}

#HotIf WinActive("i)Gedit")
::\^\~{o}::^+u1ed7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\~{o}::ỗ


;; Glyph: 'Ộ' Descr: LATIN CAPITAL LETTER O WITH CIRCUMFLEX AND DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\d{O}::^x8{Enter}1ed8{Enter}

#HotIf WinActive("i)Gedit")
::\^\d{O}::^+u1ed8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\d{O}::Ộ


;; Glyph: 'ộ' Descr: LATIN SMALL LETTER O WITH CIRCUMFLEX AND DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\^\d{o}::^x8{Enter}1ed9{Enter}

#HotIf WinActive("i)Gedit")
::\^\d{o}::^+u1ed9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\^\d{o}::ộ


;; Glyph: 'Ụ' Descr: LATIN CAPITAL LETTER U WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{U}::^x8{Enter}1ee4{Enter}

#HotIf WinActive("i)Gedit")
::\d{U}::^+u1ee4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{U}::Ụ


;; Glyph: 'ụ' Descr: LATIN SMALL LETTER U WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{u}::^x8{Enter}1ee5{Enter}

#HotIf WinActive("i)Gedit")
::\d{u}::^+u1ee5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{u}::ụ


;; Glyph: 'Ỳ' Descr: LATIN CAPITAL LETTER Y WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``Y::^x8{Enter}1ef2{Enter}

#HotIf WinActive("i)Gedit")
::\``Y::^+u1ef2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``Y::Ỳ


;; Glyph: 'Ỳ' Descr: LATIN CAPITAL LETTER Y WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{Y}::^x8{Enter}1ef2{Enter}

#HotIf WinActive("i)Gedit")
::\``{Y}::^+u1ef2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{Y}::Ỳ


;; Glyph: 'ỳ' Descr: LATIN SMALL LETTER Y WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``y::^x8{Enter}1ef3{Enter}

#HotIf WinActive("i)Gedit")
::\``y::^+u1ef3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``y::ỳ


;; Glyph: 'ỳ' Descr: LATIN SMALL LETTER Y WITH GRAVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\``{y}::^x8{Enter}1ef3{Enter}

#HotIf WinActive("i)Gedit")
::\``{y}::^+u1ef3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\``{y}::ỳ


;; Glyph: 'Ỵ' Descr: LATIN CAPITAL LETTER Y WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{Y}::^x8{Enter}1ef4{Enter}

#HotIf WinActive("i)Gedit")
::\d{Y}::^+u1ef4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{Y}::Ỵ


;; Glyph: 'ỵ' Descr: LATIN SMALL LETTER Y WITH DOT BELOW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\d{y}::^x8{Enter}1ef5{Enter}

#HotIf WinActive("i)Gedit")
::\d{y}::^+u1ef5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\d{y}::ỵ


;; Glyph: 'Ỹ' Descr: LATIN CAPITAL LETTER Y WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~Y::^x8{Enter}1ef8{Enter}

#HotIf WinActive("i)Gedit")
::\~Y::^+u1ef8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~Y::Ỹ


;; Glyph: 'Ỹ' Descr: LATIN CAPITAL LETTER Y WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{Y}::^x8{Enter}1ef8{Enter}

#HotIf WinActive("i)Gedit")
::\~{Y}::^+u1ef8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{Y}::Ỹ


;; Glyph: 'ỹ' Descr: LATIN SMALL LETTER Y WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~y::^x8{Enter}1ef9{Enter}

#HotIf WinActive("i)Gedit")
::\~y::^+u1ef9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~y::ỹ


;; Glyph: 'ỹ' Descr: LATIN SMALL LETTER Y WITH TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\~{y}::^x8{Enter}1ef9{Enter}

#HotIf WinActive("i)Gedit")
::\~{y}::^+u1ef9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\~{y}::ỹ


;; Glyph: ' ' Descr: EM QUAD

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\quad::^x8{Enter}2001{Enter}

#HotIf WinActive("i)Gedit")
::\quad::^+u2001{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\quad:: 


;; Glyph: '‌' Descr: ZERO WIDTH NON-JOINER

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\/::^x8{Enter}200c{Enter}

#HotIf WinActive("i)Gedit")
::\/::^+u200c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\/::‌


;; Glyph: '–' Descr: EN DASH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::--::^x8{Enter}2013{Enter}

#HotIf WinActive("i)Gedit")
::--::^+u2013{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:--::–


#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textendash::^x8{Enter}2013{Enter}

#HotIf WinActive("i)Gedit")
::\textendash::^+u2013{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textendash::–


;; Glyph: '—' Descr: EM DASH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::---::^x8{Enter}2014{Enter}

#HotIf WinActive("i)Gedit")
::---::^+u2014{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:---::—


;; Glyph: '—' Descr: EM DASH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textemdash::^x8{Enter}2014{Enter}

#HotIf WinActive("i)Gedit")
::\textemdash::^+u2014{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textemdash::—


;; Glyph: '‖' Descr: DOUBLE VERTICAL LINE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Vert::^x8{Enter}2016{Enter}

#HotIf WinActive("i)Gedit")
::\Vert::^+u2016{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Vert::‖


;; Glyph: '‘' Descr: LEFT SINGLE QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\grq::^x8{Enter}2018{Enter}

#HotIf WinActive("i)Gedit")
::\grq::^+u2018{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\grq::‘


;; Glyph: '‘' Descr: LEFT SINGLE QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lq::^x8{Enter}2018{Enter}

#HotIf WinActive("i)Gedit")
::\lq::^+u2018{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lq::‘


;; Glyph: '’' Descr: RIGHT SINGLE QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rq::^x8{Enter}2019{Enter}

#HotIf WinActive("i)Gedit")
::\rq::^+u2019{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rq::’


;; Glyph: '‚' Descr: SINGLE LOW-9 QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\glq::^x8{Enter}201a{Enter}

#HotIf WinActive("i)Gedit")
::\glq::^+u201a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\glq::‚


;; Glyph: '“' Descr: LEFT DOUBLE QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"'::^x8{Enter}201c{Enter}

#HotIf WinActive("i)Gedit")
::\"'::^+u201c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"'::“


;; Glyph: '“' Descr: LEFT DOUBLE QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\grqq::^x8{Enter}201c{Enter}

#HotIf WinActive("i)Gedit")
::\grqq::^+u201c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\grqq::“


;; Glyph: '“' Descr: LEFT DOUBLE QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ldq::^x8{Enter}201c{Enter}

#HotIf WinActive("i)Gedit")
::\ldq::^+u201c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ldq::“


;; Glyph: '”' Descr: RIGHT DOUBLE QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rdq::^x8{Enter}201d{Enter}

#HotIf WinActive("i)Gedit")
::\rdq::^+u201d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rdq::”


;; Glyph: '„' Descr: DOUBLE LOW-9 QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\"``::^x8{Enter}201e{Enter}

#HotIf WinActive("i)Gedit")
::\"``::^+u201e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\"``::„


;; Glyph: '„' Descr: DOUBLE LOW-9 QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\glqq::^x8{Enter}201e{Enter}

#HotIf WinActive("i)Gedit")
::\glqq::^+u201e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\glqq::„


;; Glyph: '†' Descr: DAGGER

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\dag::^x8{Enter}2020{Enter}

#HotIf WinActive("i)Gedit")
::\dag::^+u2020{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\dag::†


;; Glyph: '†' Descr: DAGGER

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\dagger::^x8{Enter}2020{Enter}

#HotIf WinActive("i)Gedit")
::\dagger::^+u2020{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\dagger::†


;; Glyph: '‡' Descr: DOUBLE DAGGER

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ddag::^x8{Enter}2021{Enter}

#HotIf WinActive("i)Gedit")
::\ddag::^+u2021{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ddag::‡


;; Glyph: '‡' Descr: DOUBLE DAGGER

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ddagger::^x8{Enter}2021{Enter}

#HotIf WinActive("i)Gedit")
::\ddagger::^+u2021{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ddagger::‡


;; Glyph: '•' Descr: BULLET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bullet::^x8{Enter}2022{Enter}

#HotIf WinActive("i)Gedit")
::\bullet::^+u2022{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bullet::•


;; Glyph: '…' Descr: HORIZONTAL ELLIPSIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ldots::^x8{Enter}2026{Enter}

#HotIf WinActive("i)Gedit")
::\ldots::^+u2026{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ldots::…


;; Glyph: ' ' Descr: LINE SEPARATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\newline::^x8{Enter}2028{Enter}

#HotIf WinActive("i)Gedit")
::\newline::^+u2028{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\newline:: 


;; Glyph: ' ' Descr: PARAGRAPH SEPARATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\par::^x8{Enter}2029{Enter}

#HotIf WinActive("i)Gedit")
::\par::^+u2029{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\par:: 


;; Glyph: ' ' Descr: NARROW NO-BREAK SPACE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\`,::^x8{Enter}202f{Enter}

#HotIf WinActive("i)Gedit")
::\`,::^+u202f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\`,:: 


;; Glyph: '‰' Descr: PER MILLE SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\permil::^x8{Enter}2030{Enter}

#HotIf WinActive("i)Gedit")
::\permil::^+u2030{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\permil::‰


;; Glyph: '‱' Descr: PER TEN THOUSAND SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textpertenthousand::^x8{Enter}2031{Enter}

#HotIf WinActive("i)Gedit")
::\textpertenthousand::^+u2031{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textpertenthousand::‱


;; Glyph: '′' Descr: PRIME

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\prime::^x8{Enter}2032{Enter}

#HotIf WinActive("i)Gedit")
::\prime::^+u2032{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\prime::′


;; Glyph: '′' Descr: PRIME

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\varprime::^x8{Enter}2032{Enter}

#HotIf WinActive("i)Gedit")
::\varprime::^+u2032{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\varprime::′


;; Glyph: '‵' Descr: REVERSED PRIME

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\backprime::^x8{Enter}2035{Enter}

#HotIf WinActive("i)Gedit")
::\backprime::^+u2035{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\backprime::‵


;; Glyph: '‹' Descr: SINGLE LEFT-POINTING ANGLE QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\flq::^x8{Enter}2039{Enter}

#HotIf WinActive("i)Gedit")
::\flq::^+u2039{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\flq::‹


;; Glyph: '›' Descr: SINGLE RIGHT-POINTING ANGLE QUOTATION MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frq::^x8{Enter}203a{Enter}

#HotIf WinActive("i)Gedit")
::\frq::^+u203a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frq::›


;; Glyph: '※' Descr: REFERENCE MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textreferencemark::^x8{Enter}203b{Enter}

#HotIf WinActive("i)Gedit")
::\textreferencemark::^+u203b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textreferencemark::※


;; Glyph: '‽' Descr: INTERROBANG

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textinterrobang::^x8{Enter}203d{Enter}

#HotIf WinActive("i)Gedit")
::\textinterrobang::^+u203d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textinterrobang::‽


;; Glyph: '⁄' Descr: FRACTION SLASH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textfractionsolidus::^x8{Enter}2044{Enter}

#HotIf WinActive("i)Gedit")
::\textfractionsolidus::^+u2044{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textfractionsolidus::⁄


;; Glyph: '⁅' Descr: LEFT SQUARE BRACKET WITH QUILL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textlquill::^x8{Enter}2045{Enter}

#HotIf WinActive("i)Gedit")
::\textlquill::^+u2045{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textlquill::⁅


;; Glyph: '⁆' Descr: RIGHT SQUARE BRACKET WITH QUILL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textrquill::^x8{Enter}2046{Enter}

#HotIf WinActive("i)Gedit")
::\textrquill::^+u2046{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textrquill::⁆


;; Glyph: '⁒' Descr: COMMERCIAL MINUS SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textdiscount::^x8{Enter}2052{Enter}

#HotIf WinActive("i)Gedit")
::\textdiscount::^+u2052{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textdiscount::⁒


;; Glyph: '⁰' Descr: SUPERSCRIPT ZERO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^0::^x8{Enter}2070{Enter}

#HotIf WinActive("i)Gedit")
::^0::^+u2070{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^0::⁰


;; Glyph: 'ⁱ' Descr: SUPERSCRIPT LATIN SMALL LETTER I

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^i::^x8{Enter}2071{Enter}

#HotIf WinActive("i)Gedit")
::^i::^+u2071{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^i::ⁱ


;; Glyph: '⁴' Descr: SUPERSCRIPT FOUR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^4::^x8{Enter}2074{Enter}

#HotIf WinActive("i)Gedit")
::^4::^+u2074{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^4::⁴


;; Glyph: '⁵' Descr: SUPERSCRIPT FIVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^5::^x8{Enter}2075{Enter}

#HotIf WinActive("i)Gedit")
::^5::^+u2075{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^5::⁵


;; Glyph: '⁶' Descr: SUPERSCRIPT SIX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^6::^x8{Enter}2076{Enter}

#HotIf WinActive("i)Gedit")
::^6::^+u2076{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^6::⁶


;; Glyph: '⁷' Descr: SUPERSCRIPT SEVEN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^7::^x8{Enter}2077{Enter}

#HotIf WinActive("i)Gedit")
::^7::^+u2077{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^7::⁷


;; Glyph: '⁸' Descr: SUPERSCRIPT EIGHT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^8::^x8{Enter}2078{Enter}

#HotIf WinActive("i)Gedit")
::^8::^+u2078{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^8::⁸


;; Glyph: '⁹' Descr: SUPERSCRIPT NINE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^9::^x8{Enter}2079{Enter}

#HotIf WinActive("i)Gedit")
::^9::^+u2079{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^9::⁹


;; Glyph: '⁺' Descr: SUPERSCRIPT PLUS SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^+::^x8{Enter}207a{Enter}

#HotIf WinActive("i)Gedit")
::^+::^+u207a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^+::⁺


;; Glyph: '⁻' Descr: SUPERSCRIPT MINUS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^-::^x8{Enter}207b{Enter}

#HotIf WinActive("i)Gedit")
::^-::^+u207b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^-::⁻


;; Glyph: '⁼' Descr: SUPERSCRIPT EQUALS SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^=::^x8{Enter}207c{Enter}

#HotIf WinActive("i)Gedit")
::^=::^+u207c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^=::⁼


;; Glyph: '⁽' Descr: SUPERSCRIPT LEFT PARENTHESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^(::^x8{Enter}207d{Enter}

#HotIf WinActive("i)Gedit")
::^(::^+u207d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^(::⁽


;; Glyph: '⁾' Descr: SUPERSCRIPT RIGHT PARENTHESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^)::^x8{Enter}207e{Enter}

#HotIf WinActive("i)Gedit")
::^)::^+u207e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^)::⁾


;; Glyph: 'ⁿ' Descr: SUPERSCRIPT LATIN SMALL LETTER N

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^n::^x8{Enter}207f{Enter}

#HotIf WinActive("i)Gedit")
::^n::^+u207f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^n::ⁿ


;; Glyph: '₀' Descr: SUBSCRIPT ZERO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_0::^x8{Enter}2080{Enter}

#HotIf WinActive("i)Gedit")
::_0::^+u2080{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_0::₀


;; Glyph: '₁' Descr: SUBSCRIPT ONE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_1::^x8{Enter}2081{Enter}

#HotIf WinActive("i)Gedit")
::_1::^+u2081{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_1::₁


;; Glyph: '₂' Descr: SUBSCRIPT TWO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_2::^x8{Enter}2082{Enter}

#HotIf WinActive("i)Gedit")
::_2::^+u2082{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_2::₂


;; Glyph: '₃' Descr: SUBSCRIPT THREE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_3::^x8{Enter}2083{Enter}

#HotIf WinActive("i)Gedit")
::_3::^+u2083{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_3::₃


;; Glyph: '₄' Descr: SUBSCRIPT FOUR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_4::^x8{Enter}2084{Enter}

#HotIf WinActive("i)Gedit")
::_4::^+u2084{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_4::₄


;; Glyph: '₅' Descr: SUBSCRIPT FIVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_5::^x8{Enter}2085{Enter}

#HotIf WinActive("i)Gedit")
::_5::^+u2085{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_5::₅


;; Glyph: '₆' Descr: SUBSCRIPT SIX

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_6::^x8{Enter}2086{Enter}

#HotIf WinActive("i)Gedit")
::_6::^+u2086{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_6::₆


;; Glyph: '₇' Descr: SUBSCRIPT SEVEN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_7::^x8{Enter}2087{Enter}

#HotIf WinActive("i)Gedit")
::_7::^+u2087{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_7::₇


;; Glyph: '₈' Descr: SUBSCRIPT EIGHT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_8::^x8{Enter}2088{Enter}

#HotIf WinActive("i)Gedit")
::_8::^+u2088{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_8::₈


;; Glyph: '₉' Descr: SUBSCRIPT NINE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_9::^x8{Enter}2089{Enter}

#HotIf WinActive("i)Gedit")
::_9::^+u2089{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_9::₉


;; Glyph: '₊' Descr: SUBSCRIPT PLUS SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_+::^x8{Enter}208a{Enter}

#HotIf WinActive("i)Gedit")
::_+::^+u208a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_+::₊


;; Glyph: '₋' Descr: SUBSCRIPT MINUS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_-::^x8{Enter}208b{Enter}

#HotIf WinActive("i)Gedit")
::_-::^+u208b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_-::₋


;; Glyph: '₌' Descr: SUBSCRIPT EQUALS SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_=::^x8{Enter}208c{Enter}

#HotIf WinActive("i)Gedit")
::_=::^+u208c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_=::₌


;; Glyph: '₍' Descr: SUBSCRIPT LEFT PARENTHESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_(::^x8{Enter}208d{Enter}

#HotIf WinActive("i)Gedit")
::_(::^+u208d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_(::₍


;; Glyph: '₎' Descr: SUBSCRIPT RIGHT PARENTHESIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_)::^x8{Enter}208e{Enter}

#HotIf WinActive("i)Gedit")
::_)::^+u208e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_)::₎


;; Glyph: 'ₐ' Descr: LATIN SUBSCRIPT SMALL LETTER A

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_a::^x8{Enter}2090{Enter}

#HotIf WinActive("i)Gedit")
::_a::^+u2090{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_a::ₐ


;; Glyph: 'ₑ' Descr: LATIN SUBSCRIPT SMALL LETTER E

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_e::^x8{Enter}2091{Enter}

#HotIf WinActive("i)Gedit")
::_e::^+u2091{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_e::ₑ


;; Glyph: 'ₒ' Descr: LATIN SUBSCRIPT SMALL LETTER O

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_o::^x8{Enter}2092{Enter}

#HotIf WinActive("i)Gedit")
::_o::^+u2092{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_o::ₒ


;; Glyph: 'ₓ' Descr: LATIN SUBSCRIPT SMALL LETTER X

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_x::^x8{Enter}2093{Enter}

#HotIf WinActive("i)Gedit")
::_x::^+u2093{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_x::ₓ


;; Glyph: 'ₕ' Descr: LATIN SUBSCRIPT SMALL LETTER H

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_h::^x8{Enter}2095{Enter}

#HotIf WinActive("i)Gedit")
::_h::^+u2095{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_h::ₕ


;; Glyph: 'ₖ' Descr: LATIN SUBSCRIPT SMALL LETTER K

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_k::^x8{Enter}2096{Enter}

#HotIf WinActive("i)Gedit")
::_k::^+u2096{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_k::ₖ


;; Glyph: 'ₗ' Descr: LATIN SUBSCRIPT SMALL LETTER L

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_l::^x8{Enter}2097{Enter}

#HotIf WinActive("i)Gedit")
::_l::^+u2097{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_l::ₗ


;; Glyph: 'ₘ' Descr: LATIN SUBSCRIPT SMALL LETTER M

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_m::^x8{Enter}2098{Enter}

#HotIf WinActive("i)Gedit")
::_m::^+u2098{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_m::ₘ


;; Glyph: 'ₙ' Descr: LATIN SUBSCRIPT SMALL LETTER N

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_n::^x8{Enter}2099{Enter}

#HotIf WinActive("i)Gedit")
::_n::^+u2099{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_n::ₙ


;; Glyph: 'ₚ' Descr: LATIN SUBSCRIPT SMALL LETTER P

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_p::^x8{Enter}209a{Enter}

#HotIf WinActive("i)Gedit")
::_p::^+u209a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_p::ₚ


;; Glyph: 'ₛ' Descr: LATIN SUBSCRIPT SMALL LETTER S

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_s::^x8{Enter}209b{Enter}

#HotIf WinActive("i)Gedit")
::_s::^+u209b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_s::ₛ


;; Glyph: 'ₜ' Descr: LATIN SUBSCRIPT SMALL LETTER T

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_t::^x8{Enter}209c{Enter}

#HotIf WinActive("i)Gedit")
::_t::^+u209c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_t::ₜ


;; Glyph: '₡' Descr: COLON SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\colon::^x8{Enter}20a1{Enter}

#HotIf WinActive("i)Gedit")
::\colon::^+u20a1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\colon::₡


;; Glyph: '₡' Descr: COLON SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textcolonmonetary::^x8{Enter}20a1{Enter}

#HotIf WinActive("i)Gedit")
::\textcolonmonetary::^+u20a1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textcolonmonetary::₡


;; Glyph: '₢' Descr: CRUZEIRO SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cruzeiro::^x8{Enter}20a2{Enter}

#HotIf WinActive("i)Gedit")
::\cruzeiro::^+u20a2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cruzeiro::₢


;; Glyph: '₤' Descr: LIRA SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lira::^x8{Enter}20a4{Enter}

#HotIf WinActive("i)Gedit")
::\lira::^+u20a4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lira::₤


;; Glyph: '₤' Descr: LIRA SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textlira::^x8{Enter}20a4{Enter}

#HotIf WinActive("i)Gedit")
::\textlira::^+u20a4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textlira::₤


;; Glyph: '₥' Descr: MILL SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\mill::^x8{Enter}20a5{Enter}

#HotIf WinActive("i)Gedit")
::\mill::^+u20a5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\mill::₥


;; Glyph: '₦' Descr: NAIRA SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\naira::^x8{Enter}20a6{Enter}

#HotIf WinActive("i)Gedit")
::\naira::^+u20a6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\naira::₦


;; Glyph: '₦' Descr: NAIRA SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textnaira::^x8{Enter}20a6{Enter}

#HotIf WinActive("i)Gedit")
::\textnaira::^+u20a6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textnaira::₦


;; Glyph: '₧' Descr: PESETA SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\peseta::^x8{Enter}20a7{Enter}

#HotIf WinActive("i)Gedit")
::\peseta::^+u20a7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\peseta::₧


;; Glyph: '₨' Descr: RUPEE SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rupee::^x8{Enter}20a8{Enter}

#HotIf WinActive("i)Gedit")
::\rupee::^+u20a8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rupee::₨


;; Glyph: '₩' Descr: WON SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textwon::^x8{Enter}20a9{Enter}

#HotIf WinActive("i)Gedit")
::\textwon::^+u20a9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textwon::₩


;; Glyph: '₩' Descr: WON SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\won::^x8{Enter}20a9{Enter}

#HotIf WinActive("i)Gedit")
::\won::^+u20a9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\won::₩


;; Glyph: '₫' Descr: DONG SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\dong::^x8{Enter}20ab{Enter}

#HotIf WinActive("i)Gedit")
::\dong::^+u20ab{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\dong::₫


;; Glyph: '€' Descr: EURO SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\euro::^x8{Enter}20ac{Enter}

#HotIf WinActive("i)Gedit")
::\euro::^+u20ac{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\euro::€


;; Glyph: '₭' Descr: KIP SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\kip::^x8{Enter}20ad{Enter}

#HotIf WinActive("i)Gedit")
::\kip::^+u20ad{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\kip::₭


;; Glyph: '₮' Descr: TUGRIK SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\tugrik::^x8{Enter}20ae{Enter}

#HotIf WinActive("i)Gedit")
::\tugrik::^+u20ae{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\tugrik::₮


;; Glyph: '₯' Descr: DRACHMA SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\drachma::^x8{Enter}20af{Enter}

#HotIf WinActive("i)Gedit")
::\drachma::^+u20af{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\drachma::₯


;; Glyph: '₱' Descr: PESO SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\peso::^x8{Enter}20b1{Enter}

#HotIf WinActive("i)Gedit")
::\peso::^+u20b1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\peso::₱


;; Glyph: '₱' Descr: PESO SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textpeso::^x8{Enter}20b1{Enter}

#HotIf WinActive("i)Gedit")
::\textpeso::^+u20b1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textpeso::₱


;; Glyph: '₲' Descr: GUARANI SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\guarani::^x8{Enter}20b2{Enter}

#HotIf WinActive("i)Gedit")
::\guarani::^+u20b2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\guarani::₲


;; Glyph: '₳' Descr: AUSTRAL SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\austral::^x8{Enter}20b3{Enter}

#HotIf WinActive("i)Gedit")
::\austral::^+u20b3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\austral::₳


;; Glyph: '₴' Descr: HRYVNIA SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\hryvnia::^x8{Enter}20b4{Enter}

#HotIf WinActive("i)Gedit")
::\hryvnia::^+u20b4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\hryvnia::₴


;; Glyph: '₵' Descr: CEDI SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cedi::^x8{Enter}20b5{Enter}

#HotIf WinActive("i)Gedit")
::\cedi::^+u20b5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cedi::₵


;; Glyph: '₷' Descr: SPESMILO SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\spesmilo::^x8{Enter}20b7{Enter}

#HotIf WinActive("i)Gedit")
::\spesmilo::^+u20b7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\spesmilo::₷


;; Glyph: '₸' Descr: TENGE SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\tenge::^x8{Enter}20b8{Enter}

#HotIf WinActive("i)Gedit")
::\tenge::^+u20b8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\tenge::₸


;; Glyph: '₼' Descr: MANAT SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\manat::^x8{Enter}20bc{Enter}

#HotIf WinActive("i)Gedit")
::\manat::^+u20bc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\manat::₼


;; Glyph: '₽' Descr: RUBLE SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ruble::^x8{Enter}20bd{Enter}

#HotIf WinActive("i)Gedit")
::\ruble::^+u20bd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ruble::₽


;; Glyph: '₾' Descr: LARI SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lari::^x8{Enter}20be{Enter}

#HotIf WinActive("i)Gedit")
::\lari::^+u20be{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lari::₾


;; Glyph: '⃗' Descr: COMBINING RIGHT ARROW ABOVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vec::^x8{Enter}20d7{Enter}

#HotIf WinActive("i)Gedit")
::\vec::^+u20d7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vec::⃗


;; Glyph: '⃝' Descr: COMBINING ENCLOSING CIRCLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textbigcircle::^x8{Enter}20dd{Enter}

#HotIf WinActive("i)Gedit")
::\textbigcircle::^+u20dd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textbigcircle::⃝


;; Glyph: '℃' Descr: DEGREE CELSIUS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\celsius::^x8{Enter}2103{Enter}

#HotIf WinActive("i)Gedit")
::\celsius::^+u2103{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\celsius::℃


;; Glyph: 'ℏ' Descr: PLANCK CONSTANT OVER TWO PI

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\hbar::^x8{Enter}210f{Enter}

#HotIf WinActive("i)Gedit")
::\hbar::^+u210f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\hbar::ℏ


;; Glyph: 'ℐ' Descr: SCRIPT CAPITAL I

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\mathscr{I}::^x8{Enter}2110{Enter}

#HotIf WinActive("i)Gedit")
::\mathscr{I}::^+u2110{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\mathscr{I}::ℐ


;; Glyph: 'ℑ' Descr: BLACK-LETTER CAPITAL I

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Im::^x8{Enter}2111{Enter}

#HotIf WinActive("i)Gedit")
::\Im::^+u2111{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Im::ℑ


;; Glyph: 'ℓ' Descr: SCRIPT SMALL L

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ell::^x8{Enter}2113{Enter}

#HotIf WinActive("i)Gedit")
::\ell::^+u2113{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ell::ℓ


;; Glyph: 'ℕ' Descr: DOUBLE-STRUCK CAPITAL N

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Bbb{N}::^x8{Enter}2115{Enter}

#HotIf WinActive("i)Gedit")
::\Bbb{N}::^+u2115{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Bbb{N}::ℕ

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bbN::^x8{Enter}2115{Enter}

#HotIf WinActive("i)Gedit")
::\bbN::^+u2115{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bbN::ℕ

;; Glyph: '№' Descr: NUMERO SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\numero::^x8{Enter}2116{Enter}

#HotIf WinActive("i)Gedit")
::\numero::^+u2116{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\numero::№


;; Glyph: '№' Descr: NUMERO SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textnumero::^x8{Enter}2116{Enter}

#HotIf WinActive("i)Gedit")
::\textnumero::^+u2116{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textnumero::№


;; Glyph: '℗' Descr: SOUND RECORDING COPYRIGHT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textcircledP::^x8{Enter}2117{Enter}

#HotIf WinActive("i)Gedit")
::\textcircledP::^+u2117{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textcircledP::℗


;; Glyph: '℘' Descr: SCRIPT CAPITAL P

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\wp::^x8{Enter}2118{Enter}

#HotIf WinActive("i)Gedit")
::\wp::^+u2118{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\wp::℘


;; Glyph: 'ℙ' Descr: DOUBLE-STRUCK CAPITAL P

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Bbb{P}::^x8{Enter}2119{Enter}

#HotIf WinActive("i)Gedit")
::\Bbb{P}::^+u2119{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Bbb{P}::ℙ

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bbP::^x8{Enter}2119{Enter}

#HotIf WinActive("i)Gedit")
::\bbP::^+u2119{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bbP::ℙ


;; Glyph: 'ℜ' Descr: BLACK-LETTER CAPITAL R

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Re::^x8{Enter}211c{Enter}

#HotIf WinActive("i)Gedit")
::\Re::^+u211c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Re::ℜ


;; Glyph: 'ℝ' Descr: DOUBLE-STRUCK CAPITAL R

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Bbb{R}::^x8{Enter}211d{Enter}

#HotIf WinActive("i)Gedit")
::\Bbb{R}::^+u211d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Bbb{R}::ℝ

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bbR::^x8{Enter}211d{Enter}

#HotIf WinActive("i)Gedit")
::\bbR::^+u211d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bbR::ℝ


;; Glyph: '℞' Descr: PRESCRIPTION TAKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textrecipe::^x8{Enter}211e{Enter}

#HotIf WinActive("i)Gedit")
::\textrecipe::^+u211e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textrecipe::℞


;; Glyph: '℠' Descr: SERVICE MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^{SM}::^x8{Enter}2120{Enter}

#HotIf WinActive("i)Gedit")
::^{SM}::^+u2120{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^{SM}::℠


;; Glyph: '℡' Descr: TELEPHONE SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\telephone::^x8{Enter}2121{Enter}

#HotIf WinActive("i)Gedit")
::\telephone::^+u2121{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\telephone::℡


;; Glyph: '℡' Descr: TELEPHONE SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^{TEL}::^x8{Enter}2121{Enter}

#HotIf WinActive("i)Gedit")
::^{TEL}::^+u2121{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^{TEL}::℡


;; Glyph: '™' Descr: TRADE MARK SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^{TM}::^x8{Enter}2122{Enter}

#HotIf WinActive("i)Gedit")
::^{TM}::^+u2122{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^{TM}::™


;; Glyph: 'ℤ' Descr: DOUBLE-STRUCK CAPITAL Z

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Bbb{Z}::^x8{Enter}2124{Enter}

#HotIf WinActive("i)Gedit")
::\Bbb{Z}::^+u2124{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Bbb{Z}::ℤ

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bbZ::^x8{Enter}2124{Enter}

#HotIf WinActive("i)Gedit")
::\bbZ::^+u2124{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bbZ::ℤ


;; Glyph: 'ℂ' Descr: DOUBLE-STRUCK CAPITAL C

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Bbb{C}::^x8{Enter}2102{Enter}

#HotIf WinActive("i)Gedit")
::\Bbb{C}::^+u2102{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Bbb{C}::ℂ

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bbC::^x8{Enter}2102{Enter}

#HotIf WinActive("i)Gedit")
::\bbC::^+u2102{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bbC::ℂ


;; Glyph: '℥' Descr: OUNCE SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ounce::^x8{Enter}2125{Enter}

#HotIf WinActive("i)Gedit")
::\ounce::^+u2125{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ounce::℥


;; Glyph: 'Ω' Descr: OHM SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ohm::^x8{Enter}2126{Enter}

#HotIf WinActive("i)Gedit")
::\ohm::^+u2126{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ohm::Ω


;; Glyph: '℧' Descr: INVERTED OHM SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\mho::^x8{Enter}2127{Enter}

#HotIf WinActive("i)Gedit")
::\mho::^+u2127{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\mho::℧


;; Glyph: 'K' Descr: KELVIN SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\kelvin::^x8{Enter}212a{Enter}

#HotIf WinActive("i)Gedit")
::\kelvin::^+u212a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\kelvin::K


;; Glyph: 'Å' Descr: ANGSTROM SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\angstrom::^x8{Enter}212b{Enter}

#HotIf WinActive("i)Gedit")
::\angstrom::^+u212b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\angstrom::Å


;; Glyph: '℮' Descr: ESTIMATED SYMBOL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textestimated::^x8{Enter}212e{Enter}

#HotIf WinActive("i)Gedit")
::\textestimated::^+u212e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textestimated::℮


;; Glyph: 'ℵ' Descr: ALEF SYMBOL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\aleph::^x8{Enter}2135{Enter}

#HotIf WinActive("i)Gedit")
::\aleph::^+u2135{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\aleph::ℵ


;; Glyph: 'ℶ' Descr: BET SYMBOL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\beth::^x8{Enter}2136{Enter}

#HotIf WinActive("i)Gedit")
::\beth::^+u2136{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\beth::ℶ


;; Glyph: 'ℷ' Descr: GIMEL SYMBOL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gimel::^x8{Enter}2137{Enter}

#HotIf WinActive("i)Gedit")
::\gimel::^+u2137{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gimel::ℷ


;; Glyph: 'ℸ' Descr: DALET SYMBOL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\daleth::^x8{Enter}2138{Enter}

#HotIf WinActive("i)Gedit")
::\daleth::^+u2138{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\daleth::ℸ


;; Glyph: '℻' Descr: FACSIMILE SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\facsimile::^x8{Enter}213b{Enter}

#HotIf WinActive("i)Gedit")
::\facsimile::^+u213b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\facsimile::℻


;; Glyph: '⅌' Descr: PER SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\per::^x8{Enter}214c{Enter}

#HotIf WinActive("i)Gedit")
::\per::^+u214c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\per::⅌


;; Glyph: '⅓' Descr: VULGAR FRACTION ONE THIRD

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac13::^x8{Enter}2153{Enter}

#HotIf WinActive("i)Gedit")
::\frac13::^+u2153{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac13::⅓


;; Glyph: '⅔' Descr: VULGAR FRACTION TWO THIRDS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac23::^x8{Enter}2154{Enter}

#HotIf WinActive("i)Gedit")
::\frac23::^+u2154{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac23::⅔


;; Glyph: '⅕' Descr: VULGAR FRACTION ONE FIFTH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac15::^x8{Enter}2155{Enter}

#HotIf WinActive("i)Gedit")
::\frac15::^+u2155{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac15::⅕


;; Glyph: '⅖' Descr: VULGAR FRACTION TWO FIFTHS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac25::^x8{Enter}2156{Enter}

#HotIf WinActive("i)Gedit")
::\frac25::^+u2156{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac25::⅖


;; Glyph: '⅗' Descr: VULGAR FRACTION THREE FIFTHS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac35::^x8{Enter}2157{Enter}

#HotIf WinActive("i)Gedit")
::\frac35::^+u2157{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac35::⅗


;; Glyph: '⅘' Descr: VULGAR FRACTION FOUR FIFTHS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac45::^x8{Enter}2158{Enter}

#HotIf WinActive("i)Gedit")
::\frac45::^+u2158{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac45::⅘


;; Glyph: '⅙' Descr: VULGAR FRACTION ONE SIXTH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac16::^x8{Enter}2159{Enter}

#HotIf WinActive("i)Gedit")
::\frac16::^+u2159{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac16::⅙


;; Glyph: '⅚' Descr: VULGAR FRACTION FIVE SIXTHS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac56::^x8{Enter}215a{Enter}

#HotIf WinActive("i)Gedit")
::\frac56::^+u215a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac56::⅚


;; Glyph: '⅛' Descr: VULGAR FRACTION ONE EIGHTH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac18::^x8{Enter}215b{Enter}

#HotIf WinActive("i)Gedit")
::\frac18::^+u215b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac18::⅛


;; Glyph: '⅜' Descr: VULGAR FRACTION THREE EIGHTHS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac38::^x8{Enter}215c{Enter}

#HotIf WinActive("i)Gedit")
::\frac38::^+u215c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac38::⅜


;; Glyph: '⅝' Descr: VULGAR FRACTION FIVE EIGHTHS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac58::^x8{Enter}215d{Enter}

#HotIf WinActive("i)Gedit")
::\frac58::^+u215d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac58::⅝


;; Glyph: '⅞' Descr: VULGAR FRACTION SEVEN EIGHTHS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac78::^x8{Enter}215e{Enter}

#HotIf WinActive("i)Gedit")
::\frac78::^+u215e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac78::⅞


;; Glyph: '⅟' Descr: FRACTION NUMERATOR ONE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frac1::^x8{Enter}215f{Enter}

#HotIf WinActive("i)Gedit")
::\frac1::^+u215f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frac1::⅟


;; Glyph: '←' Descr: LEFTWARDS ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gets::^x8{Enter}2190{Enter}

#HotIf WinActive("i)Gedit")
::\gets::^+u2190{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gets::←


;; Glyph: '←' Descr: LEFTWARDS ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leftarrow::^x8{Enter}2190{Enter}

#HotIf WinActive("i)Gedit")
::\leftarrow::^+u2190{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leftarrow::←


;; Glyph: '←' Descr: LEFTWARDS ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\longleftarrow::^x8{Enter}2190{Enter}

#HotIf WinActive("i)Gedit")
::\longleftarrow::^+u2190{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\longleftarrow::←


;; Glyph: '↑' Descr: UPWARDS ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\uparrow::^x8{Enter}2191{Enter}

#HotIf WinActive("i)Gedit")
::\uparrow::^+u2191{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\uparrow::↑


;; Glyph: '→' Descr: RIGHTWARDS ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\longrightarrow::^x8{Enter}2192{Enter}

#HotIf WinActive("i)Gedit")
::\longrightarrow::^+u2192{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\longrightarrow::→


;; Glyph: '→' Descr: RIGHTWARDS ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rightarrow::^x8{Enter}2192{Enter}

#HotIf WinActive("i)Gedit")
::\rightarrow::^+u2192{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rightarrow::→


;; Glyph: '→' Descr: RIGHTWARDS ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\to::^x8{Enter}2192{Enter}

#HotIf WinActive("i)Gedit")
::\to::^+u2192{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\to::→


;; Glyph: '↓' Descr: DOWNWARDS ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\downarrow::^x8{Enter}2193{Enter}

#HotIf WinActive("i)Gedit")
::\downarrow::^+u2193{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\downarrow::↓


;; Glyph: '↔' Descr: LEFT RIGHT ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leftrightarrow::^x8{Enter}2194{Enter}

#HotIf WinActive("i)Gedit")
::\leftrightarrow::^+u2194{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leftrightarrow::↔


;; Glyph: '↔' Descr: LEFT RIGHT ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\longleftrightarrow::^x8{Enter}2194{Enter}

#HotIf WinActive("i)Gedit")
::\longleftrightarrow::^+u2194{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\longleftrightarrow::↔


;; Glyph: '↕' Descr: UP DOWN ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\updownarrow::^x8{Enter}2195{Enter}

#HotIf WinActive("i)Gedit")
::\updownarrow::^+u2195{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\updownarrow::↕


;; Glyph: '↖' Descr: NORTH WEST ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nwarrow::^x8{Enter}2196{Enter}

#HotIf WinActive("i)Gedit")
::\nwarrow::^+u2196{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nwarrow::↖


;; Glyph: '↗' Descr: NORTH EAST ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nearrow::^x8{Enter}2197{Enter}

#HotIf WinActive("i)Gedit")
::\nearrow::^+u2197{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nearrow::↗


;; Glyph: '↘' Descr: SOUTH EAST ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\searrow::^x8{Enter}2198{Enter}

#HotIf WinActive("i)Gedit")
::\searrow::^+u2198{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\searrow::↘


;; Glyph: '↙' Descr: SOUTH WEST ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\swarrow::^x8{Enter}2199{Enter}

#HotIf WinActive("i)Gedit")
::\swarrow::^+u2199{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\swarrow::↙


;; Glyph: '↚' Descr: LEFTWARDS ARROW WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nleftarrow::^x8{Enter}219a{Enter}

#HotIf WinActive("i)Gedit")
::\nleftarrow::^+u219a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nleftarrow::↚


;; Glyph: '↛' Descr: RIGHTWARDS ARROW WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nrightarrow::^x8{Enter}219b{Enter}

#HotIf WinActive("i)Gedit")
::\nrightarrow::^+u219b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nrightarrow::↛


;; Glyph: '↝' Descr: RIGHTWARDS WAVE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leadsto::^x8{Enter}219d{Enter}

#HotIf WinActive("i)Gedit")
::\leadsto::^+u219d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leadsto::↝


;; Glyph: '↞' Descr: LEFTWARDS TWO HEADED ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\twoheadleftarrow::^x8{Enter}219e{Enter}

#HotIf WinActive("i)Gedit")
::\twoheadleftarrow::^+u219e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\twoheadleftarrow::↞


;; Glyph: '↠' Descr: RIGHTWARDS TWO HEADED ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\twoheadrightarrow::^x8{Enter}21a0{Enter}

#HotIf WinActive("i)Gedit")
::\twoheadrightarrow::^+u21a0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\twoheadrightarrow::↠


;; Glyph: '↢' Descr: LEFTWARDS ARROW WITH TAIL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leftarrowtail::^x8{Enter}21a2{Enter}

#HotIf WinActive("i)Gedit")
::\leftarrowtail::^+u21a2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leftarrowtail::↢


;; Glyph: '↣' Descr: RIGHTWARDS ARROW WITH TAIL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rightarrowtail::^x8{Enter}21a3{Enter}

#HotIf WinActive("i)Gedit")
::\rightarrowtail::^+u21a3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rightarrowtail::↣


;; Glyph: '↦' Descr: RIGHTWARDS ARROW FROM BAR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\longmapsto::^x8{Enter}21a6{Enter}

#HotIf WinActive("i)Gedit")
::\longmapsto::^+u21a6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\longmapsto::↦


;; Glyph: '↦' Descr: RIGHTWARDS ARROW FROM BAR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\mapsto::^x8{Enter}21a6{Enter}

#HotIf WinActive("i)Gedit")
::\mapsto::^+u21a6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\mapsto::↦


;; Glyph: '↩' Descr: LEFTWARDS ARROW WITH HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\hookleftarrow::^x8{Enter}21a9{Enter}

#HotIf WinActive("i)Gedit")
::\hookleftarrow::^+u21a9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\hookleftarrow::↩


;; Glyph: '↪' Descr: RIGHTWARDS ARROW WITH HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\hookrightarrow::^x8{Enter}21aa{Enter}

#HotIf WinActive("i)Gedit")
::\hookrightarrow::^+u21aa{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\hookrightarrow::↪


;; Glyph: '↫' Descr: LEFTWARDS ARROW WITH LOOP

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\looparrowleft::^x8{Enter}21ab{Enter}

#HotIf WinActive("i)Gedit")
::\looparrowleft::^+u21ab{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\looparrowleft::↫


;; Glyph: '↬' Descr: RIGHTWARDS ARROW WITH LOOP

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\looparrowright::^x8{Enter}21ac{Enter}

#HotIf WinActive("i)Gedit")
::\looparrowright::^+u21ac{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\looparrowright::↬


;; Glyph: '↭' Descr: LEFT RIGHT WAVE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leftrightsquigarrow::^x8{Enter}21ad{Enter}

#HotIf WinActive("i)Gedit")
::\leftrightsquigarrow::^+u21ad{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leftrightsquigarrow::↭


;; Glyph: '↮' Descr: LEFT RIGHT ARROW WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nleftrightarrow::^x8{Enter}21ae{Enter}

#HotIf WinActive("i)Gedit")
::\nleftrightarrow::^+u21ae{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nleftrightarrow::↮


;; Glyph: '↰' Descr: UPWARDS ARROW WITH TIP LEFTWARDS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Lsh::^x8{Enter}21b0{Enter}

#HotIf WinActive("i)Gedit")
::\Lsh::^+u21b0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Lsh::↰


;; Glyph: '↱' Descr: UPWARDS ARROW WITH TIP RIGHTWARDS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Rsh::^x8{Enter}21b1{Enter}

#HotIf WinActive("i)Gedit")
::\Rsh::^+u21b1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Rsh::↱


;; Glyph: '↶' Descr: ANTICLOCKWISE TOP SEMICIRCLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\curvearrowleft::^x8{Enter}21b6{Enter}

#HotIf WinActive("i)Gedit")
::\curvearrowleft::^+u21b6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\curvearrowleft::↶


;; Glyph: '↷' Descr: CLOCKWISE TOP SEMICIRCLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\curvearrowright::^x8{Enter}21b7{Enter}

#HotIf WinActive("i)Gedit")
::\curvearrowright::^+u21b7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\curvearrowright::↷


;; Glyph: '↺' Descr: ANTICLOCKWISE OPEN CIRCLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\circlearrowleft::^x8{Enter}21ba{Enter}

#HotIf WinActive("i)Gedit")
::\circlearrowleft::^+u21ba{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\circlearrowleft::↺


;; Glyph: '↻' Descr: CLOCKWISE OPEN CIRCLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\circlearrowright::^x8{Enter}21bb{Enter}

#HotIf WinActive("i)Gedit")
::\circlearrowright::^+u21bb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\circlearrowright::↻


;; Glyph: '↼' Descr: LEFTWARDS HARPOON WITH BARB UPWARDS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leftharpoonup::^x8{Enter}21bc{Enter}

#HotIf WinActive("i)Gedit")
::\leftharpoonup::^+u21bc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leftharpoonup::↼


;; Glyph: '↽' Descr: LEFTWARDS HARPOON WITH BARB DOWNWARDS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leftharpoondown::^x8{Enter}21bd{Enter}

#HotIf WinActive("i)Gedit")
::\leftharpoondown::^+u21bd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leftharpoondown::↽


;; Glyph: '↾' Descr: UPWARDS HARPOON WITH BARB RIGHTWARDS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\uprightharpoon::^x8{Enter}21be{Enter}

#HotIf WinActive("i)Gedit")
::\uprightharpoon::^+u21be{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\uprightharpoon::↾


;; Glyph: '↿' Descr: UPWARDS HARPOON WITH BARB LEFTWARDS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\upleftharpoon::^x8{Enter}21bf{Enter}

#HotIf WinActive("i)Gedit")
::\upleftharpoon::^+u21bf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\upleftharpoon::↿


;; Glyph: '⇀' Descr: RIGHTWARDS HARPOON WITH BARB UPWARDS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rightharpoonup::^x8{Enter}21c0{Enter}

#HotIf WinActive("i)Gedit")
::\rightharpoonup::^+u21c0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rightharpoonup::⇀


;; Glyph: '⇁' Descr: RIGHTWARDS HARPOON WITH BARB DOWNWARDS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rightharpoondown::^x8{Enter}21c1{Enter}

#HotIf WinActive("i)Gedit")
::\rightharpoondown::^+u21c1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rightharpoondown::⇁


;; Glyph: '⇂' Descr: DOWNWARDS HARPOON WITH BARB RIGHTWARDS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\downrightharpoon::^x8{Enter}21c2{Enter}

#HotIf WinActive("i)Gedit")
::\downrightharpoon::^+u21c2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\downrightharpoon::⇂


;; Glyph: '⇃' Descr: DOWNWARDS HARPOON WITH BARB LEFTWARDS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\downleftharpoon::^x8{Enter}21c3{Enter}

#HotIf WinActive("i)Gedit")
::\downleftharpoon::^+u21c3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\downleftharpoon::⇃


;; Glyph: '⇄' Descr: RIGHTWARDS ARROW OVER LEFTWARDS ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rightleftarrows::^x8{Enter}21c4{Enter}

#HotIf WinActive("i)Gedit")
::\rightleftarrows::^+u21c4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rightleftarrows::⇄


;; Glyph: '⇆' Descr: LEFTWARDS ARROW OVER RIGHTWARDS ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leftrightarrows::^x8{Enter}21c6{Enter}

#HotIf WinActive("i)Gedit")
::\leftrightarrows::^+u21c6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leftrightarrows::⇆


;; Glyph: '⇇' Descr: LEFTWARDS PAIRED ARROWS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leftleftarrows::^x8{Enter}21c7{Enter}

#HotIf WinActive("i)Gedit")
::\leftleftarrows::^+u21c7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leftleftarrows::⇇


;; Glyph: '⇈' Descr: UPWARDS PAIRED ARROWS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\upuparrows::^x8{Enter}21c8{Enter}

#HotIf WinActive("i)Gedit")
::\upuparrows::^+u21c8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\upuparrows::⇈


;; Glyph: '⇉' Descr: RIGHTWARDS PAIRED ARROWS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rightrightarrows::^x8{Enter}21c9{Enter}

#HotIf WinActive("i)Gedit")
::\rightrightarrows::^+u21c9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rightrightarrows::⇉


;; Glyph: '⇊' Descr: DOWNWARDS PAIRED ARROWS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\downdownarrows::^x8{Enter}21ca{Enter}

#HotIf WinActive("i)Gedit")
::\downdownarrows::^+u21ca{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\downdownarrows::⇊


;; Glyph: '⇋' Descr: LEFTWARDS HARPOON OVER RIGHTWARDS HARPOON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leftrightharpoons::^x8{Enter}21cb{Enter}

#HotIf WinActive("i)Gedit")
::\leftrightharpoons::^+u21cb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leftrightharpoons::⇋


;; Glyph: '⇌' Descr: RIGHTWARDS HARPOON OVER LEFTWARDS HARPOON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rightleftharpoons::^x8{Enter}21cc{Enter}

#HotIf WinActive("i)Gedit")
::\rightleftharpoons::^+u21cc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rightleftharpoons::⇌


;; Glyph: '⇍' Descr: LEFTWARDS DOUBLE ARROW WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nLeftarrow::^x8{Enter}21cd{Enter}

#HotIf WinActive("i)Gedit")
::\nLeftarrow::^+u21cd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nLeftarrow::⇍


;; Glyph: '⇎' Descr: LEFT RIGHT DOUBLE ARROW WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nLeftrightarrow::^x8{Enter}21ce{Enter}

#HotIf WinActive("i)Gedit")
::\nLeftrightarrow::^+u21ce{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nLeftrightarrow::⇎


;; Glyph: '⇏' Descr: RIGHTWARDS DOUBLE ARROW WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nRightarrow::^x8{Enter}21cf{Enter}

#HotIf WinActive("i)Gedit")
::\nRightarrow::^+u21cf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nRightarrow::⇏


;; Glyph: '⇐' Descr: LEFTWARDS DOUBLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Leftarrow::^x8{Enter}21d0{Enter}

#HotIf WinActive("i)Gedit")
::\Leftarrow::^+u21d0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Leftarrow::⇐


;; Glyph: '⇐' Descr: LEFTWARDS DOUBLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Longleftarrow::^x8{Enter}21d0{Enter}

#HotIf WinActive("i)Gedit")
::\Longleftarrow::^+u21d0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Longleftarrow::⇐


;; Glyph: '⇑' Descr: UPWARDS DOUBLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Uparrow::^x8{Enter}21d1{Enter}

#HotIf WinActive("i)Gedit")
::\Uparrow::^+u21d1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Uparrow::⇑


;; Glyph: '⇒' Descr: RIGHTWARDS DOUBLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Longrightarrow::^x8{Enter}21d2{Enter}

#HotIf WinActive("i)Gedit")
::\Longrightarrow::^+u21d2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Longrightarrow::⇒


;; Glyph: '⇒' Descr: RIGHTWARDS DOUBLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Rightarrow::^x8{Enter}21d2{Enter}

#HotIf WinActive("i)Gedit")
::\Rightarrow::^+u21d2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Rightarrow::⇒


;; Glyph: '⇓' Descr: DOWNWARDS DOUBLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Downarrow::^x8{Enter}21d3{Enter}

#HotIf WinActive("i)Gedit")
::\Downarrow::^+u21d3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Downarrow::⇓


;; Glyph: '⇔' Descr: LEFT RIGHT DOUBLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Leftrightarrow::^x8{Enter}21d4{Enter}

#HotIf WinActive("i)Gedit")
::\Leftrightarrow::^+u21d4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Leftrightarrow::⇔


;; Glyph: '⇔' Descr: LEFT RIGHT DOUBLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Longleftrightarrow::^x8{Enter}21d4{Enter}

#HotIf WinActive("i)Gedit")
::\Longleftrightarrow::^+u21d4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Longleftrightarrow::⇔


;; Glyph: '⇔' Descr: LEFT RIGHT DOUBLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\iff::^x8{Enter}21d4{Enter}

#HotIf WinActive("i)Gedit")
::\iff::^+u21d4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\iff::⇔


;; Glyph: '⇕' Descr: UP DOWN DOUBLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Updownarrow::^x8{Enter}21d5{Enter}

#HotIf WinActive("i)Gedit")
::\Updownarrow::^+u21d5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Updownarrow::⇕


;; Glyph: '⇚' Descr: LEFTWARDS TRIPLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Lleftarrow::^x8{Enter}21da{Enter}

#HotIf WinActive("i)Gedit")
::\Lleftarrow::^+u21da{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Lleftarrow::⇚


;; Glyph: '⇛' Descr: RIGHTWARDS TRIPLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Rrightarrow::^x8{Enter}21db{Enter}

#HotIf WinActive("i)Gedit")
::\Rrightarrow::^+u21db{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Rrightarrow::⇛


;; Glyph: '⇝' Descr: RIGHTWARDS SQUIGGLE ARROW

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\squigarrowright::^x8{Enter}21dd{Enter}

#HotIf WinActive("i)Gedit")
::\squigarrowright::^+u21dd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\squigarrowright::⇝


;; Glyph: '∀' Descr: FOR ALL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\forall::^x8{Enter}2200{Enter}

#HotIf WinActive("i)Gedit")
::\forall::^+u2200{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\forall::∀


;; Glyph: '∁' Descr: COMPLEMENT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\complement::^x8{Enter}2201{Enter}

#HotIf WinActive("i)Gedit")
::\complement::^+u2201{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\complement::∁


;; Glyph: '∂' Descr: PARTIAL DIFFERENTIAL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\partial::^x8{Enter}2202{Enter}

#HotIf WinActive("i)Gedit")
::\partial::^+u2202{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\partial::∂


;; Glyph: '∃' Descr: THERE EXISTS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\exists::^x8{Enter}2203{Enter}

#HotIf WinActive("i)Gedit")
::\exists::^+u2203{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\exists::∃


;; Glyph: '∄' Descr: THERE DOES NOT EXIST

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nexists::^x8{Enter}2204{Enter}

#HotIf WinActive("i)Gedit")
::\nexists::^+u2204{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nexists::∄


;; Glyph: '∅' Descr: EMPTY SET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\emptyset::^x8{Enter}2205{Enter}

#HotIf WinActive("i)Gedit")
::\emptyset::^+u2205{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\emptyset::∅


;; Glyph: '∇' Descr: NABLA

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nabla::^x8{Enter}2207{Enter}

#HotIf WinActive("i)Gedit")
::\nabla::^+u2207{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nabla::∇


;; Glyph: '∈' Descr: ELEMENT OF

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\in::^x8{Enter}2208{Enter}

#HotIf WinActive("i)Gedit")
::\in::^+u2208{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\in::∈


;; Glyph: '∉' Descr: NOT AN ELEMENT OF

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\notin::^x8{Enter}2209{Enter}

#HotIf WinActive("i)Gedit")
::\notin::^+u2209{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\notin::∉


;; Glyph: '∋' Descr: CONTAINS AS MEMBER

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ni::^x8{Enter}220b{Enter}

#HotIf WinActive("i)Gedit")
::\ni::^+u220b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ni::∋


;; Glyph: '∍' Descr: SMALL CONTAINS AS MEMBER

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\backepsilon::^x8{Enter}220d{Enter}

#HotIf WinActive("i)Gedit")
::\backepsilon::^+u220d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\backepsilon::∍


;; Glyph: '∎' Descr: END OF PROOF

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\qed::^x8{Enter}220e{Enter}

#HotIf WinActive("i)Gedit")
::\qed::^+u220e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\qed::∎


;; Glyph: '∏' Descr: N-ARY PRODUCT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\prod::^x8{Enter}220f{Enter}

#HotIf WinActive("i)Gedit")
::\prod::^+u220f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\prod::∏


;; Glyph: '∐' Descr: N-ARY COPRODUCT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\amalg::^x8{Enter}2210{Enter}

#HotIf WinActive("i)Gedit")
::\amalg::^+u2210{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\amalg::∐


;; Glyph: '∐' Descr: N-ARY COPRODUCT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\coprod::^x8{Enter}2210{Enter}

#HotIf WinActive("i)Gedit")
::\coprod::^+u2210{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\coprod::∐


;; Glyph: '∐' Descr: N-ARY COPRODUCT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\smallamalg::^x8{Enter}2210{Enter}

#HotIf WinActive("i)Gedit")
::\smallamalg::^+u2210{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\smallamalg::∐


;; Glyph: '∑' Descr: N-ARY SUMMATION

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sum::^x8{Enter}2211{Enter}

#HotIf WinActive("i)Gedit")
::\sum::^+u2211{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sum::∑


;; Glyph: '−' Descr: MINUS SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\minus::^x8{Enter}2212{Enter}

#HotIf WinActive("i)Gedit")
::\minus::^+u2212{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\minus::−


;; Glyph: '∓' Descr: MINUS-OR-PLUS SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\mp::^x8{Enter}2213{Enter}

#HotIf WinActive("i)Gedit")
::\mp::^+u2213{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\mp::∓


;; Glyph: '∔' Descr: DOT PLUS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\dotplus::^x8{Enter}2214{Enter}

#HotIf WinActive("i)Gedit")
::\dotplus::^+u2214{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\dotplus::∔


;; Glyph: '∖' Descr: SET MINUS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\setminus::^x8{Enter}2216{Enter}

#HotIf WinActive("i)Gedit")
::\setminus::^+u2216{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\setminus::∖


;; Glyph: '∖' Descr: SET MINUS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\smallsetminus::^x8{Enter}2216{Enter}

#HotIf WinActive("i)Gedit")
::\smallsetminus::^+u2216{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\smallsetminus::∖


;; Glyph: '∗' Descr: ASTERISK OPERATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ast::^x8{Enter}2217{Enter}

#HotIf WinActive("i)Gedit")
::\ast::^+u2217{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ast::∗


;; Glyph: '∘' Descr: RING OPERATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\circ::^x8{Enter}2218{Enter}

#HotIf WinActive("i)Gedit")
::\circ::^+u2218{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\circ::∘


;; Glyph: '√' Descr: SQUARE ROOT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\surd::^x8{Enter}221a{Enter}

#HotIf WinActive("i)Gedit")
::\surd::^+u221a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\surd::√


#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sqrt::^x8{Enter}221a{Enter}

#HotIf WinActive("i)Gedit")
::\sqrt::^+u221a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sqrt::√


;; Glyph: '∝' Descr: PROPORTIONAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\propto::^x8{Enter}221d{Enter}

#HotIf WinActive("i)Gedit")
::\propto::^+u221d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\propto::∝


;; Glyph: '∝' Descr: PROPORTIONAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\varpropto::^x8{Enter}221d{Enter}

#HotIf WinActive("i)Gedit")
::\varpropto::^+u221d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\varpropto::∝


;; Glyph: '∞' Descr: INFINITY

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\infty::^x8{Enter}221e{Enter}

#HotIf WinActive("i)Gedit")
::\infty::^+u221e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\infty::∞


;; Glyph: '∠' Descr: ANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\angle::^x8{Enter}2220{Enter}

#HotIf WinActive("i)Gedit")
::\angle::^+u2220{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\angle::∠


;; Glyph: '∡' Descr: MEASURED ANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\measuredangle::^x8{Enter}2221{Enter}

#HotIf WinActive("i)Gedit")
::\measuredangle::^+u2221{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\measuredangle::∡


;; Glyph: '∢' Descr: SPHERICAL ANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sphericalangle::^x8{Enter}2222{Enter}

#HotIf WinActive("i)Gedit")
::\sphericalangle::^+u2222{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sphericalangle::∢


;; Glyph: '∣' Descr: DIVIDES

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\mid::^x8{Enter}2223{Enter}

#HotIf WinActive("i)Gedit")
::\mid::^+u2223{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\mid::∣


;; Glyph: '∣' Descr: DIVIDES

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\shortmid::^x8{Enter}2223{Enter}

#HotIf WinActive("i)Gedit")
::\shortmid::^+u2223{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\shortmid::∣


;; Glyph: '∤' Descr: DOES NOT DIVIDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nmid::^x8{Enter}2224{Enter}

#HotIf WinActive("i)Gedit")
::\nmid::^+u2224{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nmid::∤


;; Glyph: '∤' Descr: DOES NOT DIVIDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nshortmid::^x8{Enter}2224{Enter}

#HotIf WinActive("i)Gedit")
::\nshortmid::^+u2224{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nshortmid::∤


;; Glyph: '∥' Descr: PARALLEL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\parallel::^x8{Enter}2225{Enter}

#HotIf WinActive("i)Gedit")
::\parallel::^+u2225{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\parallel::∥


;; Glyph: '∥' Descr: PARALLEL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\shortparallel::^x8{Enter}2225{Enter}

#HotIf WinActive("i)Gedit")
::\shortparallel::^+u2225{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\shortparallel::∥


;; Glyph: '∦' Descr: NOT PARALLEL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nparallel::^x8{Enter}2226{Enter}

#HotIf WinActive("i)Gedit")
::\nparallel::^+u2226{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nparallel::∦


;; Glyph: '∦' Descr: NOT PARALLEL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nshortparallel::^x8{Enter}2226{Enter}

#HotIf WinActive("i)Gedit")
::\nshortparallel::^+u2226{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nshortparallel::∦


;; Glyph: '∧' Descr: LOGICAL AND

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\wedge::^x8{Enter}2227{Enter}

#HotIf WinActive("i)Gedit")
::\wedge::^+u2227{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\wedge::∧

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\land::^x8{Enter}2227{Enter}

#HotIf WinActive("i)Gedit")
::\land::^+u2227{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\land::∧


;; Glyph: '∨' Descr: LOGICAL OR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vee::^x8{Enter}2228{Enter}

#HotIf WinActive("i)Gedit")
::\vee::^+u2228{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vee::∨

;; Glyph: '∨' Descr: LOGICAL OR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lor::^x8{Enter}2228{Enter}

#HotIf WinActive("i)Gedit")
::\lor::^+u2228{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lor::∨


;; Glyph: '∩' Descr: INTERSECTION

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cap::^x8{Enter}2229{Enter}

#HotIf WinActive("i)Gedit")
::\cap::^+u2229{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cap::∩


;; Glyph: '∪' Descr: UNION

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cup::^x8{Enter}222a{Enter}

#HotIf WinActive("i)Gedit")
::\cup::^+u222a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cup::∪


;; Glyph: '∫' Descr: INTEGRAL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\int::^x8{Enter}222b{Enter}

#HotIf WinActive("i)Gedit")
::\int::^+u222b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\int::∫


;; Glyph: '∮' Descr: CONTOUR INTEGRAL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\oint::^x8{Enter}222e{Enter}

#HotIf WinActive("i)Gedit")
::\oint::^+u222e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\oint::∮


;; Glyph: '∴' Descr: THEREFORE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\therefore::^x8{Enter}2234{Enter}

#HotIf WinActive("i)Gedit")
::\therefore::^+u2234{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\therefore::∴


;; Glyph: '∵' Descr: BECAUSE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\because::^x8{Enter}2235{Enter}

#HotIf WinActive("i)Gedit")
::\because::^+u2235{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\because::∵


;; Glyph: '∼' Descr: TILDE OPERATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sim::^x8{Enter}223c{Enter}

#HotIf WinActive("i)Gedit")
::\sim::^+u223c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sim::∼


;; Glyph: '∼' Descr: TILDE OPERATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\thicksim::^x8{Enter}223c{Enter}

#HotIf WinActive("i)Gedit")
::\thicksim::^+u223c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\thicksim::∼


;; Glyph: '∽' Descr: REVERSED TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\backsim::^x8{Enter}223d{Enter}

#HotIf WinActive("i)Gedit")
::\backsim::^+u223d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\backsim::∽


;; Glyph: '≀' Descr: WREATH PRODUCT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\wr::^x8{Enter}2240{Enter}

#HotIf WinActive("i)Gedit")
::\wr::^+u2240{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\wr::≀


;; Glyph: '≁' Descr: NOT TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nsim::^x8{Enter}2241{Enter}

#HotIf WinActive("i)Gedit")
::\nsim::^+u2241{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nsim::≁


;; Glyph: '≃' Descr: ASYMPTOTICALLY EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\simeq::^x8{Enter}2243{Enter}

#HotIf WinActive("i)Gedit")
::\simeq::^+u2243{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\simeq::≃


;; Glyph: '≄' Descr: NOT ASYMPTOTICALLY EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nsimeq::^x8{Enter}2244{Enter}

#HotIf WinActive("i)Gedit")
::\nsimeq::^+u2244{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nsimeq::≄


;; Glyph: '≅' Descr: APPROXIMATELY EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cong::^x8{Enter}2245{Enter}

#HotIf WinActive("i)Gedit")
::\cong::^+u2245{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cong::≅


;; Glyph: '≇' Descr: NEITHER APPROXIMATELY NOR ACTUALLY EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ncong::^x8{Enter}2247{Enter}

#HotIf WinActive("i)Gedit")
::\ncong::^+u2247{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ncong::≇


;; Glyph: '≈' Descr: ALMOST EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\approx::^x8{Enter}2248{Enter}

#HotIf WinActive("i)Gedit")
::\approx::^+u2248{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\approx::≈


;; Glyph: '≈' Descr: ALMOST EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\thickapprox::^x8{Enter}2248{Enter}

#HotIf WinActive("i)Gedit")
::\thickapprox::^+u2248{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\thickapprox::≈


;; Glyph: '≉' Descr: NOT ALMOST EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\napprox::^x8{Enter}2249{Enter}

#HotIf WinActive("i)Gedit")
::\napprox::^+u2249{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\napprox::≉


;; Glyph: '≊' Descr: ALMOST EQUAL OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\approxeq::^x8{Enter}224a{Enter}

#HotIf WinActive("i)Gedit")
::\approxeq::^+u224a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\approxeq::≊


;; Glyph: '≌' Descr: ALL EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\backcong::^x8{Enter}224c{Enter}

#HotIf WinActive("i)Gedit")
::\backcong::^+u224c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\backcong::≌


;; Glyph: '≍' Descr: EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\asymp::^x8{Enter}224d{Enter}

#HotIf WinActive("i)Gedit")
::\asymp::^+u224d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\asymp::≍


;; Glyph: '≎' Descr: GEOMETRICALLY EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Bumpeq::^x8{Enter}224e{Enter}

#HotIf WinActive("i)Gedit")
::\Bumpeq::^+u224e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Bumpeq::≎


;; Glyph: '≏' Descr: DIFFERENCE BETWEEN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bumpeq::^x8{Enter}224f{Enter}

#HotIf WinActive("i)Gedit")
::\bumpeq::^+u224f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bumpeq::≏


;; Glyph: '≐' Descr: APPROACHES THE LIMIT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\doteq::^x8{Enter}2250{Enter}

#HotIf WinActive("i)Gedit")
::\doteq::^+u2250{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\doteq::≐


;; Glyph: '≑' Descr: GEOMETRICALLY EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\doteqdot::^x8{Enter}2251{Enter}

#HotIf WinActive("i)Gedit")
::\doteqdot::^+u2251{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\doteqdot::≑


;; Glyph: '≒' Descr: APPROXIMATELY EQUAL TO OR THE IMAGE OF

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\fallingdotseq::^x8{Enter}2252{Enter}

#HotIf WinActive("i)Gedit")
::\fallingdotseq::^+u2252{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\fallingdotseq::≒


;; Glyph: '≓' Descr: IMAGE OF OR APPROXIMATELY EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\risingdotseq::^x8{Enter}2253{Enter}

#HotIf WinActive("i)Gedit")
::\risingdotseq::^+u2253{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\risingdotseq::≓


;; Glyph: '≔' Descr: COLON EQUALS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\coloneq::^x8{Enter}2254{Enter}

#HotIf WinActive("i)Gedit")
::\coloneq::^+u2254{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\coloneq::≔


;; Glyph: '≕' Descr: EQUALS COLON

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\eqcolon::^x8{Enter}2255{Enter}

#HotIf WinActive("i)Gedit")
::\eqcolon::^+u2255{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\eqcolon::≕


;; Glyph: '≖' Descr: RING IN EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\eqcirc::^x8{Enter}2256{Enter}

#HotIf WinActive("i)Gedit")
::\eqcirc::^+u2256{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\eqcirc::≖


;; Glyph: '≗' Descr: RING EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\circeq::^x8{Enter}2257{Enter}

#HotIf WinActive("i)Gedit")
::\circeq::^+u2257{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\circeq::≗


;; Glyph: '≙' Descr: ESTIMATES

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\defs::^x8{Enter}2259{Enter}

#HotIf WinActive("i)Gedit")
::\defs::^+u2259{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\defs::≙


;; Glyph: '≜' Descr: DELTA EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\triangleq::^x8{Enter}225c{Enter}

#HotIf WinActive("i)Gedit")
::\triangleq::^+u225c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\triangleq::≜


;; Glyph: '≠' Descr: NOT EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ne::^x8{Enter}2260{Enter}

#HotIf WinActive("i)Gedit")
::\ne::^+u2260{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ne::≠


;; Glyph: '≠' Descr: NOT EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\neq::^x8{Enter}2260{Enter}

#HotIf WinActive("i)Gedit")
::\neq::^+u2260{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\neq::≠


;; Glyph: '≡' Descr: IDENTICAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\equiv::^x8{Enter}2261{Enter}

#HotIf WinActive("i)Gedit")
::\equiv::^+u2261{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\equiv::≡


;; Glyph: '≢' Descr: NOT IDENTICAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nequiv::^x8{Enter}2262{Enter}

#HotIf WinActive("i)Gedit")
::\nequiv::^+u2262{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nequiv::≢


;; Glyph: '≤' Descr: LESS-THAN OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\le::^x8{Enter}2264{Enter}

#HotIf WinActive("i)Gedit")
::\le::^+u2264{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\le::≤


;; Glyph: '≤' Descr: LESS-THAN OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leq::^x8{Enter}2264{Enter}

#HotIf WinActive("i)Gedit")
::\leq::^+u2264{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leq::≤


;; Glyph: '≤' Descr: LESS-THAN OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leqslant::^x8{Enter}2264{Enter}

#HotIf WinActive("i)Gedit")
::\leqslant::^+u2264{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leqslant::≤


;; Glyph: '≥' Descr: GREATER-THAN OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ge::^x8{Enter}2265{Enter}

#HotIf WinActive("i)Gedit")
::\ge::^+u2265{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ge::≥


;; Glyph: '≥' Descr: GREATER-THAN OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\geq::^x8{Enter}2265{Enter}

#HotIf WinActive("i)Gedit")
::\geq::^+u2265{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\geq::≥


;; Glyph: '≥' Descr: GREATER-THAN OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\geqslant::^x8{Enter}2265{Enter}

#HotIf WinActive("i)Gedit")
::\geqslant::^+u2265{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\geqslant::≥


;; Glyph: '≦' Descr: LESS-THAN OVER EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leqq::^x8{Enter}2266{Enter}

#HotIf WinActive("i)Gedit")
::\leqq::^+u2266{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leqq::≦


;; Glyph: '≧' Descr: GREATER-THAN OVER EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\geqq::^x8{Enter}2267{Enter}

#HotIf WinActive("i)Gedit")
::\geqq::^+u2267{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\geqq::≧


;; Glyph: '≨' Descr: LESS-THAN BUT NOT EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lneq::^x8{Enter}2268{Enter}

#HotIf WinActive("i)Gedit")
::\lneq::^+u2268{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lneq::≨


;; Glyph: '≨' Descr: LESS-THAN BUT NOT EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lneqq::^x8{Enter}2268{Enter}

#HotIf WinActive("i)Gedit")
::\lneqq::^+u2268{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lneqq::≨


;; Glyph: '≨' Descr: LESS-THAN BUT NOT EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lvertneqq::^x8{Enter}2268{Enter}

#HotIf WinActive("i)Gedit")
::\lvertneqq::^+u2268{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lvertneqq::≨


;; Glyph: '≩' Descr: GREATER-THAN BUT NOT EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gneq::^x8{Enter}2269{Enter}

#HotIf WinActive("i)Gedit")
::\gneq::^+u2269{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gneq::≩


;; Glyph: '≩' Descr: GREATER-THAN BUT NOT EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gneqq::^x8{Enter}2269{Enter}

#HotIf WinActive("i)Gedit")
::\gneqq::^+u2269{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gneqq::≩


;; Glyph: '≩' Descr: GREATER-THAN BUT NOT EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gvertneqq::^x8{Enter}2269{Enter}

#HotIf WinActive("i)Gedit")
::\gvertneqq::^+u2269{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gvertneqq::≩


;; Glyph: '≪' Descr: MUCH LESS-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ll::^x8{Enter}226a{Enter}

#HotIf WinActive("i)Gedit")
::\ll::^+u226a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ll::≪


;; Glyph: '≫' Descr: MUCH GREATER-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gg::^x8{Enter}226b{Enter}

#HotIf WinActive("i)Gedit")
::\gg::^+u226b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gg::≫


;; Glyph: '≬' Descr: BETWEEN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\between::^x8{Enter}226c{Enter}

#HotIf WinActive("i)Gedit")
::\between::^+u226c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\between::≬


;; Glyph: '≮' Descr: NOT LESS-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nless::^x8{Enter}226e{Enter}

#HotIf WinActive("i)Gedit")
::\nless::^+u226e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nless::≮


;; Glyph: '≯' Descr: NOT GREATER-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ngtr::^x8{Enter}226f{Enter}

#HotIf WinActive("i)Gedit")
::\ngtr::^+u226f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ngtr::≯


;; Glyph: '≰' Descr: NEITHER LESS-THAN NOR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nleq::^x8{Enter}2270{Enter}

#HotIf WinActive("i)Gedit")
::\nleq::^+u2270{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nleq::≰


;; Glyph: '≰' Descr: NEITHER LESS-THAN NOR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nleqq::^x8{Enter}2270{Enter}

#HotIf WinActive("i)Gedit")
::\nleqq::^+u2270{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nleqq::≰


;; Glyph: '≰' Descr: NEITHER LESS-THAN NOR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nleqslant::^x8{Enter}2270{Enter}

#HotIf WinActive("i)Gedit")
::\nleqslant::^+u2270{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nleqslant::≰


;; Glyph: '≱' Descr: NEITHER GREATER-THAN NOR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ngeq::^x8{Enter}2271{Enter}

#HotIf WinActive("i)Gedit")
::\ngeq::^+u2271{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ngeq::≱


;; Glyph: '≱' Descr: NEITHER GREATER-THAN NOR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ngeqq::^x8{Enter}2271{Enter}

#HotIf WinActive("i)Gedit")
::\ngeqq::^+u2271{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ngeqq::≱


;; Glyph: '≱' Descr: NEITHER GREATER-THAN NOR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ngeqslant::^x8{Enter}2271{Enter}

#HotIf WinActive("i)Gedit")
::\ngeqslant::^+u2271{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ngeqslant::≱


;; Glyph: '≲' Descr: LESS-THAN OR EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lessapprox::^x8{Enter}2272{Enter}

#HotIf WinActive("i)Gedit")
::\lessapprox::^+u2272{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lessapprox::≲


;; Glyph: '≲' Descr: LESS-THAN OR EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lesssim::^x8{Enter}2272{Enter}

#HotIf WinActive("i)Gedit")
::\lesssim::^+u2272{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lesssim::≲


;; Glyph: '≳' Descr: GREATER-THAN OR EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gtrapprox::^x8{Enter}2273{Enter}

#HotIf WinActive("i)Gedit")
::\gtrapprox::^+u2273{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gtrapprox::≳


;; Glyph: '≳' Descr: GREATER-THAN OR EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gtrsim::^x8{Enter}2273{Enter}

#HotIf WinActive("i)Gedit")
::\gtrsim::^+u2273{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gtrsim::≳


;; Glyph: '≶' Descr: LESS-THAN OR GREATER-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lessgtr::^x8{Enter}2276{Enter}

#HotIf WinActive("i)Gedit")
::\lessgtr::^+u2276{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lessgtr::≶


;; Glyph: '≷' Descr: GREATER-THAN OR LESS-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gtrless::^x8{Enter}2277{Enter}

#HotIf WinActive("i)Gedit")
::\gtrless::^+u2277{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gtrless::≷


;; Glyph: '≺' Descr: PRECEDES

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\prec::^x8{Enter}227a{Enter}

#HotIf WinActive("i)Gedit")
::\prec::^+u227a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\prec::≺


;; Glyph: '≻' Descr: SUCCEEDS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\succ::^x8{Enter}227b{Enter}

#HotIf WinActive("i)Gedit")
::\succ::^+u227b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\succ::≻


;; Glyph: '≼' Descr: PRECEDES OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\curlypreceq::^x8{Enter}227c{Enter}

#HotIf WinActive("i)Gedit")
::\curlypreceq::^+u227c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\curlypreceq::≼


;; Glyph: '≼' Descr: PRECEDES OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\preceq::^x8{Enter}227c{Enter}

#HotIf WinActive("i)Gedit")
::\preceq::^+u227c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\preceq::≼


;; Glyph: '≽' Descr: SUCCEEDS OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\succcurlyeq::^x8{Enter}227d{Enter}

#HotIf WinActive("i)Gedit")
::\succcurlyeq::^+u227d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\succcurlyeq::≽


;; Glyph: '≽' Descr: SUCCEEDS OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\succeq::^x8{Enter}227d{Enter}

#HotIf WinActive("i)Gedit")
::\succeq::^+u227d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\succeq::≽


;; Glyph: '≾' Descr: PRECEDES OR EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\precapprox::^x8{Enter}227e{Enter}

#HotIf WinActive("i)Gedit")
::\precapprox::^+u227e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\precapprox::≾


;; Glyph: '≾' Descr: PRECEDES OR EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\precsim::^x8{Enter}227e{Enter}

#HotIf WinActive("i)Gedit")
::\precsim::^+u227e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\precsim::≾


;; Glyph: '≿' Descr: SUCCEEDS OR EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\succapprox::^x8{Enter}227f{Enter}

#HotIf WinActive("i)Gedit")
::\succapprox::^+u227f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\succapprox::≿


;; Glyph: '≿' Descr: SUCCEEDS OR EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\succsim::^x8{Enter}227f{Enter}

#HotIf WinActive("i)Gedit")
::\succsim::^+u227f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\succsim::≿


;; Glyph: '⊀' Descr: DOES NOT PRECEDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nprec::^x8{Enter}2280{Enter}

#HotIf WinActive("i)Gedit")
::\nprec::^+u2280{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nprec::⊀


;; Glyph: '⊁' Descr: DOES NOT SUCCEED

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nsucc::^x8{Enter}2281{Enter}

#HotIf WinActive("i)Gedit")
::\nsucc::^+u2281{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nsucc::⊁


;; Glyph: '⊂' Descr: SUBSET OF

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\subset::^x8{Enter}2282{Enter}

#HotIf WinActive("i)Gedit")
::\subset::^+u2282{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\subset::⊂


;; Glyph: '⊃' Descr: SUPERSET OF

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\supset::^x8{Enter}2283{Enter}

#HotIf WinActive("i)Gedit")
::\supset::^+u2283{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\supset::⊃


;; Glyph: '⊄' Descr: NOT A SUBSET OF

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nsubset::^x8{Enter}2284{Enter}

#HotIf WinActive("i)Gedit")
::\nsubset::^+u2284{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nsubset::⊄


;; Glyph: '⊅' Descr: NOT A SUPERSET OF

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nsupset::^x8{Enter}2285{Enter}

#HotIf WinActive("i)Gedit")
::\nsupset::^+u2285{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nsupset::⊅


;; Glyph: '⊆' Descr: SUBSET OF OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\subseteq::^x8{Enter}2286{Enter}

#HotIf WinActive("i)Gedit")
::\subseteq::^+u2286{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\subseteq::⊆


;; Glyph: '⊆' Descr: SUBSET OF OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\subseteqq::^x8{Enter}2286{Enter}

#HotIf WinActive("i)Gedit")
::\subseteqq::^+u2286{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\subseteqq::⊆


;; Glyph: '⊇' Descr: SUPERSET OF OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\supseteq::^x8{Enter}2287{Enter}

#HotIf WinActive("i)Gedit")
::\supseteq::^+u2287{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\supseteq::⊇


;; Glyph: '⊇' Descr: SUPERSET OF OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\supseteqq::^x8{Enter}2287{Enter}

#HotIf WinActive("i)Gedit")
::\supseteqq::^+u2287{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\supseteqq::⊇


;; Glyph: '⊈' Descr: NEITHER A SUBSET OF NOR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nsubseteq::^x8{Enter}2288{Enter}

#HotIf WinActive("i)Gedit")
::\nsubseteq::^+u2288{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nsubseteq::⊈


;; Glyph: '⊈' Descr: NEITHER A SUBSET OF NOR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nsubseteqq::^x8{Enter}2288{Enter}

#HotIf WinActive("i)Gedit")
::\nsubseteqq::^+u2288{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nsubseteqq::⊈


;; Glyph: '⊉' Descr: NEITHER A SUPERSET OF NOR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nsupseteq::^x8{Enter}2289{Enter}

#HotIf WinActive("i)Gedit")
::\nsupseteq::^+u2289{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nsupseteq::⊉


;; Glyph: '⊉' Descr: NEITHER A SUPERSET OF NOR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nsupseteqq::^x8{Enter}2289{Enter}

#HotIf WinActive("i)Gedit")
::\nsupseteqq::^+u2289{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nsupseteqq::⊉


;; Glyph: '⊊' Descr: SUBSET OF WITH NOT EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\subsetneq::^x8{Enter}228a{Enter}

#HotIf WinActive("i)Gedit")
::\subsetneq::^+u228a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\subsetneq::⊊


;; Glyph: '⊊' Descr: SUBSET OF WITH NOT EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\subsetneqq::^x8{Enter}228a{Enter}

#HotIf WinActive("i)Gedit")
::\subsetneqq::^+u228a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\subsetneqq::⊊


;; Glyph: '⊋' Descr: SUPERSET OF WITH NOT EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\supsetneq::^x8{Enter}228b{Enter}

#HotIf WinActive("i)Gedit")
::\supsetneq::^+u228b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\supsetneq::⊋


;; Glyph: '⊋' Descr: SUPERSET OF WITH NOT EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\supsetneqq::^x8{Enter}228b{Enter}

#HotIf WinActive("i)Gedit")
::\supsetneqq::^+u228b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\supsetneqq::⊋


;; Glyph: '⊎' Descr: MULTISET UNION

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\uplus::^x8{Enter}228e{Enter}

#HotIf WinActive("i)Gedit")
::\uplus::^+u228e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\uplus::⊎


;; Glyph: '⊏' Descr: SQUARE IMAGE OF

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sqsubset::^x8{Enter}228f{Enter}

#HotIf WinActive("i)Gedit")
::\sqsubset::^+u228f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sqsubset::⊏


;; Glyph: '⊐' Descr: SQUARE ORIGINAL OF

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sqsupset::^x8{Enter}2290{Enter}

#HotIf WinActive("i)Gedit")
::\sqsupset::^+u2290{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sqsupset::⊐


;; Glyph: '⊑' Descr: SQUARE IMAGE OF OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sqsubseteq::^x8{Enter}2291{Enter}

#HotIf WinActive("i)Gedit")
::\sqsubseteq::^+u2291{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sqsubseteq::⊑


;; Glyph: '⊒' Descr: SQUARE ORIGINAL OF OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sqsupseteq::^x8{Enter}2292{Enter}

#HotIf WinActive("i)Gedit")
::\sqsupseteq::^+u2292{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sqsupseteq::⊒


;; Glyph: '⊓' Descr: SQUARE CAP

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sqcap::^x8{Enter}2293{Enter}

#HotIf WinActive("i)Gedit")
::\sqcap::^+u2293{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sqcap::⊓


;; Glyph: '⊔' Descr: SQUARE CUP

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sqcup::^x8{Enter}2294{Enter}

#HotIf WinActive("i)Gedit")
::\sqcup::^+u2294{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sqcup::⊔


;; Glyph: '⊕' Descr: CIRCLED PLUS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\oplus::^x8{Enter}2295{Enter}

#HotIf WinActive("i)Gedit")
::\oplus::^+u2295{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\oplus::⊕


;; Glyph: '⊖' Descr: CIRCLED MINUS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ominus::^x8{Enter}2296{Enter}

#HotIf WinActive("i)Gedit")
::\ominus::^+u2296{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ominus::⊖


;; Glyph: '⊗' Descr: CIRCLED TIMES

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\otimes::^x8{Enter}2297{Enter}

#HotIf WinActive("i)Gedit")
::\otimes::^+u2297{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\otimes::⊗


;; Glyph: '⊘' Descr: CIRCLED DIVISION SLASH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\oslash::^x8{Enter}2298{Enter}

#HotIf WinActive("i)Gedit")
::\oslash::^+u2298{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\oslash::⊘


;; Glyph: '⊙' Descr: CIRCLED DOT OPERATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\odot::^x8{Enter}2299{Enter}

#HotIf WinActive("i)Gedit")
::\odot::^+u2299{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\odot::⊙


;; Glyph: '⊚' Descr: CIRCLED RING OPERATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\circledcirc::^x8{Enter}229a{Enter}

#HotIf WinActive("i)Gedit")
::\circledcirc::^+u229a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\circledcirc::⊚


;; Glyph: '⊛' Descr: CIRCLED ASTERISK OPERATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\circledast::^x8{Enter}229b{Enter}

#HotIf WinActive("i)Gedit")
::\circledast::^+u229b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\circledast::⊛


;; Glyph: '⊝' Descr: CIRCLED DASH

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\circleddash::^x8{Enter}229d{Enter}

#HotIf WinActive("i)Gedit")
::\circleddash::^+u229d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\circleddash::⊝


;; Glyph: '⊞' Descr: SQUARED PLUS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\boxplus::^x8{Enter}229e{Enter}

#HotIf WinActive("i)Gedit")
::\boxplus::^+u229e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\boxplus::⊞


;; Glyph: '⊟' Descr: SQUARED MINUS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\boxminus::^x8{Enter}229f{Enter}

#HotIf WinActive("i)Gedit")
::\boxminus::^+u229f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\boxminus::⊟


;; Glyph: '⊠' Descr: SQUARED TIMES

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\boxtimes::^x8{Enter}22a0{Enter}

#HotIf WinActive("i)Gedit")
::\boxtimes::^+u22a0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\boxtimes::⊠


;; Glyph: '⊡' Descr: SQUARED DOT OPERATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\dotsquare::^x8{Enter}22a1{Enter}

#HotIf WinActive("i)Gedit")
::\dotsquare::^+u22a1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\dotsquare::⊡


;; Glyph: '⊢' Descr: RIGHT TACK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vdash::^x8{Enter}22a2{Enter}

#HotIf WinActive("i)Gedit")
::\vdash::^+u22a2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vdash::⊢


;; Glyph: '⊣' Descr: LEFT TACK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\dashv::^x8{Enter}22a3{Enter}

#HotIf WinActive("i)Gedit")
::\dashv::^+u22a3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\dashv::⊣


;; Glyph: '⊤' Descr: DOWN TACK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\top::^x8{Enter}22a4{Enter}

#HotIf WinActive("i)Gedit")
::\top::^+u22a4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\top::⊤


;; Glyph: '⊥' Descr: UP TACK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bot::^x8{Enter}22a5{Enter}

#HotIf WinActive("i)Gedit")
::\bot::^+u22a5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bot::⊥


;; Glyph: '⊥' Descr: UP TACK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\perp::^x8{Enter}22a5{Enter}

#HotIf WinActive("i)Gedit")
::\perp::^+u22a5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\perp::⊥


;; Glyph: '⊧' Descr: MODELS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\models::^x8{Enter}22a7{Enter}

#HotIf WinActive("i)Gedit")
::\models::^+u22a7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\models::⊧


;; Glyph: '⊨' Descr: TRUE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vDash::^x8{Enter}22a8{Enter}

#HotIf WinActive("i)Gedit")
::\vDash::^+u22a8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vDash::⊨


;; Glyph: '⊩' Descr: FORCES

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Vdash::^x8{Enter}22a9{Enter}

#HotIf WinActive("i)Gedit")
::\Vdash::^+u22a9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Vdash::⊩


;; Glyph: '⊪' Descr: TRIPLE VERTICAL BAR RIGHT TURNSTILE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Vvdash::^x8{Enter}22aa{Enter}

#HotIf WinActive("i)Gedit")
::\Vvdash::^+u22aa{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Vvdash::⊪


;; Glyph: '⊬' Descr: DOES NOT PROVE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nvdash::^x8{Enter}22ac{Enter}

#HotIf WinActive("i)Gedit")
::\nvdash::^+u22ac{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nvdash::⊬


;; Glyph: '⊭' Descr: NOT TRUE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nvDash::^x8{Enter}22ad{Enter}

#HotIf WinActive("i)Gedit")
::\nvDash::^+u22ad{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nvDash::⊭


;; Glyph: '⊮' Descr: DOES NOT FORCE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nVdash::^x8{Enter}22ae{Enter}

#HotIf WinActive("i)Gedit")
::\nVdash::^+u22ae{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nVdash::⊮


;; Glyph: '⊯' Descr: NEGATED DOUBLE VERTICAL BAR DOUBLE RIGHT TURNSTILE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nVDash::^x8{Enter}22af{Enter}

#HotIf WinActive("i)Gedit")
::\nVDash::^+u22af{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nVDash::⊯


;; Glyph: '⊲' Descr: NORMAL SUBGROUP OF

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vartriangleleft::^x8{Enter}22b2{Enter}

#HotIf WinActive("i)Gedit")
::\vartriangleleft::^+u22b2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vartriangleleft::⊲


;; Glyph: '⊳' Descr: CONTAINS AS NORMAL SUBGROUP

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vartriangleright::^x8{Enter}22b3{Enter}

#HotIf WinActive("i)Gedit")
::\vartriangleright::^+u22b3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vartriangleright::⊳


;; Glyph: '⊴' Descr: NORMAL SUBGROUP OF OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\trianglelefteq::^x8{Enter}22b4{Enter}

#HotIf WinActive("i)Gedit")
::\trianglelefteq::^+u22b4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\trianglelefteq::⊴


;; Glyph: '⊵' Descr: CONTAINS AS NORMAL SUBGROUP OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\trianglerighteq::^x8{Enter}22b5{Enter}

#HotIf WinActive("i)Gedit")
::\trianglerighteq::^+u22b5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\trianglerighteq::⊵


;; Glyph: '⊸' Descr: MULTIMAP

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\multimap::^x8{Enter}22b8{Enter}

#HotIf WinActive("i)Gedit")
::\multimap::^+u22b8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\multimap::⊸


;; Glyph: '⊺' Descr: INTERCALATE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\intercal::^x8{Enter}22ba{Enter}

#HotIf WinActive("i)Gedit")
::\intercal::^+u22ba{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\intercal::⊺


;; Glyph: '⊻' Descr: XOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\veebar::^x8{Enter}22bb{Enter}

#HotIf WinActive("i)Gedit")
::\veebar::^+u22bb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\veebar::⊻


;; Glyph: '⊼' Descr: NAND

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\barwedge::^x8{Enter}22bc{Enter}

#HotIf WinActive("i)Gedit")
::\barwedge::^+u22bc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\barwedge::⊼


;; Glyph: '⋀' Descr: N-ARY LOGICAL AND

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bigwedge::^x8{Enter}22c0{Enter}

#HotIf WinActive("i)Gedit")
::\bigwedge::^+u22c0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bigwedge::⋀


;; Glyph: '⋁' Descr: N-ARY LOGICAL OR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bigvee::^x8{Enter}22c1{Enter}

#HotIf WinActive("i)Gedit")
::\bigvee::^+u22c1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bigvee::⋁


;; Glyph: '⋂' Descr: N-ARY INTERSECTION

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bigcap::^x8{Enter}22c2{Enter}

#HotIf WinActive("i)Gedit")
::\bigcap::^+u22c2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bigcap::⋂


;; Glyph: '⋃' Descr: N-ARY UNION

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bigcup::^x8{Enter}22c3{Enter}

#HotIf WinActive("i)Gedit")
::\bigcup::^+u22c3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bigcup::⋃


;; Glyph: '⋄' Descr: DIAMOND OPERATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\diamond::^x8{Enter}22c4{Enter}

#HotIf WinActive("i)Gedit")
::\diamond::^+u22c4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\diamond::⋄


;; Glyph: '⋆' Descr: STAR OPERATOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\star::^x8{Enter}22c6{Enter}

#HotIf WinActive("i)Gedit")
::\star::^+u22c6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\star::⋆


;; Glyph: '⋇' Descr: DIVISION TIMES

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\divideontimes::^x8{Enter}22c7{Enter}

#HotIf WinActive("i)Gedit")
::\divideontimes::^+u22c7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\divideontimes::⋇


;; Glyph: '⋈' Descr: BOWTIE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Join::^x8{Enter}22c8{Enter}

#HotIf WinActive("i)Gedit")
::\Join::^+u22c8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Join::⋈


;; Glyph: '⋈' Descr: BOWTIE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bowtie::^x8{Enter}22c8{Enter}

#HotIf WinActive("i)Gedit")
::\bowtie::^+u22c8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bowtie::⋈


;; Glyph: '⋉' Descr: LEFT NORMAL FACTOR SEMIDIRECT PRODUCT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ltimes::^x8{Enter}22c9{Enter}

#HotIf WinActive("i)Gedit")
::\ltimes::^+u22c9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ltimes::⋉


;; Glyph: '⋊' Descr: RIGHT NORMAL FACTOR SEMIDIRECT PRODUCT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rtimes::^x8{Enter}22ca{Enter}

#HotIf WinActive("i)Gedit")
::\rtimes::^+u22ca{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rtimes::⋊


;; Glyph: '⋋' Descr: LEFT SEMIDIRECT PRODUCT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\leftthreetimes::^x8{Enter}22cb{Enter}

#HotIf WinActive("i)Gedit")
::\leftthreetimes::^+u22cb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\leftthreetimes::⋋


;; Glyph: '⋌' Descr: RIGHT SEMIDIRECT PRODUCT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rightthreetimes::^x8{Enter}22cc{Enter}

#HotIf WinActive("i)Gedit")
::\rightthreetimes::^+u22cc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rightthreetimes::⋌


;; Glyph: '⋍' Descr: REVERSED TILDE EQUALS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\backsimeq::^x8{Enter}22cd{Enter}

#HotIf WinActive("i)Gedit")
::\backsimeq::^+u22cd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\backsimeq::⋍


;; Glyph: '⋎' Descr: CURLY LOGICAL OR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\curlyvee::^x8{Enter}22ce{Enter}

#HotIf WinActive("i)Gedit")
::\curlyvee::^+u22ce{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\curlyvee::⋎


;; Glyph: '⋏' Descr: CURLY LOGICAL AND

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\curlywedge::^x8{Enter}22cf{Enter}

#HotIf WinActive("i)Gedit")
::\curlywedge::^+u22cf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\curlywedge::⋏


;; Glyph: '⋐' Descr: DOUBLE SUBSET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Subset::^x8{Enter}22d0{Enter}

#HotIf WinActive("i)Gedit")
::\Subset::^+u22d0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Subset::⋐


;; Glyph: '⋑' Descr: DOUBLE SUPERSET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Supset::^x8{Enter}22d1{Enter}

#HotIf WinActive("i)Gedit")
::\Supset::^+u22d1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Supset::⋑


;; Glyph: '⋒' Descr: DOUBLE INTERSECTION

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Cap::^x8{Enter}22d2{Enter}

#HotIf WinActive("i)Gedit")
::\Cap::^+u22d2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Cap::⋒


;; Glyph: '⋓' Descr: DOUBLE UNION

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Cup::^x8{Enter}22d3{Enter}

#HotIf WinActive("i)Gedit")
::\Cup::^+u22d3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Cup::⋓


;; Glyph: '⋔' Descr: PITCHFORK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\pitchfork::^x8{Enter}22d4{Enter}

#HotIf WinActive("i)Gedit")
::\pitchfork::^+u22d4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\pitchfork::⋔


;; Glyph: '⋖' Descr: LESS-THAN WITH DOT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lessdot::^x8{Enter}22d6{Enter}

#HotIf WinActive("i)Gedit")
::\lessdot::^+u22d6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lessdot::⋖


;; Glyph: '⋗' Descr: GREATER-THAN WITH DOT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gtrdot::^x8{Enter}22d7{Enter}

#HotIf WinActive("i)Gedit")
::\gtrdot::^+u22d7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gtrdot::⋗


;; Glyph: '⋘' Descr: VERY MUCH LESS-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Ll::^x8{Enter}22d8{Enter}

#HotIf WinActive("i)Gedit")
::\Ll::^+u22d8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Ll::⋘


;; Glyph: '⋙' Descr: VERY MUCH GREATER-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ggg::^x8{Enter}22d9{Enter}

#HotIf WinActive("i)Gedit")
::\ggg::^+u22d9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ggg::⋙


;; Glyph: '⋚' Descr: LESS-THAN EQUAL TO OR GREATER-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lesseqgtr::^x8{Enter}22da{Enter}

#HotIf WinActive("i)Gedit")
::\lesseqgtr::^+u22da{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lesseqgtr::⋚


;; Glyph: '⋚' Descr: LESS-THAN EQUAL TO OR GREATER-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lesseqqgtr::^x8{Enter}22da{Enter}

#HotIf WinActive("i)Gedit")
::\lesseqqgtr::^+u22da{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lesseqqgtr::⋚


;; Glyph: '⋛' Descr: GREATER-THAN EQUAL TO OR LESS-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gtreqless::^x8{Enter}22db{Enter}

#HotIf WinActive("i)Gedit")
::\gtreqless::^+u22db{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gtreqless::⋛


;; Glyph: '⋛' Descr: GREATER-THAN EQUAL TO OR LESS-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gtreqqless::^x8{Enter}22db{Enter}

#HotIf WinActive("i)Gedit")
::\gtreqqless::^+u22db{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gtreqqless::⋛


;; Glyph: '⋜' Descr: EQUAL TO OR LESS-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\eqslantless::^x8{Enter}22dc{Enter}

#HotIf WinActive("i)Gedit")
::\eqslantless::^+u22dc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\eqslantless::⋜


;; Glyph: '⋝' Descr: EQUAL TO OR GREATER-THAN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\eqslantgtr::^x8{Enter}22dd{Enter}

#HotIf WinActive("i)Gedit")
::\eqslantgtr::^+u22dd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\eqslantgtr::⋝


;; Glyph: '⋞' Descr: EQUAL TO OR PRECEDES

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\curlyeqprec::^x8{Enter}22de{Enter}

#HotIf WinActive("i)Gedit")
::\curlyeqprec::^+u22de{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\curlyeqprec::⋞


;; Glyph: '⋟' Descr: EQUAL TO OR SUCCEEDS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\curlyeqsucc::^x8{Enter}22df{Enter}

#HotIf WinActive("i)Gedit")
::\curlyeqsucc::^+u22df{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\curlyeqsucc::⋟


;; Glyph: '⋠' Descr: DOES NOT PRECEDE OR EQUAL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\npreceq::^x8{Enter}22e0{Enter}

#HotIf WinActive("i)Gedit")
::\npreceq::^+u22e0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\npreceq::⋠


;; Glyph: '⋡' Descr: DOES NOT SUCCEED OR EQUAL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nsucceq::^x8{Enter}22e1{Enter}

#HotIf WinActive("i)Gedit")
::\nsucceq::^+u22e1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nsucceq::⋡


;; Glyph: '⋦' Descr: LESS-THAN BUT NOT EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lnapprox::^x8{Enter}22e6{Enter}

#HotIf WinActive("i)Gedit")
::\lnapprox::^+u22e6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lnapprox::⋦


;; Glyph: '⋦' Descr: LESS-THAN BUT NOT EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lnsim::^x8{Enter}22e6{Enter}

#HotIf WinActive("i)Gedit")
::\lnsim::^+u22e6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lnsim::⋦


;; Glyph: '⋧' Descr: GREATER-THAN BUT NOT EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gnapprox::^x8{Enter}22e7{Enter}

#HotIf WinActive("i)Gedit")
::\gnapprox::^+u22e7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gnapprox::⋧


;; Glyph: '⋧' Descr: GREATER-THAN BUT NOT EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\gnsim::^x8{Enter}22e7{Enter}

#HotIf WinActive("i)Gedit")
::\gnsim::^+u22e7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\gnsim::⋧


;; Glyph: '⋨' Descr: PRECEDES BUT NOT EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\precnapprox::^x8{Enter}22e8{Enter}

#HotIf WinActive("i)Gedit")
::\precnapprox::^+u22e8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\precnapprox::⋨


;; Glyph: '⋨' Descr: PRECEDES BUT NOT EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\precnsim::^x8{Enter}22e8{Enter}

#HotIf WinActive("i)Gedit")
::\precnsim::^+u22e8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\precnsim::⋨


;; Glyph: '⋩' Descr: SUCCEEDS BUT NOT EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\succnapprox::^x8{Enter}22e9{Enter}

#HotIf WinActive("i)Gedit")
::\succnapprox::^+u22e9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\succnapprox::⋩


;; Glyph: '⋩' Descr: SUCCEEDS BUT NOT EQUIVALENT TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\succnsim::^x8{Enter}22e9{Enter}

#HotIf WinActive("i)Gedit")
::\succnsim::^+u22e9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\succnsim::⋩


;; Glyph: '⋪' Descr: NOT NORMAL SUBGROUP OF

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ntriangleleft::^x8{Enter}22ea{Enter}

#HotIf WinActive("i)Gedit")
::\ntriangleleft::^+u22ea{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ntriangleleft::⋪


;; Glyph: '⋫' Descr: DOES NOT CONTAIN AS NORMAL SUBGROUP

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ntriangleright::^x8{Enter}22eb{Enter}

#HotIf WinActive("i)Gedit")
::\ntriangleright::^+u22eb{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ntriangleright::⋫


;; Glyph: '⋬' Descr: NOT NORMAL SUBGROUP OF OR EQUAL TO

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ntrianglelefteq::^x8{Enter}22ec{Enter}

#HotIf WinActive("i)Gedit")
::\ntrianglelefteq::^+u22ec{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ntrianglelefteq::⋬


;; Glyph: '⋭' Descr: DOES NOT CONTAIN AS NORMAL SUBGROUP OR EQUAL

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ntrianglerighteq::^x8{Enter}22ed{Enter}

#HotIf WinActive("i)Gedit")
::\ntrianglerighteq::^+u22ed{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ntrianglerighteq::⋭


;; Glyph: '⋮' Descr: VERTICAL ELLIPSIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\vdots::^x8{Enter}22ee{Enter}

#HotIf WinActive("i)Gedit")
::\vdots::^+u22ee{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\vdots::⋮


;; Glyph: '⋯' Descr: MIDLINE HORIZONTAL ELLIPSIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\cdots::^x8{Enter}22ef{Enter}

#HotIf WinActive("i)Gedit")
::\cdots::^+u22ef{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\cdots::⋯


;; Glyph: '⋱' Descr: DOWN RIGHT DIAGONAL ELLIPSIS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ddots::^x8{Enter}22f1{Enter}

#HotIf WinActive("i)Gedit")
::\ddots::^+u22f1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ddots::⋱


;; Glyph: '⌀' Descr: DIAMETER SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\diameter::^x8{Enter}2300{Enter}

#HotIf WinActive("i)Gedit")
::\diameter::^+u2300{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\diameter::⌀


;; Glyph: '⌈' Descr: LEFT CEILING

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lceil::^x8{Enter}2308{Enter}

#HotIf WinActive("i)Gedit")
::\lceil::^+u2308{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lceil::⌈


;; Glyph: '⌉' Descr: RIGHT CEILING

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rceil::^x8{Enter}2309{Enter}

#HotIf WinActive("i)Gedit")
::\rceil::^+u2309{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rceil::⌉


;; Glyph: '⌊' Descr: LEFT FLOOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lfloor::^x8{Enter}230a{Enter}

#HotIf WinActive("i)Gedit")
::\lfloor::^+u230a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lfloor::⌊


;; Glyph: '⌋' Descr: RIGHT FLOOR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rfloor::^x8{Enter}230b{Enter}

#HotIf WinActive("i)Gedit")
::\rfloor::^+u230b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rfloor::⌋


;; Glyph: '⌜' Descr: TOP LEFT CORNER

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ulcorner::^x8{Enter}231c{Enter}

#HotIf WinActive("i)Gedit")
::\ulcorner::^+u231c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ulcorner::⌜


;; Glyph: '⌝' Descr: TOP RIGHT CORNER

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\urcorner::^x8{Enter}231d{Enter}

#HotIf WinActive("i)Gedit")
::\urcorner::^+u231d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\urcorner::⌝


;; Glyph: '⌞' Descr: BOTTOM LEFT CORNER

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\llcorner::^x8{Enter}231e{Enter}

#HotIf WinActive("i)Gedit")
::\llcorner::^+u231e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\llcorner::⌞


;; Glyph: '⌟' Descr: BOTTOM RIGHT CORNER

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lrcorner::^x8{Enter}231f{Enter}

#HotIf WinActive("i)Gedit")
::\lrcorner::^+u231f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lrcorner::⌟


;; Glyph: '⌢' Descr: FROWN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\frown::^x8{Enter}2322{Enter}

#HotIf WinActive("i)Gedit")
::\frown::^+u2322{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\frown::⌢


;; Glyph: '⌣' Descr: SMILE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\smallsmile::^x8{Enter}2323{Enter}

#HotIf WinActive("i)Gedit")
::\smallsmile::^+u2323{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\smallsmile::⌣


;; Glyph: '⌣' Descr: SMILE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\smile::^x8{Enter}2323{Enter}

#HotIf WinActive("i)Gedit")
::\smile::^+u2323{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\smile::⌣


;; Glyph: 'Ⓢ' Descr: CIRCLED LATIN CAPITAL LETTER S

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\circledS::^x8{Enter}24c8{Enter}

#HotIf WinActive("i)Gedit")
::\circledS::^+u24c8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\circledS::Ⓢ


;; Glyph: '□' Descr: WHITE SQUARE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Box::^x8{Enter}25a1{Enter}

#HotIf WinActive("i)Gedit")
::\Box::^+u25a1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Box::□


;; Glyph: '□' Descr: WHITE SQUARE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\square::^x8{Enter}25a1{Enter}

#HotIf WinActive("i)Gedit")
::\square::^+u25a1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\square::□


;; Glyph: '▪' Descr: BLACK SMALL SQUARE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\blacksquare::^x8{Enter}25aa{Enter}

#HotIf WinActive("i)Gedit")
::\blacksquare::^+u25aa{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\blacksquare::▪


;; Glyph: '△' Descr: WHITE UP-POINTING TRIANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bigtriangleup::^x8{Enter}25b3{Enter}

#HotIf WinActive("i)Gedit")
::\bigtriangleup::^+u25b3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bigtriangleup::△


;; Glyph: '▴' Descr: BLACK UP-POINTING SMALL TRIANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\blacktriangle::^x8{Enter}25b4{Enter}

#HotIf WinActive("i)Gedit")
::\blacktriangle::^+u25b4{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\blacktriangle::▴


;; Glyph: '▵' Descr: WHITE UP-POINTING SMALL TRIANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\triangle::^x8{Enter}25b5{Enter}

#HotIf WinActive("i)Gedit")
::\triangle::^+u25b5{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\triangle::▵


;; Glyph: '▷' Descr: WHITE RIGHT-POINTING TRIANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rhd::^x8{Enter}25b7{Enter}

#HotIf WinActive("i)Gedit")
::\rhd::^+u25b7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rhd::▷


;; Glyph: '▸' Descr: BLACK RIGHT-POINTING SMALL TRIANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\blacktriangleright::^x8{Enter}25b8{Enter}

#HotIf WinActive("i)Gedit")
::\blacktriangleright::^+u25b8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\blacktriangleright::▸


;; Glyph: '▹' Descr: WHITE RIGHT-POINTING SMALL TRIANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\triangleright::^x8{Enter}25b9{Enter}

#HotIf WinActive("i)Gedit")
::\triangleright::^+u25b9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\triangleright::▹


;; Glyph: '▽' Descr: WHITE DOWN-POINTING TRIANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bigtriangledown::^x8{Enter}25bd{Enter}

#HotIf WinActive("i)Gedit")
::\bigtriangledown::^+u25bd{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bigtriangledown::▽


;; Glyph: '▾' Descr: BLACK DOWN-POINTING SMALL TRIANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\blacktriangledown::^x8{Enter}25be{Enter}

#HotIf WinActive("i)Gedit")
::\blacktriangledown::^+u25be{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\blacktriangledown::▾


;; Glyph: '▿' Descr: WHITE DOWN-POINTING SMALL TRIANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\triangledown::^x8{Enter}25bf{Enter}

#HotIf WinActive("i)Gedit")
::\triangledown::^+u25bf{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\triangledown::▿


;; Glyph: '◁' Descr: WHITE LEFT-POINTING TRIANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lhd::^x8{Enter}25c1{Enter}

#HotIf WinActive("i)Gedit")
::\lhd::^+u25c1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lhd::◁


;; Glyph: '◂' Descr: BLACK LEFT-POINTING SMALL TRIANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\blacktriangleleft::^x8{Enter}25c2{Enter}

#HotIf WinActive("i)Gedit")
::\blacktriangleleft::^+u25c2{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\blacktriangleleft::◂


;; Glyph: '◃' Descr: WHITE LEFT-POINTING SMALL TRIANGLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\triangleleft::^x8{Enter}25c3{Enter}

#HotIf WinActive("i)Gedit")
::\triangleleft::^+u25c3{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\triangleleft::◃


;; Glyph: '◇' Descr: WHITE DIAMOND

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Diamond::^x8{Enter}25c7{Enter}

#HotIf WinActive("i)Gedit")
::\Diamond::^+u25c7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Diamond::◇


;; Glyph: '◦' Descr: WHITE BULLET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textopenbullet::^x8{Enter}25e6{Enter}

#HotIf WinActive("i)Gedit")
::\textopenbullet::^+u25e6{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textopenbullet::◦


;; Glyph: '◯' Descr: LARGE CIRCLE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bigcirc::^x8{Enter}25ef{Enter}

#HotIf WinActive("i)Gedit")
::\bigcirc::^+u25ef{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bigcirc::◯


;; Glyph: '★' Descr: BLACK STAR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\bigstar::^x8{Enter}2605{Enter}

#HotIf WinActive("i)Gedit")
::\bigstar::^+u2605{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\bigstar::★


;; Glyph: '☡' Descr: CAUTION SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\caution::^x8{Enter}2621{Enter}

#HotIf WinActive("i)Gedit")
::\caution::^+u2621{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\caution::☡


;; Glyph: '☢' Descr: RADIOACTIVE SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\radioactive::^x8{Enter}2622{Enter}

#HotIf WinActive("i)Gedit")
::\radioactive::^+u2622{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\radioactive::☢


;; Glyph: '☣' Descr: BIOHAZARD SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\biohazard::^x8{Enter}2623{Enter}

#HotIf WinActive("i)Gedit")
::\biohazard::^+u2623{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\biohazard::☣


;; Glyph: '☹' Descr: WHITE FROWNING FACE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Frowny::^x8{Enter}2639{Enter}

#HotIf WinActive("i)Gedit")
::\Frowny::^+u2639{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Frowny::☹


;; Glyph: '☺' Descr: WHITE SMILING FACE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Smiley::^x8{Enter}263a{Enter}

#HotIf WinActive("i)Gedit")
::\Smiley::^+u263a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Smiley::☺


;; Glyph: '☻' Descr: BLACK SMILING FACE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\blacksmiley::^x8{Enter}263b{Enter}

#HotIf WinActive("i)Gedit")
::\blacksmiley::^+u263b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\blacksmiley::☻


;; Glyph: '♀' Descr: FEMALE SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\female::^x8{Enter}2640{Enter}

#HotIf WinActive("i)Gedit")
::\female::^+u2640{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\female::♀


;; Glyph: '♂' Descr: MALE SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\male::^x8{Enter}2642{Enter}

#HotIf WinActive("i)Gedit")
::\male::^+u2642{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\male::♂


;; Glyph: '♠' Descr: BLACK SPADE SUIT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\spadesuit::^x8{Enter}2660{Enter}

#HotIf WinActive("i)Gedit")
::\spadesuit::^+u2660{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\spadesuit::♠


;; Glyph: '♢' Descr: WHITE DIAMOND SUIT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\diamondsuit::^x8{Enter}2662{Enter}

#HotIf WinActive("i)Gedit")
::\diamondsuit::^+u2662{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\diamondsuit::♢


;; Glyph: '♣' Descr: BLACK CLUB SUIT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\clubsuit::^x8{Enter}2663{Enter}

#HotIf WinActive("i)Gedit")
::\clubsuit::^+u2663{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\clubsuit::♣


;; Glyph: '♥' Descr: BLACK HEART SUIT

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\heartsuit::^x8{Enter}2665{Enter}

#HotIf WinActive("i)Gedit")
::\heartsuit::^+u2665{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\heartsuit::♥


;; Glyph: '♪' Descr: EIGHTH NOTE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textmusicalnote::^x8{Enter}266a{Enter}

#HotIf WinActive("i)Gedit")
::\textmusicalnote::^+u266a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textmusicalnote::♪


;; Glyph: '♭' Descr: MUSIC FLAT SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\flat::^x8{Enter}266d{Enter}

#HotIf WinActive("i)Gedit")
::\flat::^+u266d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\flat::♭


;; Glyph: '♮' Descr: MUSIC NATURAL SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\natural::^x8{Enter}266e{Enter}

#HotIf WinActive("i)Gedit")
::\natural::^+u266e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\natural::♮


;; Glyph: '♯' Descr: MUSIC SHARP SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sharp::^x8{Enter}266f{Enter}

#HotIf WinActive("i)Gedit")
::\sharp::^+u266f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sharp::♯


;; Glyph: '⚠' Descr: WARNING SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\warning::^x8{Enter}26a0{Enter}

#HotIf WinActive("i)Gedit")
::\warning::^+u26a0{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\warning::⚠


;; Glyph: '✉' Descr: ENVELOPE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\Letter::^x8{Enter}2709{Enter}

#HotIf WinActive("i)Gedit")
::\Letter::^+u2709{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\Letter::✉


;; Glyph: '✓' Descr: CHECK MARK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\checkmark::^x8{Enter}2713{Enter}

#HotIf WinActive("i)Gedit")
::\checkmark::^+u2713{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\checkmark::✓


;; Glyph: '✝' Descr: LATIN CROSS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\textdied::^x8{Enter}271d{Enter}

#HotIf WinActive("i)Gedit")
::\textdied::^+u271d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\textdied::✝


;; Glyph: '✠' Descr: MALTESE CROSS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\maltese::^x8{Enter}2720{Enter}

#HotIf WinActive("i)Gedit")
::\maltese::^+u2720{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\maltese::✠


;; Glyph: '✦' Descr: BLACK FOUR POINTED STAR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\blacklozenge::^x8{Enter}2726{Enter}

#HotIf WinActive("i)Gedit")
::\blacklozenge::^+u2726{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\blacklozenge::✦


;; Glyph: '✧' Descr: WHITE FOUR POINTED STAR

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\lozenge::^x8{Enter}2727{Enter}

#HotIf WinActive("i)Gedit")
::\lozenge::^+u2727{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\lozenge::✧


;; Glyph: '⟨' Descr: MATHEMATICAL LEFT ANGLE BRACKET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\langle::^x8{Enter}27e8{Enter}

#HotIf WinActive("i)Gedit")
::\langle::^+u27e8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\langle::⟨


;; Glyph: '⟩' Descr: MATHEMATICAL RIGHT ANGLE BRACKET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rangle::^x8{Enter}27e9{Enter}

#HotIf WinActive("i)Gedit")
::\rangle::^+u27e9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rangle::⟩


;; Glyph: '⯑' Descr: UNCERTAINTY SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\uncertainty::^x8{Enter}2bd1{Enter}

#HotIf WinActive("i)Gedit")
::\uncertainty::^+u2bd1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\uncertainty::⯑


;; Glyph: 'ⱼ' Descr: LATIN SUBSCRIPT SMALL LETTER J

#HotIf EmacsEnabled && WinActive("i)Emacs")
::_j::^x8{Enter}2c7c{Enter}

#HotIf WinActive("i)Gedit")
::_j::^+u2c7c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:_j::ⱼ


;; Glyph: 'ⱽ' Descr: MODIFIER LETTER CAPITAL V

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^V::^x8{Enter}2c7d{Enter}

#HotIf WinActive("i)Gedit")
::^V::^+u2c7d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^V::ⱽ


;; Glyph: '《' Descr: LEFT DOUBLE ANGLE BRACKET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\ldata::^x8{Enter}300a{Enter}

#HotIf WinActive("i)Gedit")
::\ldata::^+u300a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\ldata::《


;; Glyph: '》' Descr: RIGHT DOUBLE ANGLE BRACKET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rdata::^x8{Enter}300b{Enter}

#HotIf WinActive("i)Gedit")
::\rdata::^+u300b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rdata::》


;; Glyph: '〚' Descr: LEFT WHITE SQUARE BRACKET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\llbracket::^x8{Enter}301a{Enter}

#HotIf WinActive("i)Gedit")
::\llbracket::^+u301a{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\llbracket::〚


;; Glyph: '〛' Descr: RIGHT WHITE SQUARE BRACKET

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rrbracket::^x8{Enter}301b{Enter}

#HotIf WinActive("i)Gedit")
::\rrbracket::^+u301b{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rrbracket::〛


;; Glyph: '㉐' Descr: PARTNERSHIP SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\partnership::^x8{Enter}3250{Enter}

#HotIf WinActive("i)Gedit")
::\partnership::^+u3250{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\partnership::㉐


;; Glyph: 'ꟸ' Descr: MODIFIER LETTER CAPITAL H WITH STROKE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\H With Stroke::^x8{Enter}a7f8{Enter}

#HotIf WinActive("i)Gedit")
::^\H With Stroke::^+ua7f8{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\H With Stroke::ꟸ


;; Glyph: 'ꟹ' Descr: MODIFIER LETTER SMALL LIGATURE OE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\ligature oe::^x8{Enter}a7f9{Enter}

#HotIf WinActive("i)Gedit")
::^\ligature oe::^+ua7f9{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\ligature oe::ꟹ


;; Glyph: 'ꭜ' Descr: MODIFIER LETTER SMALL HENG

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\heng::^x8{Enter}ab5c{Enter}

#HotIf WinActive("i)Gedit")
::^\heng::^+uab5c{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\heng::ꭜ


;; Glyph: 'ꭝ' Descr: MODIFIER LETTER SMALL L WITH INVERTED LAZY S

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\l with inverted lazy s::^x8{Enter}ab5d{Enter}

#HotIf WinActive("i)Gedit")
::^\l with inverted lazy s::^+uab5d{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\l with inverted lazy s::ꭝ


;; Glyph: 'ꭞ' Descr: MODIFIER LETTER SMALL L WITH MIDDLE TILDE

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\l with middle tilde::^x8{Enter}ab5e{Enter}

#HotIf WinActive("i)Gedit")
::^\l with middle tilde::^+uab5e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\l with middle tilde::ꭞ


;; Glyph: 'ꭟ' Descr: MODIFIER LETTER SMALL U WITH LEFT HOOK

#HotIf EmacsEnabled && WinActive("i)Emacs")
::^\u with left hook::^x8{Enter}ab5f{Enter}

#HotIf WinActive("i)Gedit")
::^\u with left hook::^+uab5f{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:^\u with left hook::ꭟ


;; Glyph: '﷼' Descr: RIAL SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\rial::^x8{Enter}fdfc{Enter}

#HotIf WinActive("i)Gedit")
::\rial::^+ufdfc{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\rial::﷼


;; Glyph: '﹨' Descr: SMALL REVERSE SOLIDUS

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\sbs::^x8{Enter}fe68{Enter}

#HotIf WinActive("i)Gedit")
::\sbs::^+ufe68{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\sbs::﹨


;; Glyph: '𐆎' Descr: NOMISMA SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\nomisma::^x8{Enter}1018e{Enter}

#HotIf WinActive("i)Gedit")
::\nomisma::^+u1018e{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\nomisma::𐆎


;; Glyph: '🚧' Descr: CONSTRUCTION SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\construction::^x8{Enter}1f6a7{Enter}

#HotIf WinActive("i)Gedit")
::\construction::^+u1f6a7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\construction::🚧


;; Glyph: '🛇' Descr: PROHIBITED SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\prohibited::^x8{Enter}1f6c7{Enter}

#HotIf WinActive("i)Gedit")
::\prohibited::^+u1f6c7{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\prohibited::🛇


;; Glyph: '🛑' Descr: OCTAGONAL SIGN

#HotIf EmacsEnabled && WinActive("i)Emacs")
::\octagonal::^x8{Enter}1f6d1{Enter}

#HotIf WinActive("i)Gedit")
::\octagonal::^+u1f6d1{Enter}

#HotIf !WinActive("i)Emacs|Gedit")
:T:\octagonal::🛑

#HotIf
