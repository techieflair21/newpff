#!/bin/bash

# Placeholder Image Generator Script
# This script creates placeholder SVG images for development

echo "Creating placeholder images..."

# Create directories
mkdir -p public/images/{products,categories,hero,icons}

# Function to create placeholder SVG
create_placeholder() {
    local filename=$1
    local width=$2
    local height=$3
    local text=$4
    local color=$5
    
    cat > "public/images/$filename" << EOF
<svg width="$width" height="$height" xmlns="http://www.w3.org/2000/svg">
  <rect width="100%" height="100%" fill="$color"/>
  <text x="50%" y="50%" font-family="Arial, sans-serif" font-size="24" fill="white" text-anchor="middle" dominant-baseline="middle">$text</text>
</svg>
EOF
}

# Product placeholders
create_placeholder "products/sofa-1.jpg" 800 600 "Sofa 1" "#1B004E"
create_placeholder "products/sofa-1-2.jpg" 800 600 "Sofa 1 View 2" "#00E5B9"
create_placeholder "products/sofa-2.jpg" 800 600 "Sofa 2" "#1B004E"
create_placeholder "products/sofa-2-2.jpg" 800 600 "Sofa 2 View 2" "#00E5B9"
create_placeholder "products/sofa-3.jpg" 800 600 "Sofa 3" "#1B004E"
create_placeholder "products/sofa-3-2.jpg" 800 600 "Sofa 3 View 2" "#00E5B9"
create_placeholder "products/sofa-4.jpg" 800 600 "Sofa 4" "#1B004E"
create_placeholder "products/sofa-4-2.jpg" 800 600 "Sofa 4 View 2" "#00E5B9"
create_placeholder "products/outdoor-1.jpg" 800 600 "Outdoor Set" "#1B004E"
create_placeholder "products/outdoor-1-2.jpg" 800 600 "Outdoor Set View 2" "#00E5B9"
create_placeholder "products/egg-chair-1.jpg" 800 600 "Egg Chair" "#1B004E"
create_placeholder "products/egg-chair-1-2.jpg" 800 600 "Egg Chair View 2" "#00E5B9"
create_placeholder "products/bed-1.jpg" 800 600 "Bed" "#1B004E"
create_placeholder "products/bed-1-2.jpg" 800 600 "Bed View 2" "#00E5B9"
create_placeholder "products/table-1.jpg" 800 600 "Dining Table" "#1B004E"
create_placeholder "products/table-1-2.jpg" 800 600 "Dining Table View 2" "#00E5B9"

# Category placeholders
create_placeholder "categories/sofas.jpg" 600 400 "Sofas" "#1B004E"
create_placeholder "categories/beds.jpg" 600 400 "Beds" "#1B004E"
create_placeholder "categories/outdoor.jpg" 600 400 "Outdoor" "#1B004E"
create_placeholder "categories/dining.jpg" 600 400 "Dining" "#1B004E"
create_placeholder "categories/chairs.jpg" 600 400 "Chairs" "#1B004E"
create_placeholder "categories/egg-chairs.jpg" 600 400 "Egg Chairs" "#1B004E"

# Hero image
create_placeholder "hero/banner.jpg" 1920 800 "Perth Furniture & Fun" "#1B004E"

echo "✅ Placeholder images created successfully!"
echo "📁 Location: public/images/"
echo "📝 Replace these with your actual product images"
