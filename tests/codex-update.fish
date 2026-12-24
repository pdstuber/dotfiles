set fish_function_path (status dirname)/../config/fish/functions

function codex
  if test "$argv" = "plugin list --json"
    echo '{"installed":[
      {"pluginId":"one@git","enabled":true,"source":{"source":"git"},"installPolicy":"AVAILABLE"},
      {"pluginId":"two@remote","enabled":true,"source":{"source":"remote"},"installPolicy":"AVAILABLE"},
      {"pluginId":"off@git","enabled":false,"source":{"source":"git"},"installPolicy":"AVAILABLE"},
      {"pluginId":"app@local","enabled":true,"source":{"source":"local"},"installPolicy":"AVAILABLE"},
      {"pluginId":"auto@remote","enabled":true,"source":{"source":"remote"},"installPolicy":"INSTALLED_BY_DEFAULT"}
    ]}'
  else
    echo $argv
    test "$argv" != "plugin add -- $fail_id"
  end
end

function npx
  echo $argv
end

set expected 'plugin marketplace upgrade' 'plugin add -- one@git' 'plugin add -- two@remote'
set actual (codex-update)
or exit 1
test "$actual" = "$expected"; or exit 1
set -g fail_id one@git
set actual (codex-update --skills)
and exit 1
test "$actual" = "$expected skills@latest update -g"; or exit 1

set actual (codex-update --skill 2>/dev/null)
and exit 1
test (count $actual) -eq 0
