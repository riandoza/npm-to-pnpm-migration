#!/usr/bin/env bash
# NPM Prevention Script
# Prevents npm usage except for global installs, redirects to pnpm

# Store original npm path
_NPM_ORIGINAL=$(command -v npm)

# Clear any existing npm hash
hash -d npm 2>/dev/null || true

npm() {
    # Allow npm install -g specifically
    if [[ "$1" == "install" && "$2" == "-g" ]] || [[ "$1" == "i" && "$2" == "-g" ]]; then
        echo "⚠️  Using npm for global install (allowed)"
        "$_NPM_ORIGINAL" "$@"
        return $?
    fi
    
    # Block all other npm commands and suggest pnpm equivalents
    case "$1" in
        "install"|"i")
            if [[ -n "$2" ]]; then
                # Handle flags like --save-dev, -D, --save-prod
                local args="${*:2}"  # Get all arguments after "install"
                if [[ "$args" == *"--save-dev"* ]] || [[ "$args" == *"-D"* ]]; then
                    local pkg_name=$(echo "$args" | sed -E 's/(--save-dev|--save|-D|-S)//g' | xargs)
                    echo "❌ Use 'pnpm add -D $pkg_name' instead"
                    echo "💡 Exact command: pnpm add -D $pkg_name"
                elif [[ "$args" == *"--save-prod"* ]] || [[ "$args" == *"-P"* ]]; then
                    local pkg_name=$(echo "$args" | sed -E 's/(--save-prod|--save|-P|-S)//g' | xargs)
                    echo "❌ Use 'pnpm add -P $pkg_name' instead"
                    echo "💡 Exact command: pnpm add -P $pkg_name"
                else
                    echo "❌ Use 'pnpm add $args' instead"
                    echo "💡 Exact command: pnpm add $args"
                fi
            else
                echo "❌ Use 'pnpm install' instead"
                echo "💡 Exact command: pnpm install"
            fi
            echo "📖 Migration guide: npm install → pnpm install | npm install <pkg> → pnpm add <pkg>"
            ;;
        "uninstall"|"remove"|"rm")
            if [[ -n "$2" ]]; then
                echo "❌ Use 'pnpm remove $2' instead"
                echo "💡 Exact command: pnpm remove $2"
            else
                echo "❌ Use 'pnpm remove <package>' instead"
                echo "💡 Usage: pnpm remove <package-name>"
            fi
            echo "📖 Migration guide: npm uninstall <pkg> → pnpm remove <pkg>"
            ;;
        "run")
            if [[ -n "$2" ]]; then
                echo "❌ Use 'pnpm $2' or 'pnpm run $2' instead"
                echo "💡 Exact command: pnpm $2"
            else
                echo "❌ Use 'pnpm run <script>' instead"
                echo "💡 Usage: pnpm run <script-name>"
            fi
            echo "📖 Migration guide: npm run <script> → pnpm <script> (shorter syntax)"
            ;;
        "update"|"upgrade")
            if [[ -n "$2" ]]; then
                echo "❌ Use 'pnpm update $2' instead"
                echo "💡 Exact command: pnpm update $2"
            else
                echo "❌ Use 'pnpm update' instead"
                echo "💡 Exact command: pnpm update"
            fi
            echo "📖 Migration guide: npm update → pnpm update"
            ;;
        "list"|"ls")
            if [[ -n "$2" ]]; then
                echo "❌ Use 'pnpm list $2' instead"
                echo "💡 Exact command: pnpm list $2"
            else
                echo "❌ Use 'pnpm list' instead"
                echo "💡 Exact command: pnpm list"
            fi
            echo "📖 Migration guide: npm list → pnpm list"
            ;;
        "start"|"test"|"build")
            echo "❌ Use 'pnpm $1' instead"
            echo "💡 Exact command: pnpm $1"
            echo "📖 Migration guide: npm $1 → pnpm $1"
            ;;
        "audit")
            echo "❌ Use 'pnpm audit' instead"
            echo "💡 Exact command: pnpm audit"
            echo "📖 Migration guide: npm audit → pnpm audit"
            ;;
        "outdated")
            echo "❌ Use 'pnpm outdated' instead"
            echo "💡 Exact command: pnpm outdated"
            echo "📖 Migration guide: npm outdated → pnpm outdated"
            ;;
        *)
            echo "❌ npm command blocked. Use pnpm equivalents instead!"
            if [[ -n "$*" ]]; then
                echo "💡 Exact command: pnpm $*"
                echo ""
                echo "🔄 You tried: npm $*"
                echo ""
            fi
            echo "📖 Common migrations:"
            echo "   npm install <pkg>   → pnpm add <pkg>"
            echo "   npm install         → pnpm install"
            echo "   npm uninstall <pkg> → pnpm remove <pkg>"
            echo "   npm run <script>    → pnpm <script>"
            echo "   npm update          → pnpm update"
            echo "   npm list            → pnpm list"
            echo ""
            echo "✅ Only 'npm install -g <pkg>' is allowed for global installs"
            ;;
    esac
    return 1
}

# Store original npx path
_NPX_ORIGINAL=$(command -v npx 2>/dev/null)

# Clear any existing npx hash
hash -d npx 2>/dev/null || true

npx() {
    echo "❌ npx command blocked. Use pnpm equivalents instead!"
    echo ""
    
    # Provide specific suggestion based on what they tried
    if [[ -n "$*" ]]; then
        echo "🔄 You tried: npx $*"
        
        # Smart suggestions based on common patterns
        case "$1" in
            create-*|*-create|degit)
                echo "💡 Exact command: pnpm dlx $*"
                echo "📖 Use 'pnpm dlx' for one-time package runners"
                ;;
            jest|vitest|cypress|playwright|eslint|prettier|tsc|nodemon)
                echo "💡 If installed locally: pnpm exec $*"
                echo "💡 If not installed: pnpm dlx $*"
                echo "📖 Use 'pnpm exec' for project dependencies, 'pnpm dlx' for one-time runs"
                ;;
            *)
                echo "💡 Try: pnpm dlx $*  (for one-time execution)"
                echo "💡 Or:  pnpm exec $*  (if installed as dependency)"
                ;;
        esac
        echo ""
    fi
    
    echo "🔧 pnpm equivalents for npx:"
    echo "   npx <command>           → pnpm exec <command>  (project dependencies)"
    echo "   npx <package>           → pnpm dlx <package>   (one-time execution)"
    echo "   npx create-react-app    → pnpm dlx create-react-app"
    echo "   npx jest                → pnpm exec jest"
    echo "   npx --package <pkg> cmd → pnpm dlx --package <pkg> cmd"
    echo ""
    echo "🔍 Key differences:"
    echo "   • pnpm exec: Run commands from project dependencies"
    echo "   • pnpm dlx:  Download and run packages without installing"
    echo ""
    echo "📖 Useful options:"
    echo "   --recursive, -r    Run in all workspace projects"
    echo "   --filter <pattern> Select specific packages"
    echo "   --parallel         Run in parallel across packages"
    echo "   --shell-mode, -c   Run inside a shell"
    
    return 1
}