#!/bin/bash
cd /home/ubuntu
#curl https://bootstrap.pypa.io/get-pip.py -o get-pip.py
#sudo python3 get-pip.py
#sudo python3 -m pip install ansible
sudo apt-get update
sudo apt-get install ansible-core -y
tee -a playbook.yml > /dev/null <<EOT
- hosts: localhost
  tasks:
  - name: Instalando o python3, virtualenv
    apt:
      pkg:
      - python3
      - virtualenv
      update_cache: yes
    become: yes
  - name: Git Clone
    git:
      repo: https://github.com/alura-cursos/clientes-leo-api
      dest: /home/ubuntu/tcc
      version: master
      #force: yes
    ignore_errors: yes
  - name: Ajustando BUG do python3
    shell: 'echo setuptools >> /home/ubuntu/tcc/requirements.txt'
  - name: Instalando dependencias com pip (Django e Django Rest)
    pip:
      virtualenv: /home/ubuntu/tcc/venv
      requirements: /home/ubuntu/tcc/requirements.txt
  - name: Alterando o hosts do settings
    lineinfile:
      path: /home/ubuntu/tcc/setup/settings.py
      regexp: 'ALLOWED_HOSTS'
      line: 'ALLOWED_HOSTS = ["*"]'
      backrefs: yes
  - name: Configurando o Database
    shell: '. /home/ubuntu/tcc/venv/bin/activate; python /home/ubuntu/tcc/manage.py migrate'
  - name: Carregando dados iniciais
    shell: '. /home/ubuntu/tcc/venv/bin/activate; python /home/ubuntu/tcc/manage.py loaddata clientes.json'
  - name: Iniciando o servidor
    shell: '. /home/ubuntu/tcc/venv/bin/activate; nohup python /home/ubuntu/tcc/manage.py runserver 0.0.0.0:8000 &'
EOT
ansible-playbook playbook.yml