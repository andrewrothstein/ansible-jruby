andrewrothstein.jruby
=====================
[![Build Status](https://travis-ci.org/andrewrothstein/ansible-jruby.svg?branch=master)](https://travis-ci.org/andrewrothstein/ansible-jruby)

Installs Java and [JRuby](http://jruby.org/).

Installation
------------

From git, without contacting Ansible Galaxy. Add this to your `requirements.yml` and run `ansible-galaxy role install -r requirements.yml`:

```yml
- name: andrewrothstein.jruby
  src: https://github.com/andrewrothstein/ansible-jruby.git
  scm: git
  version: <commit sha>
```

Use the commit of the [release](https://github.com/andrewrothstein/ansible-jruby/tags) you want. A tag name also works, but a tag can be moved and a commit cannot.

From Ansible Galaxy:

```sh
ansible-galaxy role install andrewrothstein.jruby
```

Either way, the roles this one depends on are installed from git at the commits pinned in [meta/requirements.yml](meta/requirements.yml).

Role Variables
--------------

See [defaults/main.yml](defaults/main.yml)

License
-------

MIT

Author Information
------------------

Andrew Rothstein <andrew.rothstein@gmail.com>
