# vm-ansible

An image for [wheels](https://github.com/wheels-labs/wheels): Ubuntu 26.04 with `ansible-core` and
`git`, from Ubuntu's packages as they were at one moment.

It is prebuilt and downloaded automatically from `ghcr.io/wheels-labs/vm-ansible` when a spot needs
it, without logging in. To build it yourself instead:

```bash
wheels vm build wheels-labs/ansible:v0.0.2
```

Each VM of it has examples in `~/playbooks`, for a session with the VMs `node1` and `node2`:

| File | What it's for |
|---|---|
| `inventory.ini` | the nodes, by their names in the session |
| `ansible.cfg` | makes Ansible use that inventory in this folder |
| `ping.yml` | logs in to each node and asks for its name |
| `web.yml` | installs a web server on each node, and checks its page |

The spot [`ansible`](https://github.com/wheels-labs/spot-ansible) has such nodes. The VMs of a session
find each other by name and log in to each other with the session's SSH key, so there's nothing to set up.
