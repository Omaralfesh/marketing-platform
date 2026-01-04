.PHONY: help install test clean run

help:
	@echo "Available commands:"
	@echo "  make install  - Install dependencies"
	@echo "  make test     - Run tests"
	@echo "  make clean    - Clean generated files"
	@echo "  make run      - Run the application"

install:
	pip install -r requirements.txt

test:
	pytest tests/

clean:
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
	rm -rf data/silver/* data/gold/*

run:
	python src/main.py
