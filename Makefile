ANSIBLE_INVENTORY=ansible/inventory/hosts.ini
ANSIBLE_PLAYBOOK=ansible/playbooks/site.yml

.PHONY: deploy lint

deploy:
	ansible-playbook -i $(ANSIBLE_INVENTORY) $(ANSIBLE_PLAYBOOK) --ask-become-pass

lint:
	ansible-lint $(ANSIBLE_PLAYBOOK)

preview-dashboard:
	@echo "Open Grafana and import JSON from monitoring/grafana/dashboards"
