# Remove the broken environment (optional backup first)
rm -rf /mnt/data0/javier/py_env/cell2location_env

# Recreate with the Python you actually want
#module load python/3.10  # or whatever module your cluster provides
python -m venv /mnt/data0/javier/py_env/cell2location_env

# Activate
source /mnt/data0/javier/py_env/cell2location_env/bin/activate

#✅ Quick fix: Redirect pip’s cache to a large disk
#You can tell pip to use another directory for its build cache (e.g., /mnt/data0/javier/pip_cache).
export PIP_CACHE_DIR=/mnt/data0/javier/pip_cache

# Upgrade pip & install
pip install --upgrade pip setuptools wheel

pip install "cell2location[tutorials]"


