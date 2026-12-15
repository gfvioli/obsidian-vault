---
id: pass
aliases:
  - password-store
  - passwordstore
tags:
  - security
  - tools
type: zettel
status: seedling
area: tooling
project: dotfiles
created: 2026-12-15
---
# pass

**Up:** [[Security MOC]]

## What it is
"The standard Unix password manager": each secret is a **GPG-encrypted file** in `~/.password-store`, optionally versioned with git.

```bash
pass init <gpg-key-id>
pass insert cloud/aws/prod-key
pass generate github/token 32
pass show -c cloud/aws/prod-key      # copy to clipboard for 45 s
pass git push
export TOKEN=$(pass show github/token)   # use in scripts without plain-text files
```

## Related
- [[Secrets Management]]
- [[Doppler]]

## References
- [pass: the standard unix password manager](https://www.passwordstore.org/)
