# Search Queries for Job Scraper


## Installed portal CLIs (primary for `/scrape`)

`/scrape` discovers every portal skill under `.agents/skills/*/SKILL.md` and runs its CLI first. None ship with AI Job Search: copy the ones for your market from [community-portals](https://github.com/ai-job-search-dev/community-portals) (e.g. `linkedin-search`, `freehire-search` under `portals/global/`), or build one with `/add-portal`. You do **not** need a matching `site:` line below for those CLIs to run.

The `site:` query templates in this file are the **WebSearch fallback** — for portals without a CLI, company career pages, or when a CLI fails.

**Language scope:** write every query category in every language listed in your CLAUDE.md Languages table (typically 1-2, sometimes more). A posting requiring a language you have *not* declared, as a job condition, is excluded before scoring; a posting requiring a *higher level* than you declared in a language you *do* work in is flagged for your own judgment, not excluded — see `04-job-evaluation.md`'s Language Gate, the single source of truth for this rule. Translate each category's keywords rather than machine-translating word-for-word (e.g. "Frontend Developer" -> "Desarrollador Frontend", not a literal word-for-word translation) if you work in more than one language.

## Search Sites

Primary (WebSearch fallback until portal CLIs are installed; none are installed yet):
- **naukri.com** - India's largest general job board
- **linkedin.com/jobs** - filter: India, plus remote and abroad
- **wellfound.com** - funded startups (AI/ML startups are a target)
- **internshala.com** - internships for students, including ones that convert to full time
- **cutshort.io** / **instahyre.com** - tech roles at Indian product companies and startups (optional)

Secondary (company career pages via Google):
- Product companies and GCCs on Greenhouse, Lever, Ashby, Workday (`site:boards.greenhouse.io`, `site:jobs.lever.co`, `site:jobs.ashbyhq.com`)

## Query Categories

Languages: English only until the Languages table in CLAUDE.md is filled in.

### Priority 1: Building ML / GenAI systems (AI/ML engineering)

#### Plain terms (portal CLIs)

```
Machine Learning Engineer fresher
AI Engineer fresher
Generative AI Engineer
LLM Engineer
Machine Learning Intern
AI/ML Intern
```

#### WebSearch-only (`site:` fallback)

```
site:linkedin.com/jobs "Machine Learning Engineer" fresher India
site:naukri.com "AI Engineer" fresher 2027
site:wellfound.com "machine learning" intern India
site:internshala.com "machine learning" internship
site:boards.greenhouse.io "machine learning" "new grad" OR "2027"
site:jobs.lever.co "AI engineer" intern India
```

### Priority 2: Data science, NLP and applied AI

#### Plain terms (portal CLIs)

```
Data Scientist fresher
NLP Engineer
Applied AI Engineer
RAG
Associate Data Scientist
```

#### WebSearch-only (`site:` fallback)

```
site:linkedin.com/jobs "Data Scientist" fresher India
site:naukri.com "NLP" fresher
site:linkedin.com/jobs "RAG" OR "LangChain" fresher India
```

### Priority 3: Software and backend engineering (second choice)

#### Plain terms (portal CLIs)

```
Software Engineer fresher
Backend Engineer Python
SDE 1 2027 batch
Software Engineer Intern
```

#### WebSearch-only (`site:` fallback)

```
site:linkedin.com/jobs "Software Engineer" "2027" India
site:naukri.com "Python developer" fresher
site:jobs.ashbyhq.com "software engineer" intern India
```

### Priority 4: Broader technical (wider net)

#### Plain terms (portal CLIs)

```
Python developer fresher
Data Engineer fresher
Data Analyst fresher
```

#### WebSearch-only (`site:` fallback)

```
site:naukri.com "Data Engineer" fresher
site:linkedin.com/jobs "Data Analyst" fresher India
```

## Location Filter

Open to relocation, so location is a preference, not a filter:
- Ideal: Bengaluru, Chennai, Hyderabad, Pune, Gurugram / Delhi NCR, Mumbai, or remote within India
- Acceptable: any other city in India
- Abroad: acceptable; run the Eligibility Gate (visa sponsorship) before scoring
- [OPEN: any city you would not move to]

## Language Filter

Your working languages and levels are in CLAUDE.md's Languages table. When filtering scraped results, apply `04-job-evaluation.md`'s Language Gate: a posting requiring a language you haven't declared at all is excluded; a posting requiring a higher level than you declared in a language you do work in is not excluded, flag it clearly instead (see `job-scraper/SKILL.md`'s Step 3 "Quick Fit Assessment" for how the flag surfaces in `/scrape` output). Postings simply *written* in a language you don't work in, that don't require it on the job, are fine.

## Date Filter

Only include jobs posted within the last 14 days, matching `/scrape` Step 1b.3: use a supported recency filter or filter the returned publication dates client-side. A future application deadline does not bypass this discovery window; `/rank` handles deadline expiry and urgency separately after discovery. If a posting date cannot be determined, include it but flag as "date unknown".

## Adapting Queries

If the user specifies a focus area, select queries from the matching category and also generate 2-3 custom queries for that focus. For example:
- "/scrape [focus_area]" -> relevant category queries + custom focus-specific queries
