# GitHub Release Checklist

Before uploading this folder to GitHub:

## Repository Hygiene

- [ ] Confirm no identifiable patient data is included.
- [ ] Confirm no raw DICOM/X-ray files with metadata are included.
- [ ] Confirm no API keys, tokens, or local credentials are included.
- [ ] Confirm large proprietary workbooks are either excluded or explicitly permitted for sharing.
- [ ] Confirm README links render correctly.
- [ ] Confirm `CITATION.cff` repository URL matches the final GitHub repository.
- [ ] Confirm `LICENSE` matches the intended sharing policy.
- [ ] Run `python scripts/validate_skill_pack.py`.
- [ ] Run a claim-citation audit for public-facing clinical and publication claims.
- [ ] Confirm external-method attribution is retained in `koa-literature-learning-research-suite/references/adaptation-from-academic-research-skills.md`.

## Scientific Positioning

- [ ] README states this is a research and decision-support prototype.
- [ ] No autonomous diagnosis or treatment claim is made.
- [ ] Clinical guidance sources are linked.
- [ ] Medical AI reporting frameworks are linked.
- [ ] Top-journal readiness is framed as an evidence roadmap, not a claim of acceptance.
- [ ] Literature-learning claims are backed by an evidence matrix or clearly marked as a research hypothesis.
- [ ] README includes keywords and citation wording for KOA assessment, treatment agents, Evidence Unit GraphRAG, literature learning, and self-evolution.

## GitHub Upload

From the `Skills` directory:

```bash
git init
git add .
git commit -m "Initial KOM skills release"
git branch -M main
git remote add origin https://github.com/YOUR_ACCOUNT/YOUR_REPOSITORY.git
git push -u origin main
```

If adding this as a subfolder inside an existing repository, run `git add Skills` from the parent project instead.
