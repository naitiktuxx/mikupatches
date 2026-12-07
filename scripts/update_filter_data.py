#!/usr/bin/env python3
"""
Safely expand patches/com.community.newroom/base/assets/filter_data.b64.txt
with additional Indian softcore OTT studios, Hinglish/Hindi erotic markers,
and adult title regexes while preserving v3 schema and existing rules/allowlists.
"""

import base64
import gzip
import json
import os

FILTER_DATA_PATH = os.path.join(
    os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
    "patches",
    "com.community.newroom",
    "base",
    "assets",
    "filter_data.b64.txt",
)


def _extend_unique(target: list[str], additions: list[str]) -> int:
    existing = {x.strip().lower() for x in target if isinstance(x, str)}
    added = 0
    for item in additions:
        norm = item.strip().lower()
        if norm and norm not in existing:
            target.append(item)
            existing.add(norm)
            added += 1
    return added


def main() -> None:
    with open(FILTER_DATA_PATH, "r", encoding="utf-8") as f:
        raw_b64 = f.read().strip()

    data = json.loads(gzip.decompress(base64.b64decode(raw_b64)).decode("utf-8"))
    mod_a = data["module_a"]

    added = 0
    added += _extend_unique(
        mod_a["strong_english"],
        [
            "erotism",
            "eroticism",
            "erotika",
            "soft core",
            "blue film",
            "blue movie",
            "tharki",
            "nain sukh",
            "chacha 420",
            "kamwali",
            "suhagraat",
            "sex boss",
        ],
    )

    added += _extend_unique(
        mod_a["strong_hinglish"],
        [
            "altbalaji",
            "alt balaji",
            "altt",
            "atrangii",
            "voovi",
            "primeplay",
            "prime play",
            "moodx",
            "mood x",
            "fliz",
            "fliz movies",
            "flizmovies",
            "hotmasti",
            "hot masti",
            "neonx",
            "neon x",
            "kangan",
            "hunters",
            "bull app",
            "hitprime",
            "hit prime",
            "shotflix",
            "cineprime",
            "cinemadosti",
            "hotx",
            "hot x",
            "feelm",
            "woworiginals",
            "chikooflix",
            "digimovieplex",
            "tharki",
            "tharki boss",
            "chacha 420",
            "nain sukh",
            "suhagrat",
            "kamwali",
            "kamwali bai",
            "naukrani",
            "malkin",
            "padosan",
            "jethani",
            "sasur bahu",
            "rasleela",
            "ras leela",
            "hawas",
            "vasna",
            "waasna",
            "pyasi",
            "pyaasi",
            "jism",
            "badnaam",
            "tawaif",
            "mujra",
            "beparda",
            "madhosh",
            "sharmili",
            "kotha",
            "aayushi jaiswal",
            "bharti jha",
            "ankita dave",
            "gehna vasisth",
            "priya gamre",
            "kavita radheshyam",
            "shayne khatri",
            "sneha paul",
            "pooja poddar",
            "mahii kamdar",
            "anupama prakash",
            "payal patil",
            "nikita rawal",
            "rekha mona sarkar",
        ],
    )

    added += _extend_unique(
        mod_a["genre_and_category_blocklist"],
        [
            "erotic comedy",
            "eroticism",
            "softcore drama",
            "adult drama",
            "adult comedy",
            "18+ drama",
            "indian 18+",
            "desi drama 18+",
            "bold drama",
            "steamy",
            "sensual",
        ],
    )

    added += _extend_unique(
        mod_a["tag_blocklist"],
        [
            "voovi",
            "atrangii",
            "primeplay",
            "moodx",
            "fliz",
            "neonx",
            "altbalaji",
            "altt",
            "hotmasti",
            "kangan",
            "shotflix",
            "tharki",
            "uncut",
            "uncensored",
            "steamy",
            "sensual",
        ],
    )

    added += _extend_unique(
        mod_a["title_regex_patterns"],
        [
            r"(?i)\btharki\b",
            r"(?i)\bnain\s*sukh\b",
            r"(?i)\bchacha\s*420\b",
            r"(?i)\b(ullu|kooku|voovi|atrangii|prime\s*play|primeplay|alt\s*balaji|altbalaji|mood\s*x|moodx|fliz\s*movies?|neon\s*x|neonx|hot\s*masti|hotmasti|hit\s*prime|hitprime|shotflix|cineprime|chikooflix|digimovieplex)\b",
            r"(?i)\b(savita|kavita)\s*bhabhi\b",
        ],
    )

    added += _extend_unique(
        data["query_block_regex"],
        [
            r"(?i)\b(ullu|kooku|voovi|atrangii|primeplay|altbalaji|moodx|fliz|neonx|tharki|chacha\s*420|nain\s*sukh)\b",
        ],
    )

    added += _extend_unique(
        data["allowlist_exact_titles"],
        [
            "sex education",
            "sex and the city",
            "sex, lies, and videotape",
            "sex lies and videotape",
            "big boss",
            "bigg boss",
            "bigg boss hindi",
            "bigg boss marathi",
            "india's got latent",
            "the boss baby",
            "mafia boss's obsessed love",
        ],
    )

    compressed = gzip.compress(
        json.dumps(data, ensure_ascii=False, separators=(",", ":")).encode("utf-8"),
        mtime=0,
    )
    encoded = base64.b64encode(compressed).decode("ascii")
    with open(FILTER_DATA_PATH, "w", encoding="utf-8") as f:
        f.write(encoded + "\n")

    print(f"Updated {FILTER_DATA_PATH}: added {added} entries, b64 len={len(encoded)}")


if __name__ == "__main__":
    main()
