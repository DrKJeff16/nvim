#!/usr/bin/env python3
"""Create a new Neovim LSP server config file."""

import sys
from argparse import ArgumentParser, Namespace
from os.path import realpath
from re import Pattern, compile
from typing import Any

TEMPLATE_PATH: str = "scripts/lsp_template.lua"
PREFIX: str = "./lua/config/lsp/servers"


class ArgData:
    """Data to be passed to the argument parser."""

    args: list[str]
    kwargs: dict[str, Any]

    def __init__(self, args: list[str], kwargs: dict[str, Any]):
        self.args = args
        self.kwargs = kwargs


def error(*msg, sep: str = " ", end: str = "\n", flush: bool = False) -> None:
    r"""
    Print message to stderr.

    Parameters
    ----------
    *msg
        All the data to print.
    sep : str, optional, default=" "
        The separator substring between elements in the ``msg`` list.
    end : str, optional, default="\n"
        The ending substring when all data from ``msg`` has been processed.
    flush : bool, optional, default=False
        Whether to flush the output stream or not.
    """
    if msg:
        print(*msg, sep=sep, end=end, flush=flush, file=sys.stderr)


def die(code: int = 0, *msg, **kwargs) -> None:
    """
    Exit with a given code, and print a message if supplied.

    Parameters
    ----------
    code : int, optional, default=0
        The exit code to terminate the program with.
    *msg
        Any data to print.
    **kwargs
        Additional options.
    """
    if msg:
        sep: str = kwargs.get("sep", " ")
        end: str = kwargs.get("end", "\n")
        flush: bool = kwargs.get("flush", False)

        func = print if code == 0 else error

        func(*msg, sep=sep, end=end, flush=flush)

    sys.exit(code)


def copy_file_to_path(path: str, verbose: bool = False) -> bool:
    """
    Copy the template file to the specified path.

    Parameters
    ----------
    path : str
        The target path to copy the template to.
    verbose : bool, optional, default=False
        Indicates whether verbose mode is enabled or not.

    Returns
    -------
    bool
        Whether the copying was successful or not.
    """
    path = realpath(f"{PREFIX}/{path}").rstrip(".")

    pattern: Pattern[str] = compile(path)

    if not pattern.match(r".*\.lua$"):
        path += ".lua"

    with open(realpath(TEMPLATE_PATH), "r") as file:
        data = file.read()

    with open(path, "w") as file:
        file.write(data)

    if verbose:
        print(f"Created file: {path}")

    return True


def make_args(spec: list[ArgData]) -> tuple[ArgumentParser, Namespace]:
    """
    Create the argparse parser.

    Parameters
    ----------
    spec : list[ArgData]
        The ``ArgData`` list for expansion.

    Returns
    -------
    ArgumentParser
        The ``argparse.ArgumentParser`` object.
    Namespace
        The ``argparse.Namespace`` object.
    """
    parser = ArgumentParser(
        prog="new-lsp-servec.py", description="Create a new lsp server configuration"
    )

    for x in spec:
        parser.add_argument(*x.args, **x.kwargs)

    return parser, parser.parse_args()


def main() -> int:
    """
    Execute main workflow.

    Returns
    -------
    int
        The exit code for the program.
    """
    _, ns = make_args(
        [
            ArgData(
                args=["name"],
                kwargs={
                    "metavar": "lsp_name[.lua]",
                    "nargs": 1,
                    "type": str,
                },
            ),
            ArgData(
                args=["-v", "--verbose"],
                kwargs={
                    "action": "store_true",
                    "dest": "verbose",
                    "help": "Enable verbose mode",
                    "required": False,
                },
            ),
            ArgData(
                args=["-e", "--edit"],
                kwargs={
                    "action": "store_true",
                    "dest": "edit",
                    "help": "Edit the file after copying",
                    "required": False,
                },
            ),
        ]
    )

    verbose: bool = ns.verbose
    edit: bool = ns.edit
    name: str = ns.name[0] if isinstance(ns.name, list) else ns.name

    copy_file_to_path(name, verbose)

    return 0 if not edit else 1


if __name__ == "__main__":
    sys.exit(main())
