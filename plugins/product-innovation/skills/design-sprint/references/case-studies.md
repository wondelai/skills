# Design Sprint Case Studies

Two kinds of case, for two kinds of question. Cases 1-4 are real sprints and hold only what the teams or the method's authors have published: cite these. Cases 5-7 are invented walk-throughs that show all five days in one piece: use them as a template, and never present them as something a company did.

## Real Sprints

### Case Study 1: Slack - Explaining an Unfamiliar Product

**Challenge:** Slack was growing past its early, technical customers, and newcomers did not understand what it was for. The sprint was about explaining the product, not adding to it.

**Competing ideas:** The sketches included an animated video, a case study of a well-known customer, a guided step-by-step tour, and a "bot team" of simulated colleagues that newcomers could message to feel what Slack was like.

**Decision:** The Deciders picked two for a Rumble: the guided tour and the bot team.

**Prototype:** No bot was built. Team members sat behind the prototype and typed the bots' replies by hand.

**Friday:** The guided tour did better at being understood and at explaining why to use Slack. It still had gaps, which a follow-up sprint worked on.

**Lessons**

- When two strong ideas compete, test both. The more inventive idea lost to the plainer one
- A person typing replies is prototype enough for a conversational product
- A losing prototype is a good result: it cost a day, not a release

### Case Study 2: Blue Bottle Coffee - Online Store

**Challenge:** Blue Bottle was known for its cafes and wanted to sell beans online to people who had never visited one. How do you help a stranger choose coffee through a screen?

**Decision:** A Rumble of three different store concepts, each prototyped as clickable Keynote slides.

**Friday:** The concept styled like the inside of a cafe, with wooden shelves, struck customers as cheesy and hard to trust. The other two did well. One asked how they make coffee at home and organised the choice around that, where the trade sorts beans by region. The other relied on a lot of text, and customers read it.

**Result:** The brew-at-home idea became the basis of the new store.

**Lessons**

- Customers can answer "how do you brew at home?" They often cannot answer "which region do you prefer?" Build the choice on a question they can answer
- Looking like the brand is not the same as earning trust
- Slides are enough to test a store

### Case Study 3: Savioke - Robot Hotel Delivery

**Challenge:** Savioke had a working delivery robot and a hotel pilot approaching. The open risk was how guests would feel when a robot turned up at their door.

**Target:** One moment on the map: the guest opens the door and meets the robot.

**Decision:** From 23 sketched solutions the team chose a face, a soundtrack of beeps and chimes, and a small happy dance. They left out conversation, which would have raised expectations the robot could not meet.

**Prototype:** One task only, delivering a toothbrush to one room. The robot was steered by remote control, and its face was a tablet.

**Friday:** One-on-one interviews in a real hotel room, with the robot kept as a surprise. The guests were enthusiastic, and nobody tried to talk to the robot, the outcome the team had worried about.

**Lessons**

- Physical products can be sprinted: fake the behaviour, not the hardware
- Shrinking the prototype to one delivery made it buildable in a day
- Testing where the product will be used shows reactions a lab would miss

### Case Study 4: Flatiron Health - Clinical Trial Enrollment

**Challenge:** Only a small share of cancer patients join clinical trials. Flatiron wanted to help clinics raise that number.

**Preparation:** The team arrived with an overview of how trial recruitment works in cancer clinics, plus the people involved and their pain points.

**Map:** A complicated system reduced to a short line from diagnosis to trial enrollment.

**Target:** The clinic's trial coordinators, at the moment they search for a match. A central risk was whether clinics would change how they work.

**Lessons**

- The most prominent person on the map is not always the right target. Choose the one whose task decides the outcome
- A complicated business still fits a simple map
- In a specialist field, do the background research before Monday

## Illustrative Walk-Throughs (Invented)

The companies, participants, and results below are made up.

### Case Study 5: Time Tracking for Freelancers

#### Company

A time tracking and invoicing tool. The team noticed that freelancers signed up but abandoned the product before sending their first invoice.

#### Challenge

Freelancers found time tracking tedious and rarely did it consistently. Without tracked time, they could not generate invoices, which was the product's core value. The sprint question: "Can we make time tracking effortless enough that freelancers actually do it every day?"

#### Sprint Process

**Monday:** The team mapped the freelancer's day from waking up to sending an end-of-month invoice. They discovered that freelancers did not think in terms of "projects" and "time entries" (the product's mental model) but in terms of "clients" and "what I did today." The target: the daily habit of recording time.

**Tuesday:** Lightning Demos included how fitness apps use daily streaks to build habits, how Uber shows a trip summary after each ride (passive time tracking), and how journaling apps prompt reflection at the end of the day. The team sketched solutions including an end-of-day prompt, automatic time detection from calendar events, and a simplified mobile interface.

**Wednesday:** The Decider chose a "daily digest" concept: at 5 PM, the app sends a notification that says "What did you work on today?" The freelancer taps to see their calendar events pre-filled as time entries. They confirm, adjust, or add entries in under 60 seconds.

**Thursday:** The prototype was a series of mobile screens in Figma showing the notification, the pre-filled daily digest, and the one-tap confirmation flow. The Writer created realistic calendar data for a fictional freelance designer.

**Friday:** 5 freelancers tested the prototype. All 5 said the end-of-day prompt was significantly better than opening the app and manually starting timers. 3 out of 5 said the pre-filled entries from calendar data would save them the most time. The biggest complaint: 2 out of 5 did not use a calendar for all their work, so the pre-fill was incomplete.

#### Next Step

Build the end-of-day prompt first. Run a second sprint on the gap Friday exposed: what the digest shows a freelancer whose calendar is mostly empty.

#### Lessons

- The product's mental model (projects, time entries) did not match the user's mental model (clients, what I did today)
- Passive data collection (calendar events) dramatically reduced user effort
- The sprint revealed that the core problem was not the interface but the workflow: users needed a prompt, not a better stopwatch

### Case Study 6: Government Benefits Application

#### Company

A nonprofit that builds digital services with government agencies. The team was redesigning the application process for government benefits (food assistance, healthcare, childcare subsidies).

#### Challenge

The existing application form was 40 pages long, required documentation that applicants often did not have, and took an average of 3 hours to complete. Many eligible people abandoned the application. The sprint question: "Can we reduce the application from 3 hours to under 20 minutes while still collecting the information the government needs?"

#### Sprint Process

**Monday:** The team included a benefits caseworker, a policy expert, two designers, and a developer. Expert interviews revealed that 60% of form fields were either redundant, rarely used for eligibility determination, or could be verified through existing government databases. The target: the first 10 minutes of the application, which had the highest abandonment rate.

**Tuesday:** Lightning Demos included how TurboTax turns a complex tax form into a conversational Q&A, how UK.gov reduced government forms to plain language, and how mobile banking apps use progressive disclosure. Sketches included a chatbot-style application, a "tell us about yourself" conversational form, and a staged approach that collects only essential information first.

**Wednesday:** The winning concept was a staged application: Stage 1 collects only what is needed for a preliminary eligibility check (5 questions), Stage 2 completes the full application only if the applicant qualifies. This meant applicants who were not eligible learned within 2 minutes instead of investing 3 hours.

**Thursday:** The team built a mobile-first prototype with clear, plain-language questions, large buttons, and a progress indicator. They included a Spanish language option for 3 of the 5 screens.

**Friday:** 5 participants were recruited from a community center that assists benefits applicants. 4 out of 5 completed Stage 1 in under 3 minutes. All 5 said the language was clearer than the existing form. 3 out of 5 expressed relief at learning their eligibility early: "I wish all government forms started by telling you if you qualify." 1 participant who was not tech-savvy needed help navigating the mobile interface.

#### Next Step

Pilot the staged form with one agency and measure completed applications against the old form. Retest navigation with less tech-savvy applicants before the pilot, since one of five needed help.

#### Lessons

- Government services benefit enormously from design sprints because the user experience is often decades behind the private sector
- Involving a policy expert on the sprint team prevented the designers from cutting fields that were legally required
- The biggest insight was structural (staged vs. linear) not visual (better buttons or colors)
- Testing with actual benefits applicants (not proxies) was essential for realistic feedback

### Case Study 7: Coffee Subscription

#### Company

A small coffee company with physical cafes, exploring a direct-to-consumer subscription for home coffee delivery.

#### Challenge

The company had strong brand recognition from their cafes but no online subscription presence. They did not know if their cafe customers would pay for a home delivery subscription or what the subscription experience should look like. The sprint question: "Will our cafe customers subscribe to home coffee delivery, and what do they need to see to commit?"

#### Sprint Process

**Monday:** The team mapped two journeys: the existing cafe visit and the hypothetical subscription sign-up. They discovered that cafe loyalty was emotional (community, baristas, atmosphere) while subscription would need to be practical (convenience, freshness, value). The target: the subscription landing page where a cafe customer decides whether to subscribe.

**Tuesday:** Lightning Demos included Dollar Shave Club's viral landing page, how Nespresso creates a luxury unboxing experience, and how HelloFresh explains subscription flexibility (skip, pause, cancel). Solution sketches explored different value propositions: freshness guarantee, exclusive blends, customization, and environmental impact.

**Wednesday:** The Decider chose a landing page concept that led with freshness ("Roasted on Monday, at your door by Wednesday") combined with a simple quiz to match the customer's taste profile. The key differentiator: each delivery would include a handwritten-style note from the roaster.

**Thursday:** The team built a Keynote click-through prototype of the landing page, taste quiz, subscription configuration (frequency, grind type, quantity), and confirmation page. They used real product photography from the company's existing marketing materials.

**Friday:** 5 cafe regulars tested the prototype. All 5 understood the value proposition immediately. 4 out of 5 said they would subscribe. The freshness angle ("roasted on Monday") was the most compelling element, cited by all 5 participants. The roaster's note was cited by 3 out of 5 as a differentiator from generic subscriptions. Pricing was the main concern: 2 participants said they would need to see a clear comparison to their current cafe spending.

#### Next Step

"Would subscribe" is a prediction, not a purchase. Add the cost-per-cup comparison, then open paid pre-orders to cafe regulars before building the subscription system.

#### Lessons

- Existing customers are the best first audience for a new product line, but their motivations may differ from what the team assumes
- A concrete detail ("roasted on Monday, at your door by Wednesday") is more persuasive than an abstract claim ("fresh coffee delivered")
- The sprint identified a gap (pricing comparison) that the team had not considered

## Cross-Cutting Patterns

Drawn from the four real sprints:

- **Test competing ideas when the room is split.** Slack and Blue Bottle ran Rumbles, and in both, Friday's customers turned down a concept the Deciders had picked.
- **Narrow the target to one person and one moment.** Savioke chose the guest at the door; Flatiron chose the coordinator at the search.
- **Fake the hard part.** Typed bot replies, linked slides, and a remote-controlled robot were all enough to get honest reactions.
- **Test where the product will be used** when context shapes the reaction, as it did in Savioke's hotel.
- **Bring domain knowledge in early.** Flatiron prepared before Monday. In a regulated or clinical field, put an expert on the team, not only in a Monday interview.
