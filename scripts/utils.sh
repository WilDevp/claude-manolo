#!/bin/bash

# Utility functions for Manolo

function create_project() {
    local project_name=$1
    local project_type=$2
    
    if [ -z "$project_name" ] || [ -z "$project_type" ]; then
        echo "Usage: create_project <name> <type>"
        echo "Types: backend, frontend, mobile, fullstack"
        return 1
    fi
    
    mkdir -p "projects/$project_name"
    
    case $project_type in
        backend)
            cp -r templates/backend/* "projects/$project_name/"
            ;;
        frontend)
            cp -r templates/frontend/* "projects/$project_name/"
            ;;
        mobile)
            cp -r templates/mobile/* "projects/$project_name/"
            ;;
        fullstack)
            mkdir -p "projects/$project_name/backend"
            mkdir -p "projects/$project_name/frontend"
            cp -r templates/backend/* "projects/$project_name/backend/"
            cp -r templates/frontend/* "projects/$project_name/frontend/"
            ;;
        *)
            echo "Unknown project type: $project_type"
            return 1
            ;;
    esac
    
    echo "✅ Project $project_name created successfully!"
}

# Export functions
export -f create_project