for %%f in (*.whl) do python -m pip install --no-deps -vv "%%f"
if errorlevel 1 exit 1
