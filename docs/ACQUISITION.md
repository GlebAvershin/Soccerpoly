# Soccerpoly playtest

The [player page](https://glebavershin.github.io/Soccerpoly/) has a solo start, two silent captioned previews and a direct link to the Roblox listing. The same game opens from every button. The launch tag identifies the entry link. Someone may copy it, so it cannot establish where the player saw it.

| Entry | Roblox launch | Question for a playtester |
| --- | --- | --- |
| Penalty preview | [Football](https://www.roblox.com/games/start?placeId=114770772027261&launchData=football_penalty) | Did the penalty preview reflect the decision you made on Matchday? |
| Signing preview | [Club management](https://www.roblox.com/games/start?placeId=114770772027261&launchData=board_clubs) | At the first offer, could you tell what buying the club would cost and earn? |
| Repository or player page primary button | [Play](https://www.roblox.com/games/start?placeId=114770772027261&launchData=github) | Could you start a game without waiting for friends? |
| In-game invite | Roblox invite prompt, tagged friend_invite | Did both players reach the same lobby before the host started? |

## Pilot scorecard

Record the dates and sample sizes. Aim to recruit 20 first-time players aged 16+ across the two previews. Start with organic placements and record each published post URL. GitHub page views, Studio sessions and simulated games do not count as acquired players.

* Creator Hub Acquisition supplies Roblox impressions, plays and discovery source. External launch tags measure arrivals only. Count external impressions and clicks only where the posting platform provides them.
* In Analytics, inspect SoccerpolyAcquisition_v1 by CustomField01. It follows Joined → Season started → First manual roll → Season finished. Bot turns and timers cannot satisfy the roll step.
* JoinToManualRollSeconds measures from joining the server. ManualRollWithin90 counts the first accepted manual roll within 90 seconds once per connection. CustomField03 on these custom events contains the same entry tag. FirstSessionFinal counts the first final reached while seated in that connection, including timer finishes. Rejoining creates a fresh session. Compare distinct users for the public pilot when the dashboard permits, or use a roster of consenting testers and separate reconnects.
* For the first 20 testers the working targets are 16 manual rolls within 90 seconds and 13 first-match finishes. Report the numerator and denominator for each entry. Low start rates call for a lobby test, while low completion after the roll calls for observing where players leave. Twenty players are a diagnostic sample.
* Follow first-time cohorts into next-day retention and intentional co-play. Read confirmed Sponsor Pass transactions separately in Creator Hub; compare revenue with acquisition costs before scaling any paid placements.
