cd native
set "PYTHONPATH=%CD%\..\src"
python build_binaries.py
if errorlevel 1 exit 1
python build_remoting.py
if errorlevel 1 exit 1
python build_container_fmu.py
if errorlevel 1 exit 1
cd ..

python -m pip install --no-deps --no-build-isolation -vv .
if errorlevel 1 exit 1
