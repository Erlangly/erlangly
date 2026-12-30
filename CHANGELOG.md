<!-- A security fix's bullet starts with how serious it is for Erlangly: "- **Security (high): …**", with low, medium,
high or critical (the advisory's rating, lower where Erlangly doesn't reach what it's about). When someone who isn't
signed in can reach the problem, it says so too: "- **Security (medium, reachable without signing in): …**". High and
critical fixes, and those reachable without signing in, are emailed to license holders when the release is made public. -->

# Changes

## 1.1.23 (2026-12-30)

- **Ask Erlangly gets the days right more often.** "Dana called in sick. Who can cover for them on Friday?" is about the coming Friday, not the last one, and "Who's off next week? What about Friday?" about next week's. "And the week before?" goes back from the week you just asked about. Where a model looks up other days than your question says, or one team where you named none, Erlangly looks up yours instead.
- **Follow-up questions are answered better.** Ask "And Tech support?" or "And on Friday?" after an answer, and a small AI model now looks it up more often, where it had made something up or repeated what it said before.
- **A strong AI model can look up more for one question:** twelve things, where it was six. Harder questions often need several lookups at once.
- **Ask Erlangly says more plainly how a line is doing.** The sentence a model reads first gives the contacts so far against the forecast for the same times, and the agent hours up to now.
- **When your AI provider's credit is used up, Erlangly says so.** Settings > AI agents had only said that the provider didn't take the question.
- **The API's page says that `agents_scheduled` counts people on time off too,** as it always has. Assistants are told the same.

## 1.1.22 (2026-12-30)

- **The Ask button lines up with its box.** They're the same height to start with, on the panel, the page and a phone. As your question grows, the button stays level with its last line.

## 1.1.21 (2026-12-30)

- **Ask Erlangly.** Ask about your contact center in your own words, beside any page: how Billing is doing against its forecast, who's off on Friday, when someone works tomorrow, or how to publish a schedule. Under each answer is what was looked up for it, with links to the pages that show the same. Everything is looked up as you, so it can't tell you more than Erlangly's pages do, and it changes nothing. It's on every plan, at no extra charge.
- **It answers with an AI model your organization chooses,** on your own network or from a provider. What people ask goes to that model, and never to us. It's off until an admin sets it up, under Settings → AI agents. Erlangly then asks the model 14 questions about a made-up contact center, and says how many it got right. Our guide says how to choose one, and where to run it. Admins, planners and supervisors can ask to start with, and you can give it to your own roles. What someone asks is theirs alone, and is kept 30 days unless you choose otherwise.
- **The server command says more about private addresses.** `erlangly webhooks allow` lets Erlangly reach an AI model on your own network, as it does your webhooks' servers, and `erlangly webhooks` shows which model it's set to use.
- **AI assistants and scripts are told more.** Coverage says how many agents each quarter hour is short (`agents_short`), and for each client's schedule how many hours it's short that day and when it's worst. It takes several days at once too, with `from` and `to`. On the days the clocks change, its times were an hour off, and are right now. A forecast's day comes with its `total`. Ask the API for the client `BILLING` where that's a line of business, and it says so, where it only said there's no such client. Assistants can also give one day as `date`, or as `from` and `to`, whatever the lookup calls it.

## 1.1.20 (2026-12-29)

- **Find a colleague by name when you swap.** Swap a shift, Swap this day off and Swap several days have a box above the list of colleagues. Type a few letters of a first or last name, and the list narrows as you type, whatever the accents and capitals. Someone you can't ask is found too, with the reason.
- **AI assistants are told when they ask for too much.** Over MCP, an assistant gets at most 2,000 shifts, exceptions or time-off requests at once. Past that, it's told to ask for fewer days, one team or one person. A month of shifts for 2,500 agents kept the server busy for half a minute, and was more than an assistant can read. Scripts that use the API still get everything.
- **AI assistants: a day is each person's own.** Asked about Tuesday, an assistant now gets a shift that starts at 11 PM on Tuesday in Kingston, whatever time zone your organization is in. For scripts, a day stays the one on your organization's clock.
- **The API says which days its answers are for.** Shifts, exceptions and holidays come with `from` and `to`. And where the clocks go forward at midnight, as in Cairo or Santiago, a shift that starts in that night's first hour is no longer given for both days.
- **Webhooks:** an answer Erlangly can't make sense of now counts as a failed try, so the event is sent again.

## 1.1.19 (2026-12-29)

- **Swapping a shift, or a day off, shows whom you can ask before you pick.** Both pages now look like Swap several days: your own week stays in view at the top, and under it are each colleague's days, with the day that would change hands marked. Each says whether you can ask, whether a supervisor has to approve, or why you can't. Colleagues come by name, 25 at a time. A shift that's already in a swap waiting for an answer isn't offered, nor one that would fall on approved time off.
- **Swap several days: pick the days you'd like off.** Tick one or more weekdays, and you see only the colleagues whose swap leaves you off on all of them. Your hours each week, now and after the swap, are beside each colleague, so there's no extra page to open. When the schedule is in another time zone than yours, all three swap pages say so.
- **Time off: who's off on a day.** Choose a date beside Off on, at the top of the Time off page, for everyone with time off that day, approved or still waiting.
- **AI assistants can answer more.** Over MCP they can now see how a day, or a few hours of it, went against the forecast, who's off on a day, and how something's done in Erlangly, from its guides. They can ask for people, teams, lines of business and clients by name. And an assistant that asks for something a lookup doesn't take is told so: before, it got everyone's figures and could take them for one team's.
- **The API takes names too:** a team, a line of business or a client by its name as well as its ID or code, and people by a search, a team, a line or a client. Intraday can be asked for between two times or by day, and time off by date. If you have scripts, check two things. A filter that was left out without a word, such as a client on the floor's figures, now counts. And a team that isn't there, or a number with letters after it such as 602x, is now refused, where the floor answered for everyone.
- **Dates typed into a filter,** in the audit trail and the changes to people, wait until the whole date is there. The page used to reload at every key.

## 1.1.18 (2026-12-29)

- **Labor rules for Nova Scotia and Tamil Nadu are up to date** (Canada's labor rules 2026.12.4 and India's 2026.12.2). In Nova Scotia, overtime starts after 44 hours a week from April 1, 2027; until then it's 48. In Tamil Nadu, the limits with overtime are 10.5 hours a day and 57 a week, as the law has had them since July 2024: Erlangly warned past 10 and 54. Uttar Pradesh's festival days for 2027 are in too.

## 1.1.17 (2026-12-28)

- **Email through Microsoft 365 without a password.** Microsoft is ending passwords for sending mail, from late January 2027. Under Settings → Email, choose Microsoft 365: Erlangly then sends as an app you register with Microsoft, from one mailbox of yours, over HTTPS. No mail port has to be open, and nobody's password is used. The steps are at erlangly.com/docs/running#microsoft-365. Microsoft's secrets for apps run out, so admins are reminded a month before yours does. A mail server of your own works as before.
- **Send invitations again, all at once.** If email wasn't set up right as you invited people, or their 7 days are up, go to Settings → Users and choose the status Invited: one button sends everyone who hasn't signed in yet a new link. An invitation that's still on its way isn't sent twice, and nobody who signs in before theirs goes out is emailed any more. When invitations fail, Settings → System now says where to send them again.
- **Pages no longer wait behind the wallboards on a large floor.** Most open wallboards redrew at the same moment, every 5 seconds, and open Intraday pages in the first seconds of each minute, so whoever opened a page just then waited for them. Now each has a moment of its own. In our test with 2,500 agents, this and the next change halved the time everyday pages take, and cut the largest by more than half. With more than 200 people logged in or on shift, Intraday can show who has just gone missing up to 25 seconds later than before. Wallboards are as quick as they were.
- **Erlangly stays quick on a large floor as the years add up.** Who's on shift now was looked up among every shift there has ever been, for each message from your phone system, each wallboard and Intraday. With a year of schedules for 2,500 people, taking in an agent's state now takes about a tenth of the time, a client's week in its report is found faster, and none of it slows down as more schedules are kept. And a server that has been through many upgrades now finds things as fast as a new one: someone limited to one client could wait a fifth of a second longer for every page on a floor that size. The upgrade sorts that out as it ends, which takes seconds.
- **Wallboards and Intraday catch up by themselves after a restart.** When Erlangly stopped just as an open page was updating itself, for an upgrade say, or the network dropped just then, the browser went to its own error page, and a wallboard on a TV could stay there until somebody reloaded it. Now the page stays as it was and asks again every few seconds, until Erlangly is back. (After this upgrade itself, look at your TVs: one may need reloading a last time.) Intraday, Everyone missing today and a person's day also catch up at once on what changed while they were away, and going back to one of them shows who's missing now, not who was missing when you left it.
- **A new password for your mail server is no longer dropped after a mistyped code.** Under Settings → Email and Settings → Sign-in, when your authenticator code was turned back, the page said the password or client secret was saved, though the new one wasn't. Saving once more with the right code then kept the old one. Now it asks for the new one again.
- **Emails are tried again after more kinds of trouble.** When a mail server broke off the connection in an unusual way, the email was given up on at once. It's now tried again for about four hours, as after any other break.
- **Admins' pages stay fast when thousands of emails have failed.** With a wrong mail password and a large floor, each page took seconds to open for a day.

## 1.1.16 (2026-12-28)

- **Security (low): nokogiri 1.19.8** fixes problems that can't be used against Erlangly. In one, a little hostile HTML uses up a server's memory, and the only HTML Erlangly reads is its own (GHSA-gqcm-cgjr-rj43). The others are in parts of nokogiri that Erlangly doesn't use (GHSA-6hw9-9f4r-6qjx, GHSA-m2m9-x8hc-cr69, GHSA-v6f4-g4fj-6x42, GHSA-4cjw-xhmw-pm2f).

## 1.1.15 (2026-12-27)

- **A server whose clock was wrong carries on as soon as it's right.** When a server's clock was ahead as Erlangly started and was put right afterwards, everything Erlangly does by itself stopped for as long as the clock had been ahead: backups, the emails of the morning, even publishing a schedule at its planned time. The wallboard kept showing people in the state they were in when the clock was put right, nobody was found missing, and after a while the phone system's updates could be turned away as too many. Erlangly now notices within seconds, and goes by the right time from then on. The same goes for a server that was suspended for a while. You no longer need to run `erlangly restart` for it.
- **A new install starts on a server whose clock is days behind.** Erlangly stopped as it made its database, and didn't start afterwards either, even with the right time. An upgrade on such a server went back to the version before.
- **A server that was switched off for days:** a webhook that was failing at the time is no longer turned off on its first failed try back; that now takes ten failed tries in a row as well as 3 days. And someone who was missing as the server stopped, more than a week ago, no longer shows as missing for good.
- **Servers billed by Azure:** our store keeps your Azure subscription's id with your server's record, and the page where you activate the plan says so. Microsoft's reports to us name a customer's subscription and never the server, so this way we can tell when someone pays for a server that isn't activated yet, and offer to help. None of these plans is on sale yet.

## 1.1.14 (2026-12-27)

- **Email through Microsoft 365 works.** With a user name and a password, Microsoft 365's mail server refused every email Erlangly sent, as "Unrecognized authentication type". Erlangly now signs in the way each mail server asks for. Microsoft is ending passwords for this, from the end of January 2027 for some organizations: the guide to running Erlangly says what to use instead.
- **Two more warnings before something stops.** Admins hear when the server's HTTPS certificate is running out and isn't being renewed, after which browsers won't open Erlangly: most often, port 80 or 443 was closed after the setup. And they hear when the daily check for updates hasn't had an answer for two weeks, so nobody would hear of a security fix. Both are under Settings → System, and emailed to admins like the others.
- **A server that's switched off at night catches up as it starts.** Most of Erlangly's daily tasks run between 06:30 and 07:00 UTC, night in the Americas, so a server that was off then never did them: the nightly backup, emptying Trash, deleting old HR files, the check for updates. Now it does whatever it missed as it starts, once. The morning summary, emailed at 07:00, comes on the first full hour the server is on, until noon. And admins hear once about a problem that lasts, not again each morning.
- **No more false alarm as a center opens.** Admins could be told that a connection had stopped sending agent states when nobody had signed in yet: at the day's first shift, or as Erlangly started. People now have ten minutes to sign in first, and connections ten minutes to come back after a restart. Settings → System still shows a connection that's down right away. And a connection that's still silent when the center closes is no longer reported as fixed that evening, and as a new problem the next morning.
- **Backups:** in rare cases a backup counted as failed when nothing was wrong with it, because Erlangly had opened or closed one of its databases while the backup was being written. Those now count as what they are, whole.
- **Five9:** after the folder or the name of its report was changed, the connection's page went on saying "Connecting…". Erlangly now connects again within a minute, as the page says.
- **The check for updates:** turning it back on under Settings → System checks at once, not at the next noon. When it gets no answer, it asks twice more, ten minutes apart, before it leaves it for the next day.
- **Servers where Docker uses a proxy:** the check whether Erlangly is up went to that proxy, so an install looked as if it had failed, and an upgrade put the version before back. The check stays on the server now.
- **Settings → License:** the number of active agents is red only when there are more than your license covers, not when every seat is in use.
- **Servers billed by Azure:** when Azure turns a question about the server's plan away because too many came at once, Erlangly asks again. And a wrong answer from something on the way, such as a page that says the network is blocked, no longer undoes the plan's activation. None of these plans is on sale yet.
- **Guides:** how to open a new server through SSH until it has a domain; what to do when your firewall inspects HTTPS, when one office can't open Erlangly and everyone else can, and when an install says that a file isn't signed; and how to make an Azure server's disk bigger.

## 1.1.13 (2026-12-27)

- **Links in emails follow your server to its domain.** If you set up email while Erlangly was still at its server's IP address, and gave it a domain later, links in its emails kept going to the IP address, which no longer answers then. So did the addresses it gives for single sign-on. Now they go to the domain, unless you've put another address under Settings → Email yourself.
- **Setting up a server from a cloud's marketplace:** the page that asks for the setup link says how to get it on Azure as well as on DigitalOcean.
- **The license agreement:** when a server billed by Azure moves up to a year of a bigger plan, the refund of the old year has a limit: never more in all than the bigger year costs. None of these plans is on sale yet, and nothing else changes. Under Settings → License, a server billed by Azure also says how to copy a backup off it, and that a year paid up front renews by itself.
- **Guides:** how to give Erlangly a domain with HTTPS once it's installed, how to copy a backup off the server to your own computer, and what to do about a page that only says "Misdirected Request".

## 1.1.12 (2026-12-26)

- **The license agreement covers servers billed by Azure.** It's for the paid plans being prepared for the Azure Marketplace: none is on sale yet. A new section 11 says what such a license covers, how Azure bills it, what can be refunded, and what happens when Erlangly can't confirm the plan with Azure. The agreement also says that both sides want it in English, which matters in Quebec. Nothing else changes for the free plan, a trial or a license key. Yours is under Settings → License.
- **Website:** the privacy policy says what our store keeps about a server billed by Azure.

## 1.1.11 (2026-12-26)

- **The schedule's coverage strip stands out more.** In Classic, the look Erlangly comes in, intervals that were short or over had such pale colors that they were easy to miss. They now have the stronger red, amber and blue that the other color choices had, in light and dark. What the colors mean hasn't changed.
- **Servers in Azure:** the certificates that Azure signs with now come with Erlangly, so a server whose network lets nothing out can still check its plan. It's for the paid plans that Azure will bill, which are being prepared: none is on sale yet.
- **Installing:** one install at a time. If a new server from the Azure Marketplace is still installing Erlangly by itself and you run `erlangly install` too, the second one stops and says so; it used to end in an error. And an install run that way says how long it took: it always said 0 seconds.
- **Power cuts:** a new version, the settings and the `erlangly` command itself are on the disk before they're used. A power cut right after a download could leave empty files in it, and then Erlangly didn't start. And when the power goes just as an upgrade starts the new version, Docker leaves it off: `erlangly status` and `erlangly upgrade` now say so, and how to start it.
- **A download that fails** says where to look: what the server has to reach. It used to talk about private images.

## 1.1.10 (2026-12-26)

- **Swap a shift opens quickly on large lines of business.** Each colleague's shift on offer brought the whole schedule along from the database. On a line of 900 agents, one agent opening the page took 11 seconds and 3 GB of memory, so a few at once could bring a server down, and asking for the swap kept everyone else from saving for 8 seconds. Opening it takes about a second now, and asking much less.
- **When hundreds of agents report something at once,** such as an outage, telling the staff about it no longer holds up everything else Erlangly does in the background. Schedules being generated, password resets and adherence scoring go first, and the same people are told as before.
- **Generating a long schedule for a large client** no longer keeps others from saving while it's stored: it's stored a week at a time.
- **Labor rules:** when the law that applies to many people changes at once, as when an import moves them to another site, each schedule's labor rules box is worked out again for all of them. It was for the first one only. (Publishing always checks everyone.)
- **Requests:** a list that shows only some of them says so: "Showing the first 200 of 374."
- **Missing:** for someone who goes on to another phone system after their shift, a gap at the end of the shift goes by the one they were on during it.

## 1.1.9 (2026-12-25)
- **Undoing a volume import puts back what it replaced.** Until now, undoing one removed every interval its file had brought in, also where the file had replaced volumes you already had: those were gone, though the page said that everything was back as it was. Now each gets its old figures back. The last one imported is undone first, whichever was uploaded first. An import from before this version that replaced volumes can't be undone, and its page says so: to correct it, import the right volumes over them.
- **A big import no longer keeps everyone else waiting.** While Erlangly read a large file of volumes, forecasts or agent states, nobody else could save anything, and after 5 seconds they got an error page. Now it reads the file first, and others wait only while it's saved: a second or two for most files, longer only for the very largest. Background work, such as scoring adherence, used to give up after 5 seconds too. It waits for up to two minutes now.
- **Moving many people to another line of business with a file is several times faster,** and so is recording many who leave. The schedule's coverage is worked out once, after them all, not once for each.
- **Large downloads over a slow line arrive whole.** Anything that took more than 30 seconds was cut off, such as an export of all your data from a large floor. A change that took longer than that was made, but the browser never got the page that says so.
- **An export of all your data takes far less memory to make:** less than half as much on a floor of 2,500 agents, where it needed close to a gigabyte.
- **Finding people missing takes far less memory on a large floor.** Every quarter of an hour, Erlangly looks over the last week again for lines that find people missing. With 2,500 agents, that took its background process to 1.3 GB; now it's about 300 MB.
- **Doing something for many people or lines of business at once no longer ends on an error page.** After making draft forecasts for about 80 lines, or booking training for about 100 people, everything was done, but the page that should have said so didn't open. It named every one of them, more than a browser's cookie can hold. Now it names ten, and says how many more there are. If you saw that error after making forecasts, look for drafts made twice.
- **Select all works on a large line of business.** With more than about 440 people ticked, **Find times** led to an empty error page, and so did a link to make a draft for that many people. **Extend shifts** did too: it takes up to 300 people at a time, and now says so.
- **Signing in on the way to a page with a long address,** such as Find times for a hundred people ticked, no longer ends on an error page either.
- **After extending shifts,** Erlangly first says that the people are asked to look at their schedule again, then who couldn't be extended. It read as if the second lot were asked.
- **Time off on a phone reads as one sentence.** On My schedule, "Vacation · 13:30–22:00: you're off" broke into three narrow columns on a phone. The same for a reported exception there, and for time off on a person's day page.
- **The weekly client report offers only weeks it has.** In the first week after setting Erlangly up, the button for the week before led to a page that doesn't exist.
- **A new server from the Azure or DigitalOcean Marketplace** that's still busy when you sign in now tells you how to get the setup link, instead of leaving it out. This comes with the next server images.
- **The console on the server** says each line of the log once again. Since 1.1.8 it said it twice.
- **1.1.8's note about the log** said that no line in it is long enough to be cut. That's true of Erlangly's own lines, not of everything Thruster, the web server in front, writes. The note is corrected. And the audit trail's lines in the log now spell out a few more characters that a terminal could obey, as the rest of the log does.
- **The audit trail** has each reason to generate a schedule again once, as it's added. It used to repeat the whole list each time, which made it grow fast when many people moved at once.
- **Guides:** **Got it** tells your planner, not your supervisor, that you've seen your schedule.

## 1.1.8 (2026-12-25)
- **Going back to an older version while your storage can't be reached.** If Erlangly couldn't reach your Litestream storage as it was upgraded, and you then went back to a version before 1.1.7, nothing was copied off the server from then on, and nothing told you. Now the older version goes on copying where it copied until the upgrade, unless the server has restarted since. Whenever an older version leaves copying off, because the copy in your storage may be data you need, `erlangly status` says so and fails: upgrade again, and the later version looks at that copy first. That includes going back on an old image of the server, made while Erlangly was stopped: the copy may be newer than the image.
- **A storage address given with an upgrade from a version before 1.1.7, or after it.** Those versions didn't note where your data was copied, so Erlangly took the first Litestream address it was started with for that one. If copying had been turned off for a while, or the settings got another address just before the upgrade, it could copy over what was already there, such as the only copy of a server you had lost. Now it first makes sure that a copy there is one of this data. If it isn't, it's left alone, as it is when you change the address later.
- **`erlangly status` says when nothing is copied yet.** Once a Litestream address was in the settings, or another one, it said "Copied", even while Erlangly still ran without it. Now it says that nothing goes there until you run `erlangly restart`, and fails.
- **`erlangly` no longer waits forever for an Erlangly that hangs.** If it takes requests but never answers them, `erlangly status` says that it's running but not answering, and fails, so cron or your monitoring tells you; until now it never ended. An upgrade to a version that never answers is undone after three minutes, as any failed upgrade is. And on a server from the Azure or DigitalOcean Marketplace you can still sign in over SSH: the login message there asks Erlangly how it's doing, so signing in had to wait too.
- **Security (low, reachable without signing in): Made-up lines in the server's log.** Some of what's logged repeats what a person or a browser sent, and that text could start what looks like a line of Erlangly's own. Someone signed in could do it with a line break; anyone who can reach Erlangly could do it with text so long that the log is cut there. The audit trail in Erlangly itself was never affected. Now each further line of an entry starts with `|`, characters that a terminal would obey are spelled out, and Erlangly shortens its own lines before they're long enough to be cut, and entries of more than 100 lines. The audit trail's lines in the log are cut short too when a name in them is very long; the trail in Erlangly has it whole. One thing stays: when a request with a very long address is broken off, Thruster, the web server in front of Erlangly, logs that address whole. Where your log system cuts that line, the rest can start a line, but never one that passes for the audit trail's.
- **Security (low, reachable without signing in): Puma, the web server inside Erlangly, moves to 8.0.5.** It fixes five problems published on December 25, 2026. One reaches Erlangly: a request could put characters that a terminal obeys into the log (GHSA-rhp6-mwcq-4p4c). The others are in parts of Puma that Erlangly doesn't use (GHSA-7q89-p6pc-544r, GHSA-9v95-fm6g-2gj5, GHSA-r3wq-wqc8-m4pv), or about addresses that Thruster, in front of Puma, has already put right (GHSA-w67v-xw8r-x55m).
- **Your license, in plain numbers.** Counts over 999 have a comma everywhere Erlangly talks about your license: active agents, seats, a people import's preview and the sample data.
- **More groundwork for paid plans billed by Azure.** None are on the Azure Marketplace yet, so nobody's license changes. A plan that's waiting to be activated says when Erlangly's current license ends, so you know how long there is. And when Azure's answers are slow or can't be read, Settings → License no longer waits for them longer than about 20 seconds.
- **Sample data keeps the server less busy.** While it's loaded, Erlangly plays its phone system once a minute. Once a sample line of business had no forecast and nobody scheduled any more, it worked out every day since again each time, up to a month of them: with 500 sample agents, that could keep a processor busy all the time.
- **A backup you've unpacked and packed again** no longer brings along notes about the server it came from, such as why that one wasn't copying.
- **Website and guides:** with Docker Compose, how to keep the secret key off the server, and how to get everything back from the Litestream copy if you lose the server. `compose.yml` has a line for Litestream's address.

## 1.1.7 (2026-12-25)
- **A new server in place of a lost one gets your data back.** A server from the Azure or DigitalOcean Marketplace installs Erlangly by itself. Given the lost server's settings file after that, it didn't bring your data back from your Litestream copy: it copied its own empty database over it. Now a server that nobody has set up yet starts from your copy, with the secret key in your settings file. The guide has a new part, *If you lose the server*, with steps that work with every version.
- **Litestream leaves a copy alone that you may need.** If there's another install's copy at its address, or a newer one of your own (you've restored an old backup, or started the old server again), Erlangly starts without copying. Settings → System, the email to admins and `erlangly status` say why, and what to do. While it can't reach your storage as it starts, it can't tell: it runs without copying, asks again every five minutes, and starts copying by itself. A test copy is only copied to an empty folder. Don't run two servers with the same address, though: each writes over the other's copy.
- **Copies at a new address go on.** Once Litestream had been copying for a few minutes, a changed `LITESTREAM_REPLICA_URL` got a whole copy only once a day, not every change. Settings → System said that copies had stopped, but not why. If you changed yours before this version, name another empty folder in it now, then run `erlangly restart`.
- **`erlangly install` updates the `erlangly` command first,** as `erlangly upgrade` does.
- **An Azure plan that's nearly full says so.** This is still groundwork, as no paid plan is on the Azure Marketplace yet. A bigger plan takes a new server, so once a tenth of the plan's agents or fewer are left, People and Settings → License say to plan the move.
- **Erlangly stops when it's told to, also as it starts.** In the first moments after an install, an upgrade or a restart, its background process could miss that. Docker then ended Erlangly by force after 30 seconds, which could cut off a background job.
- **The TV wallboard on a slow connection.** Once its session had ended, a wallboard whose page took more than 30 seconds to load started loading it again and again, and never showed the sign-in page. Now it gives the page time to come.
- **Website and guides:** what a new Azure server needs to install Erlangly, what happens to a deleted Azure server's disk, what makes Terraform delete a server with its data, how to try out a backup of a whole server without it emailing your agents, and who keeps Ubuntu and Docker on the server up to date. The security questionnaire says that we email everyone with a license about serious security problems, and to which address.

## 1.1.6 (2026-12-24)
- **A server billed by Azure will work right away.** This is still groundwork: no paid plan is on the Azure Marketplace yet, so nobody's license changes.
  - Its activation screen has **Start with 25 agents** next to **Activate this server's plan**. Every feature works, for up to 25 active agents, until an admin activates the plan under Settings → License.
  - When the server's plan ends, or Azure can't be reached for a week, Erlangly covers up to 25 active agents for 30 days more, and says until when. Then it shows the activation screen, as after a trial, and everything is still there. Until now it stayed on the free plan for good.
  - Once Azure confirms the plan again, it's back by itself, even if you took the free plan or a license key meanwhile.
  - Settings → License says in one place what's in the way, what to do about it, and how to stop paying Azure. **Check now** asks Azure again.
  - Where Azure has never answered, an admin can say that **this server isn't on a paid plan**, and choose a license as on any other server. Azure's own word counts more, once it comes.
  - An old pay-once key saved on the server no longer stops an upgrade.
  - `erlangly status` and the deep health check fail in the plan's last 3 days without Azure's word, in the last 3 days on 25 agents, and while more agents are active than Erlangly covers. So an uptime monitor alerts in time.
- **Removing a license key:** what Settings → License says about the time until the store answers is now right in the 30 days before Erlangly has to be activated too. And with a license that has ended, it no longer says that Erlangly goes back to the activation screen: it stays on the free plan.

## 1.1.5 (2026-12-24)
1.1.4 wasn't released: its own check found it took slightly more memory than we allow ourselves. Everything listed under it comes in 1.1.5, and also:

- **Less memory when idle.** Erlangly's web pages and background work share more of the memory they load, so a new install takes 12 to 20 MB less.
- **Stopping and starting.** A stop that came at the very moment Erlangly was starting its background work could hang for 30 seconds, until Docker ended it. And once that work had crashed and been started again, some pages could go unanswered after a quiet minute. Both were rare.

## 1.1.4 (2026-12-24)
- **More groundwork for paid plans billed by Azure.** None are on the Azure Marketplace yet, so nobody's license changes.
  - When Azure signs with a certificate this version of Erlangly doesn't know, Settings → License says to upgrade Erlangly, not what the server has to reach.
  - On a server that Azure bills, no message tells anyone to buy a license, add to a key or start a trial for what's paid for already.
  - `erlangly status` and the deep health check go on failing while a server that lost its plan has more active agents than what's left covers, so a monitor doesn't take it for put right.
- **Days in license messages are counted from today.** On a server whose clock once ran ahead, "your trial ends in 2 days" was counted from the newest data's date, days ahead of the real one.
- **Website and guides:** the install guide, the trust page, the security details and the security questionnaire name the addresses that a server billed by Azure has to reach.

## 1.1.3 (2026-12-24)
- **Groundwork for paid plans billed by Azure.** None are on the Azure Marketplace yet, so nobody's license changes. A server from one of them will need no license key: an admin chooses **Activate this server's plan** once, and Erlangly covers the plan's agents for as long as the server is on it. If Azure stops answering there, Settings → License says so, and what the server has to reach. On any server in Azure, Erlangly now asks Azure's own address inside the server, 169.254.169.254, which Marketplace plan the server was made from, four times an hour. That never leaves the machine Azure runs the server on, and servers anywhere else ask nothing.
- **Moving Erlangly to another server** is now in the guides, under Running Erlangly: the steps in order, what to take besides the backup, and how to go back. The backup brings the license along, activated, so there's nothing to remove first.
- **`erlangly restore` refuses a backup made by a newer version,** with nothing changed: an older Erlangly can't start on its data. It says which version made it, and what to run.
- **No false alarm about backups after a move.** A server that Erlangly had just moved to told every admin that there was no backup yet, or that the last one had failed, when that was on the old server. Now the first one is due a night after the data came.
- **A test copy whose test license has ended** says both places its next key can come from: the paid license's renewal email, or store.erlangly.com/test-licence.
- **Settings → License:** a long date no longer runs out of its card.
- **Security (low): bootsnap 1.27.1, kamal 2.13.0 and rdoc 8.2.0** fix problems that can't be used against Erlangly. bootsnap's needs someone else on the server who can write to Erlangly's own files (GHSA-g89x-j74c-fw84), kamal's is in a proxy that Erlangly doesn't run (GHSA-4php-9m4f-pxp7), and rdoc's are in a documentation server that Erlangly never starts (GHSA-f2h7-gh53-jh39, GHSA-r7hm-9qmr-qfh4).
- **Website and guides:** the install guide shows how to create the Azure Marketplace server from the command line, or as code. On Azure, HTTPS now comes before the first password. The trust page, the security details and the guides' list of connections say what Erlangly asks on a server in Azure. The planners', supervisors' and agents' pages under /videos have their new films.

## 1.1.2 (2026-12-22)
- **Security (medium): rubyzip, which reads the .xlsx files you import, moves to 3.9.0.** Opening a crafted .xlsx could make Erlangly use far more memory than the file's size, so someone signed in who can import could slow the server down or stop it (GHSA-8r6w-687c-6m4x). The other two problems rubyzip fixes don't reach Erlangly: an import already stops reading any part of a file at 40 MB, whatever size the file says it is (GHSA-fmhr-2h97-2qjq), and Erlangly doesn't read encrypted files (GHSA-52ff-mjh2-chm5).
- **Erlangly's Azure image starts with a clean login message.** A new virtual machine's first login showed the system information of the machine the image was built on, with its date and address. Now the first login leaves it out while the new machine is busy starting up, and later logins show the machine's own.
- **Website and guides:** the home page and the intro page on /videos have the new intro film, "Erlangly in 3 minutes". The swapping guide's table says Swap several days covers up to 7 days, not 14.

## 1.1.1 (2026-12-20)
- **Each line of the audit trail goes to Erlangly's log too, as it's made,** so a SIEM you send the log to keeps a copy of its own, which nobody who gets into your server can change once it's there. Each is one line of JSON: its number in the trail, when, what Settings → Audit trail says, who did it and how, and the record it's about, with the request's ID and the address it came from when it was done on a page or through the API. Lines go in whatever the log level, including those for what's done with the `erlangly` command on the server. Like the rest of the log, they never have what people write in notes and reasons.
- **Guides:** Running Erlangly shows an audit line and says what the log holds, and the administrators guide and the security page say the trail reaches the log.

## 1.1.0 (2026-12-20)
- **`erlangly rollback` and installing over kept data won't put an older version on data a later one has changed.** A rollback with no snapshot from before the upgrade keeps your data as it is. When the previous version doesn't know changes made to that data since, the rollback now stops, with nothing changed. So does installing an older version (`ERLANGLY_TAG`) over an earlier install's data. Each says what to do instead: restore a backup taken on that version to a new install of it.
- **Security (low): jwt, which Erlangly uses to send push notifications, moves to 3.3.2.** It fixes a check of the tokens jwt reads: a token whose "not before" time wasn't a number got past it (GHSA-gp6v-qjfx-hrxc). Erlangly only signs tokens with jwt and reads none with it, so it couldn't be used against it.
- **Guides:** the running and troubleshooting guides say when a rollback or an install stops because a version can't run on your data.

## 1.0.2 (2026-12-19)
- **Swap several days marks only the days that change hands.** With **All shifts**, the list marked a day you and your colleague both have off as changing hands too. Now only the days either of you works are marked. Who you can ask, and the order colleagues come in, are as before.

## 1.0.1 (2026-12-19)
- **Labor rules for the United Kingdom** (the United Kingdom's labor rules 2026.12.1). Choose United Kingdom as your country, and Erlangly checks the Working Time Regulations: 11 hours' rest between working days, a 20-minute break on shifts over 6 hours, at most 6 days in a row, and weeks over 48 hours, each as a warning. England and Wales, Scotland and Northern Ireland each have their own bank holidays. An organization in the UK starts on England and Wales's rules, and one in Scotland or Northern Ireland chooses its own under **Labor rules**. The law's 48 hours is an average over 17 weeks, which Erlangly doesn't count yet, so every week over 48 hours warns. The labor rules guide says what isn't checked.
- **Swap several days shows who you can ask, up front.** Choose the days and what to swap, then **Show colleagues**. Each colleague's days show under yours, with their shift times or Off and the days that would change hands marked. Each one says **Can ask**, **Needs a supervisor** or **Can't ask** (with why), checked for labor law and both your contracts across all the days. Colleagues come 25 at a time, those whose swap changes your hours least and whose shifts start nearest yours first, and **Show more** brings the next 25. Ask straight from the list, or choose **See the days** first. To see only colleagues on hours like yours, fill in **Shifts starting between**: the list then shows only those whose shifts you'd take all start between the two times. A swap now covers up to 7 days, down from 14, and what to swap is no longer chosen for you.
- **Security (low): Trix, the rich-text editor that comes with Rails, moves to 2.1.21.** It fixes two ways HTML could get past Trix's sanitizer (GHSA-gvfx-pgvh-w672, GHSA-9r93-g3mq-3hqw). Erlangly doesn't use Trix, so neither could be used against it.
- **Guides:** the labor rules guide has a section on the United Kingdom, and the swapping guide shows Swap several days' new list.

## 1.0.0 (2026-12-19)
- **Erlangly 1.0.** Erlangly's version numbers move from 0.8 to 1.0. Nothing else changes with the number: `sudo erlangly upgrade` installs it as it did 0.8's releases, and your data, settings and license carry over.

## 0.8.439 (2026-12-19)
- **`erlangly upgrade` won't put an older version on data a later one has changed.** Naming an older version now stops, with nothing changed, when your data has changes that version doesn't know (0.8.438's exceptions, say). It says what to do instead: `erlangly rollback` for the previous version, with your data from just before the upgrade, or a backup taken on the older version, restored to a new install of it.
- **Swap a shift opens faster on a busy floor.** It works out each colleague's swap from one reading of the shifts, about twice as fast, with the same answers as before.
- **A floor of up to 500 agents takes 2 processor cores and 4 GB of memory.** Erlangly runs two web processes there, so pages, wallboards and the ACD feed don't wait in line behind one another. 2 GB stays the least Erlangly needs, for a smaller floor. The install guide and the instructions that come with Erlangly say so.
- **Fixes to vulnerabilities say how serious they are.** From this release on, a security fix here starts with how serious it is for Erlangly (low, medium, high or critical), and says when someone who isn't signed in can reach it. 0.8.430's fix is now marked medium, reachable without signing in.
- **Guides:** the labor rules guide gives the dates from which Mexico's electronic record of each day's start and end applies, by the size of the workplace.

## 0.8.438 (2026-12-19)
- **A whole-shift exception on a split day is one exception.** When someone picks **Whole shift** on a day with a split shift, for any kind of exception but overtime, it covers both parts and not the gap between them. It's one row on **Exceptions** and the Waiting list ("Fri, Dec 11, 08:00–12:00 and 16:00–20:00"). It's approved, declined or noted once, the person is told once, it counts as one absence, and removing it removes both parts. Overtime is still recorded for each part.
- **Each exception is kept as one incident with its times.** Mail and notifications about an exception give all its times. `/api/v1/exceptions` and the AI assistants' `list_exceptions` list each exception once, with a new `pieces` list of the times that count, and ids, links and webhooks name the same exceptions as before. For a whole split day, `starts_at` and `ends_at` run from the first part's start to the last part's end, gap included, so count time from `pieces`. The Shifts API still lists each part of a split day's exception as its own activity, so count exceptions with `/api/v1/exceptions`.
- **Once this version has been used, don't go back to an older one.** Older versions can't read exceptions as this one keeps them, and exceptions recorded on one would be missing from absences and the API after you upgrade again. That includes `erlangly upgrade` with an older version's number, which doesn't refuse. `erlangly rollback` is for the day of an upgrade that fails: it brings back the version before with your data from just before the upgrade, so anything entered since is undone (it's saved first, in a backup).
- **Guides:** the users guide says Settings → Users' client filter shows the staff who see one client, and the scheduling guide calls the button **Extend shifts…**.

## 0.8.437 (2026-12-18)
- **Leave part of a day out of a line's volume history.** For an hour the ACD was down and the callbacks after it, keep the rest of the day: on a forecast's **Volume history**, pick the day under **What came in**, then under its intervals choose **Leave out part of this day**. Pick **From** and **To**, say why if you like, and tick any other lines of business it hit. Lines in another time zone leave the times out from their own forecast. The forecast is recalculated straight away, with the other weeks it uses filling those times. If a time is left out of every week a forecast uses, as can happen with **Last week only**, nothing is left to fill it: that time has no forecast, and a note at the top of the forecast says so. **Left out** lists the times with the days, and **Put it back** uses them again. The line's other forecasts leave them out when they're next calculated.

## 0.8.436 (2026-12-18)
- **Take someone off the phones from a day.** When an agent moves into another role, a supervisor or trainer say, and no longer takes contacts, choose **Take them off the phones** on their page under **People**. Changing someone's role from Agent to a staff role on **Settings → Users** asks right then whether they still take contacts. Pick their **First day off the phones** and **Remove their shifts from**. Their shifts between the two days stay, under Attrition, so those hours show in attrition reporting rather than as a gap nobody planned for. Later ones come out of draft and published schedules, which are flagged to generate again. The same day for both removes them all. From their first day off the phones, new schedules leave them out and your license doesn't count them. They stay on the roster, keep signing in with their new role, and keep any time off they have. **Put them back on the phones**, on their page, needs a free license seat.

## 0.8.435 (2026-12-18)
- **The lunch labor law adds leaves no more than 3 hours of work either side.** Where the law adds a lunch to a shift, Erlangly now puts it where no stretch of work on either side runs over 3 hours, up to the shift's other breaks or its ends, wherever the law allows such a time. Among those times, it goes where the person is needed least. When a shift's times change or it's extended, the law's lunch moves only if it would otherwise leave more than 3 hours on one side. **Even out breaks…** keeps to the same rule. On some 12-hour shifts with two breaks, no time the law allows keeps every stretch to 3 hours, so a lunch the law allows where it is stays there.
- **Extend shifts… treats the hours it adds as a block of their own.** The person's own breaks and lunch stay where their original hours put them, and no longer move to make way for the law's lunch. The added hours get the paid break that the line's shift pattern gives a shift as long as the hours added, placed as that pattern places it. If no pattern fits, or it has no paid break, none is added. Labor law then adds any lunch it still needs, with no more than 3 hours of work either side. A new break goes at least one interval clear of the person's own breaks wherever it can. Only where none of its places has room does one of theirs move, within its own window. Regular and extra hours work the same way.
- **Set a minimum of work between breaks on a shift pattern.** A shift pattern now has **Minimum work between breaks (minutes)**. Set it, and its shifts' breaks and lunches are kept at least that much work apart wherever Erlangly places them: schedule generation, **Even out breaks…**, **Extend shifts…** and a change of a shift's times. Blank, the default, changes nothing. It rounds up to your intervals, as breaks start on them: 20 minutes on 15-minute intervals means 30. Labor law comes first: a break the law needs goes where the law allows, nearer another break if it must, and Erlangly says so. The pattern's page warns as you save it when its breaks' windows can't keep the minimum on some shift lengths, and a draft says on how many shifts it couldn't be kept.

## 0.8.434 (2026-12-18)
- **Find someone on Settings → Users.** Search by name or email address above the list, or show only one role, one status (**Active**, **Invited** for people who haven't signed in yet, or **Deactivated**), or, where your install serves several clients, the staff who see one client: those limited to it, and staff on All clients. The filters stay in the page's address, so a reload or the back button keeps them. When no one matches, the page says so, with a link that clears the filters.
- **Canada's federal 8 hours' rest now blocks publishing, counted between working days** (Canada's labor rules 2026.12.3). Under the Canada Labour Code, a schedule that leaves someone less than 8 hours off between working days can't be published until it's fixed; before, it only warned. The parts of a split shift owe no rest between them, so schedule generation can now make split shifts under federal law, while two shifts on one day that aren't a split still need the 8 hours. If your organization made this rule stricter, set its own hours or turned it off, that stays as it is. An admin can still make it a warning again, with a reason, as for any rule. Drafts for periods ending today or later are checked again when the update installs, so they show what now blocks.

## 0.8.433 (2026-12-18)
- **Limit someone to some clients in the same save as their new role.** On **Settings → Users**, choosing Planner, Supervisor or a role of your own now shows **Clients this person sees** straight away. An agent made a supervisor can be limited to their clients in one save, instead of saving, opening the page again and saving once more. Choosing Admin or Agent hides it, as those roles can't be limited to clients. **Invite someone** works the same way. As before, the box is there only where your install serves several clients.
- **Changing a shift's times is faster where labor law places its lunches and breaks.** A change of times with the law's lunch takes about 30% less time, and the slowest **Extend shifts…** about 25 to 30% less. Nothing is placed differently.

## 0.8.432 (2026-12-18)
- **Swap several days: trade your shifts with a colleague's over up to 14 days at once.**
  - On **My schedule**, **Swap several days** asks for the first and last day (up to 14, from tomorrow, within the published schedule) and what to swap: **All shifts**, where each of you takes the other's schedule for those days, days off too; **Only days off**, where only the days one of you works and the other is off change hands, so your days off move; or **Only days both work**, your shifts for theirs on those days.
  - **Show colleagues** lists who you could trade those days with, and how many shifts each of you gives and takes. **See the days** shows the trade day by day, your hours each week before and after, and what labor law and both your contracts say about the whole trade. A trade the law blocks says why, with the day or the week, and can't be asked for. One the law only warns about can still be asked for, and a supervisor approves it.
  - Your colleague sees it under **Swaps** and accepts it, or says no thanks, with the days in front of them. Then it's approved as your organization approves swaps: on **Requests → Swaps** a supervisor sees every shift in day order, and they all change hands at once, or none do.
  - If you work on more than one client's lines, you choose whose schedule to swap on: a trade is always of one client's shifts.
- **Swap requests now keep every shift they trade.** Swap several days needs this. Swaps asked for before this release carry over as they are, and nothing changes for anyone using them.
- **Security (low): crass, the CSS parser Rails uses to clean up HTML, moves to 1.0.10.** It fixes two ways CSS could slip past a sanitizer (GHSA-cpc4-vxpc-8mf7, GHSA-r354-rvfx-wqvc). Erlangly never cleans up CSS from users, so neither could be used against it.

## 0.8.431 (2026-12-16)
- **Swap this day off: trade a day off for a colleague's in the same week.**
  - On **My schedule**, beside a day off that's still to come, **Swap this day off** asks which day you work that week and would rather have off. Erlangly then lists colleagues who work on your day off and are off on the day you picked: you'd work their shift on your day off, and they'd work yours on theirs.
  - Each one is checked for both of you as any swap is: labor law, and your contracted weekly hours with both days counted. One that can't go ahead is grayed out with the reason. One the law only warns about can still be asked for, and a supervisor approves it.
  - Once asked, it's a swap like any other: your colleague accepts, and it's approved as your organization approves swaps.
  - A swap asked for before 0.8.430 between two dates of the same week is now held to both people's contracted hours too, when it's accepted or approved.

## 0.8.430 (2026-12-16)
- **Security (medium, reachable without signing in): Erlangly's web server is built with Go 1.27.5, and Litestream moves to 0.5.21.**
  - Thruster, the web server in front of Erlangly, is now built with Go 1.27.5 and golang.org/x/net 0.65.0, which fix five security bugs. One matters where Erlangly serves HTTPS itself, with a Let's Encrypt certificate for its domain (`TLS_DOMAIN`): anyone who could reach its address could make it use a lot of CPU with a long, invalid server name (CVE-2026-97044). The other four don't affect Erlangly. Two need a misbehaving app behind the web server (CVE-2026-97047, CVE-2026-97048). One needs an HTTPS proxy for the web server's own outgoing connections, which Erlangly never sets up (CVE-2026-97053). One is in reading uploaded forms, which the web server leaves to Erlangly (CVE-2026-97049).
  - Litestream copies your database off the server when you set up off-server copies (`LITESTREAM_REPLICA_URL`). The image now carries Litestream 0.5.21, with the fixed golang.org/x/net (CVE-2026-97044, CVE-2026-97047). Nothing outside the image can reach Litestream: it only answers Erlangly on a local socket and copies the database out, to the storage you chose.
  - These stopped 0.8.429's security scan, so 0.8.429 never reached staging: this release has its changes, listed under 0.8.429.

## 0.8.429 (2026-12-16)
- **A lunch Erlangly adds for labor law now follows the law when its shift moves.**
  - When a shift's times change, a lunch or break that Erlangly added because the labor law asked for it is placed again within the hours the law allows, where the person is needed least. With no forecast to go by, it splits the work as evenly as the law allows. If the new times don't need it any more, it comes off. Before, it stayed where it was, as if placed by hand, and the law could add a second lunch.
  - **Even out breaks…** moves these lunches too, to where they cost the least coverage, within the law's hours.
  - Where the shift's pattern asks for a lunch as well, the law's lunch counts for it, so the shift keeps one lunch.
  - Lunches the law added before this release stay where they are, as placed by hand, since nothing tells them apart.
- **Swap a shift checks labor law and contracted hours before you ask.**
  - The colleagues it lists are those with a shift on the same date as yours. The setting "Shifts up to this many days apart" under **Settings → Organization** is gone.
  - A swap the labor law would block, for either of you, is greyed out with the reason, and can't be asked for. One the law only warns about can still be asked for, and a supervisor approves it, as before.
  - So is a swap that would leave either of you further over or under your contracted weekly hours than you are already.
  - Swaps asked for before between different dates can still be accepted, declined or approved.

## 0.8.428 (2026-12-12)
- **Moving a line of business says when its planning interval changes.** A line with no planning interval of its own plans in its client's, so moving it to a client that plans in another interval changes its interval too. As for its time zone, service target and shrinkage, its page now says so before the move goes ahead, for example "Its planning interval changes. Now: 15 minutes. With Acme Telecom: 30 minutes.", and you save again to move it. A line with an interval of its own keeps it, and moves as before.

## 0.8.427 (2026-12-12)
- **With Litestream on, an upgrade no longer stops Erlangly saving changes for a minute or more on a large database.** Since 0.8.422, Litestream copied the whole database again after every upgrade, and Erlangly couldn't save anything until it was done: 90 seconds on an 11 GB database, with every agent state and every change saved meanwhile failing. Litestream now starts before the upgrade touches the data, and carries on from where it stopped.
- **The Running Erlangly guide says when Litestream still copies the whole database:** when you first turn it on, after `erlangly rollback` or `erlangly restore`, and on a new server restored from the copy. Erlangly can't save changes until it's done, so turn Litestream on at a quiet time.

## 0.8.426 (2026-12-12)
- **A line of business can plan in its own interval.**
  - Set it on the line under **Settings → Lines of business**: 15, 30 or 60 minutes. Left blank, the line plans in its client's interval, as before. A hint beside it gives the line's own average handle time over the last 4 weeks.
  - Everything worked out for one line follows its interval: its staffing, its forecast and Intraday, the coverage it's compared over on the schedule, the room for supervisors' activities, and line adherence intervals left blank. Pages that show several lines together use the interval they all plan in, otherwise your organization's.
  - As with a client's, nothing locks: volume history, forecasts and schedules stay in your organization's interval, so you can set a line's interval and clear it again.
  - Admins, and planners who see every client, can change it.
  - API and MCP: Intraday's rows for a line, and a forecast's `planning_interval_minutes`, follow the line's interval.
- **Saving a client's page no longer clears a planning interval shorter than your organization's.** One chosen before the organization's interval went from 15 to 30 minutes is read as 30, and now stays as it was when the page is saved.

## 0.8.425 (2026-12-12)
- **The planning interval's hint suggests 60 minutes for long calls.** On a client's page, and in **Settings → Organization** with one client, the hint now says 15 minutes suits calls of 7.5 minutes or less, 30 calls of up to 15 minutes, and 60 longer ones, and to stay shorter where contacts swing a lot from one quarter hour to the next. The administrators guide says the same, and that where shifts only start on the hour or half hour, 15 minutes mostly helps place breaks and other time off the phone.
- **Long periods of hours, ACD time and adherence come back faster, with the same answers.** Two months of hours or ACD time from the API, and adherence on a big floor (on its page, in the weekly client report and from the API), take a quarter to a half less time, so they hold up everyone else's pages for less time.

## 0.8.424 (2026-12-12)
- **Wallboards and Intraday redraw a few at a time each minute, not all at once.**
  - Once a minute, open wallboards and TVs, and Intraday pages while someone's missing, are drawn again so they catch shifts starting and ending. They now redraw over the minute's first 25 seconds, each at its own moment, instead of all in the same second. On a big floor that second held up everything else, your phone system's agent states included.
  - A change still shows at once: an agent's new state, someone found missing or logging in, a shift beginning.

## 0.8.423 (2026-12-12)
- **Each client can plan in its own interval: 15, 30 or 60 minutes.**
  - Set it on the client's page in **Settings → Clients**, or in **Settings → Organization** when you have one client. Left blank, a client plans in your organization's interval, as before.
  - Erlangly works out the client's staffing over its interval. A half hour's or an hour's calls are shared evenly by its quarter hours, with the same handle time, so each quarter hour needs the agents the whole half hour or hour needs. Quarter hours the line is closed in keep their own.
  - Volume history, forecasts and schedules stay in your organization's interval, so a client's interval never locks: you can try a client at 30 and change it back.
  - A hint beside it gives the client's average handle time over the last 4 weeks: 15 minutes is usual for calls of 7.5 minutes or less, and 30 for longer ones.
  - Admins, and planners who see every client, can change it.
- **The forecast, Intraday and the weekly client report show a client's half hours or hours.**
  - On the forecast and Intraday, a switch shows 15, 30 or 60 minutes. Switching only adds up: contacts summed, handle time weighted by contacts, service level from the counts, and agents on average.
  - Forecast accuracy, and Intraday's expected service level, are worked out over the client's interval.
  - The weekly client report's intervals, and the changes it counts, are in the client's interval.
  - To override part of a forecast, show 15 minutes.
- **Coverage over the client's half hour or hour.** For a client at 30 or 60, the schedule's coverage strip and figures, Intraday's short and line adherence, and the room for supervisors' activities compare the people on with the need on average over each of its intervals, over the part the line is open. 10 people and then 8, against 9 needed in each quarter hour, are covered. Each quarter hour still shows its own people and need.
- **Line adherence intervals left blank follow the client's interval.** Service targets saved before have the interval stored: clear **Intervals of** to have them follow the client's.
- **API and MCP:**
  - Intraday's rows are in the client's interval. Ask for `interval=15`, `30` or `60` to choose.
  - A forecast's day keeps its quarter-hour rows, with the client's need held over its interval, and adds `interval_minutes` and `planning_interval_minutes`. A quarter hour with no contacts inside one of a client's intervals comes as a row with 0 contacts that carries the interval's need.
  - The MCP server describes intervals the same way.
- Nothing changes for a client without an interval of its own.

## 0.8.422 (2026-12-11)
- **Security: Litestream 0.5.20.** Litestream copies your database off the server when you set up off-server copies (`LITESTREAM_REPLICA_URL`). The image now carries Litestream 0.5.20. Its compression library no longer lets crafted compressed data tie it up (CVE-2026-116591), and it has the fix for CVE-2026-78661, in a part of a library Litestream never used. The first stopped 0.8.421's security scan, so 0.8.421 never reached staging: this release has its changes, listed under 0.8.421. Nothing outside the image can reach Litestream: it only answers Erlangly on a local socket and copies the database out, to the storage you chose.
- **Volume history and forecast files in other intervals are fitted to your planning interval.**
  - A file by the half hour or the hour goes into a 15-minute plan's quarter hours. Each quarter hour gets an even share of the calls and the same handle time, so it needs the agents the whole half hour or hour needs. Before, each row's calls all went into its first quarter hour and none into the next, which then seemed to need twice the agents and then none.
  - A file by the quarter hour is added up into a 30-minute plan's half hours: the calls summed, and the handle time weighted by calls. Before, its rows at :15 and :45 were turned down.
  - Forecast files keep the agents needed in each quarter hour, or average them over the half hour.
  - The import preview says, line by line, how the file's rows were read. What your phone system sends through the API is unchanged.
- **How to choose the planning interval.** The note under it, on the first setup page and in **Settings → Organization**, now says: choose 15 minutes when the average handle time is 7.5 minutes or less, and 30 when it's longer or your phone system reports every 30 minutes. The administrators guide says the same, and no longer says the sample data fixes the interval.
- **Guides:** the imports guide says how files in other intervals are read.

## 0.8.421 (2026-12-11)
- **The sample data no longer fixes the planning interval.**
  - With only the sample loaded, you can still change the interval in **Settings → Organization**. Erlangly loads the sample again in the new interval, without the forecasts and schedules made with it.
  - Once there's volume history or a forecast of your own, the note under the interval names the lines whose history fixes it and how many forecasts, with links to them.
  - On the first setup page, the note says how to choose: match how often your phone system reports, every 15 or 30 minutes, and ask your WFM team if you're not sure.
- **Website and guides:**
  - The install guide covers installing from the Azure Marketplace.
  - The home page says Erlangly is in the Azure Marketplace, and the footer links to its listing.

## 0.8.420 (2026-12-10)
- **A shift whose times you change has its breaks placed again.** When you change a shift's start or end and save it, the breaks and lunches its shift pattern placed are placed again by the pattern, as on a new shift: inside their windows, where the person is needed least on the phone, with any the pattern or labor law now asks for added. The shift's other activities, such as training or a meeting, move with it by default, keeping their place from its start. You can also have them placed again where they're needed least on the phone, or removed. Breaks placed by hand stay where they are unless you choose to have the pattern place them again. The form asks only when the shift has any. Anything under way or starting in the next interval stays put, and anything that no longer fits in the shift is removed, and you're told which.

## 0.8.419 (2026-12-10)
- **Whole shift is grayed out when there's no published shift that day.** On the form for an exception, an agent's own or one a supervisor records, the **Whole shift** box is grayed out with a note to enter the times when the person has no published shift on the day picked, on a schedule still in draft, say. It checks again as soon as you change the person or the day, so you find out before pressing Save rather than after.

## 0.8.418 (2026-12-10)
- **An agent whose exception overlaps another of theirs is told what they can do.** When an agent tells their supervisor about an exception that shares time with one they've already sent, or one their supervisor recorded for them, the message still names the other one and the time they'd share. It now asks them to pick times that don't overlap it, or, if that one is wrong, to ask their supervisor to change it, since agents can't change or remove an exception themselves. Supervisors and planners see the message they had before.

## 0.8.417 (2026-12-10)
- **Pick the days when you generate a draft.** Once a period has a schedule, **Generate a draft** asks for **From** and **To**: the start of next week to the period's last day, unless you change them. Any day from tomorrow on will do, so a draft can be for a single day, or a week from a Wednesday. It has shifts on those days only, planned around the schedule's shifts before and after them, which stay as they are: rest between shifts, days in a row, days off, the week's hours and contract limits all count them. **Use draft** then replaces exactly those days. The draft's labor rules count the shifts around it, so a problem where they meet shows before you use it, and shifts you add to it by hand start on its days too. If its first day has begun by the time you use it, Erlangly says so: generate another from tomorrow. Drafts made before this work as they did.
- **Generation counts shifts kept elsewhere as they're paid.** Another client's shifts, and another line of business's for a draft of some lines, come off the week's hours without their unpaid breaks and lunches. Their days count in days in a row and days off together, as the labor rules check already counted them.
- **The test suite's URI library is updated** to addressable 2.10.0, for 14 advisories published on Dec 10. Only the tests use it; nothing in Erlangly changes.
- **Website and guides:** the scheduling film, "How scheduling works in Erlangly", has its own page on /videos and plays in Features and the scheduling guides. A long paragraph in the clients guide is split in two.
- **Erlangly's Azure image builds for x64 and Arm.** The scripts that build a ready-to-run Ubuntu image with Erlangly on it, and test it on a fresh virtual machine, now build both. Nothing changes for an existing install.

## 0.8.416 (2026-12-08)
- **Even out breaks puts breaks back in their windows after a shift is moved.** A shift you move keeps its breaks at the same clock times, which can leave them outside the windows its shift pattern gives them. **Even out breaks…** now moves each one back into its window, where it costs the least. If nothing in the window is free, the break stays, and the message after evening out says how many are left to move on the shift's page.
- **A break placed by hand no longer holds a person's other breaks.** It stays where you put it, and their other breaks that day still even out. Before, none of that person's breaks that day moved.

## 0.8.415 (2026-12-08)
- **Security: a webhook for some clients hears of time off and exceptions only on the person's days with those clients.** When someone moves to another client or leaves, time off or an exception lying wholly on their days elsewhere now reaches that webhook as removed, as it does for someone the client's staff no longer see, and as the API already has it. Webhooks for every client are unchanged.
- **"Extend shifts…" on a draft opens in a new tab too.** It's a link now, like the other buttons at the top of the page, so a right-click, a middle-click or a long press offers a new tab. It still takes the people you've ticked in the grid, the day and the line, also after you go back to the page.

## 0.8.414 (2026-12-08)
- **Security: someone who has moved to another client, or left, shows to your client's staff only with what's of their days with you.** Staff limited to some clients still see such a person for 90 days, and someone coming from another client from the day their new line of business is added, but only their time off, exceptions, ACD states, day pages and "What's been going on" from the days they were, or will be, with those clients. Time off or an exception wholly on other days isn't found at all; one that runs across the move shows, to read. Their own records stay theirs on every day. The People list says when they left or start, such as "Left Billing on Sep 15", instead of "None". The API and AI assistants follow the same rule.
- **The install guide and the security page recommend keeping Erlangly off the open internet.** Keep it on your internal network, with people outside signing in with their company account before any request reaches it: Microsoft Entra application proxy on Azure, or Google Cloud's Identity-Aware Proxy with Google Workspace. The install guide says what such a sign-in has to let through: live updates at /cable, and scripts and cloud AI assistants that call with their own tokens.

## 0.8.413 (2026-12-07)
- **Erlangly runs on Docker from Ubuntu's snap store again.** Since 0.8.404 the `erlangly` command has started Erlangly's containers with no-new-privileges, and Docker from the snap can't start a container with it, so an upgrade stopped at its first step, changing nothing, and a restart, rollback, restore or install couldn't start Erlangly. Where Docker can't, the command now runs them without it, still with no Linux capabilities, and says so. The `compose.yml` we ship says to leave the option out there.

## 0.8.412 (2026-12-07)
- **A person's exceptions can't overlap.** An exception that's recorded, reported, changed or approved can't share time with another of the same person's that's approved or waiting. One that ends as the other starts is fine, and declined ones don't count. The message names the other exception and the time they'd share, so the times can be changed, or the other one changed or removed first. Exceptions that overlapped before this stay as they were and count as they always have: the Exceptions page says how many pairs there are, and See which lists them for the supervisors who can decide either one. The upgrade writes their number to its log.
- **The JSON library in Erlangly's core is updated** to serde_json 1.0.157. Two advisories published on Dec 6 don't affect Erlangly: both need a feature of the library that Erlangly doesn't turn on.

## 0.8.411 (2026-12-07)
- **A connection that agent-state files were uploaded through says it can't be removed.** Each file uploaded through a connection stays linked to it, whether previewed, imported or undone, so the connection can't be removed. Its page no longer offers Remove then, and says why; Switch off stops it sending anything. Asking to remove one used to end in an error page, with nothing changed.
- **The agent-state and volume APIs answer malformed requests instead of failing.** An event or interval that isn't a JSON object gets its own answer, saying it must be one: in an agent-state batch, the other events are handled as usual, while volumes stay all or nothing, with each problem listed by its place. A list sent as something else, like a lone event, is refused with a 400 that shows the shape, `{ "events": [ … ] }` or `{ "intervals": [ … ] }`. An event that isn't an object used to fail its whole batch with a server error.
- **An import form sent without a real file asks for one.** Text where the file goes, as a script or a scanner can send it, gets "Choose a CSV or Excel file to import.", as a missing file does, instead of an error page.
- **Fixing a vulnerable component: the 7 and 30 days count from that component's own fixed release.** A critical vulnerability in code Erlangly loads or reaches is fixed in an Erlangly release within 7 days of the component's own fixed release, and a high one within 30. One in code Erlangly never loads or reaches is let through once reviewed, with its reason and a date to look at it again. Security details, the security page, the page for IT teams and the security questionnaire say so.

## 0.8.410 (2026-12-06)
- **New passwords can't contain your name, your email address or your organization's name.** Erlangly turns down a password with your name in it, the part of your email address before the @ or the first part of its domain (acme, for jo.smith@acme.com), your organization's name without words like Inc or Ltd, or Erlangly, whatever the case or accents. A word of 3 or 4 letters counts only on its own, so for someone named Ann, ann-2024-rota is turned down but a password with annual in it isn't. It's checked wherever you choose a password, including an invitation, setting up Erlangly and the change asked for at sign-in, but not on passwords chosen before, and the strength line under the box doesn't look for these words, so it can say strong for a password that's then turned down.
- **Many more common passwords are turned down.** The list Erlangly checks new passwords against grows from about 1,200 to about 10,000, adding the 10,000 most common passwords of 12 characters or more from a public list of the top million. Someone whose password is newly on the list chooses a new one when they next sign in with it, as people with a password on the shorter list already do.
- **Signing in ends the session the browser already had.** Signing in again in the same browser, as yourself or as someone else, used to leave the earlier session good for up to 30 days; now it ends, whichever way you sign in, and its live updates stop. Notifications turned on in that browser stay on if it's you again, and stop if it's someone else.
- **Making new recovery codes asks for your password.** On the two-factor page, Make new recovery codes now takes your password before your code, as moving two-factor authentication to a new phone and turning it off already did. A wrong password goes in the audit trail and counts toward the limit of 10 password tries in 3 minutes, without using up a try at the code.
- **Email can go unencrypted only to a mail server on this server or your private network.** In Settings → Email, None under Security is now accepted only for a loopback or private address, or a name that resolves only to those, so a relay on the host through Docker's bridge still works; any other mail server needs STARTTLS or TLS. An install already sending unencrypted beyond that keeps sending, and its other email settings still save, but Settings → Email and Settings → System warn that anyone on the network in between can read its email, password reset links included, and admins are told once. It's a warning, so `erlangly status` and the deep uptime check stay green, and it clears once Security is STARTTLS or TLS.
- **The page that connects an AI assistant says how long it stays connected.** Before you choose Allow, it says the assistant stays connected until you disconnect it under Your account, or after 30 days without use; for someone who must use single sign-on, it's 30 days from connecting, unless they disconnect it sooner. A one-time sign-in code that's used a second time is still refused, and now the connection it made ends too, with the reason in the audit trail. An app registered with a client secret now has to give its client ID and secret to revoke a key, as it does to get one, or it gets 401 and nothing is revoked; claude.ai, ChatGPT and Claude Desktop register without one and revoke with the key alone, as before.
- **Single sign-on is stricter with your identity provider:**
  - Each call to it gets 5 seconds to connect and 10 to answer, instead of a minute each. When it doesn't answer, people see the same message as before, and the log gets one warning naming the provider's host and the kind of error, never a secret, code or token.
  - Erlangly follows no redirect from it. Microsoft Entra ID, Google and Okta don't need one; a provider that sends one is reported as unreachable, with the HTTP status, and a note to check the issuer address in Settings → Sign-in.
  - A sign-in is refused if its ID token is also meant for another app, was issued to another app, or isn't valid until more than a minute from now by Erlangly's clock.
- **Using a draft from a page left open can no longer empty the schedule.** A page left open, or a second tab, could use a draft discarded in the meantime, when another draft became the schedule, say: with its shifts gone, that emptied the schedule from the chosen day on and, on a published schedule, told people their shifts had changed. Now a draft that's been used or discarded, is in Trash, or is still generating or failed can't be used or changed, and the page says why. Finished drafts, whether generated, made by hand or imported, are used as before.
- **Time off is decided once, and a spreadsheet is imported once.** When two people approve, decline or cancel the same time off at the same moment, the first counts, and the second changes nothing and tells nobody; before, both went through and the person got both messages. Deciding an exception, taking back an extension and publishing a forecast also go through only once.
  - **Whoever comes second is told who decided the time off,** on its page, My time off, AI assistants or `erlangly timeoff`, even from a page opened earlier: "This time off can't be approved: Pat Planner approved it already." Before, a page left open said "Not found".
  - **Through the API,** deciding time off that isn't waiting answers 404 with who decided it (`It isn't waiting: Sam Supervisor approved it already`), and deciding time off that's waiting but can't be decided as it stands answers 422, where it answered 200 and saved nothing.
  - **The import page** says when a file was imported already, or was undone and has to be uploaded again.
- **Impossible times are turned away, so they can't stop adherence scoring.** One agent state dated thousands of years back, sent with a connection's token or in an imported file, made every adherence run fail until someone deleted it by hand. Scoring and what else reads agent states now pass over such a state already kept, and times are checked where they come in:
  - **Agent states** through the API and ACD connections: a time before 2000, or more than a day ahead of Erlangly's clock, is refused as `invalid`, with an error naming it. A time ahead still counts as now, but only up to a day; before, any time ahead did. An agent-state import lists a line before 2000 as a problem, as it already did one in the future.
  - **Volume history,** imported or sent to the API: an interval before 2000, or more than a day ahead, is refused.
  - **Time off,** every way in (the forms, My time off, the API and the HR import): dates from 2000 to 2099 only, so a year typed wrong, like 0026 or 20266, is caught.
- **Requests can't forge lines in the log, and notes and reasons stay out of it.** A request whose parameters Erlangly couldn't read, which anyone could send without signing in, was quoted in the log as it came, so a line break in it let the sender write a line of their own; now the log leaves out what was sent and says so. Exception notes, and the reasons people give for changing a published schedule or labor rules, are filtered out of the log, as notes on time off and swaps already were, while ACD reason codes still show. The security questionnaire lists what the log holds and leaves out, and the troubleshooting guide and the support page say what an excerpt can hold before you send it to us.
- **Links to other sites no longer send your Erlangly's address.** Pages and files now send `Referrer-Policy: same-origin`, so a help link to erlangly.com, or any link to another site, carries no referrer, and an install on an internal network doesn't give its address away. The pages' content security policy also allows no `<base>` element (`base-uri 'none'`), as the other files' already did.
- **Litestream's storage can be set up so its key can't delete older copies.** We used to say only Litestream gets that key and Erlangly runs without it, which said too much: Erlangly's own processes run without the key, but Litestream runs beside them in the same container, so anyone who took over Erlangly could still get the key or use it (or, on Azure, the machine's managed identity). What keeps the copies safe is how the storage is set up, and Running Erlangly now says how: versioning on, a key for Litestream that can't delete older versions or change the storage's settings, and older versions removed by a rule of your own, after 30 days, say. The notes for 0.8.292 and 0.8.399 are corrected, and removing Erlangly now says to delete the older versions too.
  - **AWS S3, Backblaze B2 and Azure Blob Storage:** the guide gives the settings and the policy or key for each. On Azure, use a SAS token for the container, made again before it expires, or the machine's managed identity: the account key still works, but it can do anything in the account, so it can't keep the copies safe.
  - **DigitalOcean Spaces and Cloudflare R2** can't do this, so with either, also copy `erlangly backup` files to storage nothing on the server can delete.
- **A new guide, Security details, and security pages that say more exactly what Erlangly does:**
  - **Security details** sets out how long each kind of session, token and email link lasts, what ends it, and where that differs from NIST's guidance and why; each key and secret, where it's kept, who can reach it and how it's changed, with every algorithm Erlangly uses, older ones included; and how fast we fix vulnerable components: critical ones within 7 days of the component's own fixed release, high ones within 30, when they're in code Erlangly loads or reaches.
  - **Running Erlangly** has a new section, Sending the log to another system, on Docker's logging drivers, such as syslog over TLS, journald or a cloud provider's. `erlangly logs` keeps working with any of them, and the audit trail stays in Erlangly.
  - **The security page, the trust page and the security questionnaire** sum these up. They now also list the audit-trail entries that keep a whole IP address, with no expiry (remembered devices, wrong two-factor codes and break-glass sign-ins among them), say webhooks may use plain http inside the network ranges the server's operator allows, and describe the roles admins can make of their own under Settings → Roles, which the users guide now explains.
  - **The questionnaire** also says a spreadsheet imported on the import page, or a file from `erlangly volumes import`, is kept as it came, rows included, with no setting yet to clear it.

## 0.8.409 (2026-12-06)
- **Security: a live-updates connection can no longer exhaust Erlangly's memory.** Erlangly's live updates (the wallboard, Intraday and the notification bell) use websocket-driver to talk to browsers. In every earlier release, anyone who could reach your Erlangly's address could, without signing in, keep sending data on a live-updates connection that Erlangly had closed, until the server ran out of memory (CVE-2026-144294). Erlangly now uses websocket-driver 0.9.2, which stops holding data past its limit. It also fixes CVE-2026-144293, which needs an old-style connection that Erlangly hasn't accepted since 0.8.375. These two stopped 0.8.408's security scan, so 0.8.408 never reached staging: this release has its changes, listed under 0.8.408.

## 0.8.408 (2026-12-06)
- **At most 100 sign-in tries an hour on one account.** An account could be tried 100 times in 3 minutes across all networks; now it's 100 an hour. The 10 tries per account from one network and the 300 from one address, each in 3 minutes, stay as they were. A finished password reset lifts an account's limits at once, so someone a stranger has kept out can sign in straight away, and the message when a limit is hit says which one and what to do.
- **A common password is changed at sign-in.** Someone whose password is one of the most common passwords, chosen before Erlangly turned them down, now chooses a new one when they sign in, before anything else (after their code, if they use two-factor authentication). Like any new password, it signs them out everywhere else and emails them. Their API tokens and AI assistants keep working.
- **An email when your password is used from somewhere new.** With email set up, a password sign-in from a network you haven't signed in from in the last 90 days is emailed to you: the browser, the address and the time, and what to do if it wasn't you. Erlangly keeps only the networks, never whole addresses, and forgets each one 90 days after its last sign-in. Your first sign-in after the upgrade is noted without an email, and sign-ins through your identity provider are its to tell.
- **A strength line under new passwords.** Where you choose a new password (Your account, a reset, an invitation, setting up Erlangly), a line under the box says, as you type, whether it's too short, OK or strong. It's worked out in your browser, so nothing is sent while you type, and Erlangly still turns down the most common passwords when you save.
- **Sign-in cookies only Erlangly can set.** On installs served over HTTPS, the cookies that keep people signed in, remember a browser for two-factor authentication and hold a form's token carry the `__Host-` prefix, so the browser takes them only from Erlangly's own address. Nobody is signed out by the upgrade: a browser's cookies move to the new names at its next page.

## 0.8.407 (2026-12-06)
- **Upgrades check that the list of releases is Erlangly's.** The list on get.erlangly.com that says which image each version is, and the number of the latest version, now carry a signature made with the key that signs the `erlangly` command, and the command checks it before it uses either. If one has been changed, or comes without its signature, `erlangly upgrade` installs nothing, says why and leaves Erlangly as it was. Installs pick this up with the next public release of the command.
- **No error page when a schedule goes while its breaks are evened out.** If someone deletes a schedule, or puts it in Trash, while Even out breaks is still working on it, you go back to the list of schedules with a message saying so.

## 0.8.406 (2026-12-06)
- **A Show button beside every password box.** It shows what you've typed, so you can check it, and Hide covers it again. The password is hidden again when the form is sent, and screen readers hear "Show password". Secrets that aren't passwords, like an ACD connection's, get the same button.
- **Browsers keep no copy of what you see while signed in.** Every page, download and API answer tells the browser, and anything between it and Erlangly, not to store it. On a shared floor PC, Back after signing out finds the sign-in page, not what the last person was looking at.
- **Stylesheets, scripts and other text files say they're in UTF-8**, as the pages already did, so a browser never has to guess.
- **Longer recovery codes.** New two-step sign-in recovery codes are 24 characters, in six groups of four, instead of 16. The codes you already have keep working until you use them or make new ones.

## 0.8.405 (2026-12-06)
- **Each row's button says which browser or device it's for.** Sign out under Where you're signed in, Forget under the devices that skip the code, and Send a test and Turn off under your notification devices are each named for their row, so someone using a screen reader hears "Sign out Safari on iPhone, last used 3 days ago" rather than the same words on every row. The buttons look the same.
- **The common-password list is in the software bill of materials.** Each release's SBOM now lists the list of the most common passwords that Erlangly turns down, with its licenses and the copy it came from.

## 0.8.404 (2026-12-06)
- **Where you're signed in.** Your account now lists each browser signed in as you, with the address it signed in from and when it was last used. A lost phone or a computer left signed in can be signed out from there, one at a time or with Sign out everywhere else: it has to sign in again, its live updates stop, and the notifications turned on in it go off. It isn't shown in the demo, where everyone signs in as the same people.
- **The most common passwords are turned down.** A new password can't be one of the most common passwords from real breaches, like password1234, whatever its case. Erlangly checks it against a list it carries, so the password never leaves your server. Passwords chosen before aren't checked, so nobody is locked out.
- **Security headers on every file.** Pages tell the browser that Erlangly never uses the camera, microphone, location, payments, USB or other devices. The stylesheets, scripts, icons and error pages now carry the same security headers as the pages, with a content security policy that lets in nothing but the app's own images.
- **A locked-down container.** Erlangly, and every short-lived container the `erlangly` command runs to read or change its data, now starts with no Linux capabilities and can't gain any. The `compose.yml` for running it yourself does the same.
- **Upgrades never go back without being asked.** `erlangly upgrade` checks that the release it pulls says it's the version asked for, and neither `erlangly upgrade` nor `erlangly upgrade latest` takes Erlangly back to an older release: only naming an older version does. The `erlangly` command doesn't replace itself with an older copy either.
- **The forecast's link to settings.** A line's live forecast shows the link to change its service target and shrinkage only to people who can see settings, as a forecast's own page does.

## 0.8.403 (2026-12-05)
- **Sign out people who are away.** Settings → Sign-in has a new Automatic sign-out setting, for computers people share. It signs people out after they've been away for 30 minutes, 8 hours or 12 hours, and their next page asks them to sign in again and says why. Away means nobody has typed, clicked or tapped, so a page that updates by itself doesn't keep anyone signed in, while a wallboard on a TV stays signed in. It's off to begin with, so agents on their phones stay signed in. Signing people out later, or never, takes the admin's two-factor code, and every admin is emailed.

## 0.8.402 (2026-12-05)
- **Behind your own proxy, Erlangly answers only to its address.** The `erlangly` command now passes `ERLANGLY_URL` on to Erlangly, which answers to that address, to IP addresses and to localhost, and turns a request for any other name away, as it does with `TLS_DOMAIN`. Until now, an install behind a proxy answered to any name until an admin saved Settings → Email. A proxy set up as the install guide says passes on the address people open, so nothing changes for it; a blank page, with "Blocked hosts" in `erlangly logs`, means yours doesn't (the troubleshooting guide says what to change). With Docker Compose, add `ERLANGLY_URL` to the environment.

## 0.8.401 (2026-12-05)
- **Take back an extension.** Extend shifts now keeps each extension it makes, so one can be taken back while its time is still to come: from the shift's page, or several at once from the day's list on Extend shifts. The shift goes back to its times before, with its extra hours; breaks and lunches the extension added are removed, and those it moved go back. Labor law is checked as for a change by hand, and on a published schedule it asks why and tells each person. An extension can't be taken back once its time has started or the shift has changed since, and the page says why. Extensions made before this release weren't kept, and the pages say so.
- **Extra hours look like overtime on the grid.** The extra hours Extend shifts adds show in overtime's color, marked OT, and the legend reads "Extra hours (OT)".

## 0.8.400 (2026-12-05)
- **Removing a shift from a published schedule.** On a published schedule, a shift's page now has Remove, with a box for the reason it asks for, as unlinking has: the reason is kept in the audit trail, and a split shift can lose both parts or just this one. The page used to hide Remove once a schedule was published, leaving no way to remove a shift. The person is told the schedule changed, as before.

## 0.8.399 (2026-12-04)
- **Copies off the server to Azure Blob Storage.** Litestream can now copy every change to the database to an Azure storage account's container, as well as to S3-compatible storage: `LITESTREAM_REPLICA_URL=abs://ACCOUNT@CONTAINER/PATH` in `/etc/erlangly/erlangly.conf`, with one of the account's access keys (`LITESTREAM_AZURE_ACCOUNT_KEY`) or a SAS token for the container (`LITESTREAM_AZURE_SAS_TOKEN`). On an Azure virtual machine you can leave both out: give the machine a managed identity with the Storage Blob Data Contributor role on the container, and no key is kept on the server. As with S3, a new server given the settings file restores from the copy on its first start, and Erlangly's own processes run without the key, though anyone who took over Erlangly could still get it or use it. Running Erlangly, in the docs, shows how, and the health summary names the container and what signs in to it when copies stop.
- **Settings are read as written.** Reading the settings file, the `erlangly` command dropped the last "=" of a setting that ended in just one, as some storage keys do, and skipped a last line with no newline after it (some editors save files that way), which then went from the file when it was written again. It reads both whole now.

## 0.8.398 (2026-12-04)
- **Adding a shift places its breaks and lunch.** A shift added by hand gets the breaks and lunch of the shift pattern that fits it, and then any break the law still asks for, each where the person is needed least, as Extend Shifts places them. The labor check sees them, so an 8½-hour shift with a half-hour lunch counts as 8 hours worked. Nothing is placed in the past or in the next interval. The notice says what was placed, and you can move any of them on the grid.

## 0.8.397 (2026-12-04)
- **Approved absences count as time not worked.** The labor checks and the contract-hours note on Extend Shifts leave out the time an approved exception says someone wasn't working (absent, sick, late, voluntary time off, any type that counts as off the job for adherence), paid or not, as they already did for approved time off. Training, coaching and meetings still count as work, and an exception waiting for approval counts as worked until it's approved. Payroll exports don't change.

## 0.8.396 (2026-12-03)
- **Meal-break rules are named as each law words them.** New signed rule packs for Canada (2026.12.2), the United States (2026.12.1), South Africa and Belize (2026.12.2), and Trinidad and Tobago and Barbados (2026.12.1). Ontario's rule, for example, now reads "No more than 5 hours of work in a row without a 30-minute meal break", as the Employment Standards Act says, not "within 5 hours of work". Only the names change: every rule checks what it did before.

## 0.8.395 (2026-12-03)
- **Adding a shift: find the person by typing.** The person list on Add a shift is in name order, and you can type part of a name or an employee number to narrow it, as on the time off and exception forms. It lists the same people as before: active agents of the schedule's client that you can see. The list of people an unmatched ACD agent ID could belong to is in name order too.

## 0.8.394 (2026-12-03)
- **Extending shifts counts hours worked against contracts.** The note that an extension takes someone over their contract's weekly or daily hours now counts the hours they work, leaving out unpaid lunches and breaks, including one the extension adds, as the overtime check and schedule generation do. Before, it counted whole shifts, so 41.5 hours worked read as 44.5.

## 0.8.393 (2026-12-03)
- **Security: Rack 3.2.9.** Rack 3.2.8 let a crafted file upload use up the server's processor (GHSA-58mf-c3jj-277p, rated high). This release has the fixed version.
- **Rebuilding a lost server waits for your data.** Installing on a new server with your old settings file restores Erlangly's data from your Litestream copy before it starts, which takes a few minutes for a large database. The installer now says it's restoring and shows how far it's got, instead of giving up after two minutes and saying Erlangly didn't start. The guide also says to keep the old server off once the new one runs, as both would write to the same copy.

## 0.8.392 (2026-12-03)
- **Roles can come from your identity provider's groups.** Under Settings → Sign-in → Roles from groups, an admin lists groups from Microsoft Entra ID, Okta or another OpenID Connect provider, in order, each giving a role and, if you like, only some clients. At every single sign-on, the first listed group someone is in gives their role, and their clients are those of every listed group they're in that gives it. Groups never make anyone an Admin or change an Admin's role. People whose role comes from a group sign in only with single sign-on, the users list shows which group gave it, and every change by a group is in the audit trail. Adding or changing a group takes your code and emails every admin. If a sign-in arrives without the groups, nobody's role changes and Settings → Sign-in says why. Nothing changes for anyone until a group is listed.
- **Meal-break rules are named as each law words them,** in rule packs from the next signed release.

## 0.8.391 (2026-12-03)
- **Moving a test agent back to the sample ACD no longer fails after agent-state files were imported from the Test ACD.** The person goes back to the sample ACD's day as before. The Test ACD is kept, turned off, so those imports keep their history and can still be undone; it isn't reported as a stopped connection, and it's turned on again when you pick a test agent.
- **Meal-break rules' summaries say what the law asks.** A rule that limits work in a row without a meal now reads "30-minute meal break by 5 h of work in a row", not "within 5 h of work", which could be read as a break due inside the 5 hours. The rules' own names follow each law's words in the next signed rule packs.

## 0.8.390 (2026-12-03)
- **Extending shifts adds the lunch a labor rule changed on your install asks for.** A labor rule saved on your install in place of its country's (for example, marked stricter) and keeping the country's numbers now gets its owed meal or rest break placed when Extend Shifts lengthens a shift, as the country's own rule does. Before, the preview warned about the missing meal but added none. The labor check's look back over days worked in a row reads such a rule's days the same way.

## 0.8.389 (2026-12-02)
- **The same as 0.8.388,** whose release build stopped on a build-machine hiccup before it was published: wallboards get the once-a-minute refresh only when someone has them open, a wallboard that reconnects updates at once, and a wallboard stops updating for someone who can no longer see it. If you roll back from this version, reload any wallboard or TV opened on it.

## 0.8.388 (2026-12-02)
- **Wallboards get the once-a-minute refresh only when someone has them open.** A wallboard or TV board still redraws within a second (5 on a big floor) of a change for its people, and at least once a minute while it's open; boards nobody is watching are no longer refreshed.
- **A wallboard that reconnects after a dropped connection updates at once,** instead of at its next change or minute.
- **Security: a wallboard stops updating for someone who can no longer see it.** When a role loses the wallboard, or someone loses access to a client, their open boards for it no longer receive updates once they reconnect.
- **If you roll back from this version,** reload any wallboard or TV that was opened on it, so it follows the earlier version's updates again.

## 0.8.387 (2026-12-02)
- **Schedules make split shifts for people under Ontario's labor rules.** Ontario's Employment Standards Act owes no rest between two shifts that together come to 13 hours of work or less (s.18(3)), so a draft now splits an Ontario day when both parts come to 13 hours or less and the day runs 13 hours or less from its first start to its last end. A split pattern with longer parts, or one that can't fit in 13 hours, makes no split days there, and the draft says why and what to change.

## 0.8.386 (2026-12-02)
- **Background work never holds up planners' work.** Nightly backups, clean-ups, reading past weeks of volumes from a connected ACD, and the sample data's phone feed now take turns on a line of their own. They no longer slow down generating, publishing, imports, emails or the wallboard. "Background jobs are behind" in Settings → System now counts only the work people are waiting on.
- **Missing checks no longer pile up when background jobs are busy.** A minute's check that finds another already waiting is skipped, and the next one covers it. People missing from the ACD are still flagged within about a minute.
- **When a split-shift pattern makes no shifts, the draft says which law stops it.** The warning names the labor law and its rest rule, with its citation, and how to get split days anyway: a pattern in one stretch, the right labor law on the person's page, or a day split by hand.
- **Sample data keeps only its last 10 weeks of agent states.** Trial and demo installs stop filling their disks. Your own agents' states are never touched.
- **New Docker Compose installs run as many web processes as the server suits.** The compose.yml we ship now sets `WEB_CONCURRENCY: "auto"`, as `erlangly install` does. A compose file from before keeps one process; to switch, add `WEB_CONCURRENCY: "auto"` under `environment:`.

## 0.8.385 (2026-12-02)
- **Leaving TV mode keeps the wallboard's client.** On a client's wallboard, **Exit TV mode** (or Esc) now goes back to that client's board, with its line and what it shows, instead of the whole floor.

## 0.8.384 (2026-12-02)
- **Wallboards for a team, line or client redraw only when their own people change.** Before, every wallboard redrew whenever anyone on the floor changed state, and worked out the whole floor each time. Now a team's board redraws when someone on that team changes, and a line's or client's board when someone on that line or client does. On a 1,000-agent floor a team's board redraws about 3 times a minute instead of 13, and each redraw takes a fraction of the time. Boards still update within a second, or 5 seconds when more than 200 agents are logged in, and at least once a minute.
- **Wallboards hear sooner when the phone connection comes back.** When the phone system's connection starts again after a stop, every wallboard shows it at its next update instead of within the minute.

## 0.8.383 (2026-12-02)
- **Extending one part of a split shift changes only that part.** On a split shift's page, moving a part, its start and end by the same amount, still moves the other part with it. Making a part longer or shorter now changes just that part. Choose **Moves the other part by as much too** or **Changes this part only** to decide yourself.
- **A gap too short for the pattern says how to fix it.** When a change would leave a split shift's parts closer than their pattern's shortest gap, the message says how far apart they would be and what the pattern asks. It also says when the second part can start at the earliest, and that you can unlink the parts or clear the pattern's shortest gap.
- **New installs run as many web processes as the server suits.** A new install sets `ERLANGLY_WEB_PROCESSES=auto`: one web process for each processor core, but no more than about one for each 2 GB of memory, and at most 8. A 2-core server with 2 GB still runs one, and 4 cores with 8 GB run four, which kept everyday pages quick for 1,000 agents in our load test. Existing installs keep what they have. To switch, change the line to `ERLANGLY_WEB_PROCESSES=auto` in `/etc/erlangly/erlangly.conf` and run `erlangly restart`.

## 0.8.382 (2026-12-02)
- **The sample phone feed stays quick, and never holds up other work.** With sample data loaded, the feed that plays the sample agents' phone states no longer slows down as the days go by, and never runs twice at once. Before, it could keep every background worker busy, so schedule generation and other work waited, on one install for about 17 minutes.
- **Background jobs that fall behind are reported.** When a background job has waited its turn for more than 10 minutes, Settings → System and the admin banner say how far behind jobs are and how many are waiting. `erlangly status` and the deep uptime check (`/up?deep=1`) report it as failing, so an uptime monitor hears of it. It clears by itself once they catch up.

## 0.8.381 (2026-12-01)
- **Split shifts: one working day in two parts.** A shift pattern can now have a second part: when it starts, how long each part is, and optionally the shortest gap and the longest working day (12 hours on a new split pattern). On each person's page, **Agrees to split shifts** says who may get them; it's in the people import and download too. Generation makes split days only for people who may get them, and only where the labor rules allow. A floor without split patterns generates exactly as before.
- **Planners make and change split days by hand.** On a shift's page, **Split this shift** adds a second part or links another of the person's shifts that day. **Unlink the parts** separates them. Moving one part can move the other with it. Labor law checks the two parts as one working day. A swap trades the whole day.
- **Everywhere a shift shows, a split day shows as one day in two parts:** the schedule grid (with a line across the gap), the agent's own schedule, the calendar feed, downloads, the API and the AI assistants, notifications and the change log.
- **Labor rules for split days.** A new rule type limits how long a working day may run from its first start to its last end (spread over). There's also a new way to count rest: from a working day's last end to the next working day's first start, with only a split day's own gap exempt. Rule packs updated (version 2026.12.1, each rule citing its law):
  - **Canada:** rest between working days for British Columbia and Prince Edward Island; spread limits for Alberta, British Columbia and Prince Edward Island.
  - **Belize and South Africa:** rest between working days.
  - **India:** each state's spread-over limit. Generation makes no split days in Maharashtra, Haryana, Uttar Pradesh, Delhi and West Bengal until their laws are read again. An admin who turns that state's rule off lifts the hold.
- **A labor rule can say split shifts need the person's agreement.** Where one applies, Erlangly warns on a split day for anyone who hasn't agreed, and generation gives split days only to people who have.
- **Extend shifts and split shifts:** a day with a split shift is named as one, with its times, so the planner extends a part by hand. A split pattern's breaks for its second part go only on a second part.

## 0.8.380 (2026-12-01)
- **Late states from a connection are checked again.** Agent states your ACD sends from more than about a week back, whether through the API or from an ACD Erlangly connects to, now have those people's days checked again for missing time, from the first day sent. This is what an agent-states import already did. Time the late states show someone was logged in is no longer counted as missing; the earlier finding stays on their day under **Found before, and replaced**. Days when Erlangly heard nothing from the connection stay **Can't tell**. A big backlog sent in many batches is checked once, so it doesn't hold up who's missing today.

## 0.8.379 (2026-12-01)
- **Extend Shifts: more hours for many people at once.** On a day of a schedule, tick people on the grid and choose **Extend shifts…** (or open it and pick the day and the people). Choose **at the start** or **at the end**, how long, and **Regular** (the shift just gets longer) or **Extra hours** (the added time is marked as extra hours). **Show who gets what** lists each person's shift before and after, any breaks moved or added, coverage after, and who can't be extended and why; then **Extend** applies it. Each person is checked on their own, so one who can't be extended doesn't stop the rest. Labor law, reasons on a published schedule, the "Your schedule changed" notice, the change log and the audit trail work as for a change made by hand. Planners and admins can use it, and any role that can change schedules.
- **Breaks follow the longer shift.** For the people extended, breaks and lunches that haven't started yet move first if that covers what the longer shift needs; if the law still asks for another, it goes where coverage needs it least during the added time.
- **Extra hours in the Hours export.** The Hours download has a new last column, `extra_hours_minutes`, and the API's hours and the AI assistants' `get_hours` give it too. Scripts that read the CSV by column position keep working.

## 0.8.378 (2026-12-01)
- **Erlangly can run more than one web process.** On a busy floor, pages, wallboards and the ACD feed no longer wait in line behind a single process. It still runs one unless you ask: set `ERLANGLY_WEB_PROCESSES` in `/etc/erlangly/erlangly.conf` to a number, or to `auto` for one for each processor core (about one for each 2 GB of memory, at most 8), then run `erlangly restart`. With Docker Compose, the setting is `WEB_CONCURRENCY`.
- **Open wallboards and Missing pages refresh once per interval,** however many processes are running, and no longer miss the last change. With many boards open, this takes most of the load off the server.

## 0.8.377 (2026-12-01)
- **Custom roles: admins can make roles of their own.** In **Settings → Roles**, an admin can make a role from nothing or copy a built-in one (say, Supervisor as "Team lead"), tick its permissions area by area, and choose for deciding and entering whether it reaches anyone they act for or only their own teams. A role can be changed, and deleted once nobody holds it. The four built-in roles stay as they are and can't be changed, and Admin can't be copied. Roles are off in a demo.
- **Giving roles.** Settings → Users offers the organization's own roles beside the built-in ones, and a role's page can give it to several people at once, each checked as if given one by one. Giving in bulk never gives Admin and leaves admins out. **New people's role**, linked from Settings → Roles, sets the role people invited from People get: Agent unless changed.
- **Widening a role takes your code, and every admin hears of it.** Adding a permission to a role people hold, widening its reach, or giving a role to several people at once asks the admin for their two-step code (not under required SSO, as for making someone an admin), and emails every admin what changed and how many people it reaches. Every change to a role is in the audit trail.
- **When a role loses API tokens or AI assistants, its people are told.** If a role no longer allows API tokens or connecting AI assistants, its holders' tokens and assistant connections stop working, and each person who had one gets an email saying so.
- **Who decides, with roles of your own.** Once a role of the organization's own decides time off, swaps or exceptions, **Settings → Organization** labels its "Who decides" settings as the built-in Supervisor's and names the other roles that decide, and the notes on requests name them too.
- **Roles are now kept as records.** Each person's role is a row in the list of roles rather than a word on their account. The upgrade moves every account over and checks before finishing that each person's role is what it was. For anyone on the four built-in roles nothing changes, apart from the two points below, and tests check every page, API endpoint and assistant tool for each role, one route at a time.
- **When your role can't do something, Erlangly says which permission is missing.** Instead of "Only planners can do that", a page, the API and AI assistants now say, for example, "Your role, Agent, can't see forecasts: ask an admin for a role that can." Scripts that read the API's 403 message will see the new wording.
- **AI assistants only see the tools their person can use.** A Supervisor's assistant was offered the tools to approve and reject time off even where only planners decide it, and those calls always failed. It no longer lists them. Connecting an assistant at /mcp now needs a role that allows AI assistants (all four built-in roles do).
- **A forecast's "(change)" link shows only to people who can open its line's settings.** Supervisors saw it, but it always turned them away.
- **The API says what your role allows.** `/api/v1/me` and the assistants' `whoami` add `role_name` and `permissions`. Minutes in adherence in `/api/v1/hours` and `get_hours` show only to roles that can see adherence, and everyone keeps their own.
- **The full export has a roles.csv.** In the export from **Settings → Export**, users.csv now gives each person's `role_id`, a row in the new roles.csv, instead of the role's name. The export's README explains it.

## 0.8.376 (2026-11-30)
- **Custom roles: every check now asks the permissions.** Every page, menu, link, button, search, API endpoint and AI assistant tool now asks for the permission it needs, from the list in **Settings → Roles**, instead of asking whether someone is an admin, planner, supervisor or agent. Who's told of what, who decides requests and what each person's token reaches work the same way. Nothing changes for anyone: each of the four roles holds exactly what it could do before, and tests check every page, endpoint and tool for each role. It's the groundwork for roles an admin builds from those permissions.
- **Email works with Security set to TLS (port 465).** With **Settings → Email** set to TLS, every email failed: invitations, notifications, the test email and client reports. It now sends. STARTTLS and no security work as before.
- **Background errors are written to the log.** When planned publishing, a planned line move, ending a leaver's access or drafting a client's weekly report failed for one item, Erlangly carried on with the rest but recorded the failure nowhere. Each one now goes to the log, with what it was working on.

## 0.8.375 (2026-11-30)
- **Security: a crafted WebSocket connection can no longer crash Erlangly.** Erlangly's live updates (the wallboard, Intraday and the notification bell) use websocket-driver to talk to browsers. In every earlier release, anyone who could reach your Erlangly's address could, without signing in, open an old-style (draft75 or draft76) WebSocket connection and send a few bytes that crashed the server or made it repeat messages (GHSA-pf93-24xc-xgxc, rated critical). Erlangly now uses websocket-driver 0.9.1, which fixes the parser and turns those old protocols off. Browsers don't use them, so live updates work as before. Upgrade with `erlangly upgrade`.

## 0.8.374 (2026-11-29)
- **Admins hear when a client's weekly report is ready, where no planner sees that client.** The draft the morning after each week told only the planners who see the client, so where an admin does the planning, nobody was told. Now, where none of the client's planners has signed in yet, the admins are told too, on their Notifications page and as they choose under **Weekly reports** in their notification settings, which admins now have. Someone who stops planning, or stops seeing the client, no longer keeps the notice.

## 0.8.373 (2026-11-29)
- **A client's weekly report no longer looks like phishing to Gmail.** Gmail marked the report's email "This message might be dangerous", though it passed every check that it came from the organization. Test sends found why: each table's top-left cell held a word for screen readers that the email hid, and hidden text is how phishing hides from filters. That cell is now simply empty, and a test keeps every email Erlangly sends from hiding text.

## 0.8.372 (2026-11-28)
- **A client's weekly report shows the numbers, with no explainers.** The client copy, its print and PDF, the email and the CSV lose their footer: where the figures come from, that they're not for billing, what's not in the report, and how gaps read. Each note under a table is now a short flag that says what and when, never why. "Not measured: Tuesday, November 17.", "Nobody scheduled this week." and "Not shown: shrinkage and occupancy." are examples. The header reads "Worked out November 28, 2026, 18:21 Halifax time.". The box beside the copy still gives the planner every reason.

## 0.8.371 (2026-11-28)
- **A client's weekly report gives the numbers, not how each is counted.** The client copy, its print and PDF, and the email no longer explain answer rate, abandons, service level, staffing, line adherence, schedule adherence, shrinkage, occupancy or training held: the people who get it know them. What defines a figure is in its name, like "Service level (20 s)" or "Line adherence (30 min, 95–105%)". The notes about the week's own numbers stay, such as a day nothing was measured, or a figure not shown because fewer than 5 agents' time went into it.
- **The report's email names you in full.** It ends "To change who gets this report, reply to Ana Ruiz.", and your name is on your own address to reply to and on your copy.

## 0.8.370 (2026-11-28)
- **A client's weekly report comes in your organization's name.** It used to come from "Pat Planner at Red Shore Solutions", at the organization's address, with replies going to Pat. Gmail marked a test of it as possibly dangerous, though it passed every check that it came from the organization: a person's name on an address that isn't theirs, with replies going elsewhere, is how impersonation emails look. It now comes from the organization's name and address alone, "Red Shore Solutions", still with your address to reply to, a copy to you, and your name at the end.

## 0.8.369 (2026-11-28)
- **Settings → Roles: what each role can do, permission by permission.** Admins can now open **Settings → Roles** to read what Admin, Planner, Supervisor and Agent can each do, area by area, and how many people have each role. The four roles come with Erlangly and can't be changed, so the page only reads. It's the first step toward custom roles, which an admin will build from the same permissions.
- **Website:** Automating Erlangly has a new section for planners and analysts, **Erlangly's data in Excel**. It shows how to read Erlangly's data into Excel for Windows with Power Query and a personal token, bring it up to date with **Refresh All**, and keep the token safe. The planners' guides link to it.

## 0.8.368 (2026-11-28)
- **The weekly client report's sending, drafts and new figures reach staging.** 0.8.367 never reached staging: Erlangly printed a warning each time it started, and the release's checks, which read what its commands print, failed on it. The warning is gone, and a test now stops one like it coming back. This release has 0.8.367's changes too.

## 0.8.367 (2026-11-28)
- **Send each client's weekly report from Erlangly, with your note.** On a client's weekly report, a planner who sees the client now writes a note to open it and an outlook under next week. Once email is set up under Settings → Email, they send it from the report: **Send to me first** to check it, then **Send to 3 people**. It goes to the client's own list, from you in your organization's name, with a copy to you. The email is the client copy, as a page and as text, with its CSV attached and no links into Erlangly. Erlangly keeps it exactly as it went, and **Send a correction** sends a new one and keeps both. If the mail server doesn't take it, the report is a draft again and says why. Planners on All clients and admins choose who's on a client's list, under **Who gets it**, and nobody who signs in to Erlangly can be on it. Before you send, the report warns when your note mentions money, another client, one of the client's people or a link into Erlangly. The audit trail notes each send and each deletion, never what was sent or to whom. At the end of a contract, an admin can delete a client's reports, with every copy sent.
- **A draft waiting the morning after each week.** At 07:00 the day after your week ends, Erlangly drafts last week's report for each client with people on its list, and tells the planners who see the client on their Notifications page, with no figures in it. It never sends a report by itself: a planner reads it, writes the note and sends it.
- **Schedule adherence, shrinkage and occupancy in the report, where a client's contract asks for them.** They're off for every client until a planner on All clients or an admin turns them on, under **What it shows**. The report gives each as a line's totals for the week and the month, and only where 5 agents' time or more went into it.

## 0.8.366 (2026-11-28)
- **Security: what's been going on with someone shows what was said about their exceptions and time off only for the days you act for them.** An exception's reason, a time-off note and what was said on deciding time off can say why someone was away, so the exception and time-off pages show them only to someone who acts for the person on those days. What's been going on, on a person's page, showed them to anyone who could see the person, so someone limited to some clients could read them from days the person was with another client. It now keeps them to the same days, for removed exceptions and for changes that moved a request's days too. Every line still shows, as before (#850).

## 0.8.365 (2026-11-27)
- **A fifth color preset: Navy.** Under Settings → Organization → **Colors**, Navy gives Erlangly navy buttons, links and tabs and a deep navy menu, in light and dark, with lime on the page you're on in the menu. Like Ocean, Indigo and Plum, it brightens the schedule's activities and its coverage strip, and leaves short, over and out of adherence their usual colors. The settings page now says it's the printed schedule, rather than every printout, that keeps the Classic look.

## 0.8.364 (2026-11-26)
- **Color presets for the whole install.** An admin can now give Erlangly some color under Settings → Organization → **Colors**. Classic, the black and white it has always had, stays the default, and every install upgrades to the look it had. Ocean, Indigo and Plum each color the buttons, links and selected tabs, tint the menu, and brighten the schedule's activities and its coverage strip. The choice is for everyone on the install, and each person still picks light or dark. Short, over, out of adherence and every activity keep their colors' meanings in every preset, and the wallboard's TV mode, client copies and emails keep the Classic look. A change of colors goes in the audit trail.

## 0.8.363 (2026-11-26)
- **Intraday and the weekly client report: a quiet connection isn't a shortfall.** Where a client sends the agents it needs and nobody was scheduled at a time it required agents, Intraday used to show nobody on the phones, in red. If Erlangly hadn't heard from everyone who would have counted on the line then (their connection had been silent for over 12 hours, or they were in a code nobody has mapped), it can't tell who was on the phones. Productive now shows * (not measured) there, the interval is left out of short, line adherence, expected service level and shrinkage, and a note says why and what to check. The client report counts it as not measured.
- **Contacts that came where the forecast gave none are counted, not compared.** When a client sends only the agents it needs, its forecast may have no contacts for some times. Contacts that came then count in Actual and are left out of the Difference, and the Service tab and the client report's copy say how many came, and when.
- **The forecast handle time is set against the same intervals as the contacts.** On Intraday's Service tab and in its download, the forecast handle time covers only the intervals the contacts are compared at, so today's figures, and a range's, compare like with like. The API still gives the forecast's own.
- **Line adherence intervals that don't divide the day end at midnight.** Where a contract's line adherence interval doesn't divide 24 hours, such as 105 minutes, a day's last interval is shorter and ends at midnight, so a day reads the same on its own as in a longer range.

## 0.8.362 (2026-11-26)
- **A weekly report for each client, to print or save as a PDF and send from your own email.** **Weekly report**, under Settings → Clients or in Intraday with a client chosen, shows a client's week. For each of the client's lines, on the line's own clock, for the week and the month so far, it gives contacts and handle time against the forecast you planned to, answer rate and abandons, service level where a target is set (said as it's counted), staffing against the client's own requirement, and line adherence where the line has a band; then billable training as scheduled and next week's forecast. Beside the client's copy, **Not in the client copy** says what was left out and why. Money, people's names, other clients and Erlangly's own planning figures never reach the copy, its PDF or its CSV, and the copy doesn't judge anything against a target yet. Planners who see the client print it or download it; supervisors can read it. A line that moved between clients is left out of the reports whose days include the move, and the box says so.
- **Intraday: a day nothing was sent for is a gap, not a day with no contacts.** Where a connection that sends its volumes, or an import, sent nothing for a whole day the forecast expected contacts on, Intraday no longer compares that day as no contacts. It leaves the day out of the comparison with the forecast and names it on the Service tab, so you can send or import it again.

## 0.8.361 (2026-11-25)
- **Labor rules day by day: a schedule that runs across a change in the law follows each day's rules.** Erlangly used to check and make a whole schedule period under the labor rules in force on its first day, so a period that started in December kept the old year's limits into January. Now each day is checked under the rules in force that day. Mexico's ordinary week and overtime ceiling change each January 1, and from that day a schedule follows the new ones. A week's hours are checked under the rules of its last day of work, the day they show on. In the week of the change, Erlangly makes the schedule within the stricter of each limit, old and new, so it passes the check whichever day that week's work ends.
- **A rule pack update that moves a rule's dates now says so.** A change you make to a rule in Settings → Labor rules applies on that rule's dates. When an update moves them, your change moves with them, and Settings → Labor rules now says so under the rule, as it does for the pack's other changes, until an admin dismisses it. The audit trail records the dates before and after.

## 0.8.360 (2026-11-25)
- **Change or delete a saved wallboard view.** On a saved view, the wallboard now says who sees it and who saved it: "Shared with everyone · saved by Pat Planner", or "Shared with everyone who sees Acme" for a client's view. **Change or delete** lets you rename the view, change what it shows, or move it to the Trash. Anyone who can save views can do this. A change keeps whatever the page doesn't offer you, so a supervisor who sees only one client can rename that client's view and it stays that client's.

## 0.8.359 (2026-11-25)
- **Upgrading from an older release works again.** An install on a release older than 0.8.283 couldn't upgrade to 0.8.306 or later. The upgrade stopped at a step that tidies schedules' notes about regenerating, because that step looked for Trash before Trash existed. An install older than 0.8.77 could also stop at an earlier step, depending on its schedules. Both steps now work from any release. Installs already on 0.8.283 or later weren't affected.

## 0.8.358 (2026-11-24)
- **The Test ACD's scenario 8 redraws the wallboard once at each moment.** At the logoff, at the check-in that confirms it, and at the login, every open wallboard now redraws once, rather than twice about a second apart. The test agent's day gives both ends of the held-back check-in ("from 10:50:20 to about 10:53:20"). When a scenario is left out of a shift, it now says why: no stretch or break long enough, or left, for it.

## 0.8.357 (2026-11-24)
- **Finding people missing from the ACD, tried on sample data: the Test ACD has an eighth scenario, a logoff it's slow to confirm.** With sample data loaded, an admin can make a sample person the test agent, and the Test ACD plays a script on each of their shifts, so you can check what's found against a day you know. In the new scenario the agent logs off during a stretch on the phones. The Test ACD sends the logoff at once but holds back its check-in for about 3 minutes, as a phone system that streams changes but checks its whole floor every few minutes would. Until it checks in, the wallboard says "Logged off · awaiting ACD confirmation" and counts the agent under Can't tell, not Missing. After that, they're Missing from the logoff until they log back in, 6 minutes after it. The logoff, the check-in and the login each come at their own time, between the wallboard's once-a-minute redraws, so you can watch each one happen. Recording an exception over a scenario's time no longer moves that scenario later in the shift.
- **Website:** the setup film, "How to set up Erlangly in an afternoon", has its own page on /videos and plays in the getting started guide. The third-party notices page lists Litestream 0.5.18, as the image has had since 0.8.356.

## 0.8.356 (2026-11-24)
- **Security: Litestream 0.5.18.** Litestream copies your database off the server when you set up off-server copies (`LITESTREAM_REPLICA_URL`). The image now carries Litestream 0.5.18, built with a newer Go and newer Go libraries, which fix security flaws found in the libraries 0.5.17 had. One of them, CVE-2026-39821, stopped 0.8.355's security scan, so 0.8.355 never reached staging. This release has 0.8.355's changes too. Litestream 0.5.18 also fixes bugs of its own in copying and restoring the database. Nothing outside the image can reach Litestream: it only answers Erlangly on a local socket and copies the database out, to the storage you chose.

## 0.8.355 (2026-11-24)
- **Intraday on floors that send login and logout files: time logged in while scheduled on the phones now counts as on the phones.** A login file only says who was logged in, so Intraday used to show those people as nobody on the phones, and their intervals as short. That time now counts as productive in Intraday, as the adherence report already counts it in adherence. It counts in agents on the phones, short, line adherence, expected service level and the Hours tab, and never for more than the time each person was scheduled on the phones. Occupancy leaves it out, as a login can't say who was busy. Days counted before this keep their figures until their login files are imported again. ACD time for pay is unchanged (#983).
- **Website:** the "Erlangly Intraday" film has its own page on /videos, and the Intraday card on Features says what the Hours tab and Missing now show.

## 0.8.354 (2026-11-24)
- **Intraday on 30-minute intervals: the first half hour Erlangly has states for no longer reads half staffed.** When the tally of agents' states starts a quarter hour into a half hour, as it can when Erlangly first reads back a connection's history, that half hour used to count one quarter hour alone. Intraday and its Hours tab now start from the first half hour tallied whole, and the one before shows a dash. 15-minute intervals are unchanged (#982).

## 0.8.353 (2026-11-24)
- **Finding people missing from the ACD, a few second-sized details (#855).** A complete file of logins or state changes now vouches for its days only to its own end, not into the second after. A Wallboard tile's "Can't tell · no word from the ACD since" names the same minute as Intraday's Missing pages when the last word came in a minute's last second. Two states from the same second are always read in the order they happened.

## 0.8.352 (2026-11-23)
- **Record an exception from a Missing row.** Each Missing row on a person's day, Everyone missing today and Intraday's Missing now has **Record an exception**. It opens the exception form with that time filled in to the second, on the person's own clock, for you to check before saving. Until is left for you to fill in while they're still missing (#990).
- **A logoff your own system sends through Erlangly's API now shows as missing at once.** A logoff usually arrives in the same second it happened, and Erlangly reads times to the second, so the person waited on "awaiting ACD confirmation" for the connection's next message, and with none, was never shown as missing. A message now counts for the whole second it arrives in. When nothing has changed, a script should send an empty batch at least every few minutes, or after 7 quiet minutes Erlangly can't tell who's missing; the guides now say so. Times where a connection's word stops now fall a second later, so the first look back over the past week after upgrading moves those gaps by a second, once (#855).
- **A line's abandon rate is out of the contacts that came with an abandon count.** Where only some of a line's queues send one, like Zoom's email queues, the rate used to be out of all the line's contacts, which made it look lower than it was. Intraday and the API's `abandons_of` now count only the contacts of the queues that sent a count. Intervals stored before read as they did until they're imported or pulled again. In a file or the volumes API, an abandons left blank now means the queue didn't count them, so send a real zero as 0 (#984).

## 0.8.351 (2026-11-23)
- **Exceptions take times to the minute or the second.** From and Until are now boxes you type in on the 24-hour clock, like 17:30, or 17:30:15 to the second, instead of the browser's picker in 5-minute steps. An exception keeps its seconds when it's changed, and shows them wherever they aren't :00: the exception, the exceptions list, the person's day, My schedule, and the notifications and emails about it. A type's auto-approve limit counts the seconds too, so with a 15-minute limit, 15 minutes and a second waits for a supervisor. A time that isn't on the 24-hour clock, like 5:30pm, is refused with a message saying how to type it (#990).
- **Intraday on 30-minute intervals no longer reads the current half hour as half staffed.** Adherence is tallied a quarter hour at a time, so once the first quarter of a half hour was in, that half hour showed half its agents, short and failing line adherence. A half hour now counts only once both its quarter hours are in, and until then shows a dash, as each interval does until a minute after it closes. The Hours tab stops there too. 15-minute intervals are unchanged (#982).

## 0.8.350 (2026-11-23)
- **The Wallboard now says why someone isn't counted as missing yet, in the words Gary picked.** Their tile says **Logged off · awaiting ACD confirmation** while the ACD hasn't confirmed a logoff it reported, **Can't tell · no word from the ACD since 08:52** when its word on them isn't reliable since then, or **Can't tell · no word from the ACD** when it has never sent a state for them. All three still count among those it can't tell. A time from another day shows its day, as the Wallboard's other times do. On a connection that reports late, a tile no longer says it's awaiting confirmation after an outage when no check is coming to confirm it (#855).
- **A demo's nightly reset is now all or nothing (for demo installs).** It takes the floor away and loads it again in one go, so if the load fails for any reason, nothing is taken away. The floor stays as it was, with its demo users and links, the log says why, and the next hour tries again. Before, a few things a visitor could do to the install's own client, such as giving it a code one of the floor's clients uses, made the load fail after the floor was gone, leaving the demo empty. Nothing else can save while a reset runs (about 25 seconds for a 2,500-agent floor), so it now runs shortly after 03:00, at 11 minutes past the hour, when no other hourly or every-few-minutes job runs. A failed try's log line says how long it took (#985).

## 0.8.349 (2026-11-23)
- **The installer waits for a new server's own updates before installing Docker.** On a server that had only just started, Docker's install could fail, and its retry then ran into the server's own first updates, so the install stopped. The installer now waits for those updates before its first try and before a retry, for up to 20 minutes, and says so.

## 0.8.348 (2026-11-23)
- **Intraday's note about time with no ACD data now says what to do, for whoever's looking.** An admin gets links to link an agent and to map a code. Everyone else is told what an admin can do. The note also says that actual shrinkage leaves that time out, and its link to the adherence report by person keeps the client you're looking at (#972).
- **A demo whose Sample ACD was renamed now says how to fix it (for demo installs).** Its nightly reset stops with the floor as it was, and the message says to remove the renamed connection under Settings → Connections. The next reset then makes a new Sample ACD (#950).

## 0.8.347 (2026-11-23)
- **Intraday no longer reads time it heard nothing about as nobody on the phones.** When part of an interval's scheduled time on the phones has no ACD data, that line's interval is now marked not measured. That happens when an agent's ACD ID isn't linked yet, they're in a code nobody has mapped, or the connection has been silent for 12 hours or more. The Staffing tab shows an asterisk, and a note above it says what to do. The interval is left out of short, line adherence, expected service level and actual shrinkage, rather than counting against the line. Where the ACD was heard and nobody on the line was logged in, it's still a real zero. Linking the agent counts their time from then on. Mapping the code, or the connection catching up, counts the last 7 days again. The Intraday CSV has a **Not measured** column, and the API gives `not_measured` (#972).
- **No abandon rate where the ACD sent no abandon count.** It used to show 0%. The rate is now out of the contacts that came with a count, and the API gives `abandons_of`, the contacts its abandons are out of (#972).
- **A demo's nightly reset now also takes away the sites, clients, shift patterns and pattern sets visitors add (for demo installs).** In demo mode they're sample data, as people, teams and lines of business already are, so the next prospect doesn't see them. The install's own client never is. Holidays, activity and exception types, and settings visitors change still stay, so check Settings before the next prospect (#950).
- **Three things a visitor could do no longer stop a demo's nightly reset (for demo installs):**
  - saving a wallboard view for a team;
  - planning a line's move to a client they added;
  - renaming the Sample ACD, which emptied the demo. Now the floor stays as it was, and each hourly try logs why until the connection has its name back.

## 0.8.346 (2026-11-22)
- **A higher service-level target on a chat line now plans at least as many agents, never fewer.** Chat used to add room for chats arriving together that got smaller as the target rose: raising it from 80% to 95% cut those extra agents by three quarters. Chat is now worked out with Erlang C, as calls are, counting the chats each agent takes at once. A shorter answer time needs more agents too. Busy intervals mostly stay the same, since your maximum occupancy already decides them, and quiet ones can need a little more: on our sample chat days, about 1% more agent hours. At a low target, such as 70% within two minutes, some intervals now need slightly fewer agents than before, since the old room for bursts was largest at low targets. A line whose handle time is the agent's own time per chat now gets the same agents as one that reports whole chat sessions.
- **Amazon Connect: an agent who leaves Connect's live data goes Offline on time even while the server's clock is being corrected.** Before, it could take one more read of Connect, about 5 seconds.
- Behind the scenes, Erlangly's own checks now run on a second, faster machine as well, so two sets of checks no longer slow each other down. Nothing changes in Erlangly itself.

## 0.8.345 (2026-11-22)
- Everything in 0.8.344, whose release stopped at its very last step, a cleanup of our build machine, after all of Erlangly's own checks had passed. Nothing else changes.

## 0.8.344 (2026-11-22)
- **Resting the pointer on a link no longer opens it.** Erlangly used to fetch a link ahead once the pointer had rested on it for a tenth of a second, so it would open sooner. But opening some pages changes something. A schedule remembers the week you're on, so a week you only pointed at became the week that saving a shift took you back to. And a page fetched ahead could wipe the message a form had just left: publishing sometimes didn't say "Published. Agents can see their shifts". Now nothing opens until you click.
- **A demo's nightly reset and its sample phone feed no longer clash (for demo installs).** A minute of the sample phone system could come while the reset was replacing the floor, and it failed, showing up as a failed background job. A reset now waits for the minute under way to finish, and a minute that comes during a reset is skipped. The next minute catches up.
- Behind the scenes, Erlangly's own checks run in a prebuilt image and finish about 2 minutes sooner. Nothing changes in Erlangly itself.

## 0.8.343 (2026-11-22)
- **A connection's script sends volumes only to its own queues.** A queue you add by hand now has a **Connection**: the one whose script sends its volumes through Erlangly's API, chosen for you when there's only one. A connection's token sends volumes only for its own queues, and names a line of business by code or name only when every queue switched on there is its own. Before, on an install with several clients, one client's script could send volumes into another client's line. Upgrading gives the queues you added by hand to your connection if you have exactly one. With two or more, choose each queue's connection on its page in Settings → Lines of business; until then, a script's volumes for it are refused, saying so. Imported files work as before, and the sample's own connections keep feeding its lines (#920).
- **Pages of who's missing keep up on a big floor.** **Missing now** on Intraday, **Everyone missing today** and a person's day now redraw only when something changes on the lines of business they show, rather than every open page redrawing every minute, for every client. **For** counts up in your browser. Intraday showing today and a person's day still refresh each minute while someone on their lines is missing, so actuals and adherence keep moving. Looking up a day's gaps no longer reads a line's whole history, so these pages stay quick as it grows (#939).
- **Security update:** net-ssh 7.3.10, for two advisories (GHSA-hjwv-j52r-xcg7 and GHSA-qcf4-j55x-72hv). It's in the image only as part of Kamal, a deployment tool, and Erlangly never loads it, so this update is routine.
- The Erlang C calculator on erlangly.com takes url 2.5.9, for a security advisory (RUSTSEC-2026-0592), once it's next deployed.

## 0.8.342 (2026-11-21)
- **Labor rules for Colombia and Mexico.** Colombia's pack follows the Código Sustantivo del Trabajo as Ley 2466 de 2025 has it: the 42-hour week; overtime capped at 2 hours a day and 12 a week, which stops a schedule from being published, and generation keeps within it; a 30-minute break within 5 hours of work; a seventh day in a row; two arrangements a site or person can be given (flexible days of up to 9 hours, and successive 6-hour shifts); and its 19 holidays, most of them moved to the Monday. Mexico's follows the Ley Federal del Trabajo as the reform of May 1, 2026 has it: day, mixed and night shifts of 8, 7.5 and 7 hours (night is 20:00 to 06:00); the week stepping down from 48 hours, each January 1, to 40 in 2030; overtime's limits, where more than 13 hours of it in a week, or a day of more than 12 hours, stops publishing; and its holidays, election days included (#942).
- **Rules that change on a date:** Settings → Labor rules says when a dated rule applies, such as "In 2027" or "From January 1, 2030", and a change you make to one applies on that rule's dates (#942).

## 0.8.341 (2026-11-21)
- **Removing sample data works after you've made a sample person one of yours.** Someone you rename, say, stays when the sample goes, and removing the sample failed on their shifts, which used the sample's shift patterns. Their shifts now stay, with their times and breaks, and the sample can be loaded again with them still there (#948).
- **A demo install takes away everything visitors did, each night (for demo installs).** In demo mode, the people, teams and lines of business visitors add are sample data, and a sample person they rename stays one, so the nightly reset takes it all away. Before, those stayed and kept the floor from loading again. A person's page in a demo says that what's changed there goes overnight, and if something already on the server has a name the floor needs, `erlangly demo load` says which (#948).
- **Demo floors as big as the license (for demo installs):** a floor file can give a site its own country's labor rules (`labor_rules:`) and its own names (`names:`), and make teams by the dozen (`count:`). A floor can have as many agents as the license has seats free, rather than 500 at most; on a trial it's still 500. If the license no longer has the seats, as when its key ends, the nightly reset keeps the floor that's loaded, with its demo links, and logs why. A mistake in a floor file, such as a country or labor rules that aren't installed, is named in plain words (#872).

## 0.8.340 (2026-11-20)
- **The wallboard shows who's missing without waiting for the minute's look.** Someone who logs off when they should be logged in shows as **Missing** on the wallboard as soon as your ACD has reported after they logged off: at once for a connection your own system sends through Erlangly's API, and within 3 minutes for an ACD Erlangly connects to itself, whose tile says **Can't tell** until then. The time it shows is the time their record will have. Before, they showed only as out of adherence until the look recorded them (#855).
- **Turning off finding people missing** just after someone's shift ended, or after their shift was cut short, no longer opens their gap again for a minute or two, or fails to save (#855).

## 0.8.339 (2026-11-20)
- **Who's missing from the ACD, kept up to date.** Intraday's **Missing now**, **Everyone missing today** and a person's day now update themselves: as someone is found missing, comes back, or a record is replaced, and every minute while anyone is missing, so **For** keeps counting. Before, they showed what was true when the page was opened (#855).
- **What wasn't looked at says so.** Erlangly now keeps when each line of business started and stopped looking for people missing from the ACD. A shift, or part of one, that wasn't looked at says when it was looked at instead, and never "Logged in whenever they should have been". Turning a line off and on again keeps what it found before, even partway through a shift. **Everyone missing today** keeps showing a night shift's gap past midnight, and a day still to come says it hasn't come yet (#855).
- **Pages that update themselves keep what you're doing.** On every page Erlangly refreshes as things change, the wallboard included, a section you opened, like **Found before, and replaced**, stays open, a filter you've changed but not yet applied keeps your choice, and a form you're sending is never cut off (#855).

## 0.8.338 (2026-11-19)
- **Genesys Cloud and Twilio Flex: a queue with no traffic yet.** As with Amazon Connect since 0.8.336, a queue with no contacts in the last 4 weeks, as on a new organization or workspace, is now listed once as **No traffic yet** instead of as a voice queue. You can choose its line of business right away. When its first contacts come, the channels they come on feed that line of business, with nothing more to choose. A queue that goes quiet keeps the channels it's read on, instead of showing as no longer listed (#935).

## 0.8.337 (2026-11-19)
- The same as 0.8.336, released again. 0.8.336's security scan stopped on a new finding in Litestream, the image's database backup tool, which nothing outside the image can reach, so it never reached staging.

## 0.8.336 (2026-11-19)
- **Amazon Connect: a queue with no traffic yet.** A queue with no contacts in the last 4 weeks, as on a new instance, is now listed once as **No traffic yet** instead of as a voice queue. You can choose its line of business right away. When its first contacts come, the channels they come on feed that line of business, with nothing more to choose. A queue that goes quiet keeps the channels it's read on (#922).
- **Amazon Connect: a target longer than 7 days no longer stops volume reads.** Connect counts contacts answered and abandoned within 7 days at most. So a line of business with a longer target, such as 14 days for email, made Connect refuse every volume read on its connection. That line now gets its volumes without a service level (Intraday shows a dash), and the connection's other lines are read as before (#924).
- **Ruby 4.0.10**, with Ruby's security fixes of November 18. None of them reached Erlangly as it's configured, so this update is routine.

## 0.8.335 (2026-11-18)
- **Amazon Connect: service level is right again.** Connect sends the target it's asked about back as 20.0 for 20 seconds, and Erlangly didn't recognize it, so calls answered within target and short abandons were always 0, and service level showed 0% in Intraday on every Amazon Connect connection. Intervals read from this release on have them; ones read before it keep 0 (#921).
- **Amazon Connect's setup page** no longer says it's built from AWS's API documentation, as it has now run against a live instance, and says that IAM's review may warn about some of the policy's actions: create the policy anyway (#921).

## 0.8.334 (2026-11-18)
- **Two connections can each read a queue with the same ID:** NICE CXone and Five9 number their skills, so two clients' accounts can have queues with the same number. A queue a connection reads is now known by its connection and its ID, so the second connection reads its own instead of leaving it out. A queue added by hand still has an ID of its own, and the alert when a connection's queue clashes with one says which line it's on and how to free the ID (#788).
- **Volume imports and the volumes API name a queue's connection when they need to:** where two connections have a queue with the same ID, a row says which in an `acd_source` column, and the import asks for it otherwise. A connection's token means only its own queues. Removing a connection also removes its queues whose ID another connection's queue has, and says which (#788).
- **App server update:** puma 8.0.4. Its two security fixes don't reach Erlangly, which doesn't serve TLS through puma, so this one is routine.

## 0.8.333 (2026-11-18)
- **Sample data keeps to its own Sample ACD:** its made-up agent states play only for sample people, on the Sample ACD it made. A connection of yours named Sample is never fed by it or removed with it. If a connection or people of yours already use the sample's source, loading sample data says which, and what to do (#908).
- **Nobody real on the sample's ACDs:** an agent ID for someone real can't go on the Sample ACD or the Test ACD, by hand or in a people import, and an import that names no source puts IDs on your only connection. When you upgrade, sample people you made yours before now lose the agent IDs the sample made up for them, and are logged off its ACD if it had them signed in. IDs you typed or imported onto the Sample ACD stay: it then counts as yours, and the sample's made-up states stop playing on it (#908).

## 0.8.332 (2026-11-18)
- **A connection named Sample Test is offered again:** when you add a person's agent ID, the System list left out any connection of yours named Sample Test, not only the test day's own Test ACD. Now it leaves out just the Test ACD (#855).

## 0.8.331 (2026-11-17)
- **A scripted test day for finding people missing from the ACD:** an admin can make one sample person the test agent from their day page. A connection of their own, the Test ACD, then plays the same script on each of their shifts: a logout mid-shift, short disconnects, a logout and the wrong state in breaks, leaving just before the end, the connection going quiet, and repeated and late events. Their day lists the script, and **Back to the sample ACD** ends it. Only sample people can be the test agent (#855).

## 0.8.330 (2026-11-17)
- **Everyone missing from the ACD over a day:** Intraday's **Missing now** leads to a page listing everyone found missing from the ACD on a day, a day at a time, with those found before and replaced, each linking to the person's day (#855).

## 0.8.329 (2026-11-17)
- **Twilio Flex setup:** the steps for the API key give the Twilio Console's current path, Admin → Account management → Keys & Credentials → API keys & tokens, and say the key reads your queues too.

## 0.8.328 (2026-11-17)
- **Breaks and lunches stay inside their windows:** on 30-minute intervals, generation could start a break or lunch up to half an hour before the window its shift pattern sets, so a pattern that kept within a meal rule on paper could still give meal warnings. Now each one starts inside its window, and one set for a time of day, like training at 12:15, stays at that time. A window too narrow to fit is named in the draft, as other activities without room are. Schedules already made keep their breaks until they're generated again (#902).

## 0.8.327 (2026-11-16)
- **Demo floors with long days get enough lunches:** a demo floor that doesn't set its own breaks gives days of 9 hours or more another lunch, and one more every 3.5 hours past that, so no one works 5 hours without a 30-minute break, as Canadian federal law asks (#897).
- **Scheduling guide:** its shift pattern and schedule pictures show the sample's new lunch window and figures (#897).

## 0.8.326 (2026-11-16)
- **Sample data keeps lunches within 5 hours:** the sample's full-day lunch now starts by 4.5 hours into the shift, and 5-hour part days get a lunch too, so a sample loaded on a Canadian install no longer shows "meal due before 5 hours" on its first schedule (#897).

## 0.8.325 (2026-11-15)
- **Publish a schedule later:** **Publish later…**, beside **Publish to agents**, picks a day and a time for a schedule to go out, before its period starts: Friday at 09:00, say, rather than when you finish at 23:00. Agents see their shifts, and are told, at that time. Until then the schedule's page and the Schedule list say when it publishes, changes you make go out with it, and **Change or cancel** moves the time or calls it off (#893).
- Labor law has its look as you pick the time, as for publishing now, and again at that time. If it then finds violations, or warnings you didn't go ahead with, the schedule isn't published, and the admins and planners who see its client are told why (#893).

## 0.8.324 (2026-11-15)
- **Security update:** Erlangly's web server, Thruster, is built with Go 1.27.4 and klauspost/compress 1.20.4. Go 1.27.4 fixes a crash in web servers that cap the size of what they're sent, as Erlangly's does (CVE-2026-97054), and compress 1.20.2 fixes a crash in its compression (CVE-2026-116591) (#892).

## 0.8.323 (2026-11-15)
- **Half hours in time zones 45 minutes off the hour:** in Nepal, Eucla (Western Australia) and the Chatham Islands, an organization that plans in half hours now imports volumes and forecasts on the line's own half hours (08:00, 08:30), instead of refusing every row. Email and tickets planned to their response target there now get the people they need, where before they got none. Agent-state summaries are taken on the file's own half hours or on UTC's (#889, for #814).
- **Agent-state summaries:** an interval that starts a few seconds in, like 09:00:45, is refused, as volume and forecast imports refuse it, instead of being scored as logged off (#889).
- The Erlang C calculator on erlangly.com will write those zones' half hours the same way once it's next deployed (#889).

## 0.8.322 (2026-11-15)
- **Security update:** Erlangly's app server, Puma, is on 8.0.3, for seven advisories published on 2026-11-15. Five are about slow or stalled connections: a client that sends or reads very slowly could hold a connection or a worker longer than it should, keep others waiting, or keep the server from stopping cleanly. The other two are in Puma's own TLS and control-server options, which Erlangly doesn't use (#890).

## 0.8.321 (2026-11-14)
- **Sample data:** the simulated ACD shows people missing from the ACD on lines that look for them, logs agents off for activities their line lets them log off for, and now and then drops someone for a moment, as a real floor does (#888).

## 0.8.320 (2026-11-14)
- **People missing from the ACD (stage 1):** turn on *Find people missing from the ACD* for a line of business. The wallboard and Intraday then show who isn't logged in to the ACD when they should be, from the moment they should have been. Each person's day (on their page) shows when, for how long and why it ended, beside their shift and the states the ACD sent. It's off on every line until you turn it on (#885, #886).
- **Importing agent states:** tick *It's everyone on this connection, for whole days* for a complete export, and someone not in it on those days is found missing from the ACD where their line looks; otherwise they're *Can't tell*, never missing (#887).
- Connections that report late can say by how much (*Reports late by*), so nobody's found missing before their states could have arrived (#885).

## 0.8.319 (2026-11-14)
- **Adherence:** where your floor lets agents log off the ACD for lunch or another activity, being logged off then counts as in adherence for it (Settings → Activities, *ACD login*; per client or line under *Different for a client or line of business*). Every activity needs the login as before until you say otherwise (#882, #884).
- The website's third-party notices list msgpack 1.8.7 (#883).

## 0.8.318 (2026-11-13)
- **Breaks don't stack where everyone's short.** Evening out breaks, when generating or with *Even out breaks…*, now puts breaks where they leave the most people on the phone, so two breaks no longer land in the same 15 minutes and leave nobody on. Shifts are placed as before (#880).

## 0.8.317 (2026-11-13)
- **Demo floors:** a line of business in a floor file can let supervisors schedule activities where there's overage (`supervisor_activities: true`). The Iterum demo has 9-hour days with an hour's lunch, and supervisors' activities on both lines (#879).
- The Iterum demo has two lines of business, one per site, with forecasts its people can carry (#878).

## 0.8.316 (2026-11-13)
- **Security update:** msgpack 1.8.7, which the release's image scan asked for (CVE-2026-126366, in a part Erlangly doesn't use). 0.8.315's demo links go out with it (#877).

## 0.8.315 (2026-11-13)
- **Demo links open as any view (for demo installs):** `erlangly demo link "NAME" EMAIL admin` (or `planner`, `supervisor`, `agent`) makes a link that opens straight into that view, the planner by default. A demo floor now has an admin view too, and its planner is a planner rather than an admin (#876).

## 0.8.314 (2026-11-12)
- **Removing sample data works after it's run live:** the volumes the simulated ACD gave the sample's lines of business are removed with them. Before, "Remove sample data", and a demo install's reset, failed once the sample had played a day (#874).
- **Demo floor for Iterum Connections:** the private floor file for its demo, kept out of the image (#871).

## 0.8.313 (2026-11-12)
- **Demo links (for demo installs):** `erlangly demo link "NAME" EMAIL` makes a link that signs one person straight in to a demo, with no password, for 30 days. `erlangly demo links` lists them, with first and last use, and `erlangly demo revoke` stops one. A demo floor now comes with a planner, a supervisor and an agent to sign in as, and a menu in the demo banner switches between them. On a demo install, the sign-in page is only for the server admin (planning/34, step 3).

## 0.8.312 (2026-11-12)
- **Demo mode (for demo installs):** with `DEMO=1` in `/etc/erlangly/erlangly.conf`, a banner on every page says it's a demo with made-up data (its wording can be set with `DEMO_NOTE`). Nothing leaves the install: no email, push or webhooks, though notifications still show in the app. Imports, exports, new ACD connections, API tokens, integrations, AI assistants, users, sign-in settings and the license are off, and their links are hidden. The demo's floor is reset every night (planning/34, step 1).

## 0.8.311 (2026-11-12)
- **Demo floors (for demo installs):** `erlangly demo load FILE.yml` builds a whole sample contact center from a file: sites, clients, lines of business, teams, people and shift patterns, with ten weeks of history ending yesterday, a forecast, and schedules published for this week and next. `erlangly demo reset` loads it again from today, and `erlangly demo remove` takes it away. On a demo install it's reloaded every night. Everything it loads is sample data, which counts toward the license and is removed in one go (planning/34, step 2).

## 0.8.310 (2026-11-12)
- **Wording fixes:** a generating draft says it usually takes a few seconds; a read-only personal token's refusal says it's a personal token; "dialer" in US English; and a line of business's time zone hint says schedules are laid out in its client's time zone (#809).

## 0.8.309 (2026-11-11)
- **Trash moves to the main menu:** it's at the bottom of the menu, with a can that looks full when there's something in it, for anyone who can delete something. It's no longer under Settings.
- **Trash on the pages things are deleted from:** while something deleted from Forecast, Schedule, Labor rules or the Wallboard is in Trash, a **Trash** link at the foot of that page shows just those things, to put back (#863).

## 0.8.308 (2026-11-11)
- **Fixed:** a page title with an apostrophe, like "What's been going on with Tanya", showed as "What&#39;s…" in the browser tab.

## 0.8.307 (2026-11-11)
- **Security: clients kept apart when a line moves (CS-11):** when a line of business moves from one client to another, someone limited to one of those clients no longer sees the other's name: a person's page, People → Changes, a person's activity and a draft's reasons to generate again say the line moved to (or from) "another client". Anyone who sees both clients still sees the names (#858).

## 0.8.306 (2026-11-11)
- **Trash:** draft forecasts, schedule periods that only have drafts, discarded drafts, holidays added here and saved wallboard views go to **Settings → Trash** for 30 days when deleted, instead of disappearing, and can be put back from there. Deleting one says "Moved to Trash" with **Undo**, rather than asking "Are you sure?". After 30 days they're gone for good. Only people who can delete something see Trash, and each sees only what they could have deleted (#848).
- Exceptions, and schedule periods that already have a schedule, still delete at once, after asking.

## 0.8.305 (2026-11-11)
- **Shift patterns:** a pattern can have different hours on some days: later starts and shorter shifts on Saturday, say, in the same pattern as the weekdays. Set them under **Different hours on some days** on the pattern's form; a day left blank works the usual hours (#576).

## 0.8.304 (2026-11-11)
- **What's been going on with someone:** a person's page has **What's been going on with Tanya**, a timeline of what was done to and with them in the last 2 weeks, 30 or 90 days, a day at a time, in plain words with who did it and when: shifts and breaks changed or removed by hand, swaps, time off, exceptions, and changes to their details, team, lines of business, contracts and availability. For a supervisor before a one-to-one. Each person sees only what their own pages already show them.

## 0.8.303 (2026-11-11)
- The same as 0.8.302, released again: 0.8.302's release check timed out downloading its image, so it never reached staging.

## 0.8.302 (2026-11-11)
- **New on your ACD:** an agent ID your ACD sends that nobody in Erlangly has now waits under **Settings → Connections → New on your ACD**, with its connection, when it was first and last seen, and how much it's sent. Match it to its person once, and their states count for adherence and the floor from then on, or set it aside as **Not ours** (a test login, a supervisor's ID), and it isn't asked about again. Not ours keeps a list of its own, to match or ask about again later.
- The Connections list, Settings → System and `erlangly status` say how many are waiting.

## 0.8.301 (2026-11-11)
- **Published schedules:** a break or other activity you added to a shift can be removed again. Its **Edit** shows **Remove**, with a box asking why (#401).
- **Search finds clients:** by name or code, for anyone who sees more than one client, each finding only their own.
- **Search understands Canadian and British spellings:** typing them finds the same pages, settings and guides as the US spellings the app uses.

## 0.8.300 (2026-11-11)
- **Search:** press Ctrl+J (⌘J on a Mac) or `/`, or click **Jump to…** in the top bar, to find a person, team, line of business, site, schedule, forecast, time off or swap request, a settings page or a guide, by name, employee number or ACD ID. Before you type, it lists the places you opened last. Press Enter for the search page, with a filter for each kind.
- **Search follows the pages:** each person finds only what their own pages already show them. Admins also find settings and users; agents find their own time off and swaps, and the guides.

## 0.8.299 (2026-11-11)
- **Labor rules, Canada (federal):** shifts and extra hours under 3 hours no longer warn. Federal reporting pay is owed only when someone is called in outside their schedule, which a schedule can't tell, so payroll settles it (Canada rule pack 2026.11.1).

## 0.8.298 (2026-11-10)
- **Settings → System:** a background job that failed stops being listed once a job of the same kind has run fine after it, so a warning no longer stays all day after the problem is over.
- **Settings → System:** jobs that were running when the server or its background jobs stopped are listed on their own, as "cut short", rather than as failures of the jobs themselves. It's a warning, and clears once they've run again.
- **Settings → System:** **Clear these failures** clears the failed background jobs listed there, once you've seen to them. It's recorded in the audit trail.
- **Fixed notices:** when something admins were told needs looking at has been put right for an hour, they're told once, on their Notifications page and devices and by email ("Fixed: background jobs are running again"). Settings → System lists what was fixed in the last day, and `erlangly status` adds a line for it.

## 0.8.297 (2026-11-10)
- **0.8.296's changes, released again:** its build was fine, but a test failed by chance (a page's random security code happened to contain a client's name), so it didn't go out. The test now can't fail that way.

## 0.8.296 (2026-11-10)
- **Schedules: how a day's need adds up:** under a day's figures, one line now shows where the hours needed come from, for example "Needs 342.7 hours: 348.1 from the Reservations forecast published October 22, less 5.4 for people away within the 11.5% shrinkage plan". It names when the forecast last changed, each line of business's own shrinkage when they differ, and lines with no published forecast that day. Pointing at an interval in the coverage strip shows the same split. Days already worked say they keep what they were measured against (#769).
- **Website:** the "Erlangly for BPOs" film is on /videos and in the Several clients guide, and /trust and the security questionnaire say the erlangly command's updates are signed.

## 0.8.295 (2026-11-09)
- **ACD time for pay:** a new `GET /api/v1/acd_time`, and `erlangly acd-time` on the server, give the ACD's own record of each person's time, by person and day: logged in, on the phones (available, on a contact, after-contact work), and break and aux. It's labeled as the ACD's record, never hours worked. Your payroll decides what's owed, by the law where people work (#833).
- **Against the schedule:** each day also shows the paid minutes scheduled, as `/hours` gives them, and the paid time on the phones with no ACD time behind it, so a missed login or a missed day shows up for your payroll adjustments process. Erlangly flags what looks wrong, such as someone who seems never to have logged out, and never changes the time. After upgrading, past days fill in over the following days, newest first (#833).

## 0.8.294 (2026-11-09)
- **Security: leaving dates:** only an admin can now record or cancel a leaving for someone who signs in as staff. For an admin's account, it takes the acting admin's code and every admin is emailed. Planners still do this for agents. HR imports skip staff people's leavings and list them for an admin (#795).
- **Security: when someone leaves:** when a leaving takes effect, **Can sign in** goes off and the person's sessions, personal API tokens and AI assistants end, for agents too, so coming back always goes through Settings → Users. This also applies to anyone who has already left, within an hour of upgrading (#795).
- **Security: invitations:** an invitation links only to an agent account with nobody on the roster yet, and otherwise says why not. To link a staff member who also takes contacts, an admin makes the account an agent, invites them, then gives the role back (#795).
- **Security: people who've moved between clients:** someone limited to some clients can still read a person's history for 90 days after they've moved, and before a transfer starts. Deciding, adding and changing time off and exceptions now need the person to be with their client on every one of those days, on the pages, in imports, through the API and through AI assistants. The waiting lists, bell and morning email follow the same rule. Adding someone to a line of business takes someone who sees all their clients (#796).
- **Security: connecting AI assistants:** only **Allow** sends anyone on to the app. A malformed request shows the problem on Erlangly's own page, and **Don't allow** stays there, with a link back that shows where it goes. **Don't allow** also no longer needs a code or password typed first (#805).
- **Security: the erlangly command:** from this version on, a new copy of the command has to be signed with Erlangly's key before it replaces the one on your server. If it isn't, the command keeps what it has, says so, and carries on with the upgrade (#803).
- **Sign-in:** wrong passwords are counted for each account from each network: 10 tries in 3 minutes, with a ceiling of 100 across all networks, so someone elsewhere can't easily keep a person shut out. The password checks inside the app are counted separately (#802).
- **Single sign-on:** when someone's company account has been deleted and made again, an admin can now choose **Unlink company account** under Settings → Users. It's in the audit trail, and they link again at their next sign-in. Changing the client ID clears everyone's link in the same way (#802).
- **API:** the agent-state and volume endpoints now have rate limits, like the rest of the API: 600 requests a minute from one address, 600 a minute of agent states for each connection, and 60 a minute of volumes for each token. Over a limit, wait a minute and send again (#806).
- **Clients:** someone limited to some clients who enters an employee number, agent ID or queue ID already used under another client is told to ask a planner who sees every client (#801).
- **Guides:** the description of what a person who works for two clients shows to each client's staff is now exact (#823).

## 0.8.293 (2026-11-08)
- **Imports:** an .xlsx is read as it unpacks, with real limits on what it holds, whatever the file says about itself: Excel's own last row and column, 250,000 rows, and 5 MB of data, as for a CSV. Large sheets need a tenth of the memory, and a damaged cell says the file can't be read instead of showing an error page (#798).
- **Volume imports:** the preview takes the same short time however much stored history the file overlaps: 10,000 intervals in about a second, down from 40 (#799).
- **Adherence:** the page and its download show up to 62 days at a time, as the API does, and say so when you ask for more (#804).
- **Privacy:** an import's rows and any notes are kept out of the server's log. The People page's column headers always link back to Erlangly, whatever the address holds, and live updates refuse oversized messages (#804).

## 0.8.292 (2026-11-08)
- **Single sign-on:** when it becomes required of someone (it's turned on, they're made staff while it's required of staff, or they stop being a break-glass admin), the password sessions they already had end at once, live updates included. Break-glass admins and single sign-on sessions carry on, and the settings page says who's signed out (#797).
- **Test copies:** a test copy now switches its webhooks off, as it does its ACD connections, forgets the devices notifications were on for, and keeps this server's own TLS certificate rather than the one it was copied with (#794).
- **Outbound connections:** webhooks, notifications and AI assistants' sign-in now share one list of addresses Erlangly never reaches, with Azure's host address added. The daily version check reads at most a few kilobytes, and the ACD diagnostics you can send to support keep only the IDs that tell agents, queues and contacts apart (#807).
- **Install:** `erlangly export` saves only a file named as Erlangly names its exports. The install guide tells Compose installs behind their own HTTPS proxy to publish on IPv4, and the app no longer has the off-site backup bucket's key in its environment (#803).

## 0.8.291 (2026-11-08)
- **Time zones:** clock changes of any size, at any minute, now come out right wherever Erlangly works out local times: forecasts, staffing, schedules and imports. That covers Lord Howe Island's 30-minute change and the Chatham Islands' at 02:45, and it fixes Newfoundland and Adelaide, where local times were wrong for half an hour around each change. A forecast import accepts the real times of those days, and a time the clocks repeat means the first one (#660).

## 0.8.290 (2026-11-08)
- **Wallboard, Intraday, Adherence and schedules:** where you work for several clients, each has a client choice beside the line of business, offering only the clients you see. The wallboard's line tabs name their client, so two clients' Billing lines can be told apart, and a saved wallboard view can keep its client, for a client's TV (#789).

## 0.8.289 (2026-11-08)
- **API:** a page of shifts comes back about a quarter faster: each time is put in its person's time zone once for the page, rather than once for every shift and break.

## 0.8.288 (2026-11-07)
- **API and AI assistants:** a planner or supervisor who sees only some clients now also gets, from the shifts API and the assistants' list of shifts, when the people they see work for other clients, with only that client's and line's names, as their schedule already shows it (#675).
- **Guides:** corrections from the films' fact checks about clients, adherence, users and the Twilio Flex connection, and how to share someone between two clients in the same week (#791).

## 0.8.287 (2026-11-07)
- **Security:** Erlangly's web server is now built with golang.org/x/net 0.62.0, which fixes a denial-of-service bug in its HTML parser (CVE-2026-78661).

## 0.8.286 (2026-11-07)
- **Security:** Erlangly's web server no longer offers Multipath TCP, a networking feature nothing in Erlangly uses. A published exploit for a serious Linux kernel flaw, CVE-2026-98432, needs it. This doesn't patch your server's kernel, so keep installing your Linux updates too.

## 0.8.285 (2026-11-06)
- **Schedules:** a line of business's channel, opening hours, chat handle time and time zone now reach its schedules from today on, as forecast and shrinkage changes do, with nothing to generate again (#777).
- **Schedules following their forecasts:** a draft's warnings about its forecasts now say how they are now. A schedule from before the planning interval changed follows again. A line added, or switched back on, after generation comes into the schedule's figures from today on (#778).
- **Set up Erlangly:** the page that asks for the secret setup link now says where to find it on a DigitalOcean Droplet made from the Marketplace: the Droplet's Console.
- **Billable:** changing whether an activity or exception is billable, for its type, a client or a line, now changes what's still to come on drafts, the published schedule and exceptions recorded ahead. Time already worked keeps its setting, so months already reported stay as they were (#782).
- **Labor rules:** when a labor rule changes, or the jurisdiction of a person, a site or the organization, drafts and schedules still to come are checked against the rules again in the background (#779).

## 0.8.284 (2026-11-06)
- **Time off:** deciding time off or voluntary time off now says whether it fits the staffing plan left, or which times it would leave short and how short they are now. "How Erlangly determined this" opens the figures behind it, interval by interval: productive need, shrinkage allowed and used, target, and agents on (#768).

## 0.8.283 (2026-11-06)
- **Schedules:** drafts and the published schedule follow the published forecast, shrinkage and service targets from today on. A change shows at once as short or over, with nothing to generate again. Days already worked keep what they were measured against (#769).
- **Activities:** changing what an activity counts as (Settings → Activities) applies to its time still to come, on drafts and the published schedule. Time already worked keeps what it counted as (#699).

## 0.8.282 (2026-11-06)
- **People:** **Download for Excel** gives the people download as an Excel workbook whose cells are text, so when Excel saves it, dates like 2025-01-06 and employee numbers like 00123 stay as they were, and so do rows typed in. Imports take an Excel workbook too (its first sheet), as well as a CSV; one that can't be read says to save it again or as CSV UTF-8 (#764).

## 0.8.281 (2026-11-06)
- **Schedules:** changing the shrinkage or service target of a line of business, a client or the organization now says which schedules need generating again, as a republished forecast does. A schedule keeps the shrinkage plan it was made with, so people away use up that plan, not rates set since (#769).

## 0.8.280 (2026-11-05)
- **Lines of business:** a line's own shrinkage rates and exception settings can be edited in their rows on its page, not only removed. A shrinkage rate changes its rate or start date (its category stays; that's another rate), and an exception setting changes how it's handled. Changes are kept in the audit log, and a mistake is explained in the row (#760).

## 0.8.279 (2026-11-04)
- **Security:** Erlangly runs on Rails 8.1.4.1, which fixes the advisories Rails published for 8.1.4. Among them: a way around the checks on which fields a form may change, a way to fake a visitor's address, several ways to slip script into pages through text helpers, a way to slow a server down with crafted names, and file reading and writing through image and video processing (Erlangly doesn't process uploaded files, so that one couldn't be reached, but the fix ships anyway). Upgrade soon.
- **Behind your own HTTPS proxy:** requests that carry two different claims of where they came from (a `Forwarded` header that disagrees with `X-Forwarded-For`) are now refused. If you put your own proxy in front of Erlangly, make sure `BEHIND_HTTPS_PROXY` is set (and `TRUSTED_PROXIES`, if the proxy runs on another machine), as `compose.yml` shows; then your proxy is trusted and nothing changes.

## 0.8.278 (2026-11-04)
- **People import:** when none of a file's dates show whether the month or the day comes first, like a file where everyone was hired on 1/6/2025, the dates Erlangly already has for the people in it decide, and the preview says which order it read. If they disagree, the import asks for the date columns in YYYY-MM-DD. Only people you can see count, and the order the preview read is the one the import applies.

## 0.8.277 (2026-11-04)
- **People import:** a file downloaded from People, edited in a spreadsheet and imported back keeps working when the spreadsheet re-saves its dates, like 1/6/2025 or 01/06/25. The file's own dates show whether the month or the day comes first; if none do, or they disagree, the import says so and asks for the date columns in YYYY-MM-DD. HR imports, through the API or the command line, still take YYYY-MM-DD only.

## 0.8.276 (2026-11-03)
- **Twilio Flex:** choosing a queue's line of business says Erlangly is reading the last 30 days, as far back as Twilio keeps, not 13 weeks; so does the button that reads them again. The Connect Twilio Flex page no longer says the connector is built from Twilio's documentation: it was checked on a live Flex account.

## 0.8.275 (2026-11-03)
- **Forecast groups lines by client:** when you see several clients, each client's lines of business go under its name, clients and lines in alphabetical order. With one client it's a plain list, as before.
- **A line moved to another client takes what it needs with it:**
  - From the move, the old client's schedules stop counting the line's need, and the new client's schedules count what its published forecasts say, including the schedule the move makes.
  - "Generate again" shows only where the move leaves something to schedule, not on schedules the shifts moved from or into as they were.
- **People → Download CSV:** planners and admins can download everyone they can see, in the people import's columns, so the file can be changed in a spreadsheet and imported back. A row left as it is changes nobody.
- **Fixed:** a people import with a `client` column no longer fails with "ambiguous column name".

## 0.8.274 (2026-11-02)
- **Security:** rails-html-sanitizer 1.7.2, with loofah 2.25.3 and nokogiri 1.19.6, for two advisories published today. The third-party notices list the new versions.

## 0.8.273 (2026-11-01)
- **The guard against a broken HR export catches more:**
  - People a file would take off a line of business they're scheduled on count toward it, as leavers do.
  - So do leaving dates moved earlier.
  - Someone counted twice in a day is counted once.
- **Employee numbers match however they're capitalized:** "rs-1001" in a file is RS-1001, in every import and in the person pickers. A new employee number can't differ from someone else's only in capitals.
- **Old HR imports don't keep personal details:** an import over 30 days old that can no longer be undone keeps its counts, who sent and applied it, and its audit trail, and its rows' details are cleared.
- **"Counted", "Approved" and "Recorded" mean the same everywhere:** "Counted" means an exception counted as soon as it was reported, as it does for agents, on supervisors' pages and in webhooks. "Approved" and "Declined" mean a supervisor decided. "Recorded" means a supervisor recorded it.
- **The API:** a request body that isn't valid UTF-8, or isn't JSON, gets a plain JSON error.
- **Webhooks:** test sends are limited per receiving address.
- **People a client's readers stop seeing** are told once, within the hour after midnight where you are.

## 0.8.272 (2026-11-01)
- **Webhooks say what happened, once.**
  - `time_off.decided` and `exception.decided` come when something is decided.
  - Later changes come as the new `time_off.changed` and `exception.changed`.
  - `person.added` comes once for a new person, and `person.left` when a leaving is recorded or moved.
  - An exception that counts as soon as it's reported is decided then.
  - An approval of one that waited for a supervisor is decided when approved.
  - Ignore event types you don't know.
- **After a restore,** a webhook's event IDs never repeat, so a receiver that drops IDs it has seen won't miss a new event.
- **Big changes stay fast with webhooks:** they're checked once for each change, however many rows it writes, rather than once a row.
- **Webhook addresses:**
  - They show only as their host, plus "/…", outside the webhook's own page: in emails, the log, the audit trail and `erlangly webhooks`. Many carry their key in the address.
  - A failing webhook given a new address tries it at once.
  - The address goes exactly as written.
  - Cloud metadata addresses are never reached.
  - With Docker Compose, private ranges need `WEBHOOK_HOST_ADDRESSES` set.
- **Deliveries take turns of 10 seconds,** so a slow receiver can't hold up Erlangly's other work, and an old signing secret is forgotten once its 24 hours are up.
- **The guide and the API reference** describe both ways to answer an event.

## 0.8.271 (2026-11-01)
- **People from your HR system: safer against a broken export or an old date.**
  - **The guard against a broken export counts a whole day.** It refuses a file that, with the people files applied in the last 24 hours, would make more than a tenth of your active people (and at least 10) leave or go inactive. It checks again when a file is applied, and splitting a file no longer gets around it. Someone who has checked can send it with force.
  - **Leaving dates are read with care.** One more than 7 days back needs force. For someone HR shows as active, an old leaving date is skipped with a note, and the rest of their row still comes in. A leaving recorded in Erlangly stays unless a planner cancels it.
  - **No file or form can leave you without an admin who can sign in.**
- **Time off and balances from HR:**
  - Dates must be written YYYY-MM-DD, so 01/05/2027 is never read as May 1.
  - A balance of "7,5" is refused instead of read as 75.
  - A file with two columns for the same thing is refused.
  - Past leave HR adds or moves is scored again for adherence, only where it changed.
  - Undoing an import tells the people whose leave it changes.
  - An integration sees and applies only its own imports, and balances show only to tokens allowed personal details.
  - The audit trail names who applied or undid an import.
- **The change feeds:**
  - A sync never misses changes after a restore.
  - People's lines come when a dated assignment starts or ends.
  - More changes come: a line added or moved, billable exceptions, overtime cut by a new shift, time zones and renamed kinds.
  - `/people` gives leaving dates, and the full time-off read takes `since=` for large floors.
- **The Automating Erlangly guide's HR sync** reads a year back on its first run, sends leaving dates only when HR has one, and copes with a proxy's error page.

## 0.8.270 (2026-11-01)
- **Five9 connections can be saved.** Checking a new connection asked Five9 for something it doesn't have; it now checks by reading Five9's users. Five9's reason codes are matched as agents first use them. Erlangly says when Five9's user for it needs the Reporting role, and when it may be locked. Checked against Five9's developer sandbox.
- **Confirming it's you with single sign-on** asks your identity provider properly when you last signed in, so admins who sign in with Google or Microsoft Entra ID can make and change integrations and webhooks. Settings → Sign-in and the admin guide say each provider's step. After confirming, you're back on the page you were on.
- **A connection to Google** has to be in your organization's Google Workspace, however it was set up.
- **Integrations:**
  - The reminder before one expires comes once, even around a change of clocks or a missed night.
  - Saving one with nothing changed doesn't email every admin.
  - An integration limited to some clients can't be given "Import people", which it could never use.
- **Tokens and the API:**
  - Pages that show a new token once aren't kept by the browser.
  - "Slow down" answers say how long to wait.
  - An agent's token can't tell which people exist.
- **The Automating Erlangly guide and the API reference** correct a number of details: limits, errors, Idempotency-Keys, balances' dates, the import parameters, `/me`, and a server's own certificate authority for webhooks. The payroll example script keeps names from being read as spreadsheet formulas. The security page counts balances among the personal details tokens leave out.
- **Security:** addressable 2.9.2 and sqlite3 2.10.2 (SQLite 3.54.1), for advisories published today.

## 0.8.269 (2026-11-01)
- **The API reference** has examples in curl, Python, C#, JavaScript, PowerShell and Rust: who you are, following what's changed, asking for time off, and checking a webhook's signature.
- **The Automating Erlangly guide's scripts** come in Rust as well as Ruby, and both are safer:
  - **The nightly HR sync:** it never sends HR the same leave twice, nor leave from before its first run, even after reading everything again. It keeps its place in one state file, picked up from the earlier version's cursor file.
  - **The building-access receiver:** it tells Erlangly to send an event again only when the door system is down, and every change gets its chat notice.

## 0.8.268 (2026-10-31)
- **Leave that came from your HR system** now says so on its page: "from HR, through HR sync", instead of naming the integration as having asked for and decided it. An integration still can't ask for or decide time off.
- **The MCP server's answer to a missing token** now says a token mustn't have been revoked, as well as not expired, as the API's does.
- **Security:** Rack 3.2.8, for three advisories in how it parses uploads and serves static files.

## 0.8.267 (2026-10-31)
- **Settings → Integrations** now says integrations can import people, as well as time off and balances, and that webhooks tell your systems what changed. The Personal details ability now mentions balances, and Settings → Time off now mentions what your HR system calls each kind of time off.
- **The API's answer to a missing, expired or revoked token** now says where both kinds are made: a personal token under Your account, an integration's under Settings → Integrations.
- **The Automating Erlangly guide:** its nightly HR sync no longer sends a leaver's Attrition time off to HR as leave. It also corrects the webhook retry timings and what each event carries, names imports, and gives the dates a balance can have.

## 0.8.266 (2026-10-31)
- The adherence report and the hours report answer faster over long stretches: adherence by client or line of business, and split by client, no longer looks up each interval's shift. Two months of a 500-person floor by client now take about 0.8 s, down from 1.4 s.

## 0.8.265 (2026-10-30)
- Webhooks, push notifications and AI assistants' app details now read at most 64 KB back from the other end, headers included, so a server that answers without end can't hold memory. They never go through a proxy set on the server, so they always connect to the address Erlangly checked.

## 0.8.264 (2026-10-30)
- Time off imported from an HR system can name each kind of leave as HR does, in an hr_type column (or a "Leave type" column), once Settings → Time off says which kind each HR name is, as balances already could.
- Settings → Time off now lists HR systems that only sent time off, so their names can be set there.
- For integrations, `/api/v1/me` now says which HR system the integration imports from (`hr_source`).
- The Automating Erlangly guide's nightly sync now reads that HR system from `/me` and sends HR's own leave names.

## 0.8.263 (2026-10-30)
- **A guide to automating Erlangly** (Docs → Automating Erlangly), for IT teams: getting a token and keeping it safe, a nightly sync with your HR system (people, leave and balances, with the whole script), hours for payroll and adherence for billing, reacting to webhooks (a door-badge example), and the server's commands. Every example was run against Erlangly.
- **The API reference, the security page and the security questionnaire** now say integrations can import people, time off and balances as well as read, what an HR import keeps and for how long, and how webhooks reach only the addresses you allow.

## 0.8.262 (2026-10-30)
- **Webhooks, under Settings → Integrations:** Erlangly tells your other systems when something changes, so they needn't keep asking. Choose an address, the events (shifts changed, time off decided or canceled, an exception decided, a person added, changed or leaving) and, if you like, only some clients. Each event carries ids, never personal details, and is signed so the receiver can check it came from you; a retry keeps the same id.
- **Only public addresses,** checked when saved and at every send, and never the server's own or its networks. A self-hosted server can allow private ranges with `erlangly webhooks allow`, and trust an internal certificate authority with `erlangly webhooks ca`. Redirects aren't followed and answers aren't read.
- **A webhook that keeps failing for 3 days is switched off,** and admins are told; switched on again, it catches up. Adding or changing one asks you to confirm who you are, and every admin is emailed.

## 0.8.261 (2026-10-30)
- **People from your HR system:** joiners, changes and leavers through the API (`/api/v1/imports`, kind people), `erlangly people import` or an integration allowed to import people, matched by employee number, with your license's seats kept. Up to 1,000 people a file: send only who changed, or split it.
- **Leavers go through the leaving flow** on HR's date, with their schedule kept to the end of that week or only to HR's date, as Settings → Organization says. The same date again changes nothing; a new date is recorded as staying, then leaving again; someone HR shows as back is back. The spreadsheet import takes a leaving date too.
- **A guard against a broken HR file:** one that would make more than 10% of your active people leave or go inactive is refused unless sent again with force.
- **Imports go in a few people at a time,** so live adherence never waits on them, and a time-off or balance import that stopped partway now knows exactly which rows it still has to do.

## 0.8.260 (2026-10-29)
- **Add your own activities and exceptions,** under Settings → Activities and Settings → Exceptions: a name, a code (made from the name if you leave it empty) and what it counts as. Your own can be switched off and on again; the built-in ones stay. Switching off an activity a shift pattern still places says which patterns to change.
- **Time-off balances from your HR system,** read-only: imported through the API, `erlangly balances import` or an integration allowed to import time off and balances, in hours, as of a date. Each import replaces the balances it carries; an older file never replaces a newer balance. Each HR system's names for kinds of time off are set once under Settings → Time off.
- **Balances show where time off is asked for and decided:** "Vacation: 32 h left, as of Oct 23", and to whoever decides, what was approved here since, by its hours, or its days if not yet scheduled. They never stop a request. Staff who decide someone's time off see them on their page, and the API gives them as a personal detail.
- **The server's import commands** take the admin's own rows too; the app and the API still don't.

## 0.8.259 (2026-10-29)
- **Billable for one client or one line of business,** where it differs: Settings → Activities and Settings → Exceptions have "Different for a client or line of business". A line's setting comes first, then its client's, then the activity's. Staff limited to some clients see and set only theirs.
- **Each activity keeps what was billable when it was scheduled,** so a change applies to time scheduled from then on. Time still to come is worked out again when its shift moves to another line, or its line to another client; past months never change. Overtime outside a shift that names no line follows the person's nearest shift that day.

## 0.8.258 (2026-10-29)
- **Choose what each activity counts as,** under Settings → Activities: on the phones, training, coaching or admin (0.8.257's change, which didn't reach staging). Each scheduled activity keeps what it counted as when it was scheduled; generate a draft again to have it follow.
- **Leave booked in your HR system comes into Erlangly,** through the API (`/api/v1/imports`), `erlangly timeoff import` or the spreadsheet import's new HR columns. Each record carries the HR system's own ID, so sending a file again updates or cancels what it sent before rather than copying it; leave comes in approved, and agents are told, except about leave that's all in the past or on the first full load. Undoing an import puts back what it changed. Large files go in 500 rows at a time, so live adherence never waits.
- **HR learns what Erlangly approved:** `/api/v1/time_off_requests` lists it, with its HR reference, and HR can record its own ID on it, so its next import matches it.
- **HR files are kept small:** only the columns Erlangly reads are kept, the file is cleared after a week, and each import is one line in the audit trail.
- **Integrations can be allowed to import time off,** under Settings → Integrations, named for their HR system.

## 0.8.257 (2026-10-29)
- **Choose what each activity counts as,** under Settings → Activities: on the phones, training, coaching or admin. Nesting, say, can now be training on an install set up before it was. Each scheduled activity keeps what it counted as when it was scheduled, so a change applies to what's scheduled from then on; generate a draft again to have it follow.

## 0.8.256 (2026-10-29)
- **Integration tokens, under Settings → Integrations,** for syncs that run for years: each belongs to the organization, not a person, so it keeps working when the admin who made it leaves. Choose its clients and whether it reads personal details; it can't sign in, isn't listed under Users, isn't told anything and doesn't count against your license's logins. It lasts up to a year, and admins are emailed a week before it ends.
- **Making, changing or renewing one asks you to confirm who you are:** your password again, with your two-step code if you use one, or a fresh single sign-on. Every admin is emailed when one is made, changed, renewed or revoked.
- **An integration can only call what it's allowed to:** reading, for now; anything else is refused. AI assistants can't use one, and each has its own rate limit.

## 0.8.255 (2026-10-29)
- **Hours for a pay period,** at `/api/v1/hours` and `erlangly hours` on the server: each person's scheduled minutes for up to 62 days, as payroll scripts need them. Paid minutes scheduled (billable and not), overtime (outside a shift too), unpaid exceptions, paid and unpaid time off by type, minutes on holidays, and minutes in adherence for scorecards. These are the schedule's figures, to compare with your time clock, never hours worked.
- **Your script chooses how a night shift counts:** all on the day it starts (as the schedule shows it), or split at midnight. Split by client, each client gets its shifts' minutes; overtime outside a shift goes to the line it names, else to the client of the person's nearest shift that day. Time off goes to no client.
- **AI assistants can read hours** for a pay period too.

## 0.8.254 (2026-10-29)
- **Pay fields for payroll scripts.** Each shift in `/api/v1/shifts` gives its paid minutes scheduled, and its paid and unpaid time-off minutes. These are the schedule's figures, to compare with your time clock, never hours worked. Time off counts as time off, whatever it covers; unpaid exceptions aren't paid; overtime counts once, up to the person's next shift. `erlangly schedule --json` and AI assistants give the same.
- **Time off gives its minutes on each day** in `/api/v1/time_off_requests`: the shift it covers that day. A day off counts nothing.
- **Integrations reading only what's changed** now also see shifts whose time off or exceptions changed.

## 0.8.253 (2026-10-29)
- **Payroll and billing scripts get more from the API.** Each shift in `/api/v1/shifts` names its client and says whether approved time off covers all or part of it, so a day off isn't counted as worked; `erlangly schedule --json` says the same.
- **A new exceptions endpoint,** `/api/v1/exceptions`, lists approved exceptions (overtime outside a shift included) with whether each is paid, billable and counts as absence, and can return only what's changed since the last read. A reason shows only with personal details.
- **A new holidays endpoint,** `/api/v1/holidays`, gives the holidays in force, or one person's.
- **Time off says whether it's paid** in `/api/v1/time_off_requests`.
- **AI assistants can list exceptions and holidays.**
- **Renaming a client, or changing whether a type is paid or counts as absence,** now shows up for integrations that read only what's changed.

## 0.8.252 (2026-10-29)
- **Activities and exceptions can be marked not billable,** for time the client doesn't pay for, like your own PCI training. Settings → Activities and Settings → Exceptions set it; everything starts billable. Each activity keeps the setting it was scheduled with, so changing it later never changes a month you've already reported.
- **A Training report** (from the Adherence page) shows training by client, line of business and type: billable or not, planned, and done, with a download. Done is training that has passed and wasn't replaced by an exception or time off.
- **The Hours report** (Intraday → Hours) marks time that isn't billable, and its download has a Billable column.
- **The shifts API** says whether each activity is billable.

## 0.8.251 (2026-10-28)
- **Activity and time-off types have a "Counts as absence" setting,** separate from shrinkage, for points and bonuses in other systems. Sick time counts by default. The API and exports carry it, and the adherence download and API give each person's absences.
- **Overtime outside a shift can name the line of business it was for,** and keeps that line's client, as shifts do, so moving a line later never changes past adherence by client. The time follows that line's own exception settings. Exceptions inside a shift stay on the shift's line.
- **Staff who see only some clients** see which client and line such overtime was for, and can't change it to another client's line.
- **Nesting is off the phones by default, and supervisors can book it,** on new installs; existing installs keep their settings.
- **The adherence API stays fast** when split by client with named overtime.

## 0.8.250 (2026-10-28)
- **0.8.249's changes, released.** 0.8.249 stopped at its security scan, on a flaw in the backup tool's Go library (CVE-2026-56857) that affects only Windows. Erlangly runs on Linux, so it can't be exploited there; the scan now lets it through until a fixed backup tool ships.

## 0.8.249 (2026-10-28)
- **A shift pattern works between an earliest start and a latest end,** instead of a latest start. Each shift length starts no later than the latest end less its length, so a 6-hour shift doesn't run past where you want the day to stop. The end can be the next day, for evening and night patterns.
  - On upgrade, each existing pattern's latest end is its latest start plus its longest length, so every shift it allowed is still allowed. In a pattern with several lengths, shorter shifts may now start later than before.
- **A shared or loaned agent's shifts for another client name that client and its line,** for supervisors and planners who see only some clients: in the schedule, in clash messages, and on time-off requests. Nothing else about the other client is shown.
- **Each line of business can handle an exception type its own way:** whether a report counts at once or waits for review, and its own auto-approve limit. Lines without their own settings use the exception type's, as before.
- **A planned move of a line of business shows on the line's page and its forecasts:** which schedule its shifts go into, what would stop the move as things stand, and, once the day has passed without it, that it hasn't moved yet. People who don't see the new client aren't told its name.

## 0.8.248 (2026-10-27)
- **A line of business can move to another client from a day you choose,** instead of only once it's empty. The line's page plans the move and can cancel it. On the morning of that day, where the line works, the move happens:
  - Its people carry on with it for the new client.
  - Its shifts from that day to the end of the published schedule move to the new client's schedule as they are.
  - Later schedules and drafts lose the line's shifts, and both clients' schedules are flagged to generate again.
  - Days already worked stay with the old client, for billing and adherence.
  - Agents who lose a published shift are told. Planners are told if a move can't go through, or goes through late.
- **Before saving, the form lists what's different between the two clients** (service targets, shrinkage), and the line keeps its time zone.

## 0.8.247 (2026-10-27)
- **Labor-rule warnings are grouped by rule.** A schedule's Labor rules section, and the page before publishing, now show one row for each rule broken instead of one for each shift.
  - Each row gives the rule and where it applies, how many shifts and people, and the law it comes from.
  - Open a row to see the people affected, with their days, each opening that shift.
  - When most of a rule's warnings come from one or two shift patterns, the row names them, with a link to change them.
- **The section follows the schedule's filters:** the week or day, line of business, team and search. It says what's left out, and anything that stops publishing is always mentioned.

## 0.8.246 (2026-10-27)
- **Under the hood: the rest of the staffing figures now come from the same library** as the free Erlang C calculator coming to erlangly.com: the model for each channel, the peak, agent hours and how figures are rounded. Every figure Erlangly works out and shows stays exactly the same, checked against sample days worked out before the change.

## 0.8.245 (2026-10-27)
- **Under the hood: Erlangly's staffing maths is now a library of its own,** ready for the free Erlang C calculator coming to erlangly.com. Every figure Erlangly works out stays exactly the same.

## 0.8.244 (2026-10-27)
- **An integration is told to read everything again when an admin changes its user's clients or role.** The change log's cursor carries what the user sees, so nothing is quietly missed.

## 0.8.243 (2026-10-26)
- **Integrations for staff limited to some clients hear when someone starts or stops being visible to them,** with their time off. That includes 90 days after their last assignment there ends.
- **Renaming a line of business, an activity type or a time-off type** shows up in the changes.
- **The change log's cursors are signed.** Cursors from 0.8.242 ask for one full read again.

## 0.8.242 (2026-10-26)
- **Integrations can ask for only what changed.** `after=` on the shifts, time off and people APIs gives the changes since a cursor, removals included, a page of 500 at a time.
  - It covers published shifts and swaps, exceptions, time off, and people (with their teams, sites, contracts and availability).
  - A full read gives the cursor to start from.

## 0.8.241 (2026-10-26)
- **Each shift keeps the client it was worked for,** so adherence by client stays right after a line of business moves to another client. Existing shifts take the client of their schedule.
- **A line of business can move to another client only when it's empty:** nobody assigned to it, and no shifts still to come. Its form says what to reassign first.
- **Faster adherence reports** for a person's time across clients.
- **Security.** net-ssh 7.3.8 replaces 7.3.3, which had new advisories. It's used only for deploying, not by the running app.

## 0.8.240 (2026-10-26)
- **Adherence by client, for billing and pay.**
  - The adherence API groups by client, and splits each person's or team's time by client or line.
  - It filters by client, line, team or person.
  - Each row adds minutes in adherence and productive minutes.
- **`/intraday`** adds answered in target and the contacts its service level counts, so a client's service level adds up across its lines.
- **The Adherence download** has a Client column where clients are shown, with each person's rows split by client and listed by name.
- **Behavior change:** the adherence API answers 400 to an unknown `by=`, where it used to fall back to by person.

## 0.8.239 (2026-10-26)
- **Security.** A browser left signed in can no longer connect an AI assistant without your code or password, and an admin needs their own code to make a new token for a contact center connection.
- **Allowing an AI assistant** (Claude, ChatGPT) to act as you takes your code, or your password if you don't use two-factor authentication. If you must sign in with SSO, it takes neither.
- **Making a new token for an ACD connection** takes your code if you use two-factor authentication. It's recorded in the audit trail.

## 0.8.238 (2026-10-24)
- **Security.** A browser left signed in can no longer make a personal API token without your code or password.
- **Making a personal API token takes your code,** or your password if you don't use two-factor authentication. If you must sign in with SSO, it takes neither.
- **Showing an admin's invitation link emails every admin,** as a reset link does.
- **The guides say which admin changes take your code** and email every admin: making or promoting an admin, a role change out of SSO or two-factor authentication, another admin's reset link, and an admin's email change.

## 0.8.237 (2026-10-24)
- **Security.** A browser left signed in as an admin can no longer be used to take over another admin's account through a password reset link or an email change.
- **Showing another admin's password reset link, or changing an admin's email address, takes your own code,** and every admin is emailed. A browser left signed in can no longer be used to take over an admin's account.

## 0.8.236 (2026-10-24)
- **Security.** A browser left signed in as an admin can no longer make someone else an admin, or take someone out of required SSO or two-factor authentication, without that admin's own code.
- **Making someone an admin takes your own code,** and every admin is emailed, the new one too. That covers inviting or promoting an admin, letting an inactive admin sign in again, and showing an admin's invitation link.
- **A role change that takes someone out of required SSO or two-factor authentication takes your code too,** and every admin is emailed.
- **Forms that take a code check everything else first,** so a mistake elsewhere on the form doesn't use up your code. A change that's refused leaves everything as it was.

## 0.8.235 (2026-10-24)
- **Loosening sign-in security takes your own code, and every admin is emailed, you too.** That covers:
  - asking less of two-factor authentication;
  - stopping SSO being required, turning SSO off, changing how it connects, or adding break-glass admins;
  - changing Settings → Email or the app's address.
- **When SSO becomes required for someone,** their old authenticator app and recovery codes are cleared, and the audit trail says so.
- **An invitation link is shown once, on request,** and is recorded in the audit trail, like a password reset link.
- **IPv6 visitors are seen by their own address,** for sign-in limits and the audit trail. That applies on servers that have IPv6 of their own; others are unchanged.

## 0.8.234 (2026-10-24)
- **Everyone signs in once after this upgrade,** wallboard TVs included: sign each TV in again.
  - Signing in now gives each browser a random token. Restoring a backup or rolling back an upgrade can no longer leave a browser signed in as someone else.
- **Notifications on Firefox:** when Firefox gives a device a new push address, the device's person is emailed. Only Firefox's own push service is accepted for this.
- **What's shown once stays shown once.** Recovery codes, a new API token, the setup key and a password reset link don't come back when you go Back.
- **Break-glass sign-in emails** give the time of the sign-in.

## 0.8.233 (2026-10-24)
- **The guides cover two-factor authentication:**
  - setting it up, the code and recovery codes;
  - remembered devices, moving it to a new phone, and turning it off;
  - an admin's reset and `erlangly two-factor reset`;
  - Settings → Sign-in, and the emails that always come.
- **Installing and getting started** now set up the first admin's two-factor authentication before choosing a license, as the app does.

## 0.8.232 (2026-10-24)
- **Two-step sign-in is now called two-factor authentication,** everywhere you read it: Settings → Sign-in, the sign-in pages, Your account, the emails and the audit trail.
- **The server command is `erlangly two-factor`,** listing who uses it, and `erlangly two-factor reset EMAIL` to reset someone's.

## 0.8.231 (2026-10-24)
- **Only an admin who types a code from their own app, or the server, can reset someone's two-factor authentication.**
  - An admin signed in with SSO is shown how to get it done instead.
  - A reset also turns off the person's API tokens and AI assistants, and the emails say which.
- **Showing someone's password reset link is in the audit trail.**
  - The link appears once, on that person's page only.
  - It isn't offered for people who sign in with SSO, nor for your own account.
- **Invitation and password reset links stop working when an admin changes the person's email address.** The old address is told about the change, unless the person never signed in.
- **Asking less of two-factor authentication in Settings → Sign-in takes your own code, and the other admins are emailed.** That covers everyone back to admins only, or remembering devices longer.
- **"Don't ask for a code on this device" isn't offered after a recovery code.**
- **Wrong passwords typed in Your account go in the audit trail,** and count with sign-in's tries.
- **A wallboard TV whose session is turned away reloads to the sign-in pages,** rather than showing old numbers.
- **Remembered devices get a new token each time they're recognized.** Address limits count IPv6 visitors by network.

## 0.8.230 (2026-10-24)
- **A browser's notifications follow whoever signs in on it.**
  - If your session ran out and you sign in again, your device carries on, and signing out turns it off. It's no longer listed twice when you turn notifications on again.
  - On a computer people share under one account, the last person's notifications stop there when someone else signs in.
- **Signing out also clears the notifications a device is still showing.**

## 0.8.229 (2026-10-24)
- **An admin can reset someone's two-factor authentication** when they've lost their phone and their recovery codes. It's on the person's page, and the admin confirms with their own code.
  - It clears the key, the recovery codes and any remembered devices, and signs the person out everywhere. Their notifications stop on every device.
  - The person and the other admins are emailed.
  - At their next sign-in, someone who must use two-factor authentication sets it up again.
- **From the server, `erlangly two-factor reset EMAIL`** does the same, for the last admin, or when no admin can help. `erlangly two-factor` lists who uses two-factor authentication, and who must but hasn't set it up.
- **Your account shows two-factor authentication's state at a glance,** a green "On" or a red "Off". The button reads "Manage two-factor authentication" once it's on.

## 0.8.228 (2026-10-24)
- **The morning summary's "Decide them on Requests" marks your "requests are waiting" notification read,** as the Right away email's button does.
- **Tapping ✕ on a notification that has just gone** opens your Notifications page saying "That's no longer there.", instead of an error page.
- **"That's no longer there." shows in the calm blue banner,** not the green one, since nothing was done.
- **Going Back to a page no longer shows its message again,** such as "Saved." or "That's no longer there.".

## 0.8.227 (2026-10-24)
- **Two-factor authentication can be asked of everyone.**
  - Settings → Sign-in has a Two-factor authentication card: admins always, or everyone who signs in with an Erlangly password.
  - Someone who must, and hasn't set it up, does it at their next page.
- **A device of your own can skip the code for a while,** for 7, 30 or 90 days, or never. It's 30 by default, set in Settings → Sign-in.
  - Tick "Don't ask for a code on this device" on the code page. The password is still needed.
  - Your account lists these devices, with Forget.
- **Changes to two-factor authentication are emailed and need your password.**
  - You're emailed when it's set up, moved or turned off on your account.
  - Moving it or turning it off takes your password as well as a code.
  - Setting it up asks for your password before it shows the key.
- **Wrong codes go in the audit trail,** and using up the tries is emailed.
- **Notifications stay on through two-factor authentication.**
  - Going back from the code page, or setting up or moving two-factor authentication, no longer turns notifications off on the device you're using.
  - That device is no longer listed twice under Your devices.
  - Setting it up or moving it turns notifications off on your other devices, as a new password does.
- **A notification that's gone opens your Notifications page** with "That's no longer there." instead of an error. That covers a swap that expired or a request already decided, whether you tap it on your phone or follow it from an email.
- **The "requests are waiting on you" email's button marks that notification read,** so the next new request emails you again.
- **Resting the pointer on a notification no longer marks it read.**

## 0.8.226 (2026-10-24)
- **Staff have one "requests waiting on you" notification that keeps itself up to date.**
  - It says how many requests are waiting and from whom ("Time off: Priya, Sam. Swap: Ana and Lee."), and opens Requests.
  - A new request makes it new again, decisions update it quietly, and it goes once nothing's waiting.
  - You can have it come to your devices, or emailed right away. By default it's in the morning email.
- **The morning email becomes the morning summary,** at 07:00 in each person's own time zone.
  - It lists what's waiting on you, plus what's new and unread since yesterday morning in the groups you chose to have summarized.
  - Agents can choose it for their schedule, swaps and time off.
  - Nothing is sent on a morning with nothing to say.
- **Swaps:** answering one at the moment it expires, or as someone else answers it, changes nothing and says where the swap stands.

## 0.8.225 (2026-10-24)
0.8.224 wasn't released. Its checks couldn't start because of a leftover lock on the build machine, not because of a problem in Erlangly itself. Everything listed under it comes in 0.8.225.

## 0.8.224 (2026-10-24)
- **Two-factor authentication for admins.** An admin who signs in with a password also enters a code from an authenticator app, such as Google Authenticator, Microsoft Authenticator, 1Password, Bitwarden or Authy.
  - At their next page, Erlangly asks them to set it up and shows recovery codes to keep.
  - Anyone else who signs in with a password can turn it on under Your account.
  - People who sign in with single sign-on aren't affected.
- **Security.** Sign-in codes, recovery codes and authenticator keys are never in the exports.

## 0.8.223 (2026-10-24)
- **Agents are told about their swaps:** when a colleague says no, when the person who asked cancels, and when a swap expires. Answering a swap clears its "would like to swap" notification.
- **Agents are told when what they reported is approved or declined** by someone else, and when a supervisor enters time off or records an exception for them.
- **These follow each person's Notification settings.** By default they're emailed as they happen, like the others.
- **Admins hear "Erlangly needs looking at" on their Notifications page and devices too,** even before email is set up. It says only how many things need looking at; the details are on Settings → System.
- **Fixed days off read in words** in the audit trail, and on the draft: "1 person with a fixed day off, picked in this draft".

## 0.8.222 (2026-10-24)
- **One fixed day off a week.** A line of business, or a pattern set, can keep each person's days off to one fixed weekday.
  - Generation never plans that day.
  - A planner can set the day on a person's page, or with a `fixed_day_off` column in a people import. Where nobody has, generation picks the day that costs the least coverage, and keeps it once the draft is used.
  - Days off together go next to the fixed day.
  - The draft says how many people have a fixed day off, and names anyone it leaves short of their contract's days.

## 0.8.221 (2026-10-24)
- **Choose what Erlangly tells you, under Your account → Notification settings.**
  - For your schedule, swaps and time off, choose whether each comes to your devices and by email.
  - Supervisors choose whether the morning email about waiting requests comes.
  - Each device has **Send a test**.
  - The page says plainly whether notifications are on for the device you're using, and if not, why.
  - Every notification email links to the page.
- **After you turn on notifications on a device, Erlangly offers once to stop the emails** about your shifts, swaps and time off. They'll still come to your devices and your Notifications page.
- **The Notifications page shows what's new for you first,** above what you've already seen. ✕ marks one as read without opening it.
- **People made inactive, and people who have left, no longer get emails** about shifts, swaps or time off.
- **Start times close together, refined.**
  - A draft taking over in the middle of a week counts the shifts the schedule keeps that week, so the limit holds across the whole week.
  - Starts are measured round the clock, so 23:30 and 00:30 are an hour apart.
  - A day planned again inside the limit is weighed again against the person's other days.

## 0.8.220 (2026-10-23)
- **Start times close together.**
  - A line of business, or a pattern set, can say "Start times in a week vary by at most _ hours". Generation keeps each person's starts within that window, on their own clock.
  - A day whose best shift starts outside the window is planned again inside it, rather than dropped.
  - A pattern set's limit replaces the person's lines' while they have it. Otherwise the smallest of their lines' limits applies.
  - The draft names anyone the limit left short of their contract's hours.

## 0.8.219 (2026-10-23)
- **Approved overtime counts in the labor checks.**
  - Overtime next to a shift counts with it: in its hours, in the stretch since the last break, and in the rest after it.
  - Overtime on its own, as on a day off, counts by itself.
- **Overtime still to come is checked when it's recorded, approved or changed.**
  - A rule that blocks refuses it, and warnings ask you to choose **Approve anyway**.
  - An agent's own overtime that would add an issue waits for a supervisor.
- **A shift under approved time off is left out of the checks.** Time off over part of a shift comes off its hours.
- **Removing a shift is checked like any other change.** The checks also look as far either side of a schedule as your longest days-in-a-row rule reaches.
- **Generation looks at the shifts people already have.**
  - A period's last week keeps days in a row within the limit, counting into the next period.
  - A weekly cap counts the hours worked elsewhere that week.
  - A draft taking over in the middle of a week starts nobody during a shift the schedule keeps, or within the rest after it.
- **Break rules see back-to-back shifts as one stretch of work,** so splitting a shift in two no longer escapes a meal rule.
- **Rule packs can now say three new things,** and Settings → Labor rules shows them:
  - rest is owed only between working days;
  - rest is owed only between a day shift and a night shift, as in Panama;
  - overtime leaves breaks out.

## 0.8.218 (2026-10-23)
- **Labor rules: the review's first round of rule packs.** Each rule and holiday links to its official text under Settings → Labor rules.
  - **United States (2026.10.5):**
    - Alaska's daily overtime past 8 hours, which makes 32 states.
    - The seventh day in a row in California and Massachusetts, and the shortest shift in Rhode Island (3 hours) and New Hampshire (2 hours), all as warnings.
  - **Canada (2026.10.5):**
    - Days in a row warn under federal law and in Ontario and Manitoba.
    - Five hours of work without a meal warns under federal law and in Saskatchewan.
    - British Columbia's shortest shift is 2 hours, and Prince Edward Island's overtime starts past 44 hours.
    - New Year's Day or Christmas on a weekend is listed on its date and on the next weekday in Ontario, British Columbia, Quebec, Alberta and Prince Edward Island.
  - **Jamaica (2026.10.2):** overtime past 40 hours a week, as the minimum wage law sets it. The daily and rest limits the law doesn't set are gone.
  - **Panama (2026.10.2):** more than 3 hours of overtime a day blocks publishing, and more than 9 a week warns. A holiday on a Sunday is listed with its Monday.
  - **India (2026.10.2):**
    - Uttar Pradesh follows its new rules: overtime past 8 hours a day or 48 a week, and at most 10 hours a day.
    - Holi 2026 in Uttar Pradesh is on March 4.
    - West Bengal allows an 11-hour day.
  - **Barbados, Guyana, Kenya and the Philippines (2026.10.2):** official sources, and corrected citations.
- **Installing these packs checks the changes you've made to their rules again,** as 0.8.217 describes. Settings → Labor rules says what each update did.
- **A change you made to a labor rule follows the pack's warn-or-block setting where you didn't change it,** as it already follows the numbers you didn't change. Only a setting you changed is kept.
- **Renewing Updates when a rule pack's file is damaged** saves the key, installs the other packs, and says which one wasn't installed. You used to get an error page instead.
- **Settings → Labor rules** says "Turned off here (by …)" without the word "disabled". In a country Erlangly has no rules for, it says so.
- **Security.** Erlangly now runs on Ruby 4.0.9. It fixes bugs in Ruby's regular expression engine that GitLab found could be used to run code on its servers (CVE-2026-89078, CVE-2026-93577, CVE-2026-97229 and CVE-2026-110264).

## 0.8.217 (2026-10-23)
- **The labor checks count breaks, rest and clock changes right.**
  - A late second meal is found even after an unpaid first one, under California's, Massachusetts' and India's rules.
  - A lunch entered twice counts once, and rest runs from the latest shift end.
  - The nights the clocks change count as long as they really are.
  - Issues read in hours and minutes, such as "Only 7 h 59 min rest…" or "A shift with 11 h of work needs 2 meal breaks of 30 minutes, and has 1: the second is due by 10 h".
- **An error inside the checks no longer lets a change through unchecked.** The change is refused, and generation stops at once and says why.
- **A change to a labor rule keeps only the numbers you changed,** and follows the rule pack's updates for the rest.
  - When an update touches a rule changed here, Settings → Labor rules says what it did, until an admin dismisses the notice.
  - A number you'd set looser takes the pack's, if the update changed it.
  - A rule the pack drops stays as you changed it, until an admin dismisses it.
- **In Canada and the US, Start here asks you to choose your labor rules** while the organization is on federal law.
- **Where no labor rules apply,** as in Mexico, Colombia, the Dominican Republic or the Bahamas, setup and the checks say so.
- **Changing a person's or a site's labor rules can carry a reason,** which the audit trail keeps. A site checked against another country's rules says so.
- **Renewing Updates on a pay-once license installs the rule packs held back** while Updates had ended, right away.
- **A swap's labor issues name whose they are and the day,** and a refused swap names the line of business.
- **People imports take a `labor_rules` column.** The guides and erlangly.com now say only what the checks do.
- **Security.** Rails's HTML sanitizer now uses crass 1.0.8, which fixes a way bad URLs could get CSS past it (GHSA-pq4g-8rxf-4g29).

## 0.8.216 (2026-10-23)
- **Divali 2026 is in Trinidad and Tobago's holidays:** Monday, November 9, as Legal Notice 832 of 2026 proclaims it. It comes in Trinidad and Tobago's rule pack 2026.10.2, where each rule and holiday also links to its official text under Settings → Labor rules.

## 0.8.215 (2026-10-23)
0.8.214 wasn't released: its own check was cancelled by a later change to the website, not by a problem in Erlangly itself. Everything listed under it comes in 0.8.215.

## 0.8.214 (2026-10-23)
- **A change to a labor rule is checked before it's saved.** A number the checks can't use, such as a blank, a negative, more than a day or a week holds, or 0 where it doesn't mean "none", is refused with what to enter. So a change can no longer stop the checks or switch a rule off by accident. Upgrading repairs changes saved before, and the audit trail records each repair.
- **One person's labor-rule issue no longer hides another's** in edits, swaps and takeovers. **Making an issue worse counts as new:** less rest than before asks again, or is refused where the rule blocks.
- **A change is checked against the schedules either side, any client's.** That covers rest before next week's first shift, a run of days into next week, and weeks that cross the edge. Those schedules' labor rules are brought up to date afterwards.
- **Nobody can be put on two overlapping shifts,** whether by a hand edit in a draft for some lines of business or people, by using or adding a draft, or by a takeover or a swap. The refusal names everyone affected and both shifts.
- **A swap approves itself only when it adds no labor-law warning or violation for either person.** That includes an issue a shift already had, since it's new for whoever takes it.
- **Settings → Labor rules links each rule's citation and each holiday to its official text,** where the rule pack names one. A new **All** view shows every jurisdiction's rules and holidays, read-only where nobody uses them.
- The audit trail's **Open the labor rule** works for changes made here, and the issues table's **Open** goes to the shift in its own schedule.

## 0.8.213 (2026-10-23)
- **A shift's page says what the shift is while a change to it is refused or waits to be confirmed,** instead of showing the times, line of business or reason just typed as if they were saved. The form keeps what was typed, to fix or confirm. A break's or activity's own page does the same.

## 0.8.212 (2026-10-22)
- **"The Philippines" and "the United States" in sentences:** adding or removing a holiday, a holiday already on that day, and saving a labor rule now say "a holiday in the Philippines" and "for the United States (federal)".
- **Settings → Labor rules says what a change does:** a rule set to warn says "Warns here instead of blocking publishing", rather than repeating its unchanged hours, and a change that alters nothing shown says "Changed here".

## 0.8.211 (2026-10-22)
- **Ontario's 8 hours of rest between shifts is owed only when the two shifts come to more than 13 hours of work,** as the Employment Standards Act sets it (s.18(3); Canada rule pack 2026.10.4). Schedules with less rest between two shorter shifts no longer stop at publishing. If you'd changed Ontario's rule under Settings → Labor rules, your change stays as it was.

## 0.8.210 (2026-10-22)
0.8.209 wasn't released: its own check failed on a test, not on Erlangly itself. Everything listed under it comes in 0.8.210.

## 0.8.209 (2026-10-22)
- **An exception keeps the time zone it was recorded against,** so the Exceptions list, its page and its change form show it as it was typed, also for people who work lines in different time zones. Times typed in the agent's own zone still show beneath it, as "their time".
- **"In their own time zone" stays ticked** however quickly you pick a person or change the day.

## 0.8.208 (2026-10-22)
- **The exception form's time zone note updates as soon as you pick a person,** and a tick in "in their own time zone" no longer comes undone when it does.
- **An exception's time in the agent's own zone reads "their time"** and names its day when that falls on another. The morning email puts it and "counted already" in one set of parentheses.

## 0.8.207 (2026-10-22)
- **A supervisor's exception form names the time zone for the person and day picked,** as you pick them, and keeps "in their own time zone" ticked as you change them.
- **An exception needs both its times, or Whole shift:** leaving one out is refused, instead of making a 24-hour exception.
- **Exceptions that run a day or more show their end day,** including over the night the clocks change.
- **The morning email gives an exception's time in the agent's own zone too,** where it differs from the schedule's.

## 0.8.206 (2026-10-22)
- **Supervisors and planners type an exception's times as the schedule shows them:** in the time zone of the agent's line of business that day, or in the agent's own zone if they tick the box for it. Where the two zones differ, the Exceptions list and an exception's page show both times. An agent's own form is unchanged.
- The morning email about waiting requests gives exception times as the Exceptions list does.

## 0.8.205 (2026-10-22)
0.8.204 wasn't released: a browser test failed on the release's own check, not Erlangly itself. Everything listed under it comes in 0.8.205.

## 0.8.204 (2026-10-22)
- **Erlangly is in US English.** Screens, emails, notifications, the `erlangly` command and the guides say labor, organization, center, license and canceled, and dates put the month first ("Mon, Nov 3"). Settings → Labour rules is now **Settings → Labor rules**, Organisation is **Organization**, and Licence is **License**. Laws and holidays keep their own names, such as Canada's Labour Day and India's Labour Codes.
- The labor rules guide is now at erlangly.com/docs/labor-rules; its old address leads there.
- The people import takes "labor law" and "labor rules" columns, as well as the old "labour" ones.

## 0.8.203 (2026-10-22)
- **Leaving a day out of Volume history keeps you on that day,** instead of going back to the week.
- **The hour that comes twice when the clocks go back is marked** in Volume history's and a forecast's day tables, with each one's time zone (01:00 ADT, then 01:00 AST).
- **The forecast and history charts are readable on a phone:** larger labels, every few hours or each week's first day.

## 0.8.202 (2026-10-22)
- **Volume history shows what came in.** Pick some days to see their contacts as one chart, starting on the last week anything came in, or open a single day for its intervals, contacts and handle time, and leave it out of forecasts in one click. The banner about days with too few contacts links to each of them.

## 0.8.201 (2026-10-22)
- **A shift's activities are only planned ones.** Adding an exception, such as Overtime or Sick, to a shift in a draft or a schedule is refused, with a pointer to record it under Exceptions instead, where overtime can run before or after the shift. Exceptions already on a shift keep their type and can still be edited.

## 0.8.200 (2026-10-22)
- **Forecasts leave out history that didn't fully come in.** A day with under a tenth of the contacts its weekday usually has is marked *Too few contacts* on the volume history page and isn't used: older weeks stand in for it, and the forecast names the day. If a day's volumes are incomplete, import them again.
- **The forecast chart keeps every day its width.** A day with no contacts shows as an empty day, instead of the days around it closing up over it.

## 0.8.199 (2026-10-22)
- **13 more US states in the labour rules** (United States rule pack 2026.10.4): Connecticut, Delaware, Kentucky, Maine, Nevada, New Hampshire, North Dakota, Oregon, Rhode Island, Tennessee and West Virginia, with their own meal and rest break rules, and Nebraska and Vermont, whose laws set nothing to check for an office. Nevada also warns of daily overtime past 8 hours, which its law sets only for people paid under 1.5 times its minimum wage: an admin can turn it off under Settings → Labour rules. Connecticut warns of a seventh day in a row. Every state with a meal or rest break law of its own is now in the pack, and every rule warns.
- The labour rules guide lists each new state's rules, and what isn't checked: when in the shift a meal falls in Oregon, Connecticut, Delaware, Kentucky and Tennessee, and where small crews or a written agreement mean the law doesn't apply.

## 0.8.198 (2026-10-22)
- **Ontario overtime is counted by the week only, past 44 hours,** as the Employment Standards Act sets it (Canada rule pack 2026.10.3). Ontario shifts over 8 hours no longer warn of daily overtime. If you'd already changed Ontario's overtime rule under Settings → Labour rules, your change keeps the old 8 hours a day until you edit or remove it.
- The labour rules guide says what isn't checked for Ontario: averaging agreements, and the limits on hours of work a day and a week.

## 0.8.197 (2026-10-21)
0.8.196 wasn't released: its image didn't build. Everything listed under it comes in 0.8.197, and also:
- **Labour-rule issues read on the schedule's clock.** Someone working in another time zone from the schedule now has their issues dated and timed as the grid shows their shifts, and shifts on a period's first and last days are checked for them too.
- **The United States' rule pack gives every state the federal holidays** (2026.10.3), as days many people have off, which forecasts leave out of their history. Federal law doesn't make private employers give them.
- The guides say when a supervisor's activity is checked against labour rules.

## 0.8.196 (2026-10-21)
- **Notifications.** A bell beside your name shows what's new, live, with a Notifications page listing it: your schedule published, changed or withdrawn, swaps asked and decided, time off decided or cancelled. Emails still go as before.
- **Notifications on your phone or computer.** Turn them on from My schedule or Your account. Erlangly can now be installed from the browser; on an iPhone it needs adding to the Home Screen first (iOS 16.4 or later). A lock screen shows only what happened, with your own dates, times and activities and a colleague's first name. Pushes travel encrypted through Apple's, Google's, Mozilla's or Microsoft's push service, which can't read them. An admin can turn them off under Settings → Notifications, which also lists the hosts your firewall must allow.
- **A tab left in the background for 5 minutes lets go of its live connection,** and catches up the moment you look at it again, unless you were in the middle of typing.
- **Forms say what to fix instead of coming back blank:** time off that ends before it starts, a schedule shift over 16 hours or with nobody chosen, a connection named too like another, and a labour rule loosened without a reason, which also keeps what you typed.
- Booking an activity that can't be saved now says why, instead of failing with an error page.

## 0.8.195 (2026-10-21)
- **Each kind of exception can count the moment an agent reports it** (Settings → Exceptions), instead of waiting for approval. It still shows on Waiting, marked Counted, for a supervisor to note, change or remove. New installs count sickness this way; upgraded installs keep everything waiting until you choose.
- **Evening out breaks** now leaves a break where it is if moving it would add a labour-law warning, as well as one that blocks publishing.
- **A person's page shows their labour rules,** and whether they come from their site or the default. The people import has an optional labour rules column, by name or code.
- Canada's and the United States' federal labour rules are named without repeating the country.

## 0.8.194 (2026-10-21)
- **Security.** Erlangly's built-in web front (Thruster) is rebuilt with Go 1.27.3, which fixes CVE-2026-111943 in Go's certificate checks. Two new findings in the bundled Litestream (CVE-2026-111943 and CVE-2026-63209) don't reach how Erlangly uses it, and wait for Litestream's next release.
- **A software bill of materials with every release** (from 0.8.193, which wasn't released): an SBOM for each image, in CycloneDX format, on get.erlangly.com beside the installer.

## 0.8.193 (2026-10-21)
- **A software bill of materials with every release.** Each release now comes with an SBOM for each image, in CycloneDX format: every Debian package, Ruby gem, Go module and Rust crate inside Erlangly, with its version and licence, so your security team can check it against new vulnerabilities themselves. They're on get.erlangly.com beside the installer, listed in SHA256SUMS.

## 0.8.192 (2026-10-20)
- **Labour rules for Kenya.** A new rule pack follows the Regulation of Wages (General) Order and the Employment Act: overtime past 52 hours a week (60 for night work), the two-week overtime limit, and a rest day in every seven, all as warnings. It has Kenya's public holidays, with a holiday on a Sunday moving to the Monday, and 2026's Eids as gazetted. Choose it under Settings → Organisation or on a site; for people who work nights, choose Kenya's "Night work" as their labour rules.

## 0.8.191 (2026-10-20)
- **Limit planners and supervisors to their own clients.** On an install that serves several clients, an admin can choose which clients each planner and supervisor sees, under Settings → Users → the person → Clients this person sees. Everyone starts on All clients, so nothing changes until an admin limits someone.
- **What a limited user sees.** Only their clients' schedules, forecasts, people, requests, wallboard, Intraday, adherence, imports and downloads, and the same through the API and connected AI assistants. Anything of another client answers as if it didn't exist, and nothing names it. Someone limited to one client sees no client names at all.
- **People who work for two clients.** Both clients' staff see them. Their shifts for the other client show as an unnamed "Another client" block, and their contract, availability and other person-wide details can only be changed by a planner who sees all their clients. Any supervisor who sees them can still decide their time off.
- **Shared settings.** Sites, teams, exception and time-off types, pattern sets, labour rules, holidays and wallboard alarms are shared by every client, so only admins and planners who see every client change them. A line's own settings stay with its client's planners.

## 0.8.190 (2026-10-20)
- **More of Canada and the US.** The Canada pack now checks every province: daily and weekly overtime, the shortest shift, rest between shifts and days in a row where the province sets them, and meal breaks. Manitoba, Saskatchewan, Nova Scotia, New Brunswick, and Newfoundland and Labrador get their public holidays. The US pack adds six states' rules. The labour rules page has a table for each.
- **Upgrading keeps working when a rule pack drops a rule you changed.** If an admin had loosened or tightened a rule that a newer pack no longer has, installing the pack used to fail. The change now goes with the rule, and the audit trail keeps both.

## 0.8.189 (2026-10-20)
- **Groundwork for limiting planners and supervisors to their own clients.** Nothing changes yet for anyone: an admin can't limit a user until the work is finished in a later release.

## 0.8.188 (2026-10-20)
- **Labour rules for India.** A new rule pack covers the Labour Codes (OSH Code) by default, plus eight states where contact centres work: Delhi, Haryana, Karnataka, Maharashtra, Tamil Nadu, Telangana, Uttar Pradesh and West Bengal. It checks each state's daily and weekly hours, its rest interval and its weekly rest, and has each state's public holidays for shops and establishments. Every rule warns; none blocks. Choose it under Settings → Organisation or on a site.

## 0.8.187 (2026-10-20)
- **A shift stays on its schedule's client.** Adding or moving a shift by hand onto a line of business that belongs to a different client than the schedule's is refused, with a message naming both.
- **The API asks which client when a line's code is shared.** When two clients each have a line with the same code, `lob=CODE` now answers 422 and names them, rather than picking one. Add `client=` (the client's code or ID), or use the line's ID. Codes only one client has work as before, and the AI assistant tools take `client` too.
- **Volumes sent with a personal token are in the audit trail**, under the person whose token it is.

## 0.8.186 (2026-10-20)
- **Weekly FTE over several days.** Hours short and over across several days now show as full-time people's worth: the hours divided by the hours in an FTE week for each 7 days, so a week's 75 hours short reads "2 FTE". A single day still divides by the hours in an FTE day. Set Hours in an FTE week under Settings → Organisation (37.5 to start with; one to seven times the hours in an FTE day). "FTE days" are gone.

## 0.8.185 (2026-10-20)
- **Agents to keep spare, per line.** When supervisors book an activity, each line of business keeps the number of agents spare on the phone that its planners set, from 0 to 20. It's 1 for every line until you change it, as before.
- **Hours short and over, also in FTE.** The schedule's Short and Over notes and Intraday's Short and Over row add the figure in FTE: "3 FTE" for a day, "10 FTE days" over several. Set the hours in an FTE day under Settings → Organisation (7.5 to start with).
- **An adherence grace period.** Under Settings → Organisation, choose 0 to 10 minutes. For that long after each change in the schedule, a state that suits what came before still counts as adherent, and at a shift's start any state counts, for a late login. The wallboard follows it. It's 0 to start with, which scores exactly as before.

## 0.8.184 (2026-10-19)
- **Swaps leave training alone.** A shift with training, a meeting or any other activity besides breaks can't be swapped: it isn't offered, and if something is booked on it after the swap was asked, accepting or approving the swap says why and stops. Breaks and lunches always go with their shift when a swap is made, including ones moved by hand, which used to be deleted.
- **Voluntary time off shows its coverage.** A waiting VTO opens a page with "Coverage if approved", as time off does, before you approve it. Sick, absent and late calls still approve in one click.
- **Choose who decides requests.** In Settings → Organisation, for time off, swaps and exceptions agents report: any supervisor or planner (as before), the person's team lead or a planner, or planners only. The waiting lists, counts and morning email follow it, and a refusal says who decides.
- **Swap rules.** In Settings → Organisation: how many days apart two swapped shifts can be (3 as before), how many hours before the earlier shift swaps close (0 as before), and whether a swap that passes every check approves itself when it's accepted (off as before). A swap that approved itself says so in the audit trail.

## 0.8.183 (2026-10-19)
- **Intraday's expected service level is right when you plan in 30-minute intervals.** It counted only the first quarter hour of agents' time in each 30-minute interval, about halving the agents behind the figure (64% shown where the agents on shift would reach about 100%). Both quarter hours now count.

## 0.8.182 (2026-10-19)
- **Forms keep a choice that's switched off.** Saving a person, team, line of business, shift, break, exception, break rule or ACD queue used to quietly change a site, team, lead, client, line or activity that had been switched off, because the form didn't offer it. It's now offered, marked "(switched off)" ("(deactivated)" for a lead), and stays unless you pick another. A shift pattern keeps the lines it's on that are switched off.
- **A forecast override is in the audit trail.** Overriding or removing an override on a forecast's intervals writes one entry: the intervals, each figure from → to, and the note.

## 0.8.181 (2026-10-19)
- **The audit trail records more settings.** Changes to activity and exception types, time-off types, ACD state mappings, a forecast's special days, the days left out of a line's history, which shift patterns a line uses, the patterns in a pattern set, a shift pattern's break and activity rules, and saved wallboard views are now recorded, with plain-language lines on the audit page.
- **Built-in types and ACD codes don't fill the audit trail.** A new install's built-in activity and time-off types, and the ACD codes Erlangly maps by itself, go in without a line each. An ACD that sends a blank state code no longer stops a connection being made.

## 0.8.180 (2026-10-19)
- **The audit trail, in Erlangly.** Admins can read it in Settings → Audit trail. Newest first, every entry says what was done in plain words, when, by whom, and whether it came through an AI assistant or a personal token. Open an entry to see each field before and after, and the reason if one was given. You can filter by person, by how the change was made, by kind of record and by date. The export still has everything.
- **A site's seats are for your reference.** The Seats field on a site now says schedules don't check it. It used to say they'd warn when more people were on shift than there were seats.

## 0.8.179 (2026-10-19)
- **Removals are in the audit trail.** Removing a shift, a break or anything else Erlangly records now leaves an entry: what was removed, who removed it, when, and on a published schedule, the reason they gave. Before, a removal left no trace. Things removed along with something bigger, like the shifts of a deleted schedule, are covered by that one entry.
- **Less personal data in the audit trail.** It records that a sign-in was linked to an SSO account without keeping the account's ID, and it leaves out an ACD connection's diagnostics.

## 0.8.178 (2026-10-18)
- **AI assistants show Erlangly's icon.** ChatGPT and Claude showed a broken icon, or Rails' default one, for an Erlangly connection. Erlangly now serves its icon at the usual addresses and names it when an assistant connects.
- **Two service targets for the same day: the one entered last counts**, for a line, a client or the organisation, everywhere targets are used (staffing, Intraday, forecasts, the ACD pulls). The line page marks the older one "Replaced by the one below". Shrinkage rates for the same category and day follow the same rule.
- **Removing a service target says what applies instead**, from its day: the line's other target, the client's, the organisation's or the default. It used to always say the organisation's. The line page also shows a client's name as entered.

## 0.8.177 (2026-10-18)
- **Intraday opens faster over a month.** The month view reads every line's service targets in one go instead of once a day per line: about a third of the database work, the same numbers.

## 0.8.176 (2026-10-18)
- **AI assistants can use the newest MCP version.** Erlangly now speaks MCP 2026-07-28 (which claude.ai asks for first) alongside 2025-11-25 and earlier, so an assistant no longer has to fall back to an older version when it connects. Assistants already connected keep working as before.

## 0.8.175 (2026-10-18)
- **Connecting Claude works on more servers.** When an AI app connects, Erlangly reads the app's own description from each of its addresses in turn, IPv4 first, so a server with an IPv6 address but no IPv6 route (as Tailscale gives every machine) no longer fails with "couldn't read the app's document". Every address must be public, and why a fetch failed now goes in the log.
- **The audit trail says what made a change.** A change made through the API or by a connected AI assistant now says so in the audit export: the assistant's name, or the personal token's, and whether an assistant made it over MCP.

## 0.8.174 (2026-10-18)
- **Connecting an assistant right after signing in works.** If Erlangly asked you to sign in with your password while you connected ChatGPT or Claude, pressing Allow did nothing; now it takes you back to the assistant, connected.
- **Where you are stays out of Erlangly's log.** ChatGPT sends the city, region and country of the person asking with every request; Erlangly's log no longer writes them down.

## 0.8.173 (2026-10-18)
- **Test copies made safely.** `sudo erlangly restore --copy <backup>` makes a test copy from a backup of your live install: the copy gets its own identity, takes off the licence, switches its ACD connections off and sends no email until you give it its own address, then asks for your test licence's key. A plain restore stays as it is, for moving to a new server. Pasting a test licence's key on the live install is refused.
- **What the free plan asks for.** Activating the free plan asks for your organisation's name, a work email and your country (a personal address is set up by hand: write to us). Installs from before 0.8.165 get 30 days' notice, then nobody can use Erlangly until an admin activates it.
- **Clearer warnings before a trial or test licence ends:** admins see that the install will ask for a licence, and the health check warns a week ahead.
- **Removing a key when the store can't be reached:** the activation screen offers codes to activate or remove it, for a browser with no internet.
- **An ended trial's key is refused before it goes to the store**, and a rollback across 0.8.165 keeps the install's id.
- **The licence agreement is dated October 18, 2026:** a revoked paid key leaves its install on the free plan; a revoked free, trial or test key stops working, and the install asks to be activated again.

## 0.8.172 (2026-10-17)
- **One more revoked licence key.** This release lists a key the store has revoked since 0.8.170, so it stops working on installs from this release, which carry on under the free plan (the licence agreement, section 1).
- **AI assistants describe approved time off correctly.** When Claude or another assistant approves time off, Erlangly now tells it what that does: the person's shifts stay, with the time off shown over them, so there's nothing to clear; they stop counting toward coverage while it lasts, and on a published schedule what's needed falls too, within the line's planned shrinkage. Before, assistants could tell you to cover or clear the shift.

## 0.8.170 (2026-10-17)
- **Licence activation is here.** This is the first public release with it (0.8.165 to 0.8.169 brought it in): every install runs on a licence activated for it, once, through your browser, and your server still never contacts us. A new install asks for its licence right after setup: the free plan, a 30-day trial or a key. Installs from before get 30 days' notice on every page for admins, then ask to be activated. erlangly.com/docs/licence says how it works, moving to another server included.
- **The licence agreement is dated October 17, 2026.** It now says how activation works and what it sends us (§1 and §3), and that if our store ever closes for good, we'll publish a version that runs without activation.

## 0.8.169 (2026-10-17)
- **Setting up says what comes next.** First-run setup says a licence comes after your organisation and admin account, and goes straight to the activation screen. The installer's last lines say the same.
- **Plainer licence messages.** A test copy at its 5 sign-ins says so ("A test copy lets 5 people sign in: it's for trying upgrades and training"), and people on the free plan are pointed to a paid licence rather than "a licence".

## 0.8.168 (2026-10-17)
- **Behind the scenes.** The release check no longer trips over the sample contact centre's own agent states when it runs while sample shifts are on.

## 0.8.167 (2026-10-17)
- **Backups don't trip over a write.** The nightly backup and the snapshot taken before each upgrade now wait a few seconds for a change being saved at that moment, instead of failing with "database is locked".

## 0.8.166 (2026-10-17)
- **Behind the scenes.** The release check says more when a step fails, and the image's security scan notes a new advisory in a library that Litestream (nightly backups) carries but never uses.

## 0.8.165 (2026-10-17)
- **Licences are activated.** Every install now runs on a licence activated for it, once: the free plan, a 30-day trial or a key you've bought. After setting up a new install, Erlangly asks you to choose one, and your browser takes it to store.erlangly.com and back; your server still never contacts us. With no internet where you are, you type a short code instead. A licence runs on one install at a time.
- **30 days' notice for installs that already exist.** An install from before this release keeps working as it is for 30 days, with a line for admins on every page saying when, then asks to be activated. ACD and volume feeds keep coming in meanwhile.
- **Moving to another server.** Settings → Licence → Remove the licence key frees it for another server, through the store; an install whose paid licence is removed carries on under the free plan.
- **Test copies.** Paying customers can get a test licence for an install they use to try upgrades or train people: it says "Test copy" on every page, printout and export and on the wallboard, lets 5 people sign in and emails only them.
- **Pay once covers the releases its Updates paid for.** A pay-once licence whose Updates ended before a release runs that release on the free plan; going back to an earlier release brings the licence back. Setting the server's clock back no longer keeps an ended licence working.

## 0.8.164 (2026-10-17)
- **Groundwork for licence activation.** Each release now carries its own release date inside Erlangly, and Erlangly can read the coming licence key format and activation codes. Nothing changes for installs yet: licence keys, trials and the free plan work as before.

## 0.8.163 (2026-10-17)
- **Upgrades check a pay-once licence even when Erlangly is stopped.** `erlangly upgrade` reads the licence's Updates date from the data itself when the app isn't answering, and `erlangly install` over existing data checks it too, so a release the licence doesn't cover isn't installed by mistake. A refusal names the newest release the licence covers. Free, yearly and trial installs upgrade as before, whether Erlangly is running or not.
- **No offers you can't take.** When the newest release came out after a pay-once licence's Updates ended, admins see that, and which releases they can still install, instead of "Erlangly X is available".

## 0.8.162 (2026-10-17)
- **The licensee shows where everyone sees it.** With a licence key in, "Licensed to" and the organisation on the licence now sit at the bottom of the sidebar on every page (at the bottom of the page on phones), at the top right of the wallboard's TV view, and in the header of printed schedules. Nothing shows on the free plan.

## 0.8.161 (2026-10-16)
- **Refunded licence keys stop working.** Each release now carries the list of licence keys the store has revoked, and a revoked key stops working on installs from the release that lists it: the install carries on under the free plan, as the licence agreement says (section 1). The store revokes a key when its purchase is refunded.

## 0.8.160 (2026-10-16)
- **Security.** Thruster, the web server in front of Erlangly, is now built with Go 1.27.2 and its fixed network library, which close three denial-of-service bugs in Go's HTTP and TLS code (CVE-2026-78667, CVE-2026-78669 and CVE-2026-97031).
- **Upgrades tidy up after themselves.** After a successful upgrade, `erlangly upgrade` keeps the new release and the previous one (for `erlangly rollback`), removes older Erlangly images, and says how much room that freed. Other images on the server are never touched.
- **One disk rule.** Settings → System and `erlangly upgrade` both need twice the size of Erlangly's databases free, and never less than 2 GB, and say so in the same words.
- **One at a time.** An upgrade, rollback, restore, backup or restart can't start while another is running: it stops straight away and says what's running.
- **Agents needed on big floors.** When the occupancy cap decides the number, the agents needed is now exactly the workload divided by the cap, instead of sometimes the next whole agent up. On the busiest intervals of big floors, the requirement can come out one or two agents lower once a draft is generated again.
- **"Even out breaks…" stays within the law.** Breaks it would move into a labour-rule violation stay where they were, and it says whose and why. That applies today under Belize's meal-break rule, and generation does the same wherever someone's law has a break rule that blocks publishing.
- The third-party notices offer the source of the image's GPL and LGPL packages on request, for three years after each release.

## 0.8.159 (2026-10-16)
- **Your licence counts a schedule period's busiest day.** Generating a schedule counts the most people who can work on any one day of the period, instead of everyone across it, and someone who has left stops counting from their leaving date. So replacing a leaver mid-period no longer stops you generating at full seats. When a period is over the licence, the message names its busiest day.
- **Security.** A password-reset or invitation link with a mistake in its address no longer writes its token to the log.
- The guides say how the labour rule packs are kept current: each is checked against its official sources every quarter, and any change ships in the next release.

## 0.8.158 (2026-10-16)
- **Remove the licence key.** Settings → Licence has a "Remove the licence key" button for admins, for after a refund or when you move the key to another install. Erlangly then runs on the free plan, for up to 25 active agents. It asks first, and the audit trail records it.
- When the saved licence key isn't valid, Settings → Licence now says so, instead of "No licence key yet".

## 0.8.157 (2026-10-16)
- **A draft says who a contract's daily limit leaves out.** When a contract's most hours a day rules out every shift a person's patterns could give them, the draft's warnings now name them, instead of leaving them out without a word.

## 0.8.156 (2026-10-16)
- **Generation keeps contract limits.** A generated schedule never puts someone past their contract's most hours a day (the lower of the contract's and the labour law's applies), and keeps their days off in a row together.
- **Shift imports take two more layouts.** Besides one row per shift, a shift import now reads the wide layout (a shift's start with its breaks and lunch beside it) and Calabrio's segments layout (one row per activity), telling them apart by their columns.
- **Changing a published schedule's breaks asks why.** Adding, changing or removing a break, lunch or other activity on a published schedule needs a reason, as changing a shift does, and it goes in the audit trail.
- **Forecast accuracy for the days you're looking at.** Pick a week or a day on a forecast and "How it did" shows that period's accuracy as well as the whole forecast's.
- **The guides match the software** on days in a row, a day wholly on time off, and shift swaps.
- **The licence agreement is updated** (16 October 2026): who counts as an active agent, revoking refunded, leaked or shared keys, the free plan's updates, sanctions, open-source parts, and notices, transfer and severability. It applies to copies from this version on.

## 0.8.155 (2026-10-16)
- **Erlangly's own icon.** Browser tabs, bookmarks and phones' home screens show Erlangly's E instead of a red dot.

## 0.8.154 (2026-10-15)
- **Even out breaks goes back to where you were.** After evening out breaks, or cancelling, you're back on the schedule's day or week and filters you came from.
- The release's own checks count only the agent states they send, not the sample's simulated ACD's, so they pass at any hour.

## 0.8.153 (2026-10-15)
- **A new install in the United States starts with federal labour law.** Setting up for the United States used to leave Labour rules at None, so nothing was checked and forecasts kept US public holidays in. It now starts with US federal law, as Canada starts with federal law; a site or person can be given a state. Installs already set up are unchanged: an admin can choose it under Settings → Organisation.

## 0.8.152 (2026-10-15)
- **Security:** the image's third-party notices list its Debian packages at the versions it has after their security fixes (curl, libcurl and liblzma), so the release's checks pass and it can be made public.

## 0.8.151 (2026-10-15)
- **The published schedule's coverage counts exceptions.** Approved exceptions count people off or on the phones, and people away on exceptions or time off approved since the schedule was generated use up the line's planned shrinkage first.

## 0.8.150 (2026-10-15)
- **Shift imports count against the licence.** A shift import is checked against the licence's agent limit, as generating a schedule is: over it, the preview says so and the import can't be applied.
- **"Your schedule changed" leaves out days already over.** A change to a day that's already over where the person is (a correction for payroll, say) isn't emailed; the email covers today and later.
- **No Beta badges on ACD connections.** Settings → Connections no longer marks the connectors as beta, as the website doesn't.
- **Security:** the image takes Debian's security fixes on every release, including curl's (CVE-2026-8286, CVE-2026-8927, CVE-2026-92392), which earlier images still had.

## 0.8.149 (2026-10-15)
- **Cancel someone's time off.** Supervisors and planners can cancel a person's waiting or approved time off. The person is emailed, and adherence is scored again for any part that's already past.
- **Change or remove a decided exception.** An approved or declined exception can be changed or removed, and adherence is scored again over the old and new times.
- **Line adherence on Intraday.** A line's service target can set a line adherence goal, and Intraday's Staffing tab shows how the line did against it.

## 0.8.148 (2026-10-15)
- **Activities by the clock can sit back to back.** A pattern that lays out the day by the clock (training until 11:00, a break at 11:00, training from 11:15) now gets its breaks and lunch: activities at set times may touch. An activity a generated shift has no room for is named in a warning on the draft, instead of being left out without a word.

## 0.8.147 (2026-10-15)
- **Overrides and special days on the client's agents.** A forecast that staffs to the agents the client asks for now takes a planner's overrides and special days (closed, or scaled up or down), as a forecast of contacts does. Its download gains "Agents before override" as the last column.

## 0.8.146 (2026-10-15)
- **Scheduling an activity starts blank.** "Schedule an activity…" now starts with no activity chosen and 15 minutes, and looks for times only when you press Find times.

## 0.8.145 (2026-10-15)
- **Approved exceptions on the schedule.** The published schedule's day and week now draw approved exceptions over each person's row, as they do time off, so you can see who was off the phones and when. Coverage is unchanged.

## 0.8.144 (2026-10-15)
- **Shrinkage: termination and adherence.** Shrinkage plans gain Termination and Adherence categories in place of the combined "Other, termination and adherence" row, and Intraday's hours waterfall ends with the productive hours needed and how far over or short the floor is.

## 0.8.143 (2026-10-15)
- **Bring in the schedule you already have.** A new Shifts import makes a draft from a spreadsheet: one row per shift, with employee number, line of business, date, start and end, and optionally the breaks and other activities. A schedule downloaded from Erlangly goes back in unchanged. The preview says what's wrong with any row before anything changes. The draft is checked like a generated one, and a file for some lines of business replaces only those when it's used. Start it from a period's new-draft page, or Generate another draft → From a spreadsheet. Up to 12,000 shifts a file.
- **Imports no longer hold up the rest of Erlangly while they're checked.** Previews of every kind now run before anything is saved, so background jobs and agent states keep flowing during a big import.
- The schedule download writes "(paid)" for a paid activity of a kind that's usually unpaid, so it imports back exactly.

## 0.8.142 (2026-10-15)
- **Back to the wallboard after recording an exception.** An exception recorded from a name on the wallboard now returns you to the wallboard, with its line of business, team and view, when you save or cancel.

## 0.8.141 (2026-10-15)
- **Intraday's contacts difference is fair while the day is under way.** It now compares the contacts so far with the forecast up to the last interval that has actuals, not with the whole day's forecast.
- **A booked activity tells the agent what changed.** When a supervisor schedules an activity for people on a published schedule, each gets the one "Your schedule changed" email, as they do for a planner's edit, instead of the general "schedule published" email.

## 0.8.140 (2026-10-15)
- **`erlangly status` shows what needs looking at again.** When an email couldn't be sent, Erlangly's own log lines came before the answer, so status said nothing about it and reported all well. It now lists the problem and exits with 1, for cron and monitoring.

## 0.8.139 (2026-10-15)
- **Time off requests open faster.** A waiting request's page, with its coverage if approved, now reads each day's schedule once. A day-long shift that started just after midnight on the night the clocks go forward (Chile, Cuba, Paraguay) no longer goes missing from the next day's schedule.

## 0.8.138 (2026-10-14)
- **Pattern sets: give a set to a whole group at once.** From a set's page, give it to everyone in a class of people at once, for a range of dates.

## 0.8.137 (2026-10-14)
- **Pattern sets: activities at set times.** A pattern's activity can now be held at a set time of day on chosen weekdays (a 10:00 team meeting on Tuesdays, say). Generation only offers shifts that hold it, and evening out breaks leaves it where it is.

## 0.8.136 (2026-10-14)
- **Forecasts with the agents the client needs.** Some contracts staff to the client's own forecast of agents rather than one worked out from contacts and handle time. A forecast's intervals can now carry the agents needed (imported or typed in, with a planner's override as for contacts); where they're given, Erlangly staffs to them and contacts become optional. The API's forecast intervals gain agents_from_client.

## 0.8.135 (2026-10-14)
- **Agents hear when their published shift changes.** When a planner adds, moves, edits or removes someone's published shift, or a break or activity on it, that person gets one "Your schedule changed" email a few minutes after the last edit, saying what each day was and what it is now.
- **Supervisors see what's waiting on them.** The Requests menu shows how many time-off, swap and exception requests are waiting on you, and on mornings when something is, a 07:00 email lists them (turn it off under Your account). A time-off request now shows each day's coverage with and without the person, the stretches that would go short, and who else is off.
- **Pattern sets.** Under Settings, make sets of shift patterns and give one to a person for a range of dates; while it holds, generation picks their shifts from the set.
- **Tick people on the schedule to schedule an activity.** On a day that allows bookings, tick names on the schedule and "Schedule an activity…" brings them along, already ticked.

## 0.8.134 (2026-10-14)
- **Shrinkage against the plan in Intraday.** Staffing shows the agents needed with shrinkage and the planned and actual shrinkage; Hours gives each loss as a share of paid hours and a table of shrinkage against the plan by absence, termination, training, coaching and meetings, adherence and other. The download and the API's Intraday figures gain the same.

## 0.8.133 (2026-10-14)
- **Scheduling an activity: Select all, and who each time schedules.** Pick everyone listed in one click, and each time on offer says who it would schedule, with a Copy button.
- **Availability, more easily.** Set someone's availability for several days at once, at any time of day, and for a range of dates.

## 0.8.132 (2026-10-14)
- **Exceptions for the whole shift.** Recording an exception, or telling your supervisor you're sick or late, now has a Whole shift box: tick it instead of typing the times, and the exception covers that day's shift from start to end.
- **Intraday, only while contacts come.** Tick it on Service or Staffing and the tables start at the first interval with forecast or actual contacts and end at the last. Quiet intervals in between stay, so an outage still shows. The Intraday guide's picture shows the new names too.
- **The sample's calls follow the forecast.** With the sample loaded, its simulated agents now take the calls that come in, about as many as the forecast says, instead of one call after another. An overstaffed interval answers what was forecast with agents waiting for calls, and a short one has callers waiting and hanging up, so Intraday's contacts, service level and abandons look like a real floor's.

## 0.8.131 (2026-10-14)
- **Back to the schedule as you left it.** After adding, editing or removing a shift, Cancel, Save and Remove take you back to the same week or day, line, team and search you were looking at.

## 0.8.130 (2026-10-14)
- **Intraday, after Gary's review.** Service shows answer rate and abandons before handle time, and adds occupancy. "On the phones" is now "Productive", and the Hours tab's steps are renamed to match, ending in "Productive hours". Pick a block of the day (From and To) to narrow every section of Service and Staffing; the download follows it.

## 0.8.129 (2026-10-14)
- **Download or print the schedule.** Beside a draft's or the published schedule's week or day, Download CSV gives every shift exactly as filtered (line of business, team, search): name, employee number, team, line, date, start and end in the schedule's time zone, paid hours, breaks, lunch and other activities, any time off over the shift, and whether it's published. Print puts the grid on landscape paper in black and white, with everyone in view, the days atop every page and no row split across pages.
- **Download the adherence report, a forecast and Intraday.** Each page has a Download button that gives what it shows as a spreadsheet. Intraday keeps the expected service level in its own column, apart from the measured one.
- **Filter the adherence report by team and line of business.** The total row says what it covers.
- Printing any page now uses the paper's full width, without the sidebar.

## 0.8.128 (2026-10-14)
- **The sample floor behaves more like a real one.** With the sample loaded, some agents now don't show up, log in very late or leave early, so the wallboard, adherence and Intraday have something to show; and sample agents no longer stay signed in after a shift that ends at midnight.

## 0.8.127 (2026-10-14)
- **Scheduling coaching, training and meetings, easier.** Planners can schedule them too, not only supervisors. Choose a team to pick people from, see each person's available times beside their name, and when no time suits everyone Erlangly offers the time that suits the most. Afterwards you're back on the schedule at the same week, line of business and team.
- **Intraday over a month is quicker.** The page for 31 days shows in about two thirds of the time it took.

## 0.8.126 (2026-10-14)
- **The sample keeps its contacts coming.** With the sample loaded, its simulated ACD now gives each interval's contacts, handle time, abandons and answered counts as the day goes, and the sample's history has answered counts too, so Intraday's service level and answer rate show on the sample's lines.

## 0.8.125 (2026-10-14)
- **Five9: volumes and service level.** A Five9 connection can now read contacts, handle time, abandons and contacts answered, and answered within the line's own service target, per skill, from a Call Log report you set up in Five9 (its folder and name go on the connection's page). Forecasts get Five9's history, and Intraday its service level, without importing anything.

## 0.8.124 (2026-10-14)
- **Security. Secret links stay out of the log.** The links in invitation and password-reset emails no longer appear in Erlangly's log, so a log sent with a support request carries no working link. Thruster's own request log, which couldn't hide them, is off; Rails still logs every request.
- **Sessions end on time.** Every hour Erlangly ends sessions that have run out, and those of people who have left, which also stops their live updates.
- **`erlangly timeoff`** refuses to approve or decline the admin's own time off, as the pages do: another supervisor decides it.
- **`erlangly export` stopped partway** leaves nothing behind and says so, like a backup; files being written are readable by root only.

## 0.8.123 (2026-10-14)
- **Intraday: expected service level.** Where there's no measured service level (your ACD or volume file doesn't say how many were answered within target), Intraday now shows the service level Erlang C expects from the contacts that came, their handle time and the agents on the phones, for lines planned with Erlang C.

## 0.8.122 (2026-10-14)
- **Intraday: where the hours went.** A new **Hours** tab walks from the hours planned to the hours actually spent on the phones, step by step: less time away, exceptions and activities off the phone, less the time people weren't on the phones while scheduled on them, plus overtime and other time on the phones. What takes hours away is in red, what adds them in green.

## 0.8.121 (2026-10-14)
- **Intraday: adherence while scheduled on the phones.** Intraday now shows how much of the time people were scheduled on the phones they were in adherence, and how much out, by interval, by day and over the range, beside the agents needed and on the phones. It counts from this release on: intervals scored before it show a dash.

## 0.8.120 (2026-10-13)
- **Intraday: Zoom Contact Center's service level.** For a line of business connected to Zoom Contact Center, Erlangly now reads how many contacts were answered within each queue's own threshold, so Intraday shows its measured service level, and says when Zoom's threshold differs from the line's target. It needs one more optional permission on Zoom's side (`contact_center:read:queue:admin`); without it, contacts still come in as before.
- **Intraday fits the page.** The Service tab's columns are grouped under Contacts, Handle time, Service level and Abandons, and both tabs fit beside the menu without scrolling sideways.

## 0.8.119 (2026-10-13)
- **Intraday: Amazon Connect's service level.** For a line of business connected to Amazon Connect, Erlangly now reads how many contacts were answered and abandoned within the line's own service target, so Intraday shows its measured service level, and its short abandons where the target leaves them out. It needs no new permission in AWS.

## 0.8.118 (2026-10-13)
- **Intraday: Genesys Cloud's service level.** For a line of business connected to Genesys Cloud, Erlangly now counts the contacts answered and abandoned within the line's own service target, so Intraday shows its measured service level, and its short abandons where the target leaves them out.

## 0.8.117 (2026-10-13)
- **Intraday: NICE CXone's service level.** For a line of business connected to NICE CXone, Erlangly now also reads how long each contact waited in the queue, and counts it against the line's own service target, so Intraday shows its measured service level, and its short abandons where the target leaves them out.

## 0.8.116 (2026-10-13)
- **Intraday: Twilio Flex's service level.** For a line of business connected to Twilio Flex, Erlangly now counts how long each call waited before it was answered or abandoned, against the line's own service target, so Intraday shows its measured service level, and its short abandons where the target leaves them out, without importing anything.

## 0.8.115 (2026-10-13)
- **Intraday: service level and answer rate.** Where your ACD or your volume file says how many contacts were answered, and how many within target, Intraday's **Service** tab shows the answer rate and the measured service level against the target, in red where it's under. A line's service target can now be measured over the contacts offered, the contacts answered, or the contacts offered less short abandons (Settings → Lines of business → the line). Connected ACDs already send the contacts answered; answered within target follows, connector by connector.
- **The schedule by team.** On a draft's day and week, choose a team beside **Find** and **Sort** to see only its people, with everyone's coverage and figures. A team lead's own team says "(my team)".
- **The API** gives Intraday's times in local time with their offset, like every other endpoint, and takes contacts answered and answered within target with volumes.
- **What's new.** The update note and Settings → System link to the release notes on erlangly.com, and an update that fixes a security problem says so, so you know to install it soon.
- **Licence notices.** Each copy of Erlangly carries the licences of the open-source software it's built with (`distribution/THIRD_PARTY_NOTICES.md`), also at erlangly.com/third-party-notices.

## 0.8.114 (2026-10-13)
- **Supervisors can schedule coaching, training and meetings where there's overage.** Planners turn it on for a line of business, with how many days ahead (3 unless changed): Settings → Lines of business → the line → Edit.
  - **Schedule an activity…** on the schedule lets a supervisor choose the day, an activity off the phone (not breaks or lunch), how long, and who.
  - Erlangly offers only the times when each person is on the phone, and the line keeps at least one agent more than it needs throughout.
  - The activity goes on their shifts, and they're asked to look at their schedule again. Shift times, breaks and lunches stay as they are.

## 0.8.113 (2026-10-13)
- **Email and tickets: the first day of a forecast starts with the email already waiting.** For a line planned to its response target within opening hours, the email that came in before the forecast starts, and isn't due yet, now counts as waiting when the line opens. Where it hasn't come in yet, the published forecast's figure counts instead. The first day's agents needed are now as even across the open hours as every other day's, instead of ramping up from nothing.

## 0.8.112 (2026-10-13)
- **Intraday: how the day went against the plan.** A new **Intraday** page, for planners and supervisors, shows one line of business or all of them, for a day or up to 31 days.
  - **Service:** the contacts forecast against the contacts that came, handle time and abandons.
  - **Staffing:** the agents needed, scheduled and on the phones, and how busy they were.
  - Each as a summary, then by day, by time of day across the days, and every interval.
  - Agents on the phones come from your ACD's agent states. Erlangly fills in the states it already has, a day at a time, so earlier days appear over the next while. Service level comes next.
- **The guides, in planning order.**
  - **Scheduling:** set up shift patterns first.
  - **Forecasting and staffing:** explains the two ways to get a forecast, made from your history or imported, with a new section on importing your volume history.

## 0.8.111 (2026-10-13)
- **Labour rules for four more countries.** Signed rule packs for Belize, Trinidad and Tobago, Guyana and Barbados, each with its public holidays for 2026 to 2028:
  - **Belize:** overtime past 9 hours a day or 45 a week, 9 hours' rest between shifts and an hour's break once the day runs over 6 hours (both stop a schedule being published), and at most 6 days in a row.
  - **Trinidad and Tobago:** overtime past 8 hours a day or 40 a week and a 45-minute meal within the first 4½ hours, for agents paid up to 1.5 times the minimum wage (the law covers only them); a site or person can be given "Shift work" (a paid 20-minute break instead) or "Paid over 1.5 times the minimum wage" (the holidays alone).
  - **Guyana:** overtime past 40 hours a week.
  - **Barbados:** the holidays; a retailer's own contact centre can be given "Shops Act", with its hours, rest, days in a row and meal.
  - Holidays proclaimed each year (Eid, Divali and Deepavali, Phagwah, Youman Nabi) come with the dates announced so far; add later ones with **Add a holiday** under Settings → Labour rules when they're announced, until an update brings them.
- **Settings → System doesn't fail** when a database file goes while it's being measured.

## 0.8.110 (2026-10-12)
- **Admins hear about problems.** When Settings → System says something needs looking at, each admin gets one email about it: not on every check while it lasts, and again only if it comes back after being put right for an hour. Nothing is sent until email is set up.
- **Email that couldn't be sent says who it was for.** Settings → Email names the email and the address, and Settings → System names the last one for a day. Inviting many people at once no longer holds up other email: password resets, time-off answers and published schedules go first.
- **Adherence after a long silence.** When an ACD connection that has sent nothing for 12 hours or more sends the states it kept, everyone on it is scored again for those intervals (a week back at most), not only the people the states are about. Importing or undoing a file of states does the same.
- **Big volume batches.** A batch too big for the API (over 5,000 intervals or 2 MB) says how to split it: a week of one line of business at a time, with all its queues. The ACD and API guides show an example and the limits.
- **A licence ends at midnight on your clock.** A key, a trial or a pay-once key's updates now end at midnight in your organisation's time zone, not UTC's, and Settings → Licence and its warnings count days the same way.
- **Sign-in.** Signing in with SSO keeps the identity provider's details for an hour instead of fetching them each time (new signing keys are still picked up at once, and a test sign-in always reads them fresh). AI assistant apps can always register: at most 5,000 nobody has connected are kept, the oldest going first.
- **Security.** Exports and import templates keep text that starts with = + - or @ as text, so a spreadsheet doesn't run it as a formula. Signing out, a password change or reset, or being made inactive ends that browser's live updates, and an expired session can't get them. Admins see a notice when Erlangly is used over plain HTTP at an address the internet can reach. The limit on password links can't be got round any more, and a sign-in form with a missing field says "Try another email address or password." instead of showing an error.
- **The `erlangly` command** (from the next public release): a backup stopped partway leaves nothing behind and says so, and one killed outright is cleared by the next backup.
- **Release checks** fail a release that takes more than 280 MiB of memory when idle.

## 0.8.109 (2026-10-12)
- **Less memory.** Erlangly now runs its background work (jobs and the ACD connectors) in one process beside the web server instead of five, so it takes about 150 MiB less memory once started. Pages stay as fast while schedules are generated or adherence is scored, because that work still runs apart from the web server.
- **If the background process stops,** Erlangly starts it again within seconds. A job cut short by a restart or an upgrade goes back in line and runs again; a job running when the background process failed is marked failed, and Settings → System lists it.
- **Release checks** now also check that background jobs run after a restart, and measure memory the same way each time.

## 0.8.108 (2026-10-12)
- **Nobody changes their own time off.** A supervisor or planner on the roster could change the dates or kind of their own approved time off on the Time off page, and it stayed approved. Changing it is deciding it again, so another supervisor now does it ("Change dates" shows only on other people's time off), and a time-off import no longer approves the importer's own.
- **Swaps show only what's on offer.** Asking to swap for a shift that wasn't offered to you now says "Choose the shift you'd like in exchange", instead of saying whose shift it was. Accepting a swap asked of someone else answers "not found", as refusing one already did.
- **Fixes.** Removing or changing a break that a labour rule needs shows the shift with the warning to acknowledge, instead of failing. Someone signed in who isn't on the roster is sent to My schedule when they acknowledge a schedule or answer a swap, instead of seeing an error.
- **Faster pages on a big floor.** The week's schedule no longer slows down as time off piles up, and People, Time off, Exceptions and the week's adherence report show faster with hundreds of people.
- **Checked every time.** Every page is now tried signed out and as each role to check that each role reaches only what it should, and the main pages are timed on a 500-person floor. Each release's check measures the image's size and the memory Erlangly uses once it has settled.

## 0.8.107 (2026-10-12)
- **Forecasts aren't thrown by outages.** A time with no contacts on a day that otherwise has them, when the other weeks had contacts then, is left out of that week's part of the forecast instead of counting as zero, and the forecast says which times were left out. The hour the clocks skip in spring is left out the same way.
- **Leave days out of the history.** On a line's volume history, you can leave out a day that wasn't normal (an outage, a spike, a one-off event) and put it back later; forecasts made after that use the history without it.
- **Repeated rows in a volume file count once.** When two exports overlap, a row repeated for the same line of business, interval and queue is counted once instead of twice, and the preview says what it found.

## 0.8.106 (2026-10-12)
- **Adherence catches up.** Each scoring run now also scores any intervals it missed (during a restart, say), and ACD states that arrive late are scored into the intervals they belong to. A state in a code nobody has mapped yet is kept and counted as unknown, rather than leaving the agent in their last state; once the code is mapped, those states are worked out again and the week is scored again. For the agent-state API, an unmapped code now answers `unmapped` and the state is kept (it was `invalid`, and refused).
- **Changes in the middle of a week.** Generation now follows each day's lines of business, start date and contract: someone starting on a Wednesday gets shifts from Wednesday, someone moving from Billing to Tech on a Wednesday is planned on Tech from that day, and nobody gets shifts before they start or after they leave. A week that straddles two contracts is planned to their average by days.
- **Very busy queues.** The agents needed on a queue with more than about 700 Erlangs in an interval were overstated by hundreds, and its service level showed as NaN. Erlang C now stays right at any volume, and an interval that would need more than 100,000 agents (in practice a typo) says so and asks you to check its contacts and handle time.

## 0.8.105 (2026-10-12)
- **After a restore, connections say what they need.** On a server restored without the old one's key, an ACD connection whose secret can't be read now says "Enter the secret again" on its page and under Settings → System, instead of failing; entering it keeps the connection and its agent links. With Litestream on, erlangly.conf keeps a copy of the key, so a server restored from the copy reads every secret (keep the file as safe as your backups).
- **Monitoring.** The guide now says how to watch Erlangly: an uptime check on /up, or /up?deep=1, which answers 503 while something needs looking at (no details shown); `erlangly status` from cron, which now exits with 1 while something needs looking at or Erlangly isn't up; disk space; and the clock.

## 0.8.104 (2026-10-12)
- Everything in 0.8.103 (restarting and upgrading let work finish, a rollback asks first and keeps today's data, upgrades check for room, less disk), whose release check had a fault of its own: it said a rollback hadn't saved the data when it had. The check is fixed, and this release passes it.

## 0.8.103 (2026-10-12)
- **Restarting and upgrading let work finish.** `erlangly restart` and `erlangly upgrade` now stop Erlangly gently: anything running in the background (a schedule being generated, a backup, an email) gets time to finish or goes back in line, instead of being cut off.
- **A rollback asks first, and keeps today's data.** `erlangly rollback` says how old the data it puts back is, saves what's there now (it names the file), and asks before it goes ahead; from a script, `erlangly rollback --yes`. The rollback after a failed upgrade still happens by itself.
- **Upgrades check for room first.** An upgrade doesn't start without twice your data's size free on the disk, and says how much it needs (`--force` goes ahead anyway).
- **Less disk.** Two upgrade snapshots are kept instead of five, and nightly backups keep the last 7 days and one for each of the 4 weeks before (`ERLANGLY_DAILY_BACKUPS` and `ERLANGLY_WEEKLY_BACKUPS` in erlangly.conf change that); exports are left out of backups. `erlangly status` and Settings → System show what the data, snapshots and backups take, and the install guide sizes the disk by number of agents.
- **Release checks.** Every release is now checked the way customers upgrade: from the last public release, with its own installer, then a backup, a restore and a rollback, on both kinds of processor.

## 0.8.102 (2026-10-11)
- **The sample's agents log off while they're away.** With the sample loaded, someone given time off, or recorded as sick, late or absent, now shows logged off for that time, and in adherence, instead of "Aux"; they log back on when it ends. Approving one person's request no longer changes everyone else's simulated day.
- **Supervisors are told only what they can do.** A time-off request lists its shifts without links to an editor supervisors can't open. The guides say a planner moves shifts and breaks and sets the alarm times. An AI assistant approving time off is told nothing is checked first, and an agent's Time off no longer says they won't be scheduled then.

## 0.8.101 (2026-10-11)
- **A password reset signs out everything.** Resetting a forgotten password (from the email, an admin's link or `erlangly reset-link`) now also revokes the person's API tokens and disconnects their AI assistants, as their account may have been someone else's for a while; the reset page and an email say so. A password change while signed in ends the person's other sessions and can revoke those too. Everyone gets an email when their password changes, once email is set up.
- **Limits on what can be sent.** Requests to the API, MCP and sign-in for AI assistants are refused over 2 MB, and anything over 10 MB, with a plain message; imports up to their 5 MB still go through.
- **Release safety.** Every release is now scanned for known vulnerabilities, and the core's own tests run with every change.

## 0.8.100 (2026-10-11)
- **The licence agreement comes with each copy.** Settings → Licence shows the licence agreement that came with your version (as the agreement says, that's the one that applies), and it opens from the setup page before anyone has signed in.
- **Setting up says so.** The setup page says that setting up Erlangly means accepting its licence agreement, with a link, and records when; the installer and compose.yml give the agreement's address too.

## 0.8.99 (2026-10-11)
- **Availability can run past midnight.** Someone available from 22:00 to 06:00 can say so: an end at or before the start means the next morning, shown as "22:00–06:00 (next day)", and generation gives people available at night their night shifts.
- **A period's first morning counts the night before.** On a 24/7 floor, the people still on from the previous period's last night now count in a period's figures, coverage and "Even out breaks…", so its first hours no longer show short. Their hours still count in the period they started in.
- **Overtime caps keep counting.** Where an overtime cap blocks publishing (South Africa, Panama), the overtime hours it counts from can't be turned off while it's on, which used to stop the cap counting without a word.
- **Changed labour rules read cleanly:** "10 h", not "10.0 h".

## 0.8.98 (2026-10-11)
- **Generation makes night shifts.** Shifts that run past midnight are generated like any other: a 22:00 to 06:00 pattern now makes shifts, a Sunday night runs into the next week, and its hours count on the day it starts, for weekly hours and days in a row. Breaks are placed inside night shifts, and the labour check's rest, overtime caps and night shifts (as in Panama) count the hours on both sides of midnight, on each person's own clock and across the night the clocks change.
- **People with set availability.** Availability that ends after midnight can't be entered yet, so someone with set availability isn't given night shifts; the draft says so when they're on a night pattern.
- **Faster "Even out breaks…"** on long schedules.

## 0.8.97 (2026-10-11)
- **The installer copes when Docker's download fails.** On a new server whose network isn't quite up yet, or when Docker's download site has a blip, it tries again after 20 seconds, and stops with the reason if that fails too. Before, it carried on without Docker and stopped later saying the image might be private.
- **Without Docker, the erlangly command says so,** and how to install it.
- **A rebuilt server's install says it's already set up.** Installing on a new server with your Litestream settings brings your data back. The install now ends with where to sign in, instead of a setup link that wasn't there.
- **ACD connections asked to slow down wait the whole time asked.** NICE CXone and Amazon Connect could ask again a little early, and be slowed down for longer.

## 0.8.96 (2026-10-11)
- **The Philippines' labour rules.** Overtime after 8 hours' work in a day, a 60-minute meal for every 7 hours of work, at most 6 days in a row, and the year's proclaimed holidays, Chinese New Year and the Eids included. A compressed workweek (DOLE Department Advisory 02, 2004), up to 12 hours a day and 48 a week, is there to choose for a site or person on one.
- **South Africa's labour rules.** Under the Basic Conditions of Employment Act: overtime past 9 hours a day or 45 a week, at most 12 hours' work a day and 10 hours' overtime a week, 12 hours' rest between shifts, an hour's meal within 5 hours of work, and the public holidays, with a Sunday holiday adding the Monday after.
- **Choosing them.** A new organisation in the Philippines or South Africa starts on its country's labour rules. One set up before: choose its labour rules under Settings → Organisation. A site or person there, in an organisation elsewhere: choose them on the site or person.
- **Rules you loosen take any number.** A labour rule's numbers can now be fractions, like a 9.6-hour compressed day, and a changed rule's warnings name both values, the law's and yours.

## 0.8.95 (2026-10-11)
- **Panama's labour rules.** An organisation, site or person in Panama now gets Panama's labour law. A shift is a night shift when more than 3 of its hours fall between 18:00 and 06:00, with 7 ordinary hours instead of 8 (mixed shifts 7.5), and overtime is capped at 3 hours a day and 9 a week, which generation keeps to. Panama's holidays come with it.

## 0.8.94 (2026-10-11)
- **Holidays that fall on a weekend are taken on the right day.**
  - US federal holidays on a Saturday move to the Friday before, as the federal calendar has them: 3 July 2026 and 24 December 2027, for example.
  - In Canada, Christmas and Boxing Day 2027 are Monday 27 and Tuesday 28 December, where both had landed on the Monday. Federal Canada Day, Truth and Reconciliation and Remembrance Day on a weekend go to the Monday.
  - In Jamaica, Labour Day on a weekend goes to the Monday (25 May 2026), and a Sunday Boxing Day goes to the Monday.
- **Day, night and mixed shifts in the labour check.** Where the law sets shorter limits for night work, a shift is judged by how much of it falls at night, and overtime has its own daily and weekly caps that generation keeps to. Panama is the first country to use them; you can now choose Panama as a country, and its labour rules follow in an update.

## 0.8.93 (2026-10-10)
- **Import a forecast from a spreadsheet.** A client's forecast, or one for a new programme, comes in as a file: a row per interval with the line of business, its start (in the line's time zone, on the 24-hour clock), contacts and, if you have it, handle time. It becomes a draft forecast for each line of business, with a preview, row errors in plain words and undo, and staffing works from it as from a calculated one. Hours the clocks skip or repeat are handled, and repeated rows aren't added up silently.
- **Holidays and special days, a whole day at a time.** On a forecast, mark one or more days as closed, at a percentage of normal, or like another day, for one or several lines of business; undo puts them back, overrides included. Add the holidays your people have off that the rule pack doesn't have (a city's holiday, a company day) under Settings → Labour rules, and forecasts leave them out of their history like the pack's.
- **Holidays keep up by themselves.** Each jurisdiction on Settings → Labour rules says how current its rules are ("Rules as of September 28, 2026"), and the holidays roll on to the coming years every month instead of waiting for a new rule pack.
- **Volume imports read times strictly.** A volume file (or the volume API) with 12-hour times like "1:00 PM", seconds, or a date that doesn't exist is now refused with how to fix it, instead of being read wrong.

## 0.8.92 (2026-10-10)
- **Labour rules, plainly.** Settings → Labour rules now says where the rules come from (signed rule packs) and that they aren't legal advice, so check them against the law where your people work. The packs aren't labelled beta any more, and the licence agreement's labour-rules section no longer mentions beta packs.

## 0.8.91 (2026-10-10)
- **Changing "Weeks start on" can't break your schedule periods.** Once there's a schedule period, the week start stays the day periods start on. Before, changing it made those periods refuse every save, and publishing a forecast then failed. If you'd already changed it, you can move it back.
- **A draft that was generating when Erlangly restarted doesn't get stuck.** Its generating carries on after the restart, or, if it stopped for good, the draft says so within about half an hour and you can generate again. It no longer holds up discarding the draft or changing or deleting its period.
- **Restarts, upgrades and going back let Erlangly finish first.** `erlangly restart`, `upgrade` and `rollback` now give it up to 30 seconds to finish what it's doing before stopping it, and a backup cut short by a stop no longer leaves a part-made copy behind.

## 0.8.90 (2026-10-10)
- **"Use draft" and "Add to the schedule" check labour law.** On a published schedule they used to publish straight away. Now they're checked like Publish: a new violation stops it and shows what's wrong, and new warnings need a reason before anything goes out. A draft that takes over from a later week is also planned around the days the schedule keeps, so rest and days in a row hold where they meet.
- **A schedule period can be fixed.** You can rename it and change its dates: lengthen it, shorten it up to its last published week, or move its start while nothing's published. You can delete it while nothing in it is published for today or earlier. People whose published shifts go with it are told their schedule is withdrawn. Removing the sample data now removes its schedule periods too.
- **Shift patterns that run past midnight say so.** Generation can't make shifts past midnight yet, so a pattern starting at 22:00 made nothing without a word. Now the pattern and the draft say which shifts are left out; add night shifts by hand meanwhile.
- **Contract limits say they aren't used yet.** A contract's "Max a day" and "Days off in a row" are kept, but generation doesn't use them yet, and the person's page now says so: check their shifts by hand before publishing.

## 0.8.89 (2026-10-10)
- **"Today" is your floor's day.** From the evening on, Erlangly used to think it was already tomorrow (it went by UTC). Now today is the day in your organisation's time zone, or the line of business's or person's own: an exception's day, a people import dated today, the start dates on new people, lines of business, contracts, targets and shrinkage, and when a leaver stops counting and signing in all go by it.
- **Adherence sees late logins and no-shows after a night logged off.** Someone who logged off at 16:35 and logs in at 08:25 is out of adherence for those 25 minutes, as on the wallboard, and a no-show scores 0% and comes first in the adherence report. If a connection sends nothing about anyone for 12 hours, what it last said stops counting until it sends again.
- **The adherence report keeps people apart.** Two people with the same name are two rows, shown with their employee numbers, and with several clients each line of business shows its client. In the API (`GET /api/v1/adherence`), each row also has `person`, `team` or `lob` with its id; `name` is what the page shows.
- **No handle time, no made-up staffing.** Volume history without handle times used to staff about one agent an interval without a word. Now those intervals say "No handle time" with what to do, and generating leaves them out with a warning instead of guessing.
- **The planning interval is fixed once there's data.** Changing it after volume history or a forecast exists silently halved (or doubled) every staffing figure; now the setting says why it can't change. Removing the sample data lets you choose again.

## 0.8.88 (2026-10-10)
- **Behind your own HTTPS proxy, nobody can pass for someone else.** Erlangly now takes a visitor's address only from your proxy, so someone on the office network can't claim another address to get round the sign-in limits. A proxy on the same server counts as it is; if yours runs on another machine, put its address in `TRUSTED_PROXIES` in `/etc/erlangly/erlangly.conf` and run `erlangly restart`.
  - Erlangly now answers your proxy over IPv4 only: if your proxy points at `[::1]` or another IPv6 address, point it at `127.0.0.1` and the port instead.

## 0.8.87 (2026-10-10)
- **Upgrades can't overwrite your data with a broken copy.** Before an upgrade, Erlangly copies your data. That copy now only counts once it's complete, and going back checks a copy before using it, leaving your data as it was if anything's wrong. A long upgrade of a big database isn't cut short while it's still working.
- **Logs can't fill the disk.** Erlangly keeps the newest 100 MB of its log.
- **Emails are tried again.** If your mail server is busy or can't be reached, Erlangly keeps trying for about four hours, sending one email at a time, so publishing a schedule to hundreds of people gets through limits like Microsoft 365's. An email that couldn't be sent shows under Settings → Email, with how to fix it.
- **Admins hear when something needs looking at.** Settings → System says when backups have stopped, background jobs failed, the disk is filling up, a connection stopped sending agent states, or the Litestream copy stopped; admins see a line about it at the top of each page, and `erlangly status` lists it too. The wallboard and adherence say when agent states have stopped coming in.
- **A whole floor can sign in at shift start.** Wrong-password limits now count per person, not per office address, so people sharing one internet address can all sign in at once, and single sign-on isn't held back at all.
- **A paid licence says when it's ending.** From 30 days before a licence key ends, admins see the date and that the renewal key is emailed to whoever bought it. Settings → Licence now says "Key valid until".

## 0.8.86 (2026-10-10)
- **A page's buttons stay in its top bar.** When they don't fit beside the page's name, as on a draft, they go on a line of their own instead of spilling out of the bar. On a phone, the bar scrolls away with the page.
- **Generating another draft is one menu.** On a draft, **Generate another draft** offers **For everyone**, **For some lines of business…** and **For some people…**.

## 0.8.85 (2026-10-09)
- **You can remove a connection.** Settings → Connections has a Remove button: it deletes the connection and unlinks its agents, keeping your past adherence. Before, connections could only be added and edited.
- **The sample wallboard comes alive.** With the sample data loaded and a schedule published for today, the simulated ACD now feeds agent states on any install, so the wallboard and adherence show live activity to explore — no setup.

## 0.8.84 (2026-10-09)
- **Your install shows who it's licensed to.** The sign-in page and your data exports name the organisation on the licence, so a shared licence key is easy to spot.
- **A leaked or shared licence key can be stopped.** If a key gets out, it can be revoked so it stops working from the next update; email hello@erlangly.com.
- **Licence terms, clarified.** The free plan's 25 active agents are counted across all your installs, and a licence key is for one organisation.

## 0.8.83 (2026-10-08)
- **Email and tickets planned within opening hours, to their response target.** An email or ticket line of business can now have opening hours (Settings → Lines of business → the line → Opening hours): each weekday's opening and closing time, or around the clock. Its work is then planned to be done while it's open, before its response target is up, instead of the moment it arrives.
  - Email that comes in while the line is closed waits for it to open, and anything not done by closing carries over to the next morning.
  - Maximum occupancy now applies to these lines too.
  - A forecast's day shows how many contacts are still **waiting** at the end of each interval, instead of a service level.
  - A line without opening hours is planned as before, as the work arrives.
- **Chats: whole sessions or the agent's own time.** A chat line's page says what its handle time measures. Connected ACDs always report whole chat sessions, which are divided by the chats at a time. For imported figures, you can say they're the agent's own time per chat, so they're not divided again.

## 0.8.82 (2026-10-08)
- **Why a schedule can't be generated is said once.** When your licence stops schedules being generated, the form says why, or the alert after trying does, and the licence warning admins see on every page steps aside there. Admins get a link to Settings → Licence with it.

## 0.8.81 (2026-10-08)
- **Sample data counts towards your licence: 25 in all on the free plan.** It's either the sample or your own people. The sample takes the seats that are free (all 25 on a new free install, up to 500 on a trial), and while it's loaded, adding your own agents waits until you remove it. Changing a sample person's name, employee number or email, inviting them to sign in or giving them an ACD ID makes them one of your people, who stays when the sample goes.
- **Over your licence, schedules aren't generated.** With more active agents than your licence covers, Erlangly won't generate schedules or even out breaks until you're back within it, and the forms say why. Everything already made keeps working: viewing, editing and publishing schedules, forecasts, adherence and the wallboard.
- **A schedule period counts everyone in it.** Generating one line of business at a time can't take a period past your licence: everyone with shifts in it counts.

## 0.8.80 (2026-10-08)
- **Sample data can't stand in for your own people.** The sample is as big as your licence: 25 agents on the free plan, as many as a paid licence covers, and all 500 on a trial. Sample people still don't count, but change one's name, employee number or email, invite them to sign in or give them an ACD ID, and they become one of your people, counted like anyone you add; with no seat left, Erlangly says so and changes nothing. Sample people have a *Sample* badge, and their edit page says what makes them count. A sample you've already loaded stays as it is.

## 0.8.79 (2026-10-07)
- **A draft's name matches its address.** Drafts are called by the number in their web address, so "Draft 27" is the one at /drafts/27. Before, the name counted the drafts in its schedule period, so it could read "Draft 25" on a page whose address said 27. The tabs, buttons, notices and warnings all use the new name. Numbers in one period can now skip, such as 27, 31 and 33.

## 0.8.78 (2026-10-07)
- **Five9 connector (beta): a setup guide.** The *Connect Five9* page links to erlangly.com/docs/five9, which says what to set up in Five9 (a user with a supervisor role and a view-only administrator role), how states and reason codes are mapped, and that volumes don't come from Five9 yet.

## 0.8.77 (2026-10-07)
- **Older "generate again" warnings clear the same way.** A warning raised before 0.8.73, when someone moved off a line of business or a forecast changed, could only be cleared by a whole new draft. Erlangly now reads who or what each one is about from its wording, so a draft for just that person, or that line of business, clears it like any newer warning.

## 0.8.76 (2026-10-07)
- **Breaks and lunches go where they cost the least.** Generation used to place each person's breaks once, as it picked their shift, so later people could leave breaks bunched where the floor was already thin. Now its last step goes back over everyone's breaks, a person at a time, and moves each to where it's missed least, repeating until nothing more helps. On the 500-person sample week, coverage went from 98.3% to 99.5%.
  - Breaks stay within the windows their shift patterns allow, in the same order, and never back to back. Shifts and days off don't change.
- **Even out breaks on a schedule or draft.** After changes (people moved, shifts edited, time off approved), *Even out breaks…* does the same from a day you pick, for all or some lines of business, and says how many breaks moved and what it did to coverage.
  - Breaks placed by hand stay where they are, and so does any break that has started or starts in the next half hour.
  - On a published schedule, only the people whose breaks moved are told, and asked to look at their schedule again.

## 0.8.75 (2026-10-06)
- **Search engines leave your install out.** Every page and file Erlangly serves now tells search engines not to list it, so your sign-in page, or a test copy you run on the internet, won't turn up in search results.

## 0.8.74 (2026-10-06)
- **Nobody is booked by two clients at once.** Someone who works for more than one client could be given a shift for one client over a shift they already had for another, when a schedule was generated. Generating a client's schedule now works around their published shifts for other clients, with rest either side, and counts those hours and days towards their week.
  - Rest and days in a row carry over from all their shifts before the period, whichever client they were for.
  - A schedule that still has someone in two places at once can't be published: the clash shows as a violation, with *Open* to fix the shift.
  - The publish page says "violations" rather than "labour-law violations", since a clash isn't labour law.
- **Help links go to the new docs.** The *Connect* pages for each ACD and the `erlangly` command's messages link to erlangly.com/docs, where the guides now live. Old links still work.

## 0.8.73 (2026-10-06)
- **Adding a draft for some people clears the warning about them.** When someone moves to another line of business or leaves, the schedule says it needs generating again. Making a draft for just them and adding it to the schedule now clears that warning; before, only a whole new draft did.
  - Each change is kept on its own: if two people moved and you reschedule one, the warning stays for the other, naming them.
  - A forecast change is cleared the same way, by a draft for its line of business.
  - When the warning is all about people, it links to a draft for just them, with them already ticked.
  - It says the day someone actually left ("left Billing from October 11"), not the day of their next shift.
  - A draft made before the change doesn't clear it, whole or not.
- **Twilio Flex connector (beta): no repeated state after a restart.** When Erlangly restarted, an agent who had finished a call since last changing their Flex status could have that status recorded again in their history, dated from when they first set it. That no longer happens.

## 0.8.72 (2026-10-06)
- **Twilio Flex connector (beta): no duplicate states after a restart.** When Erlangly restarted, an agent's current state could be recorded a second time, a moment after the first, because Twilio gives times to the second in one place and to the millisecond in another. A state Erlangly already has from that second isn't recorded again.
  - The connection's diagnostics no longer keep callers' details: of the fields a contact centre adds to its tasks, only their names are kept.
  - The Twilio key needs fewer permissions. The setup guide lists the ones Erlangly uses; a key made with more still works.

## 0.8.71 (2026-10-06)
- **Start here follows your progress.** Until your first schedule, the Schedule page's checklist ticks off each step as it's done, for each line of business ("1 of 3 so far"): lines of business, then connecting your ACD under Settings → Connections (or importing volume history from a spreadsheet), your people, a forecast for the weeks ahead, and shift patterns. Admins also see inviting the team and setting up email. Once it's all done, it says you're ready and offers a new schedule period.
  - Planners are told to ask an admin about connections; supervisors are told a planner makes the first schedule.
  - *New forecast* waits until there's a line of business to forecast.

## 0.8.70 (2026-10-06)
- **The rest warning names both shifts.** It reads "Only 7 h rest between a shift ending at 22:00 and the next, starting at 05:00 the next day: less than the 11 h required", not "before this shift", which read wrong when you met it from the earlier shift.
- **Twilio Flex connector (beta), more reliable.** After a restart, Erlangly goes live first and then reads back what it missed, without ever moving anyone's current state. So a call in progress can't be lost.
  - A call is counted once, whatever tasks it takes. Tasks on hold are checked a few at a time, so they no longer hold up agents' states.
  - Switching a connection off, or pointing it at another account, key or workspace, starts its read-back afresh.
  - Settings → Connections lists Twilio Flex with the other direct connectors, and its page links to the setup guide.

## 0.8.69 (2026-10-05)
- **Connection forms say why a value was refused.** On every connection (Zoom, Genesys Cloud, NICE CXone, Five9, Amazon Connect, Twilio Flex), a value the form can't accept shows its reason under its box. Before, the form only came back with an empty secret box, as if the secret hadn't saved.
  - After a refusal, the secret's box asks for it again, since Erlangly never shows a secret back.
  - Two values pasted into one box (a Twilio SID with the secret after it, say) are refused with "paste each value in its own box".
  - Password managers are asked to leave the secret boxes alone, so they don't fill them as if this were a sign-in.

## 0.8.68 (2026-10-05)
- **Twilio Flex connector (beta): queues and volumes.** The connection's page now lists your TaskRouter queues, each once for every channel it carried in the last 4 weeks (calls, chats and texts, email, other work), so each can feed its own line of business.
  - Every 15 minutes Erlangly counts each queue's contacts, handle time (talk, hold and wrap-up) and abandons from Twilio's own events, by when each task first entered a queue. A transferred task counts once, and outbound calls aren't counted.
  - On matching, the last 30 days are read straight away: that's all Twilio keeps, so import anything older. The last week is read again every night, for emails and work items that stay open.

## 0.8.67 (2026-10-05)
- **Twilio Flex connector (beta), first part.** Connect it under *Settings → Connections* with your Flex account's SID and a restricted API key. The page lists the read-only TaskRouter permissions to give the key, and the details are checked with Twilio before anything is saved.
  - Erlangly reads TaskRouter's events every 5 seconds, so agents' states arrive for adherence and the wallboard, with nothing opened to the internet.
  - An agent on a task shows On a call, and one wrapping up shows After-call work. Otherwise they're in their Flex activity (Available, Break, Offline…). An agent who goes Offline shows as Offline, even with a task still wrapping.
  - After a restart, the events missed meanwhile are read back, so adherence has no gap. Agents are linked by their Flex email.
  - Queues and volumes come next.
- **The first draft matches the forecast.** Nobody's scheduled on a day none of their lines of business has a published forecast for, and contract hours go on the days that have one. Coverage says *Nobody needed* instead of 100% when nothing's needed. The sample's full-day shifts now start at 07:00, when its demand begins.
  - Changing a published forecast by hand, or recalculating it, flags the schedules made from it for the days it changes, as publishing does.
  - A contract shows the hours scheduling uses, defaults included ("20–25 h a week, 4 days"). The people import template has a `min_weekly_hours` column.
- **The labour check follows your edits.** *Check again* says what it found. After a hand edit or a removed shift, the Labour rules section shows that person's issues again.
  - Publishing has its own page. A clean schedule still publishes in one click. With violations, the page lists them. With warnings, it asks for a reason before *Publish anyway*.
  - A schedule that's already published can't be published, and emailed out, a second time.
- Diagnostics for every connection now mask callers' countries too.

## 0.8.66 (2026-10-05)
- **A seat limit that tells the truth.** A people import's preview counts the agent seats each new person takes. It says how many more fit, and when some lines would need a seat that isn't there, it says so once, with what to do. Importing then adds only as many as fit. People leaving in the same file free their seats first, wherever they are in it.
  - At the limit, adding or making someone active says why on the form: make someone inactive first, or get a licence key. Planners are told to ask an admin. Undoing an import says why it can't.
  - People shows how many active agents the plan covers, and warns planners when every seat is in use.
- **A way to a licence key.** On the free plan, Settings → Licence links to a 30-day trial key and to the prices. These are plain links: nothing is sent from your server. A key that isn't accepted stays in the box to check.
- An inactive person isn't offered an invitation to sign in.

## 0.8.65 (2026-10-05)
- **A way back in.** *Change your password* under Your account asks for your current one first, then signs you out everywhere else.
  - Locked out of a server that can't send email? `erlangly reset-link your@email` on the server prints a link to choose a new password. It works once, for 15 minutes, and is noted in the audit trail.
  - `erlangly setup-link` on a server that's already set up says so, and points to `reset-link`.
  - Without email, *Forgot your password?* says who can give you a link, instead of offering to email one.
- **Agents reach their account from a phone.** The phone bar links to Your account, where they can change their password and sign out. API tokens are tucked away until an agent has one.

## 0.8.64 (2026-10-05)
- **Drafts for some people.** *For some people…* on the schedule generates a draft for the people you tick, alone: for someone moving to another line of business, say, without regenerating everyone on it.
  - Everyone else's shifts are counted first, so theirs go where the floor is still short, within their contracts, availability and time off.
  - The draft's coverage and figures show the whole floor with them added.
  - Adding it to the schedule from a day changes only their shifts, and only they are told.

## 0.8.63 (2026-10-05)
- **Approximate adherence from summaries.** For floors that only get summaries, the agent-state import also takes time in each state per interval: agent, interval, state, reason, seconds.
  - Each interval's time in each state is matched to what the schedule asked for, and the result is marked approximate, since a summary doesn't say when in the interval each state was.
  - The adherence page shows those figures with ≈.
  - Days someone has state changes of their own are scored from those instead.
- **Zoom Contact Center, as Zoom documents it today:**
  - Queue figures are read one channel at a time, and video queues read video's own figures. Work-item queues are listed but not read.
  - New details are checked with Zoom before anything is saved, and refusals over a licence or a role say what to fix.
  - The guide and the form give Zoom's current permission scopes and Marketplace steps.

## 0.8.62 (2026-10-05)
- **Editing a line of business or a contract in place.** On a person's page, each line of business and each contract has *Edit* beside *Remove*.
  - Change a line of business's dates, or a contract's dates and hours, right in its row.
  - An end date takes their shifts on that line after it out of the schedule, and starting later does the same for the days before.

## 0.8.61 (2026-10-05)
- **Inviting people works on a new install.** Invitation and password reset links are shown in a box to copy. Copy now works on plain http:// too, a new install's default, where it used to do nothing. Inviting someone takes you to their page, with their link.
- **Installing on a new server takes a few minutes, not eight.** The installer no longer waits for server updates that aren't running.
  - When it finishes, it says how to turn on HTTPS afterwards, and that on a cloud server the setup link may need the public address.
  - `erlangly help`, and a mistyped command, answer without asking for a password.

## 0.8.60 (2026-10-05)
- **Agent states from a file.** For floors whose ACD Erlangly doesn't read, or whose client won't allow a connection: *Import a file* on a connection's page takes an ACD export.
  - **State changes:** agent, time, state, and an optional reason. These are mapped like the connection's live states.
  - **Logins and logouts (LILO):** agent, login, logout.
  - Agents are the ACD's agent IDs or employee numbers. Choose the time zone of the file's times.
  - You see what will happen before importing. Importing a file again adds nothing new, and an import can be undone.
  - Adherence for the file's days is scored again in the background.
  - With logins and logouts, being logged in counts as in adherence when someone's scheduled to work. Breaks and lunches can't be judged from logins, so they're left out rather than counted against them.
- **Changes to people.** *People → Changes* lists who changes, what and from when: moves between lines of business, contract hours, joining and leaving. It covers the last and next 30 days or the dates you choose, with the People list's filters. Planners can cancel a change that's still to come straight from the list.
- **Leavers can't sign in** from their effective date, and are signed out then. *They're not leaving after all* gives their access back.
- **Choosing someone by typing narrows by every word:** *andre h* finds the Andres whose last name starts with H. Arrow keys and Enter pick from the list.
- **The schedule's sort goes either way:** ascending or descending.
- **A new draft's figures match its page:** on-the-phone activities like Nesting count as on the phone straight after generating. Before, they only did after the first edit.

## 0.8.59 (2026-10-05)
- **Choosing someone by typing.** On *Add time off* and *Record an exception*, start typing a name or an employee number and the list shows only the people who match, sorted by name. Each person shows with their employee number, like *Tanya Graham (RS-1001)*, so two people with the same name can't be mixed up. If what's typed matches more than one person, you're asked to pick from the list. People who have left aren't offered.
- **The People list sorts by any column.** Click a header to sort by it, and again to reverse. Your search and filters stay as they are. Employee numbers sort in number order, and people with nothing in a column come last.
- **Sorting and finding on the schedule.** Above the grid, sort the rows by shift start, shift end or name, and find someone by name or employee number. The coverage strip and figures still count everyone.

## 0.8.58 (2026-10-05)
- **Recording a leaver.** *Record a leaver* on a person's page asks for their effective date (their first day not working) and how long to keep their schedule. That defaults to the end of that week; you can pick the end of a pay period, a month or a quarter instead.
  - Until that date, an unpaid *Attrition* layer lies over their shifts. They count as away from the phone and aren't scored for adherence, but stay for attrition shrinkage and trends.
  - After it, their shifts come out of draft and published schedules, which are flagged to generate again. New schedules leave them out.
  - Time off they had from the effective date on is cancelled.
  - Their licence seat is free from the effective date, and they move to the People page's *Inactive* list then.
  - *They're not leaving after all* undoes it.

## 0.8.57 (2026-10-05)
- **Generating a schedule when time off is already approved:** a day someone is wholly off still gets a shift, placed where coverage needs it least, with their time off over it. It doesn't count as cover, but it counts towards their week's days and hours the way their contract has them. So a week off keeps their usual days off, and a day off where no shift pattern runs stays a normal day off. Unpaid time off and long leave work the same way, so a schedule is ready if someone comes back early. These shifts don't trigger the *scheduled when the forecast needs nobody* warning, and one can be moved within its time off.
- **Connections, after a security review:**
  - A connection that's switched off, or hasn't been heard from in 12 hours, no longer keeps agents counted as logged in.
  - A connection's API token can only send volumes for the lines of business it feeds, and a line-of-business code two clients share is matched by the ACD queue's ID, never guessed.
  - Agent IDs, codes and event IDs are at most 255 characters, and a connection keeps at most 1,000 unknown codes and 10,000 unlinked agent IDs.
  - *Read history again* starts one read however often it's pressed, and a connection's page lists its first 500 codes.
  - Zoom, Five9 and live connections stop at endless or malformed answers instead of hanging.

## 0.8.56 (2026-10-04)
- **Adding a connection starts from a list.** *Settings → Connections* has an *Add a connection* menu of what you can connect (Zoom Contact Center, Genesys Cloud, NICE CXone, Five9, Amazon Connect, or another ACD or a script with an API token), and the page after it has a *What are you connecting?* choice that switches its form. Settings pages no longer scroll sideways on phones.
- **Connections to your ACD hold up better**, after a review of all five:
  - Time in state no longer restarts when an ACD reconnects, so the Lunch and Break alarms stop resetting.
  - Someone with accounts in two connected ACDs counts as logged in if either says so. An idle old account no longer logs them off every few minutes.
  - On Amazon Connect and Five9, agents linked, or statuses mapped, after their state was refused get it within 3 minutes.
  - A reason added in your ACD after connecting shows on the mapping page, mapped by its name, instead of counting as Aux.
  - Five9 follows agents added to or removed from its list.
  - A connection that keeps failing just after it connects waits longer between tries.
- **Volumes from your ACD:**
  - A line of business gets its volumes from one connection: another connection can't be set to feed it too.
  - After an outage, the 15-minute read catches up from where it left off, so no intervals are missed.
  - History is read a week at a time. Weeks that couldn't be read are listed on the connection's page, with a button to read them again.
  - An interval read again replaces what was read before, and a queue moved to another line of business brings its last 13 weeks with it.
  - Queues your ACD no longer lists stay on the page, marked, so you can stop reading them.
- On big floors (over 200 logged in), open wallboards refresh every 5 seconds instead of every second.
- The agent-state API answers `unchanged` for an Offline from one connection while the person is logged in on another.

## 0.8.55 (2026-10-04)
- **Amazon Connect connector (beta).** Connect it under *Settings → Connections* with your instance's ARN and an IAM user's access key: the page shows the read-only policy to give that user. Erlangly follows agents' states every few seconds (on a contact, after contact work, or in their own status) and reads your queues' volumes every 15 minutes, by channel, with the last 13 weeks straight away. It asks AWS at most once a second, half of what AWS allows by default, so your own tools keep their share. Setting up: erlangly.com/getting-started/acd.
- On the mapping page, a connection's status called like one of Erlangly's own states (such as *Break* or *Offline*) now follows its row there.
- Reading a connection's 13-week history carries on past a week that fails, instead of stopping there.

## 0.8.54 (2026-10-04)
- **The wallboard follows Zoom, Genesys Cloud, NICE CXone and Five9 live.** Agents' state changes from these connections now show on open wallboards within a second, as changes sent through the API always have; before, they showed only when the page was reloaded.
- When several agents change state in the same second, the wallboard now shows every change, not just the first.

## 0.8.53 (2026-10-02)
- **A draft warns when shifts run where the forecast needs nobody.** If a line of business has people on shift for an hour or more of the day when its forecast needs no one, usually because a shift pattern starts earlier or ends later than the forecast, the draft says so, with the times and the patterns to adjust. Scheduling then is still allowed.

## 0.8.52 (2026-10-02)
- **Long leave.** New unpaid time-off types, *Leave of absence* and *Parental leave*. Requests has an *On leave* list of everyone away for two weeks or more, with the day they're back, flagged *Back soon* when that's within a week and *Back early?* when the ACD shows them working during their leave.
- Supervisors can change the dates of time off asked for or approved (back early, or a leave extended), and the schedule follows.

## 0.8.51 (2026-10-02)
- **Overlapping activities take someone off the phone once.** A Late placed over a break, say, no longer counts them away twice in coverage and the summary figures.
- The schedule grid shows each activity in its own colour (Late, Training, Coaching…), not every one but lunch as a break.

## 0.8.50 (2026-10-02)
- Coverage counts activities that keep people on the phone, like nesting, as time on the phone, rather than taking them off it like a break.
- **Five9 connector (beta), first part.** Connect it under *Settings → Connections* with your data centre and a dedicated Five9 user: it's checked with Five9 before saving, and agents' live states arrive for adherence and the wallboard.

## 0.8.49 (2026-10-02)
- **Change a shift's breaks and other activities without removing them.** On a shift's page, each break, lunch or other activity has an *Edit* link that opens it in place, with its activity, start time and minutes filled in. It's checked like a new one: it has to fit in the shift, and labour rules apply.

## 0.8.48 (2026-10-02)
- **Adherence counts approved time off as expected time away.** Someone on vacation over a published shift is no longer scored out of adherence: for the time off, being logged out is what's expected, as for an approved absence. The wallboard shows them as expected away too.
- The schedule grid's legend includes time off.

## 0.8.47 (2026-10-02)
- **Time off shows on the schedule, as a layer over it.** Approved time off (vacation, sick, other reasons) is drawn over the person's shift and its breaks and lunch, which stay as planned underneath, and people who are off without a shift get a row. The time it takes out of a shift counts as away from the phone in coverage and the summary figures, without counting a break twice.
- A shift with approved time off over it no longer stops a schedule being published: the schedule page lists them instead, in case you'd rather move a shift. On their own schedule, people see the time off inside the shift.

## 0.8.46 (2026-10-02)
- **Every day of a forecast can be opened.** A forecast's page has the live forecast's *From / to* date picker instead of buttons for only its first 14 days: it opens on the whole forecast, with *Whole forecast* and *Today* shortcuts, and the same day for both shows that day's intervals.

## 0.8.45 (2026-10-02)
- **NICE CXone connector (beta), complete.** Floors of any size stay connected (the first check hands over everyone 500 at a time). Volumes count only real demand: contacts that reached a queue, handled when an agent worked them, each once, without consults, takeovers, short abandons or outbound calls. Every night the last week is read again, so emails and work items completed days later are counted.
- Safer: Erlangly asks CXone only for the agent and contact fields it uses, never addresses, pay or callers' details, and refuses oversized answers. You can switch a CXone connection back to Erlangly's own NICE registration.
- The data export leaves every connection's access key secret out, encrypted or not.
- Setting up: erlangly.com/getting-started/acd has a NICE CXone section.

## 0.8.44 (2026-10-02)
- In the schedule grid, the lines between people run exactly as far as the hours shown, instead of stopping at the edge of the screen.
- A published schedule's header says plainly who can see it: *Seen by 12 of 40 people with a login*, or, when nobody on it can sign in yet, that no one has an Erlangly login, with a link for admins to invite them.

## 0.8.43 (2026-10-02)
- **The schedule's summary follows what you're looking at.** Coverage, Short, Over and Shifts on a draft now show the week or day and line of business you've picked, with a line saying which, instead of always the whole period. Each line of business counts against its own need, so one line's spare people don't hide another's gap.
- **NICE CXone connector (beta), first parts.** Connect it under *Settings → Connections* with a CXone access key: agents' live states arrive for adherence and the wallboard, and CXone's inbound skills can be matched to your lines of business, whose contacts, handle time and abandons come in as volume history.

## 0.8.42 (2026-10-02)
- The schedule's week view opens faster again for large teams (about 45 ms less for 500 people), after overnight shifts got their own day.

## 0.8.41 (2026-10-01)
- In the schedule's week view, the lines between days fall at midnight again, now that a day can show more than 6 AM to 10 PM.

## 0.8.40 (2026-10-01)
- **Genesys Cloud connector (beta), complete.** Match Genesys's queues to your lines of business (a queue taking calls and chats is listed once for each) and Erlangly reads their contacts, handle time and abandons every 15 minutes, with the last 13 weeks straight away.
- Checked against Genesys's own API description: agents on queue are recognised however Genesys spells it, and an agent who's on queue but in no active queue shows as Aux.
- Agents the OAuth client's role can't see no longer stop everyone else's status: the connection's page says how many aren't heard and which permission is missing.
- Safer: Erlangly only signs in to Genesys's own addresses for your region, checked before anything is sent; presence messages and out-of-office stay out of diagnostics.
- Setting up: erlangly.com/getting-started/acd has a Genesys Cloud section.

## 0.8.39 (2026-10-01)
- Schedules flagged before 0.8.37 also stop warning about a republished forecast on drafts made after it.

## 0.8.38 (2026-10-01)
- The schedule's hours also stretch to cover every interval the forecast needs people, so a gap with forecast volume and no shifts is never cut off.

## 0.8.37 (2026-10-01)
- **Late and overnight shifts show on their own day in the schedule.** The grid's day used to stop at 10 PM, so shifts ending later spilled into the next morning: they were counted there in the week view's coverage, and a shift ending at midnight was drawn as a sliver with its breaks outside it. Days now stretch to fit the shifts (all 24 hours once one runs past midnight), and the week and day views agree.
- The warning that a forecast was republished (or that someone moved off a line of business) now shows only on drafts made before it, not on ones generated since.

## 0.8.36 (2026-10-01)
- **Change a shift pattern's breaks and lunch without removing them.** Each activity on a shift pattern has an *Edit* link that opens it in place, with its length, window and minimum shift length filled in.
- **Genesys Cloud connector (beta), first part.** Connect it under *Settings → Connections* with a view-only OAuth client and your region: it's checked with Genesys before saving, and agents' live statuses arrive for adherence and the wallboard, pre-mapped from Genesys's own presences.

## 0.8.35 (2026-10-01)
- **Zoom Contact Center connector (beta), made sturdier:** it stays connected instead of reconnecting every half minute, notices a dropped connection within a minute, reads chat and email volumes correctly, copes with floors of more than 500 agents, waits when Zoom asks it to slow down, and shows on the connection's page when reading volumes or statuses fails. Its diagnostics file now keeps only what says nothing about a person.
- Stopping the Zoom connector's process no longer stops Erlangly.

## 0.8.34 (2026-10-01)
- The *From* date beside *Use draft* shows the whole date.

## 0.8.33 (2026-10-01)
- **Choose the day a new draft takes over the schedule.** Once a period has a schedule, *Use draft N* and *Add draft N to the schedule* ask for the day it starts from: the start of next week by default, tomorrow at the earliest. Shifts before that day stay exactly as they are, so schedules can go out with notice, and a new draft no longer replaces days already worked. Only the people whose shifts change are asked to look again.
- **People imports change contract hours from the effective date.** A row with an `effective_date` now starts the new hours and days a week on that date, like its lines of business, and the contract before ends the day before. The preview says what the contract becomes and from when.
- **Zoom Contact Center connector (beta).** Connect it under *Settings → Connections*: it's checked with Zoom before saving, Zoom's statuses come pre-mapped, and agents are linked by email the first time. Agent states arrive live for adherence and the wallboard, and queue volumes come in every 15 minutes as volume history for forecasting, with 13 weeks of history when a queue is first matched. A connection's page shows its health, with a diagnostics file for support.
- **`erlangly upgrade` is safer.** It brings itself up to date before upgrading, never goes back to an older version unless you name one, and always means the latest public release: a version named when installing is no longer remembered.

## 0.8.32 (2026-09-30)
- **Schedule some lines of business without touching the others.** In a schedule period, *For some lines of business…* generates a draft for the lines you tick. It schedules only their people, around the shifts they already have on the other lines. *Add it to the schedule* replaces only those lines' shifts from today on: the others stay exactly as published, and only the people whose shifts changed are told. Useful for a new line of business starting mid-schedule, or for regenerating one line.

## 0.8.31 (2026-09-30)
- **Connect Claude, ChatGPT and other AI assistants by address.** Once an admin turns AI assistants on (*Settings → AI agents*), a person pastes your Erlangly's address with `/mcp` on the end into their assistant, signs in to Erlangly as usual (password or SSO), and chooses what it may do: only read, or read and change. No token to copy. It never sees other people's personal details, and it can't publish schedules.
- **See and disconnect connected assistants:** your own under *Your account*, and everyone's for admins under *Settings → AI agents*. A connection ends by itself after 30 days without use, and sooner for people who must use SSO.

## 0.8.30 (2026-09-30)
- The live forecast page picks its days with a **From and To date picker**, with *Today* and *This week* shortcuts, instead of a button per week. It shows up to five weeks at a time, and a single day shows its intervals.

## 0.8.29 (2026-09-30)
- **Moving someone off a line of business vacates their shifts on it.** When their assignment ends, by hand or by a people import, their shifts on that line from then on are removed, for the planner to fill. The schedule is flagged as needing regenerating, with who moved and from when, and they're asked to look at their schedule again. The import preview says how many shifts each move removes. Days that have gone by are never touched.
- Shrinkage rates can be entered to a hundredth of a percent (like 0.63% for 15 minutes of coaching a week), not just in half-percent steps.

## 0.8.28 (2026-09-30)
- **One live forecast per line of business.** The Forecast page shows each line of business's live forecast (everything published for it, as one) and its drafts, instead of a growing list of published pieces. The live forecast has its own page, a week at a time, with the same figures, accuracy and day-by-day intervals as a forecast.
- **Nothing replaced is lost.** When a published forecast takes over days, what it replaced for them is archived, not deleted, and each line of business has a forecast **history**: every publish, who made it, the days it added and what it replaced.

## 0.8.27 (2026-09-30)
- **AI assistants and scripts get less personal data.** The API and MCP leave out other people's email addresses, ACD IDs and time-off notes, since what an AI assistant reads goes to the company that makes it. People still see their own. An admin can make a token that includes them, for scripts like an HR sync.
- **Erlangly only answers to its own address** once one is set (with `TLS_DOMAIN`, in *Settings → Email*, or by the installer), and to its IP addresses. This protects against pages elsewhere reaching it through a borrowed domain name. If people reach your Erlangly by a second name, set the address to the one they use.
- **Sturdier AI connections.** Odd requests from an assistant get a clear error instead of a failure, requests are limited per address as well as per token, and a draft with nothing to cover no longer reports 100% coverage.

## 0.8.26 (2026-09-30)
- **Move people between lines of business by import.** In a people import, the lines of business in someone's row are now theirs from then on: any others end the day before. A new optional `effective_date` column says when (today if blank, and never in the past), so you can prepare a move for next Monday. Leaving the cell blank still changes nothing. The preview says who leaves and joins which line, and when, and undo puts it back.

## 0.8.25 (2026-09-30)
- The file picker on the import pages looks like the rest of Erlangly: its *Choose file* button is centred in the box, with the file name beside it.

## 0.8.24 (2026-09-30)
- Adding or editing an ACD queue on a line of business saves again. Before, *Add queue* and *Save* did nothing.

## 0.8.23 (2026-09-30)
- **A line of business's published forecast is its forecast over time.** Publishing a forecast now merges it in: a published forecast already covering some of its days keeps only the days the new one doesn't cover (split in two if the new one sits in the middle). No day has two published forecasts, and none is left without one. This replaces 0.8.21's refuse-and-unpublish rule, and *Unpublish* is gone.
- **Days that have gone by stay as they were forecast.** In a published forecast they can't be overridden, and *Recalculate* only changes today onwards, so accuracy is measured against what was really forecast.
- **Forecasts are made from today on.** A new forecast can't start in the past, and one that starts in the past can't be published.
- **New forecast for one or more lines of business.** Tick the lines you want; each gets its own draft for the same dates and history. This replaces the *Forecast every line of business* button.

## 0.8.22 (2026-09-30)
- **Works with your AI assistant.** Claude, ChatGPT, Copilot and other assistants that speak MCP can connect to Erlangly and answer from your schedules, forecasts, coverage, adherence and the floor, or ask for, approve and turn down time off, each as the person whose token it uses and with their role. Read-only tokens only look; nothing can publish a schedule. It's off until an admin turns it on under *Settings → AI agents*, which then shows the address to give your assistant.

## 0.8.21 (2026-09-30)
- **A line of business has one published forecast for any day.** Publishing a forecast whose dates overlap a published one is refused, naming it and the days they share; unpublish that one first with the new *Unpublish* button. Before, publishing turned the whole overlapping forecast back into a draft, which could leave some of its days with no published forecast. Drafts can still overlap, so you can compare versions.
- **API tokens fit for AI agents.** New tokens are read-only unless you let them change things, and they expire after 30 days, 90 days or a year. They stop working when their person is turned off, and within 30 days for people who must sign in with SSO. Making and revoking them is in the audit trail. Admins see everyone's tokens in *Settings → AI agents* and can revoke any. Existing tokens keep read-and-write access and now expire in 90 days.
- **The API reads more:** forecasts with the agents each interval needs, schedule periods and their drafts, coverage through the day, adherence by person, team or line of business, the floor right now, and one person in detail. Staff only, as on the pages.

## 0.8.20 (2026-09-30)
- **Forecast every line of business asks first**, and says what it will make: which lines of business, for which dates, from how much history, and that nothing is published until you check and publish each draft. The button is hidden when every line of business is already forecast for the next planning period.

## 0.8.19 (2026-09-30)
- **Delete a draft forecast.** Draft forecasts have a *Delete* button on their page and in the list on Forecast, and ask before deleting. Published forecasts can't be deleted, since staffing and scheduling use them: publish another for those dates first, and the old one becomes a draft you can delete. Deletions are recorded in the audit trail.

## 0.8.18 (2026-09-30)
- **Discard a draft you don't need.** A schedule period's drafts each have a *Discard* button, so a draft made in error no longer sits there for good. The schedule itself, a draft still being generated and the period's last draft can't be discarded; the other drafts keep their numbers.
- **Settings → Export** gives you everything this install holds as a .zip of CSV files, one per table, with secrets left out. It's made in the background and kept for a week, and exports and downloads are recorded in the audit trail. `erlangly export` does the same on the server.

## 0.8.17 (2026-09-30)
- **Sign in with your company account.** Settings → Sign-in connects Erlangly to Microsoft Entra ID, Google Workspace, Okta or another OIDC identity provider. You test it by signing in yourself before turning it on. Only people you've invited can sign in, and only with an email address in the domains you allow; with Microsoft, only members of your organisation, not guests. An SSO sign-in lasts 12 hours.
- **Require it** for staff or for everyone, keeping one or more break-glass admins who can still use a password; each of their password sign-ins is emailed to the other admins. Locked out? `erlangly sso off` on the server stops requiring it.
- Schedule's *Start here* shows the two ways to begin side by side: the sample data, or the steps to set up your own.
- The licence and pricing pages state the refund policy, as does the EULA (sections 6 and 9).

## 0.8.16 (2026-09-30)
- Removing the sample data also removes the schedules you made from it while trying Erlangly out, as long as they weren't published and hold none of your own people's shifts.
- Forecasts longer than a week are named for their dates ("Billing, October 4, 2026 to October 31, 2026") instead of "week of".
- *Forecast every line of business* also makes a forecast for a line of business whose forecasts leave some of the days out.

## 0.8.15 (2026-09-30)
- A new forecast covers the same weeks as a new schedule period, from your organisation's week start. It used to start on a Monday, so with Sunday weeks a schedule's Sundays had no forecast.
- *Forecast every line of business* on the Forecast page makes a forecast for each line of business with history, in one go.
- When lines of business have no published forecast for some days of a schedule, the draft says so once, naming the days, instead of once a week for each. A forecast covering only part of a week no longer counts for the rest of it.
- New organisations start their weeks on Sunday. Yours keeps its setting (Settings → Organisation).
- A new install opens with a choice: look around with the sample data, or set up your own, with the steps in order. The sample lines of business now plan for realistic shrinkage, and removing the sample data works after you've forecast or scheduled it.
- The installer says when a new server is still installing its own updates, and waits for them.

## 0.8.14 (2026-09-29)
- When the mail server can't be reached at all, Settings → Email says so and names the likely cause: some hosting companies, DigitalOcean among them, block outgoing mail ports on new servers. Before, it said "execution expired".

## 0.8.13 (2026-09-29)
- Licence keys from the Erlangly store (trials now, purchases soon) are accepted alongside the keys we issue by hand. Rule packs are still only accepted with our own signature.

## 0.8.12 (2026-09-29)
- When your mail server refuses an email and hangs up straight away, as Google's SMTP relay does, Erlangly now shows what the server said (for example "Invalid credentials for relay") instead of "SSL_read: unexpected eof while reading": on Settings → Email for test emails, and in the log for emails sent in the background.

## 0.8.11 (2026-09-29)
- Copies off the server with Litestream: set `LITESTREAM_REPLICA_URL` and its two keys in `/etc/erlangly/erlangly.conf`, and every change to the database goes to your S3-compatible bucket within seconds. A new server with the same settings restores the data on its first start. On a server installed before 0.8.9, get the new `erlangly` command first (see 0.8.9).
- After such a restore, Settings → Email asks for the mail server password again instead of failing.

## 0.8.10 (2026-09-29)
- get.erlangly.com/images also lists the releases before 0.8.9, so installing or going back to one of them works with the new `erlangly` command.

## 0.8.9 (2026-09-29)
- `erlangly install` and `erlangly upgrade` download Erlangly by the image digest listed for each release at get.erlangly.com/images, never just by its tag, so the image you run is the one we built. On a server installed before 0.8.9, get the new `erlangly` command first: `curl -fsSL https://get.erlangly.com/erlangly | sudo install -m 755 /dev/stdin /usr/local/bin/erlangly`.

## 0.8.8 (2026-09-29)
- Pay-once licences: `erlangly upgrade` installs releases up to the licence's updates date, and new rule packs follow the same date. After it, your current version keeps running.
- Settings → Licence shows when a pay-once licence's updates end, and admins are told 30 days before.
- `erlangly licence` shows the plan, agents and updates date on the server.

## 0.8.7 (2026-09-28)
- *Invite to sign in* says why nobody can be invited: everyone can already sign in, email addresses are missing, or the list is only sample people.

## 0.8.6 (2026-09-28)
- Invite a whole roster at once: *Invite to sign in* on People emails an invitation to everyone on the list who has an email address and can't sign in yet.

## 0.8.5 (2026-09-28)
- Swaps only offer colleagues' shifts that neither person is already working during, so an agreed swap can always be approved.
- The installer says when a private image needs a registry token.

## 0.8.4 (2026-09-28)
- Runs behind your own HTTPS proxy: set `ERLANGLY_URL=https://wfm.example.com` (with `ERLANGLY_HTTP_PORT` for another port) and Erlangly trusts the proxy's HTTPS, so sign-in, forms and the live wallboard work.

## 0.8.3 (2026-09-28)
- Fixes 0.8.2's first start on a new server, which stopped while making the setup link.

## 0.8.2 (2026-09-28)
- A new install is set up through a secret one-time link that `erlangly install` prints (`erlangly setup-link` shows it again), so nobody else can claim a fresh server.
- Passwords need at least 12 characters, and a blank one no longer accepts an invitation or resets a password. Sessions last 30 days.
- A supervisor's own time off waits for another supervisor.
- A strict Content-Security-Policy; SMTP requires STARTTLS unless set otherwise; the install warns when it serves plain HTTP.
- The `erlangly` command keeps its files private, reads its settings instead of running them, and the installer only runs once fully downloaded.

## 0.8.1 (2026-09-28)
- Fixes from a code review: periods with shift swaps can take a new draft; expired swaps can't be approved; coverage counts only planned activities; recorded exceptions survive shift changes and swaps; ACD agent IDs match their connection; supervisors can't decide their own requests.

## 0.8.0 (2026-09-28)
- Personal API tokens and a JSON API that acts as you, with your role.
- `erlangly schedule`, `erlangly volumes import` and `erlangly timeoff` on the server.
- Email through your own mail server: invitations, password resets, published schedules, time-off and swap decisions.
- Nightly backups on the server, and a daily update check you can turn off.

## 0.7.0 (2026-09-28)
- Connections for your ACDs, with their own tokens, agent IDs and state codes.
- Adherence scored every 15 minutes against the published schedule; the wallboard on real schedules.
- Exceptions (late, sick, meetings, overtime), reported by agents and approved by supervisors.
- Saved wallboard views, alarm times, and an adherence report by person, team and line of business.

## 0.6.0 (2026-09-28)
- Agents see their own schedule on their phones and say they've seen it.
- Time off: asking, approving, importing; generation leaves it free.
- Shift swaps between agents, checked against labour law.

## 0.5.0 (2026-09-28)
- Labour-law rule packs (Canada, Jamaica, United States), holidays, and checks on generation, edits and publishing.

## 0.4.0 (2026-09-28)
- Schedule periods, generated drafts, hand editing and publishing.

## 0.3.0 (2026-09-27)
- Volume history, forecasts and Erlang C staffing.

## 0.2.0 (2026-09-27)
- Sites, lines of business, teams, people, CSV import, licence keys and sample data.

## 0.1.0 (2026-09-27)
- Sign-in, roles, first-run setup, invitations, the audit trail and the installer.
