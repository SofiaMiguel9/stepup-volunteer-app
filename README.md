# 2LEIC12T5

<!-- Template file for README.md for LEIC-ES-2023-24 -->

# StepUp Development Report

Welcome to the documentation pages of _StepUp_!

This Software Development Report, tailored for LEIC-ES-2024-25, provides comprehensive details about _StepUp_, from high-level vision to low-level implementation decisions. It’s organised by the following activities. 

* [Business modeling](#Business-Modelling) 
  * [Product Vision](#Product-Vision)
  * [Features and Assumptions](#Features-and-Assumptions)
  * [Elevator Pitch](#Elevator-pitch)
* [Requirements](#Requirements)
  * [User stories](#User-stories)
  * [Domain model](#Domain-model)
* [Architecture and Design](#Architecture-And-Design)
  * [Logical architecture](#Logical-Architecture)
  * [Physical architecture](#Physical-Architecture)
  * [Vertical prototype](#Vertical-Prototype)
* [Project management](#Project-Management)
  * [Sprint 0](#Sprint-0)
  * [Sprint 1](#Sprint-1)
  * [Sprint 2](#Sprint-2)
  * [Sprint 3](#Sprint-3)
  * [Sprint 4](#Sprint-4)
  * [Final Release](#Final-Release)

Contributions are expected to be made exclusively by the initial team, but we may open them to the community, after the course, in all areas and topics: requirements, technologies, development, experimentation, testing, etc.

Please contact us!

Thank you!

* Beneeta Mendez, up201510376@edu.fe.up.pt
* Camila Silva, up202109812@fe.up.pt
* Sofia Miguel, up201907520@edu.fe.up.pt
* Tiago Yin, up202306438@edu.fe.up.pt

---
## Business Modelling
<!--
Business modeling in software development involves defining the product's vision, understanding market needs, aligning features with user expectations, and setting the groundwork for strategic planning and execution.
-->
### Product Vision

<!-- 
Start by defining a clear and concise vision for your app, to help members of the team, contributors, and users into focusing their often disparate views into a concise, visual, and short textual form. 

The vision should provide a "high concept" of the product for marketers, developers, and managers.

A product vision describes the essential of the product and sets the direction to where a product is headed, and what the product will deliver in the future. 

**We favor a catchy and concise statement, ideally one sentence.**

We suggest you use the product vision template described in the following link:
* [How To Create A Convincing Product Vision To Guide Your Team, by uxstudioteam.com](https://uxstudioteam.com/ux-blog/product-vision/)

To learn more about how to write a good product vision, please see:
* [Vision, by scrumbook.org](http://scrumbook.org/value-stream/vision.html)
* [Product Management: Product Vision, by ProductPlan](https://www.productplan.com/glossary/product-vision/)
* [How to write a vision, by dummies.com](https://www.dummies.com/business/marketing/branding/how-to-write-vision-and-mission-statements-for-your-brand/)
* [20 Inspiring Vision Statement Examples (2019 Updated), by lifehack.org](https://www.lifehack.org/articles/work/20-sample-vision-statement-for-the-new-startup.html)
-->
**Empowering communities by connecting passionate volunteers with organizations in need—making it simple to step up, serve, and make a difference.**

Our app is designed for dedicated volunteers and organizations seeking efficient ways to connect with potential helpers. It offers an easy-to-use, user-friendly platform with up-to-date volunteering information, real-time access to event details and updates, and the history of completed events by the user,  building a growing network that unites volunteers nationwide.


### Features and Assumptions
<!-- 
Indicate an  initial/tentative list of high-level features - high-level capabilities or desired services of the system that are necessary to deliver benefits to the users.
 - Feature XPTO - a few words to briefly describe the feature
 - Feature ABCD - ...
...

Optionally, indicate an initial/tentative list of assumptions that you are doing about the app and dependencies of the app to other systems.
-->
_Features_<br>
* _Profile Creation and Management_: Users can register as a Volunteer or Organization using email or phone number and password with verification for security. Profiles can be edited and updated anytime. <br>

* _Event Posting and Management_: Organizations can create, update, close, or cancel events, providing details like description, location, and required skills. They can also review, approve, or reject volunteer applications. <br>

* _Search Functionality_: Volunteers can search for events based on location, organization name, skills to find opportunities matching their interests. <br>

* _Application and Status Management_: Volunteers can apply for or decline events with one click and track application status (Pending, Accepted, Rejected). <br>

* _Event History and Tracking_: Volunteers can view a summary of completed events, including organization details, dates, and hours contributed, helping them track their impact. <br>

_Assumptions_<br>

* _Backend Services_: The app will use Firebase or a similar backend service for user authentication, data storage, and real-time updates. <br>

* _Internet Connectivity_: The app assumes that users will have a stable internet connection for registration, browsing events, applying, and receiving notifications. <br>

### Elevator Pitch
<!-- 
Draft a small text to help you quickly introduce and describe your product in a short time (lift travel time ~90 seconds) and a few words (~800 characters), a technique usually known as elevator pitch.

Take a look at the following links to learn some techniques:
* [Crafting an Elevator Pitch](https://www.mindtools.com/pages/article/elevator-pitch.htm)
* [The Best Elevator Pitch Examples, Templates, and Tactics - A Guide to Writing an Unforgettable Elevator Speech, by strategypeak.com](https://strategypeak.com/elevator-pitch-examples/)
* [Top 7 Killer Elevator Pitch Examples, by toggl.com](https://blog.toggl.com/elevator-pitch-examples/)
-->
Ever wanted to make a real impact in your community but didn't know how to get started? <br>

Imagine an app that connects willing volunteers with organizations like nursing homes, hospitals, day centers, and fire departments—making it effortless to step up and serve where help is needed most. <br>

Introducing StepUp, a dynamic app that allows volunteers to create profiles, receive instant alerts, and browse or apply for volunteer opportunities based on location and skills. Organizations can quickly post their needs and review applications to find the right volunteers for the job. <br>

StepUp is perfect for individuals passionate about giving back and organizations seeking reliable support. Whether you’re looking to contribute your skills or mobilize help for urgent causes, StepUp is your go-to platform. <br>

What sets StepUp apart? easy communication, and a personal dashboard where volunteers can track their experiences and build their volunteering portfolio for future opportunities. With StepUp, making a difference is just a tap away. <br>

## Requirements

### User Stories
<!-- 
In this section, you should describe all kinds of requirements for your module: functional and non-functional requirements.

For LEIC-ES-2024-25, the requirements will be gathered and documented as user stories. 

Please add in this section a concise summary of all the user stories.

**User stories as GitHub Project Items**
The user stories themselves should be created and described as items in your GitHub Project with the label "user story". 

A user story is a description of a desired functionality told from the perspective of the user or customer. A starting template for the description of a user story is *As a < user role >, I want < goal > so that < reason >.*

Name the item with either the full user story or a shorter name. In the “comments” field, add relevant notes, mockup images, and acceptance test scenarios, linking to the acceptance test in Gherkin when available, and finally estimate value and effort.

**INVEST in good user stories**. 
You may add more details after, but the shorter and complete, the better. In order to decide if the user story is good, please follow the [INVEST guidelines](https://xp123.com/articles/invest-in-good-stories-and-smart-tasks/).

**User interface mockups**.
After the user story text, you should add a draft of the corresponding user interfaces, a simple mockup or draft, if applicable.


**Value and effort**.
At the end, it is good to add a rough indication of the value of the user story to the customers (e.g. [MoSCoW](https://en.wikipedia.org/wiki/MoSCoW_method) method) and the team should add an estimation of the effort to implement it, for example, using points in a kind-of-a Fibonnacci scale (1,2,3,5,8,13,20,40, no idea).

--> 
- As a user, I want to authenticate so that I can efficiently manage volunteering opportunities. <br>
- As a volunteer, I want to search and filter volunteer opportunities so that I can find roles based on my location and interests. <br>
- As a volunteer, I want to apply for a specific volunteer opportunity so that I can utilize my specialized skills effectively. <br>
- As a volunteer, I want to see a history of the volunteer work I have done so that I can add it to my CV. <br>
- As an organization, I want to create and post a request for volunteers so that I can quickly find people willing to help. <br>
- As an organization, I want to review and accept volunteer applications so that I can ensure I select the right volunteers for my needs. 

<img src="images/SigninSignup.PNG" alt="Mockup" height="400">
<img src="images/VolunteerProfile.PNG" alt="Mockup" height="400"> <img src="images/OrganizationProfile.PNG" alt="Mockup" height="400">
<img src="images/VolunteerEvent.PNG" alt="Mockup" height="400"> <img src="images/OrganizationEvent.PNG" alt="Mockup" height="400">

### **Domain model**
<!-- 
To better understand the context of the software system, it is useful to have a simple UML class diagram with all and only the key concepts (names, attributes) and relationships involved of the problem domain addressed by your app. 
Also provide a short textual description of each concept (domain class). 


Example:
 <p align="center" justify="center">
  <img src="https://github.com/FEUP-LEIC-ES-2022-23/templates/blob/main/images/DomainModel.png"/>
</p>
-->
StepUp is an app where users can sign up as either an Organization or a Volunteer. Users log in with an email or phone number and a password. Organizations can post events, while Volunteers can view and apply to these events. Organizations review applications and accept or reject them based on their needs. Volunteers can also see a history of the events they have taken part in.<br>
<br>
![StepUp_domain_model](images/StepUp_domain_model.png)

## Architecture and Design
<!--
The architecture of a software system encompasses the set of key decisions about its organization. 

A well written architecture document is brief and reduces the amount of time it takes new programmers to a project to understand the code to feel able to make modifications and enhancements.

To document the architecture requires describing the decomposition of the system in their parts (high-level components) and the key behaviors and collaborations between them. 

In this section you should start by briefly describing the components of the project and their interrelations. You should describe how you solved typical problems you may have encountered, pointing to well-known architectural and design patterns, if applicable.
-->


### Logical architecture
<!--
The purpose of this subsection is to document the high-level logical structure of the code (Logical View), using a UML diagram with logical packages, without the worry of allocating to components, processes or machines.

It can be beneficial to present the system in a horizontal decomposition, defining layers and implementation concepts, such as the user interface, business logic and concepts.

Example of _UML package diagram_ showing a _logical view_ of the Eletronic Ticketing System (to be accompanied by a short description of each package):

![LogicalView](https://user-images.githubusercontent.com/9655877/160585416-b1278ad7-18d7-463c-b8c6-afa4f7ac7639.png)
-->
Users interact through the StepUp UI, which provides the visual interface and user experience. The Business Logic layer handles core app functions such as user actions, event processing, and application workflows. All data interactions—such as storing user profiles, event details, and volunteer applications—are routed through the Data Access layer. External services, primarily Firebase Authentication and the Firebase Database, manage secure user login and real-time data storage and retrieval.<br>
<br>
![StepUp_logical_architecture](images/StepUp_logical_architecture.png)

### Physical architecture
<!--
The goal of this subsection is to document the high-level physical structure of the software system (machines, connections, software components installed, and their dependencies) using UML deployment diagrams (Deployment View) or component diagrams (Implementation View), separate or integrated, showing the physical structure of the system.

It should describe also the technologies considered and justify the selections made. Examples of technologies relevant for ESOF are, for example, frameworks for mobile applications (such as Flutter).

Example of _UML deployment diagram_ showing a _deployment view_ of the Eletronic Ticketing System (please notice that, instead of software components, one should represent their physical/executable manifestations for deployment, called artifacts in UML; the diagram should be accompanied by a short description of each node and artifact):

![DeploymentView](https://user-images.githubusercontent.com/9655877/160592491-20e85af9-0758-4e1e-a704-0db1be3ee65d.png)
-->
Users interact via the mobile app (Flutter). The app connects to the Application Server, which processes logic. The server sends authentication and data requests to Firebase Services.<br>
<br>
![StepUp_physical_architecture](images/StepUp_physical_architecture.png)

### Vertical prototype
<!--
To help on validating all the architectural, design and technological decisions made, we usually implement a vertical prototype, a thin vertical slice of the system integrating as much technologies we can.

In this subsection please describe which feature, or part of it, you have implemented, and how, together with a snapshot of the user interface, if applicable.

At this phase, instead of a complete user story, you can simply implement a small part of a feature that demonstrates thay you can use the technology, for example, show a screen with the app credits (name and authors).
--> 
In iteration 0, we successfully implemented user authentication by developing login and signup functionalities using Firebase Authentication.<br>
<br>

|      |      |
|:----:|:----:|
| <img src="images/screenshot1.png" width="200"/> | <img src="images/screenshot2.png" width="200"/> |
| <img src="images/screenshot3.png" width="200"/> | <img src="images/StepUp_searchpage.png" width="200"/> |

## Project management
<!--
Software project management is the art and science of planning and leading software projects, in which software projects are planned, implemented, monitored and controlled.

In the context of ESOF, we recommend each team to adopt a set of project management practices and tools capable of registering tasks, assigning tasks to team members, adding estimations to tasks, monitor tasks progress, and therefore being able to track their projects.

Common practices of managing agile software development with Scrum are: backlog management, release management, estimation, Sprint planning, Sprint development, acceptance tests, and Sprint retrospectives.

You can find below information and references related with the project management: 

* Backlog management: Product backlog and Sprint backlog in a [Github Projects board](https://github.com/orgs/FEUP-LEIC-ES-2023-24/projects/64);
* Release management: [v0](#), v1, v2, v3, ...;
* Sprint planning and retrospectives: 
  * plans: screenshots of Github Projects board at begin and end of each Sprint;
  * retrospectives: meeting notes in a document in the repository, addressing the following questions:
    * Did well: things we did well and should continue;
    * Do differently: things we should do differently and how;
    * Puzzles: things we don’t know yet if they are right or wrong… 
    * list of a few improvements to implement next Sprint;

-->

### Sprint 0
#### **Acceptance Test**
First Version:<br>
![StepUp_searchPage_integrationTest](images/searchPage_integrationTest.png)

#### **Sprint 0 Board - 24/03**
![StepUp_scrum_board](images/StepUp_scrum_board.png)
![StepUp_scrum_board](images/sprint0_final.PNG)


### Sprint 1

#### **Beginning - Sprint 1 Board - 07/04**
![StepUp_scrum_board](images/scrum_board_initial_sprint1.png)
#### **End - Sprint 1 Board**
![StepUp_scrum_board](images/scrum_board_final_sprint1.png)

#### **Sprint 1 Retrospective**

**What We Did in This Sprint:**<br>
- Configured the Firestore database for user data. <br>
- Set up Firestore security rules specifically for the events node. <br>
- Implemented Firestore queries to fetch and update events in real time. <br>
- Developed the Edit Event Page, which pre-populates existing event details and updates them in Firestore. <br>
- Built the New Event Page with a complete form  that saves data to Firestore. <br>
- Created the Organization Landing Page that lists the current organization’s events and provides navigation to the New and Edit Event Pages. <br>

**What Went Well:**<br>
- Clearly defined the overall program structure. <br>
- Successfully built a fully functional Event Management feature (New Event, Organization Landing, and Edit Event screens). <br>
- Linked the pages smoothly with consistent routing and state management. <br>
- Firestore integration for fetching and updating events worked as intended. <br>

**What Didn’t Go So Well:** <br>
- Time management was challenging, and decision-making took longer than expected. <br>
- Team members found it challenging to break down high-level tasks into clear, actionable steps. <br>
- There was occasional uncertainty about task distribution. <br>

**What we Learned:**<br>
- Pair programming is an effective way to overcome technical challenges and clarify tasks. <br>
- Prompt feedback and open communication are essential for smooth progress. <br>

**What Still Puzzles Us:**<br>
- Mastering Flutter for more complex application scenarios. <br>
- Establishing robust testing strategies for Flutter and Firestore integration. <br>
- Balancing team social dynamics with focused, efficient development. <br>
- Determining whether a logout option is necessary for our mobile app.<br>
<!--
**Happiness Meter:**<br>
| Rater ↓ / Rated → | Tiago | Sofia | Beneeta | Camila |
|-------------------|:-----:|:-----:|:-------:|:------:|
| **Tiago**         |   —   |   😊    |    ⭐️     |   😊     |
| **Sofia**         |   😊    |   —   |   😊      |     😒   |
| **Beneeta**       |   😊  |  😒   |    —    |   😒  |
| **Camila**        |  ⭐️  |   😒   |   😊    |   —    |
-->
### Sprint 2
#### **Beginning - 28/04**
![sprint2_beginning_scrum_board](images/sprint2_beginning_scrum_board.png)
#### **End**
![sprint2_end_scrum_board](images/sprint2_end_scrum_board.png)
#### **Acceptance Test**
![sprint2_acceptance_test](images/sprint2_acceptance_test.png)

#### **Sprint 2 Retrospective**

**What We Did in This Sprint:**<br>
- Configured Firestore security rules for the Applications node. <br>
- Edited Event Page restricted editable fields. <br>
- Event Creation: Implemented restrictions on date picker fields. <br>
- Volunteer Landing Page: Created and Added a search feature to filter events and to apply them. <br>
- Developed integration tests: Verified event creation/editing, Organization landing page and Volunteer landing page. <br>
- Removed login page bugs. <br>
- Implemented the organization profile page, volunteer profile page, user profile page and edit page. <br>

**What Went Well:**<br>
- Implementation of the pages. <br>
- Well distribution of tasks. <br>
- Better clarification on what everyone should do during the sprint. <br>
- Improved communication among the group comparing to previous sprint. <br>

**What Didn’t Go So Well:** <br>
- Testing took longer than anticipated. <br>
- Could not run successfully Gherkin test. <br>
- Solving the authentication problem that occurred due to modifications of the Firestore rules. <br>
- Technical issues were only fixed at the last minute. <br>
- Not every team member took part actively. <br>
- Sharing ideas and feedback with one another consistently throughout the sprint in order to improve both the functionality and aesthetics of the app, while also strengthening the group’s collaboration. <br>
- Pair programming. <br>

**What we Learned:**<br>
- Pushing to GitHub without completing tests can cause extra work downstream. <br>

**What Still Puzzles Us:**<br>
- How to balance friendly team interactions with focused, efficient work. <br>
- How to build reliable tests for a Flutter app that integrates with Firestore. <br>
- How to cleanly separate business logic from UI code for better maintainability. <br>
<!--
**Happiness Meter:**<br>
| Rater ↓ / Rated → | Tiago | Sofia | Beneeta | Camila |
|-------------------|:-----:|:-----:|:-------:|:------:|
| **Tiago**         |   —   |   😊    |    ⭐️     |     😊   |
| **Sofia**         |   😊    |   —   |   😊      |    😒    |
| **Beneeta**       |  😊  |   😊  |    —    |   🤔  |
| **Camila**        |  ⭐️  |   😊  |   😊   |   —    |
<br>
-->
**Happiness Meter:**<br>

![Happiness_meter](images/Happiness_meter.png)


### Sprint 3
#### **Beginning - 19/05**
![sprint3_beginning_scrum_board](images/sprint3_beginning_scrum_board.png)
#### **End**
![sprint3_end_scrum_board](images/scrum_board_sprint3_final.png)
#### **Acceptance Test**
![sprint3_acceptance_test](images/sprint3_acceptance_test.png)

#### **Sprint 3 Retrospective**
**What We Did in This Sprint:**<br>
- Implement organization approval workflow for applications. <br>
- Acceptance test for Application list page. <br>
- Implementation of the navbar. <br>
- Correction of formatting errors and bugs. <br>
- Implementation of history pag.  <br>
- “Change email” and “Restore password” features implemented. <br>

**What Went Well:**<br>
- Well distribution of tasks. <br>
- Good communication between team members along the sprint. <br>

**What Didn’t Go So Well:** <br>
- It took longer than expected to fix the bugs. <br>

**What we Learned:**<br>
- Team coordination leads to fewer errors. <br>

**What Still Puzzles Us:**<br>
 *-*

**Happiness Meter:**<br>

![Happiness_meter](images/happinesss_meter_final.png)
<!--
### Sprint 4
-->
---
### Final Release




