---
name: owasp-teaching-prefs
description: How the user wants OWASP/engram tutoring done — recurring motto, probe style, no word-feeding
metadata:
  type: feedback
---

1. When teaching OWASP LLM / agentic risks, keep stating the motto explicitly: **"Treat the model's output the same as an untrusted user's input."** The user asked for this on 2026-12-21 and wants it repeated whenever it fits (tool calls, sinks, agent steps).
2. Probes must not put words in the user's mouth or pre-label the flaws (2026-12-15 complaint). Also avoid probes that only test the examples just taught instead of the principle (2026-12-21 remark).
3. Present every multi-part question (reviews and verify checks) as a numbered list 1. 2. 3., one line per asked item. The user asked for this on 2026-12-22 because they kept leaving out parts of long prose questions. Keep the stored probe's wording; change only the layout.
4. Never show the node name (e.g. "improper-output-handling") in a review heading or intro when the question asks to name the risk; it gives the answer away (happened 2026-12-24). Say "Review 1 of 2" only.
5. The user's recurring frame is **layering**: one control per problem, so that if one fails the others still hold. Build on that frame.

**Why:** these are the user's explicit requests during the sessions.
**How to apply:** use the motto in explanations and summaries. Write probes that test transfer to a new case. Connect each mitigation back to layering.

Related: [[owasp-engram-topic]]
