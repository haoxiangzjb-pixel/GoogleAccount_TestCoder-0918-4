# Ansible Playbook: Variables to Random File

This playbook demonstrates how to define variables in an Ansible playbook and save them to a file with a random name.

## Files in this project:

- `playbook.yml`: The main Ansible playbook that defines variables and saves them to a randomly named file
- `inventory`: Inventory file defining the localhost as the target
- `README.md`: This file

## Variables defined in the playbook:

- `my_variable1`: A string value ("Hello World")
- `my_variable2`: An integer (42)
- `my_variable3`: A list with three items
- `my_variable4`: A dictionary with two key-value pairs

## How it works:

1. The playbook generates a random filename using the `random` filter: `/tmp/ansible_vars_{{ 100000 | random }}.txt`
2. It defines several variables of different types (string, integer, list, dictionary)
3. It saves these variables to the randomly named file using the `copy` module
4. The playbook confirms the file was created successfully

## Running the playbook:

```bash
ansible-playbook -i inventory playbook.yml
```