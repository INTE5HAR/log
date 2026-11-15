# Turing Machine Simulator: 20 designs

## Animated headers (capsule-render)

1. Waving header
<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0d1117,100:f0b429&height=160&section=header&text=01%20Waving&fontSize=40&fontColor=ffffff" alt="Waving header" />

2. Venom drip with fade-in
<img src="https://capsule-render.vercel.app/api?type=venom&color=0:0d1117,100:3fb950&height=180&section=header&text=02%20Venom&fontSize=40&fontColor=ffffff&animation=fadeIn" alt="Venom header" />

3. Slice cut
<img src="https://capsule-render.vercel.app/api?type=slice&color=0:111827,100:f85149&height=160&section=header&text=03%20Slice&fontSize=40&fontColor=ffffff" alt="Slice header" />

4. Cylinder with twinkling stars
<img src="https://capsule-render.vercel.app/api?type=cylinder&color=0:0d1117,100:a371f7&height=160&section=header&text=04%20Cylinder&fontSize=40&fontColor=ffffff&animation=twinkling" alt="Cylinder header" />

## Animated dividers (capsule-render)

5. Shark fin footer
<img src="https://capsule-render.vercel.app/api?type=shark&color=0:0d1117,100:58a6ff&height=80&section=footer" alt="Shark divider" />

6. Wave footer
<img src="https://capsule-render.vercel.app/api?type=wave&color=0:0d1117,100:f0b429&height=60&section=footer" alt="Wave divider" />

7. Egg footer
<img src="https://capsule-render.vercel.app/api?type=egg&color=0:f0b429,100:0d1117&height=40&section=footer" alt="Egg divider" />

## Typing text (readme-typing-svg)

8. Fira Code typing with cursor
<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=22&duration=3000&pause=1000&color=F0B429&center=true&vCenter=true&width=700&lines=Define+states;Load+a+tape;Step+through+the+computation" alt="Fira Code typing" />

9. Pixel font
<img src="https://readme-typing-svg.demolab.com?font=Press+Start+2P&size=14&duration=4000&pause=800&color=58A6FF&center=true&vCenter=true&width=800&lines=INSERT+TAPE;RUNNING...;HALT" alt="Pixel typing" />

10. Handwritten, looping
<img src="https://readme-typing-svg.demolab.com?font=Caveat&size=28&duration=2500&pause=600&color=D2A8FF&center=true&vCenter=true&width=700&repeat=true&lines=111+%E2%86%92+1111;1+%E2%86%92+11;101+%E2%86%92+1001" alt="Handwritten typing" />

11. Orbitron, techy
<img src="https://readme-typing-svg.demolab.com?font=Orbitron&size=18&duration=3000&pause=1000&color=3FB950&center=true&vCenter=true&width=700&lines=TAPE+LOADED;HEAD+AT+0;STATE:+q0" alt="Orbitron typing" />

## Live stats (third-party services)

12. Streak stats
<img src="https://streak-stats.demolab.com/?user=inte5har&theme=dark&hide_border=true" alt="Streak stats" />

13. Contribution activity graph
<img src="https://github-readme-activity-graph.vercel.app/graph?username=inte5har&theme=react-dark&hide_border=true" alt="Activity graph" />

14. Profile trophies
<img src="https://github-profile-trophy.vercel.app/?username=inte5har&theme=onedark&no-frame=true&row=1&column=6" alt="Profile trophies" />

15. Profile views counter
<img src="https://komarev.com/ghpvc/?username=inte5har&style=for-the-badge&color=7B5CFF" alt="Profile views" />

16. GitHub stats card
<img src="https://github-readme-stats.vercel.app/api?username=inte5har&show_icons=true&theme=tokyonight&hide_border=true" alt="GitHub stats" />

## Icons and badges

17. Tech stack row (skillicons)
<img src="https://skillicons.dev/icons?i=cpp,kotlin,c,java&perline=4&theme=dark" alt="Tech stack" />

18. Badge row (shields)
<img src="https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&labelColor=0d1117" alt="Java" /> <img src="https://img.shields.io/badge/Tests-passing-00FFA3?style=for-the-badge&labelColor=0d1117" alt="Tests" /> <img src="https://img.shields.io/badge/License-MIT-7B5CFF?style=for-the-badge&labelColor=0d1117" alt="MIT" />

## Native GitHub features (no external URL)

19. State diagram (Mermaid)

```mermaid
stateDiagram-v2
    [*] --> q0
    q0 --> q0: read 1 / write 1, move R
    q0 --> halt: read blank / write 1, stay
    halt --> [*]
```

20. Execution flow (Mermaid)

```mermaid
flowchart TD
    A[Load tape] --> B[Read symbol]
    B --> C{Rule found?}
    C -- no --> D[Stop without halt]
    C -- yes --> E[Write symbol and move head]
    E --> F{Halt state?}
    F -- no --> B
    F -- yes --> G[Done]
```
