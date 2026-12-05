#!/bin/bash
PORT=8000
cd "$( cd "$( dirname "$0" )"; pwd )"
open http://localhost:${PORT}
python -m http.server ${PORT}
