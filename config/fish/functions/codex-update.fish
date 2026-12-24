function codex-update
  argparse --strict-longopts --max-args=0 skills -- $argv; or return
  codex plugin marketplace upgrade; or return
  set -l ids (codex plugin list --json | jq -r '
    .installed[] | select(.enabled and .installPolicy == "AVAILABLE" and .source.source != "local") | .pluginId')
  test "$pipestatus" = "0 0"; or return 1

  set -l failed 0
  for id in $ids
    codex plugin add -- "$id"; or set failed 1
  end
  if set -q _flag_skills
    npx skills@latest update -g; or set failed 1
  end
  return $failed
end
