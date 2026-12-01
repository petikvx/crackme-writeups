"""Décompression brotli : module `brotli` si dispo, sinon node (zlib)."""
import subprocess
try:
    import brotli
    def decompress(b): return brotli.decompress(b)
except ImportError:
    def decompress(b):
        return subprocess.run(['node', '-e', "process.stdout.write(require('zlib').brotliDecompressSync(require('fs').readFileSync(0)))"],
                              input=b, capture_output=True, check=True).stdout
