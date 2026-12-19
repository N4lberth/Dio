"""
Login de LABORATÓRIO, versão corrigida.

Correções em relação a app_vulnerable.py:
- consulta parametrizada: o texto digitado é tratado como dado, nunca como SQL;
- senhas guardadas com hash e salt (PBKDF2), não em texto puro;
- comparação em tempo constante;
- sem imprimir a consulta SQL na tela.

Roda localmente, com SQLite em memória e usuários fictícios.
"""

import hashlib
import hmac
import os
import sqlite3

ITERATIONS = 200_000


def hash_password(password, salt):
    return hashlib.pbkdf2_hmac("sha256", password.encode("utf-8"), salt, ITERATIONS)


def create_database():
    conn = sqlite3.connect(":memory:")
    conn.execute(
        "CREATE TABLE users (username TEXT PRIMARY KEY, salt BLOB, password_hash BLOB)"
    )
    for username, password in [("admin", "admin123"), ("maria", "senha-da-maria")]:
        salt = os.urandom(16)
        conn.execute(
            "INSERT INTO users VALUES (?, ?, ?)",
            (username, salt, hash_password(password, salt)),
        )
    return conn


def login(conn, username, password):
    # CORREÇÃO: o "?" separa o comando SQL dos dados digitados.
    row = conn.execute(
        "SELECT salt, password_hash FROM users WHERE username = ?", (username,)
    ).fetchone()
    if row is None:
        return False
    salt, stored_hash = row
    return hmac.compare_digest(hash_password(password, salt), stored_hash)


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
