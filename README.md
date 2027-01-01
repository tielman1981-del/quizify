# Family Quiz Night

A phone friendly, four player trivia game for Dedri, Tielman, John Robert and Ané. Everyone opens the same website, joins the same private room code, and answers the same question on a server controlled ten second clock. Correct answers earn 10, 8, 6, 4 or 2 points as each two-second window passes. The last second (9–10 seconds), incorrect answers and unanswered questions earn zero. No score can go below zero. The host can start another game in the same room after the final standings. The host chooses an illustrated category badge for a single-topic quiz or All topics for a mixed quiz. The results compare every player with each rival; player stats retain pairwise wins, losses and ties. Each player has a distinct illustrated avatar.

## Start locally

Requires Node.js 20 or later. No package install is needed.

```sh
npm start
```

Open `http://localhost:3000` on a computer. The local address is only for testing; it cannot be shared with phones outside that computer. `PORT` can be set by the hosting service. Run `npm test` for bank integrity and a four player API test.

## Put it online

1. Upload this folder to a GitHub repository that you control.
2. In Render, create a **Web Service** from that repository. Choose the free instance if available, set **Root Directory** to `family-quiz` only if the repository contains a parent directory, set **Start Command** to `npm start`, and set the runtime to Node. No build command or environment secrets are needed.
3. Render provides an HTTPS URL. Share that URL or the in-app Share link with the other three phones. One person creates a room; the others join using the code. All four players must join before the host starts.

The free hosting service may sleep after inactivity; the first visit can take about a minute to wake it. Rooms and live game scores disappear when the service restarts. Lifetime wins, losses, ties and category leaderboards are written to `family-quiz-stats.json`, or to `DATA_DIR/family-quiz-stats.json` when `DATA_DIR` is set. For durable production statistics, attach a persistent disk and set `DATA_DIR` to its mount path, or migrate the file to a database. Free hosting without a persistent disk can lose the stats on redeploy or instance replacement. Keep a game on one server instance; do not scale it to multiple instances without a shared store.

## Question coverage

The bank now contains 7,845 multiple-choice entries across five categories. Underlying distinct fact keys: Books 113, Math 1,000, Sport 359, Entertainment 140 and General knowledge 2,476. The older generated answer-option variants are still present; they do not count as new facts. A room's later games prioritize unseen facts before repeating. The added 2,845 entries come from the English CC0 question data in [open-quiz-bank](https://github.com/tamino-martinius/node-open-quiz-bank), with time-sensitive wording, malformed options and duplicate prompts filtered. The maintainer says the data was manually fact-checked, but user-contributed and AI-assisted trivia still merits editorial review before commercial release. The app runs entirely on the packaged bank, without calling an external trivia API. Add a new category by providing questions in `data.js`, then add an original icon in `public/categories` and register the slug in `public/app.js`.


Sports result references: [World Rugby tournament history](https://www.world.rugby/news/617532/tournament-history), [World Rugby 2023 final](https://www.world.rugby/news/888593/nzl-11-12-rsa-south-africa-win-world-cup), [ICC finals review](https://images.icc-cricket.com/image/upload/prd/qwvclbu3fdykkryklhou.pdf), and [Formula 1 champions](https://www.formula1.com/en/latest/article/the-beginners-guide-to-the-f1-drivers-championship.53MjXJzTDxQnfxfoCLnxNZ).

This is an original game inspired by live trivia, with no QuizUp branding or copied assets.
