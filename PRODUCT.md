# judaav — Product brief

## Product promise
One account for social sharing and private communication across Android and the web.

## Core modules
- Identity: signup/login, profile, avatar, privacy controls
- Social graph: friend requests, followers, blocks
- Feed: text/photo/video posts, reactions, comments, shares
- Stories: time-limited updates
- Messaging: direct and group conversations, attachments, read states
- Calls: voice/video calling
- Safety: report, block, moderation queue, account controls
- Operations: admin dashboard, audit logs, abuse controls

## MVP sequencing
**MVP 1:** authentication, profile, friend/follow graph, text posts, feed, reactions/comments.
**MVP 2:** media upload, direct chat, realtime delivery, push notifications.
**MVP 3:** groups, stories, voice/video calls, admin/moderation.

## Important product decisions
- Do not claim end-to-end encryption until the protocol and key lifecycle have been implemented and independently reviewed.
- Build privacy defaults and block/report flows before opening public registration.
- Start with a modular monolith API; split services only when scale requires it.
