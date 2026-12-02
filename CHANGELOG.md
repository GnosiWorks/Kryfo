# Changelog

## [0.6.4] - unreleased

### Added
- Share Kryfo offline, from a phone or a computer: a Wi-Fi page with a QR code, a USB stick or SD card, or a message in a Kryfo chat. 4 words on both screens help you spot a mix-up. Both apps are offered: Kryfo and Kryfo for older phones.
- Clear chat for both: a 1:1 chat can be cleared on your side only or on both sides.
- Find by @name in the + sheet, and a People chip in search. Typing @ looks people up as you type.
- Names: the name you gave a contact comes first, then their @name, then their three words. Their @name is saved when you add them.
- Search finds chats by their three words, by name and in archived chats.
- Note to self syncs with your linked computers, files included, and notes can be edited.
- "Recording voice message" shows like typing does, with the same setting.
- Videos are made smaller before they go, to about 720p, and leave the clip's place, time and phone details behind.
- Save whole albums.
- More files open inside Kryfo: Markdown, logs and JSON with find, CSV and TSV as a table, SVG as a picture. PDFs show their page count, and office files get their own card.
- Formatting: a formatting bar, Markdown as you type, and spoilers. Links ask before they open.
- Seven reactions, and a group photo set by the admin.
- Fokia Emotes: a new sticker tab with six animated Fokias.
- Block AI and screenshots, under Your protections: stops screenshots, and stops Gemini and other assistants from reading Kryfo. On Windows it keeps Kryfo's window out of screenshots, screen recording and Recall, and it is on from the start on Windows 11.
- Light cover traffic, under Your protections: sends small dummy messages to your own inbox while Kryfo is in use. It pauses by itself when data saver is on.
- "What Kryfo can't stop": a screen in Settings > About, readable offline.
- Translation packs for Japanese, Korean, Bengali and Urdu, and Translate in the menu of every message. A line says when a translation went through English.
- Six new app languages: Amharic, Bengali, Burmese, Japanese, Korean and Urdu. 23 in all.
- Tap a photo you picked to see it full size before you send it.
- On a computer: Kryfo downloads its update and installs it after one click, on Windows and Linux, with every download checked against our signed release. "Start Kryfo with Windows", a "When I close the window" setting, and a tray menu.
- On a computer: create groups, rename them and add people. The phone makes the change, and it says "Made from your computer."
- On a computer: Open with hands a copy to the app you pick.
- On a computer: new message sounds, and one summary after it catches up instead of a notification per message.
- Tablets turn sideways and show chats side by side.
- Zoom a photo up to 6 times: it fills the screen, and a pull closes the viewer from anywhere.
- Hold a reaction to send it big: it plays large once for them too.
- Message requests show the sender's @name, checked against the name registry, with their three words small underneath.
- When you remove your @name, nobody can claim it for 30 days, and only you can take it back.

### Changed
- When someone adds you by QR code, you get a notification for their message request, as for a first message.
- On Fast, adding people, @names and people search go straight to our servers, as messages do.
- On Fast, translation packs download straight from our server.
- New @names need at least 5 characters.
- Photos go at one size for everyone, a little sharper than before. Send as a file to keep the original.
- Photos and videos in a chat show the picture only, without the file name.
- Smoother motion for swipes, sheets, switches and counts, and Kryfo keeps still when your phone asks for reduced motion.
- A message request you send shows one tick and a line: they see it in their requests and can accept.
- A request you send from someone's QR code says it sends when they accept.
- After you accept a request, the chat says their messages are on the way until they arrive.
- Declining a request tells you their new messages won't be kept.
- Get an @name from your profile, whenever you like. Setup no longer asks.
- The @name search switch says what On and Off do.
- Kryfo says @name everywhere, and file limits in MB.
- Backup shows how long the passphrase must be before you type it.
- Hidden chats tell you how to hide more chats later.
- On Fast, files upload straight to our files server, as messages do.
- In Private mode, Kryfo checks your chats in turns over a fixed set of connections, and the chat you have open goes first.
- The home screen header: your words at full size, Tor ready above the buttons.
- Wi-Fi only downloads wait for a Wi-Fi that doesn't count against your data.
- Translation is skipped for every language you read, and the app language counts as read only when you tick it.
- New hand-drawn icons, a doodle chat background, and Fokia on empty screens.
- Sending feels quicker: your message slides into the chat like a text message.
- Supporter badges are a little bigger.
- Private mode now runs on our own servers, with public relays as a backup.
- In Private mode, each @name lookup uses a fresh connection of its own.
- Fast mode no longer waits for Tor. Features that need it connect when you use them.
- The cover traffic sheet says plainly what it does.
- Group admins: this update tidies member lists, so please look over yours once.

### Fixed
- GIFs you save to your phone stay animated in your gallery.
- Files over 15 MB go again in chats where everyone is up to date.
- Steadier Tor in Private with many contacts: fewer connections and a quicker recovery after a hard spell.
- A photo or file waiting for the connection says so, instead of showing only a clock.
- A first message to someone who has not added you yet is ready to send much sooner.
- A voice note sent as a reply starts at the edge of its bubble.
- Selecting long text in the composer scrolls at a pace you can follow.
- Auto translate tries again when it fails, and long laughter no longer repeats forever.
- A photo that never comes from the picker says so instead of waiting.
- The home list and long chats load faster.
- A message that arrives on two routes shows once, and its tick comes through.
- The screenshot switch stays on offer when your contact also uses Kryfo on a computer.
- Translate also shows for text typed without accents, and for Arabic written without its own letters.
- Share Kryfo offline: Get works again after you leave the screen, and older app files are cleared to free space.
- Big CSV tables with long numbers open at once.
- On Linux, Open with hands the file over reliably.
- File viewers fit small phones and large text.
- Chats open faster and smoothly, the first one after Kryfo starts too.
- With a linked computer, messages show on both your phone and your computer, also the ones your contact writes from their computer.
- Groups use less data, and a new group waits for members who have not added you back instead of sending again.
- Small files and photos come in first, even while a big download runs.
- On Fast, a big file no longer waits at Connecting after Kryfo starts.
- Pictures with a see-through background show on a plain background.
- A photo that can't be shown says Photo unavailable.
- Kryfo tells you when a file is empty.
- Message request limits hold more reliably.
- Kryfo checks messages, files and links from others more carefully.
- Polish fixes from padrian772, thank you.
- Thanks to 陈永桔 (Chen Yongju) for reporting missing length checks on Nostr tag reads.

## [0.6.3] - 2026-11-20

### Fixed
- Kryfo now ignores malformed messages instead of stopping.

## [0.6.2] - 2026-11-15

### Added
- on a first start where automatic bridges have not connected yet, a short tip: connecting once through a VPN, or pasting bridges, helps.
- scan a QR code from a picture: "Choose from gallery" under the scanner's hint, read on the phone itself. the scanner's corners now find the code, follow it and lock on it.

### Fixed
- "Servers not answering" no longer shows in Fast while your messages get through. Tor having a hard time on the few chats that always use it (rooms, hidden chats, pair codes, first messages) no longer counts as our servers being down, and one answer from a server clears the warning.
- usernames that would not claim ("the invite isn't from your key") claim again, on phones and computers. it hit people who tapped for new words during setup; the update repairs their invite link on its own.
- steadier Tor with many contacts, in Fast and in Private: the chats that go through Tor keep their connection instead of dropping about once a minute, and after a big drop they reconnect a few at a time instead of all at once.
- "No relay reached" after a check-in and "Waiting for a relay" in Private no longer show while the relays answer.
- translation on 32-bit phones works instead of closing the app.

## [0.6.1] - 2026-11-13

### Added
- see a voice note as text: tap "See transcription" under it. the words are worked out on your phone, never on a server, and the speech model downloads once, over tor.
- voice notes you receive play at 1x, 1.5x or 2x, you can drag or tap the wave to jump, and the next voice note in the chat plays on.
- files open inside Kryfo: pdfs with their pages, text and code, sound and video. a pdf shows its first page in the bubble. "Open with…" is still in the menu.
- a shared page in each chat with its photos, files, voice notes and links.
- send photos and files from one sheet.
- share photos, videos and files from other apps straight into a chat.
- your latest chats in the share menu of other apps, if you want them there: settings, privacy (android 13 and newer, off unless you turn it on).
- double tap a message to react.
- hold send to send without sound.
- drafts show in the chat list, and a chat with a draft moves up.
- a banner drops in when a message arrives in another chat while you're in one.
- swipe back and see the screen below before you let go.
- dim the chat wallpaper with a slider.
- "My network is watched" under bridges: tor never starts without a bridge.
- inside a tor vpn like orbot, Kryfo starts on a bridge.
- when automatic can't connect, Kryfo shows where to get a private bridge from the tor project.
- check my connection: a short report of how tor gets out where you are. no ip address, no location, no bridge lines. you see all of it and decide whether to send it to Marios.
- share your story, under settings, about: it opens the chat with Marios with a short template you can change or write anonymously. nothing goes until you send it.
- a taken @name comes with a free one to try.
- a switch for message request pop-ups, under settings, notifications. it is on for phones updating and off on new installs.
- the flame opens the timer picker, with Off on top while a timer is on.
- linux: notifications stay quiet while the screen is locked.
- windows and linux: camera raw and tiff pictures are sent as clean jpegs.
- files never download on their own: a tap gets them.
- several files sent together arrive as one message, each with its own preview.
- zip files show what is inside before you download them.
- a tray when you send files: rename them, see the total size and roughly how long it takes over tor.
- the files tab: search by name, filter by type or sender, sort by date or size.
- the photo viewer can save, forward and unsend, and you swipe through every photo and video in the chat.
- select several messages to copy, forward or delete them.
- photo spoilers: a blurred photo opens with a tap.
- a disappearing timer for each chat, with its time next to the flame.
- on a computer, drop files on a chat in the list to send them there.
- search a whole chat, and jump to an older message from a reply.
- favourite gifs: star the ones you like and they wait on their own tab.

### Changed
- offline translation handles several languages at once, closes what you don't use after two minutes, and a download that stops picks up where it left off.
- the offer to translate shows once per language, and an x stops it for that language.
- short messages in similar languages are told apart better.
- the tick is drawn instead of a glyph, at the same size and place.
- group rows in the chat list say who wrote last and when, with an @ when you're mentioned.
- tor finds its feet by itself after a network drop or when the same wi-fi comes back, and reconnects when a message is waiting on it.
- the chat you have open gets its messages first when Kryfo reconnects.
- google push on fast registers over the direct connection. our servers see your ip while they wake your phone, but we never keep it.
- adding someone on fast says first contacts wait for tor.
- a phone links up to two computers. computers linked before stay linked.
- "Bridge from a friend" is now "Paste a bridge".
- the @name page says when tor or the name registry is busy, and tries again.
- chinese text gets the right font and full stop, and transcripts for traditional chinese readers come in traditional characters.
- pictures use less memory, and avatars and wallpapers show only a blur while Kryfo is locked.
- voice transcripts check for free memory first and leave room for the rest of the app.
- tips stay on the phone: the support page is hidden on linked computers.

### Fixed
- a second language can be translated without restarting Kryfo.
- pdf pages showing blank on some phones.
- unlocking could hang after a video showed its thumbnail.

### Security
- each link preview gets its own tor circuit, and on windows the engine's keys are kept in memory and sealed between runs.
- stability and privacy improvements throughout. update when you can.

## [0.6.0] - 2026-11-08

### Added
- invite someone from the first minute: the link you share opens a page that says what Kryfo is and where to get it, then opens Kryfo. it works in any messenger, also for people without Kryfo.
- you can pick a public @name while setting up, or skip it and stay unfindable.
- post-quantum encryption: a chat between two 0.6 phones starts with pqxdh and runs with spqr, signal's post-quantum ratchet. an older chat moves over by itself once both sides have 0.6, and the chat shows a line when it has.
- pair codes have eight digits. the six digit code is gone.
- typing indicator: in a 1:1 chat you see "Typing" under your contact's name and in the chat list while they write, and they see yours. it goes straight to them over tor, never through a relay, and only while you both have it on. it is on for everyone, also after the update, and off by itself while tor goes through a bridge or the chat is archived. turn it off under settings, privacy.
- linked devices: link a computer to your phone. scan the code it shows, compare six digits, and pick what comes over: every chat, text only, or contacts and groups only. new messages reach the phone and the computer, read and deleted ones stay in step, and your supporter badge shows on both. hidden chats, the decoy, invites, rooms and group changes stay on the phone. remove a computer from the phone at any time and it erases itself; one left unused for 30 days erases itself too.
- test builds for windows and linux. use Kryfo on a computer on its own or link it to your phone. it keeps its data encrypted, locked by your windows account, the linux keyring or a passphrase.
- a quiet line in the chat when a contact links a new device or removes one.
- profile photos: pick one in your profile. only contacts you have both added see it, and it never shows in notifications.
- big files: between 0.6 phones, photos, videos, voice notes and files up to 50 MB wait on our files service until the other side fetches them. the service holds sealed bytes it can't open, is reached over tor, and keeps nothing longer than a week.
- file transfers show their progress and time left, pause and resume, and keep going with a notification. big files can wait for a tap or for wi-fi.
- screenshot blocking in groups.
- note to self keeps photos, gifs, files and voice notes too, and they reach your linked computer.
- share a saved bridge with someone, as a code or into a chat.
- the home screen icon and name can look like an everyday app: Notes, Weather, Tasks or News. pick one under settings, security, icon and notifications.
- google push, in the google play build only and off until you pick it.
- tips in the google play build. a tip gives a supporter badge and nothing else.
- if Kryfo can't start, it offers to restore a backup or start fresh.
- offline translation: translate a message on your phone, never on a server. a language pack downloads once, over tor.
- a universal apk with both arm builds in one file, on github and the site. it installs on every arm phone.
- Kryfo in hindi, the 16th language.
- Kryfo in polish, the 17th language. thanks to padrian772 for reviewing the translation.

### Changed
- setup is shorter: six steps. your face is drawn from your name (change it in your profile), you choose the route in setup (private is picked, change it later in settings), and the battery guide comes right after notifications.
- a message you write while Kryfo is still connecting shows as sending and goes as soon as the route is up.
- on Android 13 and newer, screenshots work again with a PIN set, in chats that don't block them, and Kryfo stays hidden in recent apps. the lock screen, PIN and passphrase screens, hidden chats and blocking chats still block them. on older Android a PIN keeps screenshots blocked, as before.
- your PINs now only work on this phone: they are tied to the phone's security chip, so they can't be tried on another device. your encrypted backup is the way back in if the chip ever loses its key. thanks to Ami (SleepingAmi) for suggesting it.
- photos, voice notes and files are encrypted on the phone too, under names that say nothing about them, and no photo stays decoded once Kryfo locks.
- a request from someone you don't know shows only words until you accept, and links in it stay plain.
- the safety number card shows once, on a contact's page, instead of in the chat.
- new contacts need 0.6 on both phones. existing chats with 0.5.3 users keep working; ask them to update before you add each other. a 0.5.3 phone reads a 0.6 qr code as invalid.
- when a contact still needs to update before you can add each other, Kryfo says so plainly.
- with message previews off, notifications are one shared "New message" alert for all chats, so nobody can count them. with previews on, each chat gets its own.
- voice notes go as opus to phones that play it, smaller at the same sound. older phones still get them as before.
- a heic photo is sent as a jpeg, so every device can show it.
- the clipboard is cleared when hidden chats or the decoy lock, and copied messages are marked as sensitive.
- Kryfo keeps fewer connections to relays open, and hidden chats use one of their own.
- the keyboard reaches every button and switch, screen readers hear pin counts, wrong pins and long jobs, and text grows up to twice its size.
- tor 0.4.9.15.

### Fixed
- photos no longer flicker after you unlock.
- a portrait video stays upright in its bubble.
- a file send to a group that stalls now ends instead of waiting forever.
- a deleted message stays gone when a late copy of it arrives.

### Security
- stability and privacy improvements throughout. update when you can.

## [0.5.3] - 2026-10-22

### Added
- a video you record plays in the preview before you send it.
- card donations in support, right under the badges: "No bitcoin? Pay by card". card payments go to Marios directly until our fiscal host is set up. card donations don't unlock a badge.
- the connection page shows when and why tor reconnected.
- a short guide for phones that stop apps in the background, with the right steps for xiaomi, huawei, honor, oppo, realme, vivo, samsung and oneplus.

### Changed
- tor rides out short drops more quietly: it tries new circuits before it restarts, and a relay that turns a message away no longer counts as tor being down. the tor status holds through a short drop.
- automatic bridges were tested in heavily censored countries.
- swipe to reply keeps your place in the chat.
- bitcoin donations: an invoice stays open for an hour, and the first try no longer fails on a slow connection.
- backups: the save window opens in your download folder, Kryfo says where the backup went, and says so when there is no room.
- videos play upright and at their own shape.
- the photo tool shows what a photo reveals and removes it in one step.
- "Through a helper app" is always shown in getting messages, with a line on why it waits.
- photos with a caption have slightly less rounded corners.
- the texts about screenshot blocking say plainly what it can't stop.
- unsending a message says it leaves both phones, unless it was already saved.

### Fixed
- on some phones the fingerprint could not be turned back on after an update.
- yellow lines under the time in the video and photo viewers.
- the connection page no longer bounces when you scroll to the end.
- "Copy address" and "Pay by card" fit at large text sizes.
- when the phone stops Kryfo in the background, the connection page says so instead of "stopped by you".

### Security
- stability and privacy improvements throughout. update when you can.

## [0.5.2] - 2026-10-17

### Added
- albums: pick several photos and they arrive together, as one album.
- send any kind of file. an app installer someone sends you can be saved to your phone, never installed from Kryfo.
- export your notes from note to self: locked with a passphrase by default, or as plain text after a warning.
- accent colours in settings > appearance. yellow stays the default, and there are grey, purple, green, red and blue.
- screenshot blocking per chat. turn it on in a chat and it holds on both phones, and copying, forwarding and saving each other's messages are blocked too. after the update, Kryfo offers to turn it on for all your chats.
- a group's admin can end it for everyone.
- "This isn't them": when the safety numbers you compare don't match, remove the contact from your phone and block its key.
- delivery through a helper app is back. it uses UnifiedPush, which works with ntfy.

### Changed
- every message is padded inside its encryption to one of a few fixed sizes, so relays learn nothing from its size.
- the scam shield reads only requests from strangers and says what it noticed: someone asking for a code, a PIN or recovery words, asking for money in a hurry, promising easy profit, or saying they are from Kryfo or a support team.
- chats with someone new show a card to compare the safety number. if the numbers don't match, "This isn't them" is right there.
- the small "Not checked" mark beside three words is gone.
- when tor is blocked or watched where you are, setup offers bridges first.
- plain bridge lines, an address and a port without a transport, are accepted too.
- gif search asks once, the first time you open gifs.
- a voice note can be up to 30 minutes long, and a long one you send keeps going if you leave the chat while it is being disguised.
- if Kryfo locks before a voice note goes out, it isn't sent, and Kryfo tells you after you unlock. if your phone is short of space, Kryfo says so.
- settings section titles are bigger and clearer.
- on android 15 and newer, Kryfo draws behind the system bars as android expects.

### Fixed
- gifs you send line up on the right like your other messages, without a line under them.
- in the light theme, tor's status reads clearly on the home screen and in the tor sheet.
- sheets with a text field stay above the keyboard, and confirm sheets no longer move up twice.
- notifications from a group that ended are cleared.

### Security
- stability and privacy improvements throughout. update when you can.

## [0.5.1] - 2026-10-15

### Added
- bridges for places where tor is blocked. in automatic mode, Kryfo notices when tor can't get through, tries a disguised way in by itself, and remembers what worked on that kind of network, wi-fi or mobile data. you can still pick a bridge yourself or ask the tor project for one. when tor is blocked during setup, Kryfo suggests automatic first.
- voice disguise per chat: turn on "Disguise my voice here" in a chat's menu and Kryfo remembers it for that chat. burner rooms start with it on.
- your voice is disguised while you record, so the note is ready the moment you let go.
- a new mic: hold to record, let go to send, slide to the side to cancel, or slide up to keep recording hands-free. before sending, you can listen to the note with or without the disguise.
- say hi: after you add someone, their chat opens with a one-tap wave. they won't know you added them until your first message arrives.
- share to Kryfo: share text or a link from any app, pick a chat, and it waits in the message box. nothing is sent until you tap send.
- gif search, off until you turn it on. Kryfo's server searches for you, so the gif service never sees you, and the gif reaches your friend encrypted, like a photo.
- update notice for copies from kryfo.app or github. once a day, over tor, Kryfo checks for a new version and tells you. nothing installs by itself, and you can turn it off in settings.
- notes are grouped by time: today, yesterday, this week, then by month. long notes fold away behind "Show more", and you can delete all notes at once.
- whoever made a room can reset its link. the old link stops working, and everyone in the room gets the new one.
- location links show as a small place card.
- pair codes show a key number on both phones. check that all four groups match before you add someone.
- chats you add by a code, a link or a request show a card to compare the safety number. "Later" folds it into one quiet line.

### Changed
- if tor stops answering while Kryfo is in the background, tor can restart itself. if it still can't connect, Kryfo says so plainly and offers a restart that keeps your messages.
- when the network drops for a while, Kryfo gets going again much sooner once it's back.
- messages are shown in the order they were sent, not the order they arrived.
- the disguised voice is easier to understand.
- a voice note's length counts from the first sound, rounded to the nearest second.
- when someone you verified gets a new security code, Kryfo waits for you to check it or accept it before sending to them. their messages still arrive.
- three words that came with a request, an introduction or a group show "Not checked" until you scan their qr code in person or compare the safety number.
- backups now bring your privacy settings with them. pins never travel, so set them again after a restore.
- backups and moving to a new phone are more reliable.
- with "Always on", Kryfo keeps getting messages after an update.
- when tor can't connect, handle search says it needs tor, and you can still add someone by qr code or link.
- deleting the chat with Marios also takes back what you sent him.
- report an issue offers to write to Marios in Kryfo first, and email second. settings also has a row to follow GnosiWorks.
- in support, you can help fund an independent security audit. the full report will be public.
- tapping a room link shows the room before you join, and a full room tells you so.
- someone you deleted who writes to you again shows up as a new request. deleting a chat also clears what you set for it, like its note or mute.
- double tap to zoom in the photo viewer, and polls show the faces of who voted.
- new backups need a passphrase of at least 12 characters.
- Kryfo uses the whole screen on newer android, and sheets stay clear of the navigation bar and the keyboard.
- the language choice is the first thing you see when you set up Kryfo.
- in arabic and persian, pair codes take your own digits, and replies and bios follow the direction they're written in.
- backups and wiping are more private.
- more privacy in how Kryfo talks to relays and the handle service.
- After updating, you may need to type your PIN once before fingerprint unlock works again.

### Fixed
- a rare case where the first messages to someone you had just added never arrived. Kryfo now sends them again until they do.
- tor could stay stuck after a network change, like moving from wi-fi to mobile data. Kryfo now follows the change and gets going again.
- messages arrive even when android restarts Kryfo in the background.
- a crash at launch on some newer phones.
- tor no longer restarts itself while automatic mode is still finding a way in.
- after restoring a backup, deleted messages stay deleted, and what you missed in chats and groups arrives sooner.
- edits, reactions and pins that arrive before their message are no longer lost, and edits land in the right order.
- a rare case where a message could be sent twice.
- forwarding into the chat you're in now works as expected.
- group info now updates while you have it open.
- replies to a photo in a group keep their quote.
- photos with the same name, picked together, all arrive.
- png and gif pictures keep their format when sent.
- a group no longer keeps saying "Mentioned you" after that message is taken back.
- a room its maker left now shows as closed.
- sheets you type in, like the one for editing a message, close cleanly.
- on the google keyboard, moving the cursor no longer selects text.
- the camera stays upright when you turn the phone.
- the startup screen is centred on all phones.
- accepting a request while offline reaches them once you're back online. if it still can't, the chat says so and offers to try again.
- someone you just added is heard right away, and a message you send while the first one is still being prepared keeps its place.
- a voice note is thrown away if the chat closes as you start recording, or if android takes the touch away while you hold the mic.
- deleting a chat or turning away a request also removes the wallpaper photo set for it.
- if you back out of saving a backup and close the share sheet too, the backup is kept and Kryfo says it wasn't saved.
- on a wi-fi that wants a sign-in first, the home screen says so and opens the wi-fi settings.
- tor no longer restarts once right after it connects at startup, and a move from one wi-fi to another is now noticed.

### Security
- the engine is built with go 1.26.9, and its crypto and network libraries are updated: x/crypto 0.57.0 and x/net 0.60.0.
- stability and privacy improvements throughout. update when you can.

## [0.5.0] - 2026-10-08

### Added
- decoy pin: a second pin opens an empty Kryfo, as if just installed. set it up in app lock, advanced protection.
- a chat with Marios, who builds Kryfo, pinned at the top of the list. nothing is sent until you write, and you can write anonymously, from a name made for that chat alone. his key is built into the app.
- pair codes show the other person's three words and face to check against their screen before adding them.
- hidden chats: chosen chats and groups stay out of the chat list, search and notifications until you enter the hidden chats pin. set it up in app lock, advanced protection.
- stickers: the Fokia and Fokia Remix packs, 47 animated stickers, in chats, groups and rooms. a sticker travels as its name and the app draws it, so it costs a few bytes and no picture leaves the phone. older versions show its emoji.
- a group file's bubble says how many members have it, and after three days how many didn't get it.

### Changed
- a timed message you receive starts its countdown when you first see it, or a day after it arrives if still unread. blocking someone starts the countdown on their unread ones. your own copy still counts from when you send it. unread timed messages stay out of search, shared media, pins and previews until read.
- delivery is steadier after being offline. messages fetched from relays are kept until the app confirms it has them, and a long catch-up runs to the end, in order.
- a relay that fails now and then is tried again sooner, sends wait longer for a slow relay over tor, and missing pieces of a file are asked for sooner.
- in groups, texts, polls, stickers, files, member changes and deletions for everyone go again to members a send missed, in order, until each has them.
- messages sent in quick succession keep their order and all go out.
- the app lock comes up more reliably when you leave the app, also from a photo or file picker.
- the app lock is drawn above every screen, sheet and dialog, and players, the recorder and the camera stop when it comes up.
- the composer no longer shows a proof-of-work line for a first message to someone new.
- home, chats and settings show one connection state, and the tor sheet says when tor is up but no relay answers yet.
- the strip on home shows only when the phone cannot send, and the waiting line under bubbles is gone.
- time and ticks on bubbles are lighter.
- a chat keeps your reading place when new messages arrive.
- videos, and files whose name carries a date, leave under a made-up name with the same extension, so the name no longer says when something was taken.
- pairing and adding say what went wrong, such as your own invite or someone you blocked.
- a restore that stops partway says so, closes Kryfo and asks for the file once more.
- deleting your handle asks first.
- safety numbers read left to right in every language, and the camera timer keeps its digits still.
- Kryfo calls itself alpha everywhere. a few places said pre-alpha.
- arabic and persian text uses fuller fonts, so every mark and joiner shows.
- handle, search and badge requests go over a tor circuit of their own, and your handle is only sent again when your invite changes.
- lists, sheets and transitions across the app were polished, and every language uses sentence case.
- your own chats, each room and each pair code go over their own tor circuits, and relays no longer see one running count across them.
- your contacts' addresses are spread over four tor circuits instead of one, and your first-contact address has a circuit of its own.
- private mode checks its relay connections every 90 seconds instead of every 19, and a slow reply over tor no longer drops the connection.
- the relay takes only what the app sends and paces each connection, the handle registry paces reads, writes and new names, and the badge service paces receipt checks.
- the tor dot on the chat list and in chats stops pulsing once tor is usable, and pulses only a few times while it starts.
- chat stickers play three times and rest; a tap plays them again. open chats stop their timers while they are out of sight, and the drifting chat backgrounds hold still with reduced motion.
- the first start was polished: a step bar, calmer transitions, clearer text, and every step fits small screens and large text.
- after a restore, Kryfo says to check your protections in settings. settings are not part of a backup.

### Fixed
- notifications use the name you gave a contact, and clear when you open the chat.
- clearing, deleting or declining a chat also removed that person's messages in groups.
- rooms could stop receiving after a change of delivery mode.
- a menu could open under the keyboard.
- the button on the restore sheet could be out of reach.
- an introduction to someone you had deleted did not show up.
- the introductions sheet showed its count the wrong way round.
- a chat could show only part of its messages.
- older messages in a long chat load as you scroll up.
- when someone accepts you, no empty unread message shows up in the chat any more.

### Security
- the engine's crypto and network libraries are updated: x/crypto 0.55.0, x/net 0.58.0, age 1.3.2 and websocket 1.8.15.
- security improvements throughout. update when you can.

## [0.4.2] - 2026-09-28

### Fixed
- more reliable message delivery when a relay sends unexpected data.
- more careful handling of contacts and groups.

## [0.4.1] - 2026-09-25

### Security
- a security fix. update when you can.

## [0.4.0] - 2026-09-25

### Added
- polls in groups and rooms: two to twelve answers, one pick or several. you can change your vote, and whoever asked can close the poll.
- search across all your chats: names, messages, photos, files and links. the index lives in the encrypted database and nothing you search for leaves the phone.
- "show me in search" on the handle screen, off unless you turn it on. people search asks the registry over tor, only when you type @ or tap to look.
- the language sheet shows every language by its own name.

### Changed
- a message that goes burns away and the chat closes the gap.
- banners at the top of the screen drop in and can be flicked away.
- words keep their own direction in mixed-language text.

### Fixed
- in search, a person could only be opened by tapping their picture.
- sheets with the keyboard up slid under the status bar.
- handle errors were shown in english whatever the language.
- a few buttons were in lowercase.

## [0.3.2] - 2026-09-25

### Security
- a security fix. update when you can.

## [0.3.1] - 2026-09-25

### Security
- a security fix. update when you can.

## [0.3.0] - 2026-09-24

0.2.11 and 0.2.12 were never released, so this covers everything since 0.2.10.

### Security
- the engine is built with go 1.25.14 (was 1.25.0).
- tor 0.4.9.12 (was 0.4.9.5): two use-after-free fixes and a crash fix.
- three certificate and key agreement fixes from openssl 3.6.3 in the bundled openssl.
- a video opened in another app left a decrypted copy behind. it is removed when you come back, and at start.
- voice notes left the undisguised recording in the cache. it is removed after sending, and at start.
- setting a pin turns notification previews off.
- after a panic wipe the app started itself again in the background. nothing starts it now until it is opened.
- ntfy push is removed. it connected outside tor, and every message carried an address for the other side to call.
- photos sent as files are cleaned of metadata too: jpeg, png, webp, heic, avif, gif.
- the cleaner also removes vendor data after the image, attached second images and png text chunks.
- tor and the c libraries under it are built with stack protection.
- pins and reactions are only accepted from people in that chat.

### Added
- 15 languages, persian and arabic right to left. translations ship inside the app.
- tools tab, all offline: what a photo gives away, a cleaner for photos and videos, qr codes, and age file encryption.
- check-ins: a delivery mode that wakes every 15 minutes. easier on the battery, messages can be late. offered once if the phone keeps killing always on.
- videos show a first frame, their length and a play button, and play inside the app.
- tapping a file opens it. share moved to a long press.
- pins: a list behind the pin in the top bar, shown to both sides in 1:1 chats, up to fifty per chat.
- a room link in a message shows a join button.

### Fixed
- always on could get stuck on "connecting" for good. tor's control connection is no longer shared, and a stuck reconnect gives up after five minutes.
- fetching several contacts' backlogs could skip messages. each conversation keeps its own place now.
- going from check-ins back to always on could stay deaf for up to 15 minutes.
- messages sat unsent after a network change. tor is told at once, and "ready" means messages go through.
- the bridges screen said connected too early.
- the mic button could stop working inside a chat.
- a file with missing pieces asks for just those pieces.
- relays only hand back the newest hundred messages. the app pages back through the rest.
- changing bridges restarted tor, which could hang or close the app. tor is reconfigured in place, in about half a second.
- tor could stay off when its control port stopped answering. every command has a timeout and a dead connection is replaced.
- home says "Kryfo is offline" after five minutes without a connection.
- paying with bitcoin froze the app. it shows progress and offers the plain address after 20 seconds.
- voice notes stopped a second in.
- a big file could be sent twice.
- moving to a new phone lost the public handle.
- restoring over an account with a handle left the handle pointing nowhere.
- jumping to a pin scrolled past the message.
- room links in chats could not be tapped.
- a sent file stayed on "sending" in an open chat.
- the photo tool showed a lone button when there was nothing to remove.
- a phone whose account had moved still said it would deliver.

### Changed
- the link preview setting is gone. the per-message button shows whenever tor is up.
- the voice mask sits a little lower.
- the public handle page carries its own fonts instead of loading them from google.

## [0.2.10] - 2026-09-16

### Added
- moving to another phone. a move retires the old phone, and the restore says what comes over before it writes anything.
- backups hold photos, voice notes and files, written a piece at a time. saved through the system dialog as kryfo-backup-N.kryfo. old backups still restore.
- a video tile next to the gif one.

### Fixed
- gallery videos kept where, when and on what phone they were filmed. cleaned now: mp4, mov, 3gp.
- picking onion during setup could leave the app on the relay.
- scanning a code from the first screen added nobody.
- the button at the bottom of the backup screen could be out of reach.
- the bitcoin page said the payment service was unreachable when it was having trouble.
- the add row under the plus button was easy to miss.

### Changed
- transitions finish within 300 ms.
- capitalisation fixes in speed & privacy, the group attach sheet and donations.

## [0.2.9] - 2026-09-16

### Fixed
- the app re-downloaded twelve hours of messages every fifteen minutes, which could use gigabytes of mobile data. it checks the connection instead and only catches up on the gap.
- media showed a tick before it arrived. it waits for the receipt now.
- one bad piece killed a whole transfer. each piece retries on its own.
- voice notes stopped partway and restarted from the beginning.
- the tor screen still said the faster modes were coming soon.
- the date label was drawn twice while scrolling.
- a missing photo showed as a black square.
- a picture sent as a file showed as a document.

### Added
- cancel on the sending strip, in chats and groups.

## [0.2.8] - 2026-09-15

### Fixed
- a way around the app lock. update when you can.
- the scam shield never ran in groups.
- a burner room message that could not be stripped of your identity was sent anyway. it is dropped now.
- blocking someone in a group left their old messages on screen.
- a message waiting for someone to add you back was hidden on home.
- cancelling a file send used up one of a stranger's two messages.
- on android 13 and newer, a refused notification permission was asked for in a loop, which broke typing and crashed the app.
- scrolling back in a group could stop early.

### Added
- home says when android is blocking notifications and opens the setting.

### Changed
- release builds are made in a pinned container at f-droid's build path, so the apks can be checked byte for byte. see repro/README.md.
- dependencies moved up within the declared versions.

## [0.2.7] - 2026-09-14

### Added
- stop a photo or file while it is sending.
- a wallpaper from your own photo, per chat.
- setup asks how messages should travel: onion, relay or fast.
- the scam shield checks first messages from group members you never added.
- 32-bit phones (armeabi-v7a).

### Fixed
- the wipe left the pins behind. it uses android's clear data now.
- the app lock covers every screen now.
- screenshots, permission prompts and the notification shade no longer ask for the pin.
- a message to someone who had not added you back showed a tick.
- a retried first message to a stranger was dropped.
- a stalled transfer says paused and resumes from the missing piece.
- toggling screenshots flashed white.
- light boxes across the bottom of two screens.
- queued disappearing messages lost their timer.
- the pin could be set to the wipe pin, which disarmed the wipe.
- a stranger could edit or delete messages by id, and groups from strangers showed up.
- declined contacts were forgotten after a restart.
- adding by @handle left the sheet open.
- retrying a photo dropped its caption. chat search only covered the last sixty messages.
- copied ids, codes and links are marked sensitive.
- wrong pins are rate limited: five tries hold the pad, longer each time.
- request notifications no longer show the stranger's words.
- offline edits queue and retry.
- accept, decline and block on the requests list.
- resetting your invite link also replaces its key, so old links stop working everywhere.
- the onion listener has limits on connections and inbox size.
- in-app camera photos came out sideways.
- yellow lines under the shared contact card.
- the pairing code could be shown but not typed in.
- the home strip nagged about every pending message.
- a stranger gets two of anything before you accept, media included.
- relay and onion users could not reach each other. every mode shares one relay now.
- switching to tor twice in a minute could hang on "connecting".
- notifications clear when you open the chat.
- the sender sees the countdown on timed photos.
- the recording bar drew under the keyboard.
- a photo, file or voice note could be edited into text.
- the send estimate for files was wrong.
- the receiving banner showed for voice notes.
- atmospheres stuttered.
- claiming a handle froze the app.
- adding by handle, or by a used link, failed after the first person. invites carry a lasting key now.
- messages past a stranger's two are held until you accept.

### Changed
- photos and files send five pieces at a time and fall back to the relay when the onion stops answering. camera shots are resized like gallery picks.
- a slow send retries on its own instead of saying failed.
- sentence case everywhere.
- bridges and transport sit with the network rows.
- one screenshot switch for the whole app.
- the card payment tab and the unused profile name are gone.
- short screens and large display zoom: pin pads and setup scroll.
- the first message to someone new shows the proof of work counting.
- sheets scroll and move up with the keyboard.
- less memory: pictures decode at display size, files stream from disk.

## [0.2.6] - 2026-09-12

### Fixed
- after android closed the app in the background it could say "Kryfo is on" and receive nothing.
- reopening after swiping from recents started a second copy of the app in the same process.
- xiaomi phones were never asked for the battery exemption.
- messages already on the phone in onion mode waited for tor before being read.

### Added
- a background job every fifteen minutes reconnects and fetches what is waiting, even after a kill.
- transport shows whether the app is listening, the last check, the last message, the battery exemption and why it last stopped.

## [0.2.5] - 2026-09-12

### Added
- link previews that don't phone home: your phone fetches the title over tor and sends it inside the message. the other phone fetches nothing.
- atmospheres: six animated wallpapers.
- the contact page shows verified, vouches and how long you have been chatting.

### Changed
- the reader's link preview setting is gone. your phone never fetches a link someone sent you.
- settings is grouped.
- a tidier home.
- the plus sheet is "add someone".
- the protections card says relay mode instead of connecting forever.

### Fixed
- a cold start on a new phone showed nothing for several seconds.
- the empty home only offered scan.
- the camera asked for the microphone before a photo.

## [0.2.4] - 2026-09-11

### Fixed
- opening an invite link while the app was closed did nothing.
- on a clean install, opening a group failed and its unread count never cleared.
- a backup handed to the share sheet could be wiped while the other app was still reading it.
- a stranger's link could fetch its title before the app knew who they were.
- the photo cleaner's self-check could be fooled, and a broken file went through. a file it cannot read is refused now.
- an interrupted video stayed on disk until the next start.
- a quick backspace after a new pin could shorten it.
- a link followed by a full stop or bracket previewed the wrong address.
- an attachment that could not be saved arrived as an empty bubble.
- you are told if timed messages stop clearing.
- picked files stayed in the cache.

### Changed
- the link preview choice says why it exists.
- every icon button has a name for screen readers.
- the two background prompts use the same sheet as the rest.
- phones without a camera can install the app, and the legacy storage permission is gone.

## [0.2.3] - 2026-09-09

### Added
- in-app camera. photos are stripped of exif, location and maker notes, and nothing goes to the gallery unless you keep a copy. video is not stripped yet.
- link previews are a choice: automatic, on tap, or off.

### Fixed
- the app fetched every link you sent before sending it, outside tor unless you were on onion mode.
- the backup screen and the file picker left files in the cache.
- decrypting a backup froze the screen.
- links the keyboard had capitalised were not recognised.

### Changed
- restore is three steps and shows what is in the backup before touching anything.
- a stranger's link and any link in a burner room stays plain text.
- previews load the title only, never images.

## [0.2.2] - 2026-09-08

### Added
- introductions, with vouches on the profile.
- scam shield: warns about lookalike names and the usual scam messages. runs on the phone and never blocks anything.
- burner rooms: group chats that expire, joined under a one-off identity.
- handle lookup.
- mentions in groups, wallpapers per chat.

### Fixed
- a first message to someone new could get lost on retry.
- messages from someone you had not accepted stopped after a restart.
- a chat you had left kept running in memory.
- home could miss messages queued offline.

### Changed
- adding someone is rebuilt around scanning in person or sending an invite.
- one page per contact.
- bridges and the second pin explain themselves.
- setup rewritten.

## [0.2.1] - 2026-09-06

### Added
- introductions: a contact can hand you a friend's card, five a week.
- vouches from several contacts.
- scam shield, advice only.
- burner rooms with an end time and their own keys.

### Fixed
- a stranger's queued first message lost its proof of work on retry.
- the screen shield stayed on after leaving a room, and chat screens leaked listeners.
- leaving a room from its info screen closed the app.
- the burn timer left the files behind.
- release builds no longer log ids, onions or message text.
- grey colours replaced by the palette.

### Changed
- current flutter apis for sharing and switches.
- three unused dependencies removed.

## [0.2.0] - 2026-09-04

### Added
- group chats with photos, files, voice notes, replies, reactions and pins
- relay as a route of its own
- obfs4 bridges in process, no executable shipped
- pair codes and a shareable contact card
- public handles
- 1200 drawn avatars
- first contact over a relay
- one apk per abi

### Fixed
- photos drew as a black rectangle in 1:1 chats
- the first stranger could claim the shared first-contact tag
- chats could blank out when two day dividers shared a key
- a tree with no engine built an apk that crashed on launch
- boot failures say what went wrong

## [0.1.0-alpha] - 2026-05-20

First public pre-alpha, for technical testers.

### Added
- 1:1 chat over tor onion v3 with nostr relays as the fallback
- signal double ratchet with x25519 identity keys
- anonymous three-word identities
- qr pairing, paired back on the first message
- ghost mode: messages that delete themselves after 30s to 24h
- reactions and replies
- app lock with pin and biometrics
- panic pin that wipes the app
- generated avatars
- foreground service and boot receiver so messages arrive while locked
- three privacy modes: fast, normal, private
- sqlcipher storage
- encrypted backup and restore
- notes, never synced

### Privacy
- no telemetry, crash reporting or analytics
- no google play services
- no proprietary blobs
- no phone numbers, emails or accounts
