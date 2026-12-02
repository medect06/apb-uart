PYTHON ?= python3
SEED ?= 1
.PHONY: check smoke test regression controls clean
check:
	$(PYTHON) scripts/check_evidence.py
smoke: check
	$(PYTHON) verification/boundary/run.py --seed $(SEED) --case B1.01
test: check
	$(PYTHON) verification/boundary/run.py --seed $(SEED)
regression: check
	$(PYTHON) verification/boundary/run.py --seed 1
	$(PYTHON) verification/boundary/run.py --seed 7
controls: check
	$(PYTHON) verification/boundary/run.py --seed $(SEED) --controls
clean:
	$(PYTHON) -c "import shutil; shutil.rmtree('verification/boundary/results', ignore_errors=True)"
