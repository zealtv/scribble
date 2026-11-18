# 🔮 glean

You glean a finding from larger work. A finding is one small unit of current guidance — what's worth carrying forward.

## Get started

Copy `.glean/` into your project:

```sh
git clone https://github.com/zealtv/glean
mkdir -p my-project
cp -R glean/.glean my-project/
```

Ingest raw material:

```sh
cd my-project
echo "The staging deploy hangs unless the VPN is up." | ./.glean/glean.sh ingest - deploy-note
```

Distil it into a finding, then fetch it. A finding is just a file:

```sh
cat > .glean/findings/staging-needs-vpn.md <<'EOF'
# Connect to the VPN before deploying to staging

When a staging deploy hangs or times out.
EOF
./.glean/glean.sh complete deploy-note
./.glean/glean.sh index
./.glean/glean.sh fetch staging
```

## The findings

```text
.glean/
  in/         raw inbox; anything goes
  findings/   one flat file per finding, and the generated INDEX.md
  out/        inbox items after distillation
  dropped/    retired findings, each with a reason
```

A finding only needs two things: a title, and a one-sentence description. The description is the recall cue: the line an agent reads in `INDEX.md` to decide whether to pull this finding.

## Notes

- To upgrade, run `glean/install.sh my-project`. It leaves `findings/` and your `distil.md` alone.
- The full protocol lives in [`.glean/README.md`](.glean/README.md).
- The file system is the protocol.
