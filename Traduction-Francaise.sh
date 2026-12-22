#!/usr/bin/env bash
# Installateur / desinstallateur de la traduction francaise de STEINS;GATE (Linux).
# Usage : ./Traduction-Francaise.sh [install|uninstall|status] [--path DOSSIER_JEU]
# Sans argument : menu interactif.
# DOSSIER_JEU = .../steamapps/common/STEINS;GATE (contient Game.exe et USRDIR/).
set -u

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
MOD_DIR="$SCRIPT_DIR/mod"
SUBDIR="USRDIR"
FILES=(script.mpk system.mpk)
GAME_REL="steamapps/common/STEINS;GATE"
BACKUP_SUFFIX=".orig-FR"

say() { printf '%s\n' "$*"; }
err() { printf '%s\n' "$*" >&2; }

is_game_dir() {
  local d="$1" f
  [ -f "$d/Game.exe" ] || return 1
  for f in "${FILES[@]}"; do
    [ -f "$d/$SUBDIR/$f" ] || return 1
  done
  return 0
}

find_game() {
  local vdf lib cand
  local vdfs=(
    "$HOME/.steam/steam/steamapps/libraryfolders.vdf"
    "$HOME/.local/share/Steam/steamapps/libraryfolders.vdf"
    "$HOME/.var/app/com.valvesoftware.Steam/.local/share/Steam/steamapps/libraryfolders.vdf"
  )
  for vdf in "${vdfs[@]}"; do
    [ -f "$vdf" ] || continue
    while IFS= read -r lib; do
      cand="$lib/$GAME_REL"
      if [ -n "$lib" ] && is_game_dir "$cand"; then printf '%s\n' "$cand"; return 0; fi
    done < <(sed -n 's/^[[:space:]]*"path"[[:space:]]*"\(.*\)".*/\1/p' "$vdf")
  done
  local base dir
  for base in /run/media /media /mnt; do
    [ -d "$base" ] || continue
    while IFS= read -r dir; do
      while IFS= read -r lib; do
        cand="$lib/$GAME_REL"
        if is_game_dir "$cand"; then printf '%s\n' "$cand"; return 0; fi
      done < <(sed -n 's/^[[:space:]]*"path"[[:space:]]*"\(.*\)".*/\1/p' "$dir/libraryfolders.vdf" 2>/dev/null)
      cand="$dir/$GAME_REL"
      if is_game_dir "$cand"; then printf '%s\n' "$cand"; return 0; fi
    done < <(find "$base" -maxdepth 3 -type d -name steamapps 2>/dev/null)
  done
  return 1
}

# Retourne 0 si le jeu tourne.
game_running() {
  pgrep -x 'Game.exe' >/dev/null 2>&1 || pgrep -x 'Launcher.exe' >/dev/null 2>&1
}

check_payload() {
  local f
  for f in "${FILES[@]}"; do
    if [ ! -f "$MOD_DIR/$f" ]; then
      err "Fichier du mod manquant : $MOD_DIR/$f"
      return 1
    fi
  done
  return 0
}

resolve_game() {
  if [ -n "${1:-}" ]; then
    printf '%s\n' "$1"
    return 0
  fi
  local found
  found="$(find_game)" || return 1
  printf '%s\n' "$found"
}

do_install() {
  local game="$1" f target backup
  check_payload || return 1
  if game_running; then
    err "Le jeu est lance. Ferme STEINS;GATE puis relance l'installation."
    return 1
  fi
  if ! is_game_dir "$game"; then
    err "Dossier du jeu invalide : $game"
    err "Attendu : .../STEINS;GATE (avec Game.exe et USRDIR/script.mpk, USRDIR/system.mpk)."
    return 1
  fi
  for f in "${FILES[@]}"; do
    target="$game/$SUBDIR/$f"
    backup="$target$BACKUP_SUFFIX"
    if [ -f "$backup" ]; then
      if cmp -s "$backup" "$MOD_DIR/$f"; then
        err "La sauvegarde d'origine de $f contient deja le mod : elle a ete ecrasee. Repare le jeu dans Steam (Verifier l'integrite des fichiers), puis reinstalle."
        return 1
      fi
    else
      cp -p -- "$target" "$backup" || { err "Sauvegarde impossible : $backup"; return 1; }
      if ! cmp -s -- "$backup" "$target"; then
        err "Verification de la sauvegarde echouee : $backup"
        return 1
      fi
    fi
  done
  for f in "${FILES[@]}"; do
    target="$game/$SUBDIR/$f"
    cp -f -- "$MOD_DIR/$f" "$target" || { err "Copie impossible : $target"; return 1; }
    if ! cmp -s -- "$MOD_DIR/$f" "$target"; then
      err "Verification echouee apres copie : $target"
      return 1
    fi
  done
  say "Traduction francaise installee dans : $game"
  say "Originaux sauvegardes : $game/$SUBDIR/*$BACKUP_SUFFIX"
  say "Lance le jeu : les textes sont en francais."
  return 0
}

do_uninstall() {
  local game="$1" f target backup
  if game_running; then
    err "Le jeu est lance. Ferme STEINS;GATE puis relance la desinstallation."
    return 1
  fi
  if ! [ -d "$game" ]; then
    err "Dossier introuvable : $game"
    return 1
  fi
  for f in "${FILES[@]}"; do
    target="$game/$SUBDIR/$f"
    backup="$target$BACKUP_SUFFIX"
    if [ ! -f "$backup" ]; then
      err "Sauvegarde d'origine introuvable : $backup"
      err "Pour restaurer le jeu : Steam > STEINS;GATE > Proprietes > Fichiers installes > Verifier l'integrite des fichiers du jeu."
      return 1
    fi
    if cmp -s -- "$backup" "$MOD_DIR/$f"; then
      err "La sauvegarde d'origine de $f contient le mod : restauration refusee. Repare le jeu dans Steam (Verifier l'integrite des fichiers)."
      return 1
    fi
  done
  for f in "${FILES[@]}"; do
    target="$game/$SUBDIR/$f"
    backup="$target$BACKUP_SUFFIX"
    cp -f -- "$backup" "$target" || { err "Restauration impossible : $target"; return 1; }
    if ! cmp -s -- "$backup" "$target"; then
      err "Verification echouee apres restauration : $target"
      return 1
    fi
    rm -f -- "$backup"
  done
  say "Traduction francaise desinstallee (script.mpk et system.mpk d'origine restaures)."
  say "Le jeu est revenu a son etat d'origine (anglais)."
  return 0
}

do_status() {
  local game="$1" f target backup state backups=0 missing=0
  if ! [ -d "$game" ]; then
    err "Dossier introuvable : $game"
    return 1
  fi
  say "Dossier : $game"
  for f in "${FILES[@]}"; do
    target="$game/$SUBDIR/$f"
    backup="$target$BACKUP_SUFFIX"
    if [ ! -e "$target" ]; then
      state="absent"
    elif cmp -s -- "$MOD_DIR/$f" "$target"; then
      state="installe (identique au mod)"
    elif [ -f "$backup" ] && cmp -s -- "$backup" "$target"; then
      state="original (mod non installe)"
    else
      state="different du mod (original, ou jeu mis a jour)"
    fi
    printf '  %-24s %s\n' "$SUBDIR/$f" "$state"
    if [ -f "$backup" ] && ! cmp -s -- "$backup" "$MOD_DIR/$f"; then backups=$((backups + 1)); else missing=$((missing + 1)); fi
  done
  if [ "$backups" -eq "${#FILES[@]}" ]; then
    say "Sauvegardes d'origine : presentes ($game/$SUBDIR/*$BACKUP_SUFFIX)"
  elif [ "$missing" -eq "${#FILES[@]}" ]; then
    say "Sauvegardes d'origine : absentes"
  else
    say "Sauvegardes d'origine : incompletes ($backups/${#FILES[@]})"
  fi
  return 0
}

usage() {
  say "Usage : $0 [install|uninstall|status] [--path DOSSIER_JEU]"
  say "Sans argument : menu interactif."
  say "DOSSIER_JEU = .../steamapps/common/STEINS;GATE (detecte automatiquement sinon)."
}

main() {
  local action="" custom_path=""
  while [ $# -gt 0 ]; do
    case "$1" in
      install|uninstall|status) action="$1" ;;
      --path)
        shift
        [ $# -gt 0 ] || { err "--path attend un dossier"; return 2; }
        custom_path="$1"
        ;;
      -h|--help) usage; return 0 ;;
      *) err "Option inconnue : $1"; usage; return 2 ;;
    esac
    shift
  done

  local game
  if ! game="$(resolve_game "$custom_path")"; then
    if [ -n "$action" ] || ! [ -t 0 ]; then
      err "Jeu introuvable automatiquement. Relance avec --path DOSSIER_JEU."
      return 1
    fi
    err "Jeu introuvable automatiquement."
    read -r -p "Chemin du dossier STEINS;GATE : " custom_path || return 1
    game="$(resolve_game "$custom_path")" || { err "Dossier invalide."; return 1; }
  fi

  if [ -z "$action" ]; then
    if ! [ -t 0 ]; then usage; return 2; fi
    say "=== STEINS;GATE - traduction francaise ==="
    say "Dossier : $game"
    say "  1) Installer"
    say "  2) Desinstaller"
    say "  3) Etat"
    local choice
    read -r -p "Choix [1-3] : " choice || return 0
    case "$choice" in
      1) action=install ;;
      2) action=uninstall ;;
      3) action=status ;;
      *) err "Choix invalide."; return 2 ;;
    esac
  fi

  case "$action" in
    install) do_install "$game" ;;
    uninstall) do_uninstall "$game" ;;
    status) do_status "$game" ;;
  esac
}

main "$@"
