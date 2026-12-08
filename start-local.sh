#!/usr/bin/env bash
set -e

echo "============================================================"
echo "  Fullstack AI Resume Analyzer (MERN + Gemini AI + ATS)"
echo "  Starting Local Development Environment..."
echo "============================================================"

if ! command -v node >/dev/null 2>&1; then
  echo "[ERROR] Node.js is not installed. Install Node.js v22.23.5 LTS from https://nodejs.org/"
  exit 1
fi

if [ ! -d "node_modules" ] || [ ! -d "server/node_modules" ] || [ ! -d "client/node_modules" ]; then
  echo "[1/2] Installing root, server, and client dependencies (first-time setup)..."
  npm run install:all
fi

if [ ! -f "server/.env" ]; then
  cp server/.env.example server/.env
fi

echo ""
echo "[2/2] Starting Express API (http://localhost:5000) & React Vite App (http://localhost:5173)..."
npm run dev
