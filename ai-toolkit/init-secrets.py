from pathlib import Path
import os
import secrets

path = Path(__file__).resolve().parent / ".env"
names = ("OD_API_TOKEN", "LANGFLOW_SUPERUSER_PASSWORD", "LOCAL_BACKEND_API_KEY")
try:
    fd = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
except FileExistsError:
    print("Existing .env preserved.")
else:
    with os.fdopen(fd, "w") as file:
        for name in names:
            file.write(f"{name}={secrets.token_hex(32)}\n")
    print("Local credentials generated. Never commit or share .env.")
