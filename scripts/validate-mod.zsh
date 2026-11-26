#!/bin/zsh
set -euo pipefail

project_root="${0:A:h:h}"
initializer="$project_root/mod/common/solar_system_initializers/turk_gunes_starting_system.txt"
descriptor="$project_root/mod/descriptor.mod"
thumbnail="$project_root/mod/thumbnail.png"
workshop_description="$project_root/mod/description.txt"

[[ -f "$initializer" ]] || { print -u2 "Missing initializer: $initializer"; exit 1; }
[[ -f "$descriptor" ]] || { print -u2 "Missing descriptor: $descriptor"; exit 1; }
[[ -s "$thumbnail" ]] || { print -u2 "Missing or empty Workshop thumbnail: $thumbnail"; exit 1; }
[[ -s "$workshop_description" ]] || { print -u2 "Missing or empty Workshop description: $workshop_description"; exit 1; }

rg -q '^turk_gunes_starting_system = \{' "$initializer"
rg -q 'usage = custom_empire' "$initializer"
rg -q 'home_planet = yes' "$initializer"
rg -q 'class = "pc_g_star"' "$initializer"
rg -q 'class = "pc_astral_scar"' "$initializer"
rg -q 'generate_empire_home_planet = yes' "$initializer"
! rg -q 'turk_gunes_.*static_' "$initializer"
! rg -q 'add_deposit|add_modifier|spawn_megastructure|create_nebula' "$project_root/mod/common"
[[ ! -e "$project_root/mod/common/scripted_effects/turk_gunes_system_effects.txt" ]] || {
	print -u2 "Static system effects must not exist in the layout-only edition"
	exit 1
}
[[ ! -e "$project_root/mod/common/deposits/turk_gunes_deposits.txt" ]] || {
	print -u2 "Custom deposits must not exist in the layout-only edition"
	exit 1
}
rg -q 'supported_version="v4\.6\.\*"' "$descriptor"
rg -q '^picture="thumbnail\.png"$' "$descriptor"

open_braces=$(tr -cd '{' < "$initializer" | wc -c | tr -d ' ')
close_braces=$(tr -cd '}' < "$initializer" | wc -c | tr -d ' ')
[[ "$open_braces" == "$close_braces" ]] || {
	print -u2 "Brace mismatch in initializer: $open_braces opens, $close_braces closes"
	exit 1
}

direct_bodies=$(rg -c '^\tplanet = \{' "$initializer")
moons=$(rg -c '^\t\tmoon = \{' "$initializer")
belts=$(rg -c '^\tasteroid_belt = \{' "$initializer")
[[ "$direct_bodies" == "18" ]] || { print -u2 "Expected 18 direct bodies, found $direct_bodies"; exit 1; }
[[ "$moons" == "7" ]] || { print -u2 "Expected 7 moons, found $moons"; exit 1; }
[[ "$belts" == "6" ]] || { print -u2 "Expected 6 asteroid belts, found $belts"; exit 1; }

expected_belt_radii=$'412.5\n437.5\n462.5\n487.5\n512.5\n537.5'
actual_belt_radii=$(awk '
  /^\tasteroid_belt = \{/ { in_belt = 1; next }
  in_belt && /^\t\tradius = / { print $3; in_belt = 0 }
' "$initializer")
[[ "$actual_belt_radii" == "$expected_belt_radii" ]] || {
	print -u2 "Expected six safe, offset 25-unit outer-belt radii below 600"
	exit 1
}
rg -q -U 'name = "TURK_GUNES_ASTRAL_SCAR"[\s\S]*?orbit_distance = 50' "$initializer" || {
	print -u2 "Astral Scar must retain the verified 550-unit outer orbit"
	exit 1
}

print "Validation passed: Ultimate Sol System"
