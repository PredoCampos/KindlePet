"""Textos de ajuda compartilhados pelas ferramentas do KindlePet."""

import argparse


class Ajuda(argparse.HelpFormatter):
    def add_usage(self, usage, actions, groups, prefix=None):
        super().add_usage(usage, actions, groups, prefix or "Uso: ")


def criar_parser(descricao):
    parser = argparse.ArgumentParser(description=descricao, formatter_class=Ajuda, add_help=False)
    opcoes = parser.add_argument_group("Opções")
    opcoes.add_argument("-h", "--help", action="help", help="Mostra esta ajuda e encerra o programa.")
    return parser, opcoes
