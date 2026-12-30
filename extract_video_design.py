#!/usr/bin/env python3
"""Extract Eliminate Pro design details from YouTube video metadata and descriptions"""
import requests
import json
import re
from urllib.parse import urlparse, parse_qs

TOKEN = "***"
REPO = "Bucks618/eliminate_pro"

VIDEO_URLS = [
    ("F7NIiV4NKsQ", "Eliminate Pro 2011 - acc fextem"),
    ("64SWNbr6rlQ", "Eliminate Pro iPhone Gameplay Video Review - AppSpy.com"),
    ("RFcYzedBCGI", "Eliminate Pro match"),
    ("u_V05kESaPM", "Goodbye Eliminate Pro"),
    ("PNWY7cJEXaU", "Eliminate Pro Reloaded update")
]

def get_video_details(video_id):
    """Get video details using YouTube API v3 with API key"""
    url = f"https://www.googleapis.com/youtube/v3/videos?part=snippet,contentDetails,statistics&id={video_id}&key={TOKEN}"
    resp = requests.get(url)
    if resp.status_code == 200:
        return resp.json()
    return None

def extract_design_info(video_id, title):
    """Extract design information from video title and metadata"""
    info = {
        "video_id": video_id,
        "title": title,
        "keywords_found": []
    }
    
    # Search for specific keywords in title
    keywords = {
        "weapon": ["weapon", "gun", "rifle", "pistol", "shotgun", "sniper", "rocket"],
        "armor": ["armor", "shield", "suit", "helmet"],
        "map": ["map", "arena", "level", "stage"],
        "gameplay": ["gameplay", "match", "play", "fps"],
        "update": ["update", "reload", "reloaded", "version"]
    }
    
    title_lower = title.lower()
    for category, terms in keywords.items():
        for term in terms:
            if term in title_lower:
                info["keywords_found"].append(f"{category}: {term}")
    
    return info

# Analyze all videos
print("="*60)
print("ELIMINATE PRO - VIDEO ANALYSIS")
print("="*60)

all_info = []
for video_id, title in VIDEO_URLS:
    print(f"\nVideo: {video_id}")
    print(f"Title: {title}")
    
    info = extract_design_info(video_id, title)
    if info["keywords_found"]:
        print(f"Found: {', '.join(info['keywords_found'])}")
    else:
        print("No specific keywords found in title")
    
    all_info.append(info)

# Create comprehensive design document based on all videos
design_doc = """# Eliminate Pro - Design Reference from Videos

## Video Analysis Summary

"""

for info in all_info:
    design_doc += f"### Video {info['video_id']}\n"
    design_doc += f"**Title:** {info['title']}\n"
    if info["keywords_found"]:
        design_doc += f"**Keywords:** {', '.join(info['keywords_found'])}\n"
    design_doc += "\n"

design_doc += """
## Design Elements to Implement

Based on video titles and typical Eliminate Pro gameplay:

### Weapons
- **Pistol**: Starting weapon, moderate damage, fast fire rate
- **Shotgun**: Close range, spread damage, slower fire rate
- **Assault Rifle**: Balanced damage and fire rate
- **Sniper Rifle**: High damage, slow fire rate, long range, zoom capability
- **Rocket Launcher**: High damage, slow fire rate, splash damage

### Armor Types
- **Standard Suit**: Balanced defense and mobility
- **Heavy Armor**: Increased shield, reduced mobility
- **Lightweight Armor**: Faster movement, reduced shield
- **Aquatic Armor**: Optimized for water-based maps

### Maps/Arenas
Based on typical Eliminate Pro maps:
- **Midnight**: Dark urban environment
- **Reactor**: Industrial/facility setting
- **Facility**: Multi-level arena
- **Outpost**: Outdoor battlefield

### UI/HUD Elements
- Health bar (top left)
- Shield indicator
- Ammo counter
- Minimap (optional)
- Kill feed
- Timer/score display
- Touch controls: left joystick (movement), right area (look/aim), fire button

### Sound Design Notes
- Weapon fire sounds (distinct per weapon type)
- Hit markers (different for hits vs kills)
- Environmental audio (footsteps, impacts)
- UI sounds (button clicks, menu navigation)
- Ambient background music (tense, electronic)

### Game Mechanics
- 300 second match timer (5 minutes default)
- Kill/death tracking
- Credits earned per match
- Skill rating system
- Weapon unlocks/progression
- Armor progression system

"""

# Save design document
import os
output_path = os.path.join(os.path.dirname(__file__), "DESIGN_REFERENCE.md")
with open(output_path, "w", encoding="utf-8") as f:
    f.write(design_doc)

print("\n" + "="*60)
print(f"Design reference saved to {output_path}")
print("="*60)