resource "aws_security_group" "acesso_geral" {
    name = "acesso_geral_${var.ambiente}"
    description = "acesso geral - Grupo ${var.ambiente}"
    ingress{
        cidr_blocks = ["191.181.58.215/32"] # IP da Claro no dia desse treinamento
        #ipv6_cidr_blocks = ["::/0"]
        from_port = 0
        to_port = 0
        protocol = "all"
    }
    ingress{
        cidr_blocks = ["172.31.0.0/16"] # IP da Claro no dia desse treinamento
        #ipv6_cidr_blocks = ["::/0"]
        from_port = 0
        to_port = 0
        protocol = "all"
    }
    egress{
        cidr_blocks = ["0.0.0.0/0"] # IP da Claro no dia desse treinamento
        ipv6_cidr_blocks = ["::/0"]
        from_port = 0
        to_port = 0
        protocol = "all"
    }
}
