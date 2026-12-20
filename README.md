# Analyzing the Permission Models and Vulnerabilities of Browser Extensions

*Analisi del Modello dei Permessi e Vulnerabilità delle Estensioni dei Browser*

Bachelor's thesis in Computer Science, **University of Turin**, Department of Computer Science, A.Y. 2025/2026.

- **Author:** Michele Scarlata
- **Advisor:** Prof. Idilio Drago
- **Graduated:** 15 July 2026, final grade **110/110 cum laude** (*110 e lode*)

📄 **[Read the thesis (PDF)](thesis.pdf)** · 🎞️ **[Defense slides (PDF)](slides.pdf)**

## About

Browser extensions extend the browser with extra features, but they often need access to sensitive resources such as browsing history, cookies, tabs and network requests. With these privileges, a malicious or compromised extension can act like spyware or a trojan.

This thesis looks at how modern browser extension ecosystems handle security. It focuses on permission systems, WebExtension APIs and attack surfaces, and shows how overly broad permissions, insecure extension design and malicious updates can put users' privacy and security at risk.

The theoretical analysis is backed by proof-of-concept extensions that demonstrate three realistic abuse scenarios:

1. **Credential and session data exfiltration**
2. **Request interception compared across Manifest V2 and Manifest V3**
3. **Privileged API exposure through unvalidated inter-context messaging** (`postMessage`)

The thesis ends by discussing current mitigations, where existing defenses fall short, and how extension security models could be improved.

**Keywords:** Browser Extensions, WebExtension APIs, Browser Security, Permission Systems, Malicious Browser Extensions, Chromium, Data Exfiltration, Script Injection, Traffic Interception.

## Repository structure

```
├── thesis.pdf        # compiled thesis
├── slides.pdf        # defense presentation
├── latex/            # LaTeX source of the thesis
│   ├── main.tex
│   ├── frontmatter/  chapters/
│   ├── bibliography.bib
│   └── resources/    # figures and logos
└── slides/           # Beamer source of the presentation (custom UniTo theme)
```

## Building

Both documents use [`minted`](https://ctan.org/pkg/minted) for code listings, so you need Python's `Pygments` and `-shell-escape`:

```sh
cd latex  && latexmk -pdf -shell-escape main.tex
cd slides && latexmk -pdf -shell-escape slides.tex
```

## Note on the proof-of-concept code

The proof-of-concept extensions and their collection servers are **intentionally not published**. They are working malicious software, built only for research in a controlled environment. The thesis includes short excerpts where they help explain the analysis.

## License

The thesis text and sources are released under [CC BY 4.0](LICENSE). The University of Turin and browser logos are trademarks of their respective owners and are not covered by the license.
