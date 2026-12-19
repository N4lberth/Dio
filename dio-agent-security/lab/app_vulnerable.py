"""
Login de LABORATÓRIO com SQL Injection proposital.

Usado só para testar o DIO Agent. Roda localmente, com um banco SQLite
em memória e usuários fictícios. Não use este padrão em código real.
A versão corrigida está em app.py.
"""

import sqlite3


def create_database():
    conn = sqlite3.connect(":memory:")
    conn.execute("CREATE TABLE users (username TEXT, password TEXT)")
    # Usuários fictícios. Senha em texto puro também é uma falha (de propósito).
    conn.executemany(
        "INSERT INTO users VALUES (?, ?)",
        [("admin", "admin123"), ("maria", "senha-da-maria")],
    )
    return conn


def login(conn, username, password):
    # FALHA: a consulta é montada juntando o texto digitado pela pessoa.
    query = (
        "SELECT * FROM users WHERE username = '"
        + username
        + "' AND password = '"
        + password
        + "'"
    )
    print(f"[debug] SQL executado: {query}")
    return conn.execute(query).fetchone() is not None


def main():
    conn = create_database()
    username = input("Usuário: ")
    password = input("Senha: ")

    if login(conn, username, password):
        print("Login realizado com sucesso.")
    else:
        print("Usuário ou senha inválidos.")


if __name__ == "__main__":
    main()
