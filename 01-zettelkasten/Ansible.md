---
id: Ansible
aliases:
  - "ansible playbook"
tags:
  - iac
  - tools
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Ansible

**Up:** [[Infrastructure as Code MOC]]

## What it is
Agentless configuration management over SSH. YAML **playbooks** run **tasks** (using **modules**) against hosts in an **inventory**, grouped into reusable **roles**.

## Example
```yaml
- hosts: web
  become: true
  tasks:
    - name: Install nginx
      ansible.builtin.apt: { name: nginx, state: present, update_cache: true }
    - name: Ensure nginx is running
      ansible.builtin.service: { name: nginx, state: started, enabled: true }
```
```bash
ansible-playbook -i inventory.ini site.yml --check --diff
```

## Terraform vs Ansible
[[Terraform]] creates the servers; Ansible configures what's on them. In container land, much of Ansible's job moved into [[Container Image]]s, but it's still great for bare metal/homelabs (e.g. bootstrapping k3s).

## Gotchas
- Idempotency is up to you with `shell`/`command` modules (use `creates:`/`changed_when:`).

## Related
- [[Infrastructure as Code]]

## References
- [Ansible docs](https://docs.ansible.com/)
- [Ansible: Playbooks intro](https://docs.ansible.com/projects/ansible/latest/playbook_guide/playbooks_intro.html)
