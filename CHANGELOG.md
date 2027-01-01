# Changelog

## 0.1.23 (beta)

- Ask Buoy no longer taps on a loose match. "Tap cart" used to press "Clear cart". Now every word must fit.
- Ask Buoy now shows the AI which buttons fit. The AI picks one. To let Buoy tap a clear match by itself, set `controlMatch` to `.local`.
- Even then, it won't tap a button that says delete, cancel, pay or sign out.
- It fixes small typos in a short ask. "Go offlne" now works.
- "Go back" now goes back one screen.
- Does your app have its own Offline page? "Go to offline" no longer cuts the web.

## 0.1.22 (beta)

- Buoy no longer says "Tapped" when a tap did nothing.
- A tap on a stepper's + or - now changes the value.
- A tap on a menu picker now opens the menu.
- A tap on a table row now picks the row.
- A tap on a text field now puts the cursor in it.
- Some things need a real touch. Buoy now says so.
- You can now tap these by name: an alert's button, one part of a segmented control, and Back. Buoy used to see two of each.

## 0.1.21 (beta)

- A tap on a button that is off now says so. It presses nothing.
- If a pop-up covers one of two matches, Buoy picks the one you can reach.
- A tap on a card no longer presses a button inside it, like Delete. Name the button to press it.
- Buoy hides more kinds of sign-in tokens, also in text that was cut.
- Do a few buttons match a tap? Buoy now names the row of each one. If it can't, it gives the spot on the screen.
- Buoy blocks loose taps that delete, pay, or sign out.

## 0.1.20 (beta)

- Network's Overridden strip shows one row for each rule. It used to fill up when a call ran again and again.
- Rules that match a request body keep their own row.

## 0.1.19 (beta)

- One sign-in for everything. Sign in once on your computer with Buoy Desktop or `buoy login`. Then keep Desktop or the MCP open.
- You need no key in the Simulator. A Debug build gets a dev token from Desktop or the MCP by itself. You don't add `BUOY_LICENSE_KEY` to your Xcode scheme.
- A key in code, or a good `BUOY_LICENSE_KEY`, still comes first. If that token ran out, Buoy asks Desktop for a new one.
- Buoy saves the token in the Keychain. It gets a new one when 25 days are left.
- A token from `buoy login` with less than 5 days left shows a note: "Your dev token runs out in N days. Open Buoy Desktop, or run buoy login."
- Your test apps follow the sign-in on your computer. Sign out of Desktop, or run `buoy logout`. Then they sign out in about 15 seconds. Sign in as someone else, and they switch. Sign in again, and Buoy comes back on.
- An account key or bot key in code stays on. A dev token you pass in code from your env file follows your computer, like any file token.
- A sign-in inside the app wins. Your computer won't change it.
- Sign out in the app, and Buoy stops asking your computer. It asks again once you sign in or set a key.
- A release build never asks.
- An iPhone on USB or Wi-Fi can't ask your computer. Sign in there with the QR code card, like before. Or run `buoy login` in your app's folder.
- A sign-in lasts up to a year. Each time you use Buoy, the year starts over.

## 0.1.18 (beta)

- Big data no longer freezes Buoy's tools.
- Events with 20,000 rows and Routes with 5,000 used to freeze. Now they open in less than 0.6 seconds.
- Console: one 10 MB log took 9.8 seconds. Now it takes 0.23 seconds. A log keeps its first 4 KB, and Console keeps 4 MB in all.
- Storage: removing 10,000 keys took over 65 seconds. Now it takes 4.8 seconds. Storage history keeps 32 KB of each value and 8 MB in all.
- Time Machine: 200 saves took 12 seconds and 1.2 GB. Now they open in half a second.
- Images: a data: link over 4 KB shows in short form. Images over 2048 px or 8 MB get an HD badge.
- Long lists show one page at a time, with a Show more button. Desktop gets 2 MB of each tool at most.
- Ask Buoy: a tool result over 4 million letters turns into a short note. The model can then ask for a small part. This matches React Native.
- Database: a big table froze the app for 20 to 30 seconds. Now a cell shows its first 1,000 letters. A page holds 50 rows and 25 columns, and 1.5 MB at most.
- Tap Send right as a bug report ends, and it sends now. Before, that tap could get the old answer back. Then the bug did not send.
- First part of the Memory Leaks tool. It finds things that stay alive after a screen goes away. It uses the same rules as React Native. Desktop and the MCP can call its six actions. Each one needs Pro and a dev build. It can't watch screens yet. So `Buoy.start` does not turn it on.
- New Sentry tool. It comes inside Buoy. Set two hooks where you start Sentry. Then call `BuoySentry.register()`. Buoy counts each envelope, event and lost event. It hides secrets in the copy it keeps. Open SENTRY in the Buoy menu to see the rows. Desktop and the MCP see the same data as on React Native.
- Sentry now looks for private data in what your app sends. It finds emails, tokens, card numbers, phone numbers and map spots. The SENTRY panel lists each one and where it is. It never keeps the full value. It skips a secret field that is blank or `[Filtered]`. It works the same as on React Native.
- The old-data test now uses the same words as RN. The "still changing" note says how things looked at that point. A restore problem comes first in the notes. Once the test is done, it shows just one time. While the test waits, the card shows the restore problem too.
- Say Buoy can't save the old-data test's note. The test now stops with `not_started`. It does not restore. The app does not reload.
- The old-data test works more like RN now. The "still changing" note rounds the wait, so 1.5 seconds says 2 s, not 1. A failed test with no report no longer comes back after each restart. A test that can't start no longer wipes out the last saved report. If you start a new test while the old check still runs, the old check stops. Its result can't land on the new test.
- The old-data test now sends values, like RN. The MCP and Ask Buoy get each old and new value. Buoy hides a value if its name or text looks secret. Keychain values stay hidden. A very big value shows a short note. The card on the phone still shows key names only. After a restart, the MCP gets key names only.
- Screen reads can't see a column's default now. Each one sits in a `buoy-secret-view`, like the cells. `describe_screen`, `hitTest` and Ask Buoy read it as "Hidden values". They still see the column names. You still see the default on the phone.
- New Database tool (Beta). Call `BuoyDatabase.registerDatabase("main", url: fileURL)` with a SQLite file. It works with raw sqlite3, GRDB and Core Data. Open DATABASE in the Buoy menu to see tables and rows. You can run one read-only query too. The MCP and Ask Buoy can read it as well. It needs Pro and a dev build. Buoy hides cells that look like passwords or keys. Tap Show hidden to see them on the phone. A query stops after 10 seconds.
- Swift apps now answer the `hitTest` action. So the MCP's `native_inspect` works on iOS. It also says if Buoy is on top.
- The old-data test now limits its waits, like RN. Each wait is 60 seconds at most.
- Buoy starts tucked at the right edge. Only a small grip shows. It stays tucked each time the app opens, until you tap or drag it. After that, it opens the way you left it.
- No tip shows while Buoy is tucked. The dial does not open by itself before the first touch. The sign-in button waits behind the same grip.
- Buoy is smaller. Backgrounds are now just Off and Deep Field. A saved pick of an old one loads as Deep Field.
- Calling `Buoy.start` again no longer adds its listeners twice. A new key still gets used.
- A console line with a bad byte still shows up. It used to be dropped.
- Network lets go of a held reply body sooner. This uses less memory.
- A strange card count from the Bug Links server no longer crashes the app.
- Big app state no longer freezes Buoy. Trees and diffs show a page of rows at a time. The split diff shows up to 2,000 lines.
- Network Copy makes its text when you tap Copy. A burst of 25 web calls used to freeze it for 14 seconds. Now it takes 1.2 seconds.
- Events Copy opens fast with big events. A tap used to take 1 second. Now it takes 0.08 seconds.
- The edit view shows text over 10 KB as a short preview with a Copy button. You can't type into it. Storage edits on big data used to take 2 seconds. Now they take 0.1 seconds.
- Desktop and the MCP now see GraphQL errors from Swift apps. A web call shows how many errors came back. It shows if some data came back too. The error words only go with the body.
- Desktop and the MCP now see the deep link list from Lifecycle. Each link shows how it came in and where the app went. Values in the link stay hidden.
- Time Machine restores like RN now. A saved scope still holds when you pick items to skip. A whole MMKV instance can be skipped by its name. A restore tells you how many items you skipped. A source you turned off stays as it is, and a reload restore leaves it out. Old MMKV ids in a saved skip list are kept next to the new ones.
- The old-data test now works from the MCP and Ask Buoy. Use `migrationTest`, `migrationResult` and `migrationDismiss` in Time Machine.
- Light gray text is now `#8E8E93`. It is easier to read.
- Network marks a call with GraphQL errors as GQL ERR. It says PARTIAL if some data came back too. The Error filter counts these calls. The detail view lists the errors.
- Lifecycle has a new card, Links that came in. It shows each link and the screen that came next. Values in the link stay hidden.
- The `openURL` log now shows only the link's shape. It used to show the whole link.
- Time Machine has Test old data. It loads old storage and reloads the app. Then a card shows what changed. It lists keys only, never values.
- Two MMKV keys with a `/` in them no longer mix up in Time Machine. Old points still open.
- Events has a Sockets source. It shows when a socket opens, closes or has an error. It shows messages Buoy pushed in too. A row never holds the message text.
- The Render source in Events now says RENDER. It used to say STORAGE.
- After a relaunch, Desktop gets only the route's shape. A raw path with a secret no longer leaves the phone. Logs show only the shape too.
- Lifecycle has a new `clearLinks` action. It clears the list of links.
- The Allow card in Ask Buoy now names what it will tap. It used to just say Tap.
- After you press Stop, Ask Buoy runs no more calls. No Allow card shows up.
- Ask Buoy now knows put, write and insert, as in "put zelda into search".
- Ask Buoy can use a short tool list. It is off unless you turn it on. Set `AskBuoyConfig.toolLayout` to `ProviderToolLayout(layout: "two-level")`. The model gets network, storage and console. It finds the rest with `buoy_list_tools`, `buoy_describe_tool` and `buoy_call_tool`.
- Ask Buoy tells the model when tools load or leave during a turn. `AskBuoySession` has `setContext` to send new app notes.
- A plain mock ask keeps the same recipe until its round ends. A mock checks if its list is loaded before it reloads.
- Ask Buoy chat shows names like `MAX_PARTY_SIZE` as typed. A `_` makes italics only at the start or end of a word.

## 0.1.17 (beta)

- Pushing a fake message into a socket, or sending one, no longer crashes the app on iOS 18 and older.
- Taps in a bug case now have their real time. Each tap picture sits next to its own tap.
- A part inside `buoyMask` is boxed even when it sticks out past the mask's edge.
- Signing out ends a socket Block or Freeze, so the app's messages flow again.
- A socket made with `URLSession.shared` shows as open right away. It used to wait for its first message.
- Stopping an Ask Buoy turn also stops the AI call it was waiting on.
- A hidden secret in a link shows `[hidden by Buoy]` once, not twice.
- Network now has a Sockets screen. It shows each WebSocket your app opens with `URLSessionWebSocketTask`. You see each message sent and got. You also see when a socket opens, closes or has an error.
- A reply is tied to the message that asked for it. Buoy shows how long the reply took.
- Problems turn red. A reply may never come. A socket may reconnect too much or fail to sign in again and again. It may not connect at all. Two sockets may be open at once. The app may send on a closed socket.
- Tokens and passwords in a message show as [hidden]. Buoy hides them before it keeps the message.
- Tricks (Pro) can push a fake message into your app. They can also drop, kick out, freeze or block a socket.
- The sockets list goes to Desktop and to the MCP `get_sockets` tool. `socket_action` works too.
- Bug Links cases now have pictures of the app. Each tap gets a picture too. Password fields are always boxed out. Text and images are boxed out too. So are text fields. You can turn that off. Mark your own secret parts with `buoyMask`. A case that is too big keeps fewer pictures. Cases with pictures from other phones keep them when they load here.
- Ask Buoy now uses Buoy's own AI if you set nothing up. A config with its own endpoint works the same as before.
- A hint you close now stays closed on all your devices. The list is saved on your account.
- Settings now has Hide Buoy. Hide it for 5 minutes, 1 hour, the rest of today, or until you turn it back on. Tap the top left corner five times to bring it back. Code can call `Buoy.hide()` and `Buoy.show()`.
- The Show Buoy switch on buoy.gg can hide Buoy in all your apps.
- The first-run hints have a new look. They all use one dark card with a green Got it button.
- The sign-in card has an Open buoy.gg button above the QR code.
- You can now sign in to Buoy in a build that has a key. The Pro tab has a Sign in button. The key stays on.
- The Ask Buoy error card has a Sign in button too. After you sign in, it asks again.
- If you are signed out, Upgrade to Pro now shows the sign-in card first. Tap See plans for the plans.
- You can now sign out of a Buoy key on the Pro tab. The key stays off, even when the app starts again. Tap Use the Buoy key again to get it back.
- If you just paid, you get Pro sooner. When the app starts or comes back, Buoy asks buoy.gg for your plan. It asks once your sign-in is 5 minutes old.
- If you are signed in but this build needs a paid plan, the button says Plan needed. Tap it, and Buoy checks your plan right away.
- Ask Buoy no longer hides a `{{secret:NAME}}` stand-in. It holds no secret. A real password is still hidden.
- Ask Buoy can make lots of fake rows in one step. It writes one row and a count, and the app fills in the rest. Names, emails, dates and more look real.
- `{{image:1200x400}}` makes a test picture of that exact size on the phone. Each row gets its own color and number.
- New rows can be added to a list with `$append`. They copy the fields they leave out from a real row.
- When every step works, Ask Buoy can stop after one round. You wait less.
- Apps can give Ask Buoy mock recipes with `defineMocks`, `apiListRecipe` and `failRecipe`. A plain ask like "add 40 friends" or `/mock friends 40` runs on the phone with no AI call.
- A recipe can name its screen. Then it only runs while that screen is open.
- A recipe can make web calls fail. They can fail every time, every other time, or once and then work.
- A Network rule can now fail each call once and let its retry through (`firstTry`).
- Mock rows end when the app restarts, so a bad row can't break every launch. The chat says the mock data was cleared.
- A recipe can add rows to a list the app has not loaded yet. The rows show up the first time it loads.
- Plain asks run with no AI call. Some are "go offline", "back online", "undo that" and "tap the Privacy tab".
- Apps can give each screen a note with `ContextPack.screens`. Ask Buoy picks screens by their notes.
- "503 on the store api" now makes that error happen. A question about an error only reads.
- In a release build, Ask Buoy asks before it taps. A card for typing into a field never shows the text.

## 0.1.16 (beta)

- Tokens, cookies and keys are now hidden before they leave the app. Buoy Desktop shows `[hidden by Buoy]` in their place.
- In a debug build, click Secrets hidden in Buoy Desktop to see the real values. A release build always hides them.
- Bug Links can now only be pointed at buoy.gg, your app's server or a local dev server.

## 0.1.15 (beta)

- In a release build, the header that acts as another user now needs a paid plan and the Buoy menu on screen.
- A bug report keeps each saved value's type, even when its name sounds secret. Before, a report like that could fail to load.

## 0.1.14 (beta)

- A loaded bug's block no longer stops Buoy's own sign-in. Before, the pill said to sign in, but that sign-in could fail.
- The FAKE NETWORK pill now builds on Xcode 16.

## 0.1.13 (beta)

- Scenarios, Network rules, slow or offline modes and bug loading now work in release builds. That means ad hoc, TestFlight and App Store builds. They need a paid plan and the Buoy menu on screen.
- An amber FAKE NETWORK pill shows while a rule or a speed setting is on. Press and hold it to stop.
- With no paid plan or no menu, saved rules and scenarios do nothing.
- If your plan or sign-in ends while a bug is loaded, the recorded replies stop. Every web call stays blocked, so the bug's data can't reach real servers. A pill says so. Sign in to fix it, or hold the pill two times to use real calls. If no one does, the block ends by itself after 24 hours.
- Record a flow still needs a dev build.

## 0.1.12 (beta)

- New tool: Bug Links. Tap the bug button once. Buoy saves the app's state, web calls, logs and taps. It copies a link to the bug. A teammate opens the link and sees the same bug.
- Bugs are locked on the phone. Buoy keeps your team's key, so signing in just works. Buoy never opens a bug unless your team asks.
- The team bug list shows your team's bugs in the app. Tap Load to open one in your dev build.
- If Ask Buoy's first model fails, the backup model now gets the same question. Before, the server turned it away as a repeat.

## 0.1.11 (beta)

- Ask Buoy matches the newest React Native engine. Undo a fake web reply, and the screen loads fresh data. Undo All says how many steps it undid. A broken tool call from the AI gets fixed when it can.
- Ask Buoy pick lists work like React Native. A long list shows every choice. The count of more choices only counts the ones that match your search.
- If Ask Buoy is turned down, or runs out of steps, the chat ends with an error card. A dropped connection is tried once more.
- A tap that finds nothing now fails out loud.
- A phone set up from another phone's backup now gets its own device ID. Before, it kept the old phone's ID, so the two phones counted as one device. App updates keep the same ID.
- `BuoyAsyncImage` shows an image at full size again. A small placeholder had made it small and blurry. In a set frame, it still loads at the frame's size, like React Native.
- Env hides every Buoy key name, from every place, `Info.plist` too.
- Events export filters first, then cuts to the limit.
- The data explorer shows every child now.
- Jank labels use the same 66% line as the counts.
- Network Clear works while capture is off. Before, the old rows stayed on screen.
- The Routes tree matches React Native. Catch-all routes sort last.
- Time Machine wipes leave switched-off sources alone. Snapshots are saved before old ones are deleted.
- Team admins can hide Memory Leaks and OTA Updates.

## 0.1.10 (beta)

- `Buoy.start` now adds the Buoy overlay by itself. You don't need `.buoyDevTools()` anymore. Use it only to set options. Set `headless = true` to show no Buoy UI.
- Leave `licenseKey` out, and Buoy reads `BUOY_LICENSE_KEY` from your Run scheme. Your code names no key. `buoy login` sets it up for you.
- The sign-in card now says to run your app again from Xcode.
- You can share a scenario with your team. Open one saved on your phone. Tap Share with team. Your team sees it in Scenarios in the same app. It is marked Team.
- A team scenario can't be changed in the app. Make an editable copy to change it.
- The person who shared it can take it off the team. So can a team admin.
- Refresh gets the team's list again. Buoy keeps a copy, so the list still shows when you are offline.
- You need to sign in, or use a `buoy login` token, on a Business team. Bot keys and plain keys get no team list.
- Undo still works if a teammate changes or removes a scenario while it is on.

## 0.1.9 (beta)

- Team roles. A team admin picks the tools each role sees, on the Team page at buoy.gg. Your menu then shows only those Buoy tools. Your app's own tools always show. A role with no list sees every tool.
- A tool that is open closes when your role hides it.
- If your role has no tools, the dial says so. Settings shows your role.
- Help text now gives the full sign-in command, `npx --package=@buoy-gg/core buoy login`. The short `npx buoy login` ran a package that isn't ours.
- Ask Buoy no longer calls your app "a React Native app" when it doesn't know the app's name.

## 0.1.8 (beta)

- Routes works in UIKit apps with no setup. Buoy reads the screens from your view controllers: the tab you're on, its navigation stack and anything shown on top. `ArticleViewController` shows up as `/article`, with its title as a param. Going back works too. Events and Time Machine get the screen as well. Your own `BuoyRoutes.configure` or `.buoyRoute` still wins. Turn it off with `BuoyRoutes.trackUIKitScreens = false`.
- A tool's panel saves its size and spot as soon as it opens, like React Native. Before, it saved only after you dragged or resized it.
- An undo from Buoy Desktop or MCP now stays done after a restart. So does an undo in the tool itself. Before, Ask Buoy said those changes were not undone.

## 0.1.7 (beta)

We ran Buoy in the Wikipedia and Mastodon apps. These fixes came from that.

- Ask Buoy's second message with Claude no longer fails. It sent back Claude's notes from the last message, and Claude said no. Now it sends only this message's notes, like React Native.
- An app with no key now shows "Sign in". It used to say "Checking…" and never stop.
- The daily ping keeps its id in Buoy's own files, like React Native. Your app's storage list no longer shows it. An id from 0.1.6 moves over once.
- Over MCP, one web call now shows its method, its link and its status. It also says when an override sent the answer.
- AI agents can open the Buoy menu and Settings by name. So can VoiceOver.
- Agents can tap Buoy's own Settings and its first card while the dial is open.

## 0.1.6 (beta)

Every Swift tool but Sentry now works like React Native. We ran React Native's own tool tests on the Swift app, and all 1,048 pass. Tests that need JavaScript are skipped. That covers Redux, Zustand, Jotai, React Query, JS Top and Three.

- Your Buoy data is now saved where React Native saves it, in the same shape. That covers tool settings, Time Machine, Events, Routes, Scenarios and the license cache. Old saves move over once.
- The license remembers its last answer. When the server says to wait, it waits. Times in it round down, like JavaScript. A free account no longer looks locked for a moment.
- New floating tools: `openFloatingTool`, `dismissFloatingTool`, `registerPersistentFloatingTool` and `BuoyFloatingTool`. They work like React Native's.
- New `NetworkConditionsControl` view. It sets slow or offline web calls, like React Native's.
- New Clock timers: `BuoyClock.after`, `BuoyClock.every` and `BuoyClock.sleep`. They follow the Clock tool when you jump the time.
- Storage logs each UserDefaults write as its own event, even a write that repeats a value. A typed edit saves after 300 ms. Pins use the key name. Buoy's own keys stay out of the list.
- Events shows only what happened after it started. Web calls from before then count as old. Clear works. The list keeps 200 events. The render source starts off, like React Native.
- Time Machine keeps one file per snapshot, like React Native. It can save Keychain items. Its bar opens with a tap, so a drag can't hide it.
- Routes reads `/user/[id]` as dynamic. Names look like Expo's, such as `route-bench/[step]`. Only repeated route events fold together. The list holds still while paused.
- Scenarios has React Native's 14 demo scenarios. The recorder now plays back long presses, switches and sliders.
- Location uses the Permissions tool's answer. A one-time read works while a watch runs. Fences draw on top of places on the map.
- Notifications read the reply text a user types. They see the tap that opened the app. A banner no longer shows unless you asked for one.
- Assets: `UIImage(named:)` marks its file as loaded on its own. For SwiftUI's `Image("name")`, still call `markLoaded`.
- Images keeps one record per view, sized like the view.
- Impersonate: wipe and sign out work like React Native. A bad pattern no longer breaks it.
- Console shows Buoy's own logs and keeps logs when Preserve is on.
- Bench no longer shows a Reanimated row. Swift has no worklet thread.
- Debug Borders finds SwiftUI ids. Highlight now shows the "state" and "parent" reasons for a draw.
- Ask Buoy's sheet springs back 2.5 s after it drops, like React Native.
- Every press style takes taps across its whole row.

These two came out in 0.1.5 but were left out of its notes:

- Buoy sends a small, anonymous ping once a day. It only runs in dev builds, never in an app you ship. It holds a random id, the Buoy version, the platform, your plan and "swift". It holds no app or tool data. Turn it off with `config.telemetry = false`. Read more at buoy.gg/buoy/latest/docs/telemetry.
- A Pro app no longer shows as free for a few seconds after it starts. A sign-in let the app in before its Pro key was checked. In that gap, the app told Buoy it was free. AI agents then got "needs Buoy Pro" and stopped. Now the app waits for its key before it says free. A Pro answer still goes out right away.

## 0.1.5 (beta)

- Hosted Ask Buoy now answers with Claude Haiku 5.5 first. GPT-6 Luna is its backup.
- If Claude is down, Luna answers on its own. The other way round works too. If both are down, Ask Buoy says so: "Ask Buoy is down right now. We know, and we're working on it."
- Pick your model in Ask Buoy's settings. You can also pick it on buoy.gg, on the Ask Buoy tab. Your pick syncs between the two. It starts with your next new chat.
- The credits line now says about how many asks you have left.
- The one-time note now says where your question goes: Anthropic for Claude, or OpenAI for Luna.

## 0.1.4 (beta)

- Ask Buoy comes to Swift. Chat with it to check your app and use tools. Set up your model with `AskBuoyConfig` in `Buoy.start`.
- Adds Clock, Lifecycle, Location, Permissions, Bench, Highlight, and Debug Borders. The build now reads the full tool list from SwiftPM. Ask Buoy's tool data ships in the framework too.
- Long chats no longer freeze when the keyboard opens. The last reply and its buttons stay in view. The Changes list fits above the keyboard. Sheet headers stay on screen. The small chat icon sits below the status bar.
- Tool calls keep number values, such as status codes and delays. Fields that take more than one type now accept those types. Undo can put back a number you removed from Storage.
- Screen checks skip Buoy's own chat and controls. Screen reads hide them when asked.
- Images report Swift as their source. Blank mode hides images that are on screen. Image Overlay reset clears both flips.
- Storage keeps new events when you switch panel modes. Web call times now count the added wait.
- Route moves wait in order and check the shown stack. A jump pushes a screen. With no live stack, the result says it is not checked.
- Dev-only parts now work in your dev builds. Before, the binary always acted like a live build. Highlight did not record draws. Clock, Location and Lifecycle did not start. The Time Machine bar stayed hidden. Ask Buoy said "Release build" and blocked changes. Dev tokens were turned away. Buoy now checks your app's build when it runs.
- Dev builds now work without a paid plan, like React Native. You still need to sign in or set a key. Live builds, like TestFlight and the App Store, still need a plan.
- Two calls to the same web address are two rows, even 10 ms apart. A fast retry after a 401 no longer goes missing.
- The image savings check says when no WebP encoder is set up. It used to say ok with no file. Set `ImageSavings.encodeWebP` to add one.
- Ask Buoy can reset the route stack with `reset` on `navigate`.
- Opening a link no longer says it is inactive. Time Machine's tool text now lists its native reset tools. It now says which Keychain keys it can save.

## 0.1.3 (beta)

- Sign in with a code. Set `config.signIn = BuoySignInConfig()`, then tap "BUOY · Sign in". The app shows a QR code and a short code. Scan it, or type it at buoy.gg/activate, then tap Allow. This works in TestFlight builds with no key in the app. Add `app:` and your bundle id to your sites at buoy.gg first.
- Settings show "Signed in with Buoy" with a Sign out button while you're signed in.

## 0.1.2 (beta)

- Fixes a crash at launch in apps that call `BuoyNotifications.install()`. Versions 0.1.0 and 0.1.1 read notification permissions in a way that fails a Swift runtime check, so update to 0.1.2 before enabling Notifications.

## 0.1.1 (beta)

- `BuoyAsyncImage` no longer reloads forever inside a `List` row. The row's height change restarted the load, which cancelled the request each time, so the image never appeared.
- The Env tool no longer shows `BUOY_LICENSE_KEY`, so the account key from your Run scheme stays out of Buoy Desktop and MCP.
- Time Machine reports its current route and restore results in the format Buoy Desktop and MCP read. They showed "[object Object]" and "undefined" before.
- Tapping the navigation bar's back button through MCP now goes back.
- The first Events read over MCP now includes requests made since launch. It returned an empty timeline until something else had opened the Network tool.

## 0.1.0 (beta)

First public beta of the native iOS package for SwiftUI and UIKit hosts, with iOS 16 as the minimum deployment target and Swift 6 language mode.

- Network, Console, Storage, Env, Impersonate, Image Overlay, Images, Notifications, and Routes tools.
- Scenarios with reviewed drafts, execution outcomes, cleanup, and development-only UI recording.
- Time Machine with UserDefaults and registered MMKV snapshots, live restore, source selection, previews, and a floating restore bar with Undo.
- Events with native source filters, event details, copy formats, and persisted export settings.
- Assets with loose app resource inventory, explicit host load reporting, and baseline comparison.
- Native MCP discovery and supported actions, account admission, and capability reporting.
- UserDefaults required-reason privacy manifest in the shared UI resource bundle.
- `BUOY_SOCKET_URL` environment variable to point a physical device at Buoy Desktop without code changes.
- Startup warnings on a physical device when the broker URL is `localhost` or the local-network and App Transport Security entries are missing.

This version does not provide complete React Native parity. See the README for native integration requirements and platform limits.
