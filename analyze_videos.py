#!/usr/bin/env python3
"""Analyze YouTube videos for Eliminate Pro design info"""
import requests
import re
import json
from urllib.parse import urlparse, parse_qs

TOKEN = "***"
REPO = "Bucks618/eliminate_pro"

# Video URLs to analyze
VIDEO_URLS = [
    "https://www.youtube.com/watch?v=F7NIiV4NKsQ",
    "https://www.youtube.com/watch?v=64SWNbr6rlQ",
    "https://www.youtube.com/watch?v=RFcYzedBCGI",
    "https://www.youtube.com/watch?v=u_V05kESaPM",
    "https://www.youtube.com/watch?v=PNWY7cJEXaU"
]

def extract_video_id(url):
    """Extract video ID from YouTube URL"""
    parsed = urlparse(url)
    query = parse_qs(parsed.query)
    return query.get('v', [None])[0]

def get_video_info(video_id):
    """Get video metadata using YouTube oEmbed API"""
    url = f"https://www.youtube.com/oembed?url=https://www.youtube.com/watch?v={video_id}&format=json"
    resp = requests.get(url)
    if resp.status_code == 200:
        return resp.json()
    return None

def get_video_transcript(video_id):
    """Get video transcript/captions"""
    # Try YouTube's timedtext API
    url = f"https://video.google.com/timedtext?lang=en&v={video_id}"
    resp = requests.get(url)
    
    if resp.status_code == 200 and resp.text.strip():
        # Parse transcript
        return resp.text
    return None

# Analyze each video
results = []
for video_url in VIDEO_URLS:
    video_id = extract_video_id(video_url)
    print(f"\n{'='*60}")
    print(f"Analyzing video: {video_id}")
    print(f"URL: {video_url}")
    
    info = get_video_info(video_id)
    if info:
        print(f"Title: {info.get('title', 'N/A')}")
        print(f"Author: {info.get('author_name', 'N/A')}")
    
    transcript = get_video_transcript(video_id)
    if transcript:
        print(f"Has transcript: Yes")
        # Save transcript for analysis
        with open(f"/tmp/transcript_{video_id}.txt", "w") as f:
            f.write(transcript)
    else:
        print(f"Has transcript: No")
    
    results.append({
        "video_id": video_id,
        "info": info,
        "transcript": transcript
    })

print(f"\n{'='*60}")
print(f"Analyzed {len(results)} videos")
print("\nTranscripts saved to /tmp/transcript_*.txt")