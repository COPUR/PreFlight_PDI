#!/usr/bin/env bash
###############################################################################
# setup_repo_with_idea.sh
# macOS Sonoma-ready. Creates a hexagonal monorepo with IntelliJ project files.
###############################################################################
set -euo pipefail

REPO_NAME="${1:-tesla-delivery-companion}"
AUTHOR_NAME="${GIT_AUTHOR_NAME:-$(git config user.name || echo "Your Name")}"
CURRENT_YEAR="$(date +'%Y')"

echo "📁  Creating repo: $REPO_NAME"
mkdir -p "$REPO_NAME"
cd "$REPO_NAME"

###############################################################################
# Git init
###############################################################################
git init -q
git branch -M main

###############################################################################
# Folder structure
###############################################################################
mkdir -p app/{components,hooks,assets} \
         backend/src/{core/{domain,application},ports,infrastructure/adapters/{inbound,outbound},services,routes} \
         backend/tests/fixtures \
         infra docs prisma .idea

###############################################################################
# .gitignore (IntelliJ + Gitpod + Node / RN)
###############################################################################
cat > .gitignore <<"EOF"
# ---------- JetBrains / IntelliJ IDEA ----------
.idea/
*.iml
out/
/shelf/
/workspace.xml
/httpRequests/
/dataSources/
/dataSources.local.xml

# ---------- Gitpod ----------
.gitpod/
.gp/

# ---------- macOS ----------
.DS_Store

# ---------- Node / React Native ----------
node_modules/
dist/
build/
lib/
.expo/
.expo-shared/
web-build/
ios/build/
android/.gradle/
android/app/build/

# ---------- Env & logs ----------
.env*
*.log
EOF

###############################################################################
# README placeholder
###############################################################################
cat > README.md <<"EOF"
# Tesla Delivery Companion

Fresh scaffold – open in IntelliJ IDEA for full JS/TypeScript support.
EOF

###############################################################################
# Example env files
###############################################################################
cat > app/.env.example <<"EOF"
TESLA_CLIENT_ID=
TESLA_REDIRECT_URI=tesladelivery://oauth
EOF

cat > backend/.env.example <<"EOF"
PORT=4000
BASE_URL=https://api.example.com
DATABASE_URL=postgresql://user:pass@host:5432/tesla_pdi
TESLA_CLIENT_ID=
TESLA_CLIENT_SECRET=
GOOGLE_DRIVE_CREDENTIALS=
SENDGRID_API_KEY=
EOF

###############################################################################
# MIT License
###############################################################################
cat > LICENSE <<EOF
MIT License

© $CURRENT_YEAR $AUTHOR_NAME

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the \"Software\"), to deal
in the Software without restriction...
EOF

###############################################################################
# Root, app, and backend package.json
###############################################################################
cat > package.json <<"EOF"
{
  "name": "root",
  "private": true,
  "workspaces": [
    "app",
    "backend"
  ],
  "scripts": {
    "lint": "echo \"TODO: add eslint\""
  }
}
EOF

cat > app/package.json <<"EOF"
{
  "name": "tesla-delivery-companion-app",
  "version": "0.1.0",
  "private": true,
  "main": "index.js",
  "scripts": {
    "start": "expo start"
  }
}
EOF

cat > backend/package.json <<"EOF"
{
  "name": "tesla-delivery-companion-backend",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "main": "src/index.ts",
  "scripts": {
    "dev": "nodemon --watch src --exec ts-node-esm src/index.ts"
  }
}
EOF

###############################################################################
# ----- IntelliJ IDEA project files (.idea) -----
###############################################################################

# misc.xml
cat > .idea/misc.xml <<"EOF"
<?xml version="1.0" encoding="UTF-8"?>
<project version="4">
  <component name="ProjectRootManager"
             version="2"
             languageLevel="JDK_17"
             default="false"
             project-jdk-name="17"
             project-jdk-type="JavaSDK">
    <output url="file://$PROJECT_DIR$/out" />
  </component>
  <component name="JavaScriptSettings">
    <option name="languageLevel" value="ES2020" />
  </component>
</project>
EOF

# modules.xml
cat > .idea/modules.xml <<"EOF"
<?xml version="1.0" encoding="UTF-8"?>
<project version="4">
  <component name="ProjectModuleManager">
    <modules>
      <module fileurl="file://$PROJECT_DIR$/PreFlight_PDI.iml"
              filepath="$PROJECT_DIR$/PreFlight_PDI.iml" />
    </modules>
  </component>
</project>
EOF

# PreFlight_PDI.iml
cat > PreFlight_PDI.iml <<"EOF"
<?xml version="1.0" encoding="UTF-8"?>
<module type="JS" version="4">
  <component name="NewModuleRootManager">
    <content url="file://$MODULE_DIR$/app">
      <sourceFolder url="file://$MODULE_DIR$/app" isTestSource="false" />
    </content>
    <content url="file://$MODULE_DIR$/backend">
      <sourceFolder url="file://$MODULE_DIR$/backend/src" isTestSource="false" />
      <sourceFolder url="file://$MODULE_DIR$/backend/tests" isTestSource="true" />
    </content>
    <orderEntry type="inheritedJdk" />
    <orderEntry type="sourceFolder" forTests="false" />
  </component>
</module>
EOF

# vcs.xml
cat > .idea/vcs.xml <<"EOF"
<?xml version="1.0" encoding="UTF-8"?>
<project version="4">
  <component name="VcsDirectoryMappings">
    <mapping directory="$PROJECT_DIR$" vcs="Git" />
  </component>
</project>
EOF

###############################################################################
# Initial commit
###############################################################################
git add .
git commit -qm "chore: initial hexagonal scaffold with IntelliJ project files"

echo
echo "✅  Repo '$REPO_NAME' created. Open it in IntelliJ IDEA and run:"
echo "     pnpm install --filter app && pnpm install --filter backend"
