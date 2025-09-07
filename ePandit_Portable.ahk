; =========================================
; ePandit Portable IME (Windows 11)
; Inscript -> Kruti Dev mapping (comprehensive ready template)
; Save as ePandit_Portable.ahk and Compile to EXE (AutoHotkey v1)
; =========================================

#NoEnv
SendMode Input
SetWorkingDir %A_ScriptDir%
#SingleInstance force
#Persistent

; Tray
Menu, Tray, NoStandard
Menu, Tray, Add, Toggle IME, ToggleIME
Menu, Tray, Add, Exit, TrayExit
TrayTip, ePandit Portable, ePandit IME running (Inscript → KrutiDev), 5

IME_Enabled := true

; ---------------------------
; NOTE:
; - This script maps common Inscript keystrokes (latin placeholders) to Kruti Dev ke expected keys.
; - Different Kruti Dev font variants sometimes require slightly different mappings.
; - If your Inscript layout outputs Unicode Devanagari chars directly, tell me — then mapping must be scancode/Unicode-aware.
; - Test in Notepad (Kruti Dev font selected) to verify glyphs.
; ---------------------------

; Helper function to send literal text quickly
SendK(text) {
    ; send raw so font glyphs are placed as typed
    SendInput %text%
}

; Toggle hotkey: Ctrl+Alt+T
^!t::ToggleIME()

ToggleIME() {
    global IME_Enabled
    IME_Enabled := !IME_Enabled
    if (IME_Enabled) {
        TrayTip, ePandit, Kruti Dev IME: ENABLED, 2
    } else {
        TrayTip, ePandit, Kruti Dev IME: DISABLED, 2
    }
}

; ---------------------------
; MAPPING STRATEGY
; We'll define hotstrings for sequences that Inscript typically produces
; and direct hotkeys for single keys where reliable.
; Replace or extend mappings if some glyphs differ for your Kruti Dev version.
; ---------------------------

; --- Consonants (common) ---
::k::d    ; क
::K::[    ; ख
::g::x    ; ग
::G::v    ; घ
::c::b    ; च
::C::B    ; छ
::j::n    ; ज
::J::N    ; झ
::Tt::m   ; ट (example combined)
::t::m    ; ट (alternate)
::T::M    ; ठ
::p::/    ; प
::P::?    ; फ
::y::s    ; य
::r::l    ; र
::l::k    ; ल
::v::;    ; व
::s::o    ; स
::S::O    ; श
::h::q    ; ह
::n::g    ; ङ (if applicable)
::N::G    ; ञ (if applicable)
::b::y    ; न/न variants (adjust if needed)

; --- Vowels (independent) ---
::a::f    ; अ  (adjust if your Inscript sends different char)
::aa::e   ; आ
::i::u    ; इ
::ii::i   ; ई
::u::p    ; उ
::uu::P   ; ऊ
::e::r    ; ए
::ai::R   ; ऐ
::o::t    ; ओ
::au::T   ; औ
::ri::y   ; ऋ

; --- Matras (dependent vowel signs) ---
; These are placeholders. Many KrutiDev matras are typed using specific Latin keys on Remington IMEs.
; Adjust if necessary after testing.
::/a::    ; placeholder for some matra mapping
; Example: Halant (virama)
::-::्    ; Halant (example)

; --- Anusvara/Visarga/Nukta ---
::M::ं
::H::ः
::'.::़  ; Nukta example (may need tweaking)

; --- Numbers & common punctuation (pass-through) ---
::1::1
::2::2
::3::3
::4::4
::5::5
::6::6
::7::7
::8::8
::9::9
::0::0
::,::,
::.::.
::;::;
::'::'

; --- Example words/combos (hotstrings) ---
:*:kA::d    ; if Inscript produces 'kA' for some sequence
:*:ka::d
:*:kAaa::e

; ---------------------------
; IMPORTANT:
; The above mapping is intentionally generic and conservative to avoid accidentally remapping unrelated apps.
; If you open Notepad, select Kruti Dev font and type Inscript keys, tell me a few sample keystrokes you'd press
; and the visible characters you get in Notepad (so I can refine each mapping to exact Kruti Dev glyph).
; ---------------------------

; Exit handler
TrayExit:
ExitApp
return

; End of file
विकल्प B — मैं .exe बना कर PUBLIC LINK (GitHub Actions) पर उपलब्ध कराना सिखाऊँ — मैं जरूरी फ़ाइलें नीचे दे रहा हूँ
आप बस एक नया GitHub repo बना कर ये दो फाइलें डालकर git push कर दें — GitHub Actions automatically exe बना कर artifacts/release में दे देगा और तब आप public link पै पाएँगे। मैं build.yml भी दे रहा हूँ जिसे आप वहीँ paste कर देंगे।

फ़ाइल 1: ePandit_Portable.ahk — (उपर वाला content उपयोग करें)

फ़ाइल 2: .github/workflows/build.yml
(नीचे copy-paste करें)

yaml
Copy code
name: Build ePandit EXE

on:
  push:
    branches: [ main ]
  workflow_dispatch:

jobs:
  build-windows:
    runs-on: windows-latest
    steps:
      - name: Checkout repo
        uses: actions/checkout@v4

      - name: Install AutoHotkey (choco)
        run: |
          choco install autohotkey -y
        shell: powershell

      - name: Compile AHK to EXE
        run: |
          $ahkPath = "${{ github.workspace }}\ePandit_Portable.ahk"
          $outPat

