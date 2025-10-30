[webservers]
%{ for server in jsondecode(webservers) ~}
${server.name} ansible_host=${server.ip} fqdn=${server.fqdn}
%{ endfor ~}

[databases]
%{ for server in jsondecode(databases) ~}
${server.name} ansible_host=${server.ip} fqdn=${server.fqdn}
%{ endfor ~}

[storage]
%{ for server in jsondecode(storage) ~}
${server.name} ansible_host=${server.ip} fqdn=${server.fqdn}
%{ endfor ~}