# here to verify your answer in UTC-1999y-01m-01d-00m-00s
import hashlib
import sys


ROUNDS = 500000
TARGET_DIGEST = "23df45775e1d5d82a2c0d912266e59af8d520ce2c4d9de744d4c765efac45b98"


def sha256_rounds(data: bytes, rounds: int = ROUNDS) -> bytes:
    digest = data
    for _ in range(rounds):
        digest = hashlib.sha256(digest).digest()
    return digest


def read_candidate(argv: list[str]) -> str:
    if len(argv) >= 2:
        return argv[1].strip()
    return input("body> ").strip()


def main(argv: list[str]) -> int:
    body = read_candidate(argv)
    if not body:
        print("empty input")
        return 1

    if body.startswith("flag{") and body.endswith("}"):
        print("input should be the naked body, not flag{...}")
        return 1

    digest_hex = sha256_rounds(body.encode("utf-8")).hex()
    print(f"sha256^{ROUNDS} = {digest_hex}")

    if digest_hex == TARGET_DIGEST:
        print("correct")
        return 0

    print("incorrect")
    return 1


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
