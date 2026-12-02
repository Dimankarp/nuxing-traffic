nuxmv := env("NUXMV", env("HOME") / "Downloads/nuXmv-2.2.0-linux64/usr/local/bin/nuXmv.sh")

default:
    @just --list

run model="traffic.smv":
    "{{nuxmv}}" "{{model}}"

int model="traffic.smv":
    "{{nuxmv}}" -int "{{model}}"

check model="traffic.smv":
    printf "flatten_hierarchy\nquit\n" | "{{nuxmv}}" -int "{{model}}"

bmc model="traffic.smv" k="20":
    printf "go_msat\nmsat_check_ltlspec_bmc -k {{k}}\nquit\n" | "{{nuxmv}}" -int "{{model}}"

ic3 model="traffic.smv" spec="":
    printf "go_msat\ncheck_ltlspec_ic3{{ if spec != "" { " -P " + spec } else { "" } }}\nshow_property\nquit\n" | "{{nuxmv}}" -int "{{model}}"

invar model="traffic.smv" spec="":
    printf "go_msat\ncheck_invar_ic3{{ if spec != "" { " -P " + spec } else { "" } }}\nshow_property\nquit\n" | "{{nuxmv}}" -int "{{model}}"

sim model="traffic.smv" steps="10":
    printf "go_msat\nmsat_pick_state -r\nmsat_simulate -r -k {{steps}}\nquit\n" | "{{nuxmv}}" -int "{{model}}"
