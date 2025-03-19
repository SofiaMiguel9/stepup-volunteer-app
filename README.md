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
Empowering communities by connecting passionate volunteers with organizations in need—making it simple to step up, serve, and make a difference.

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

* _Search Functionality_: Volunteers can search for events based on location, organization name, skills, or roles to find opportunities matching their interests. <br>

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

---

### **Domain model**
---
<!-- 
To better understand the context of the software system, it is useful to have a simple UML class diagram with all and only the key concepts (names, attributes) and relationships involved of the problem domain addressed by your app. 
Also provide a short textual description of each concept (domain class). 

Example:
 <p align="center" justify="center">
  <img src="https://github.com/FEUP-LEIC-ES-2022-23/templates/blob/main/images/DomainModel.png"/>
</p>
-->
### **Acceptance Tests**
This document describes the acceptance tests (criteria and scenarios) for each User Story in this project.



### User Story 1

"As a user, I want to authenticate so that I can efficiently manage volunteering opportunities."

### Acceptance Criteria
- The user can log in with a valid email (or phone number) and password.
- The system should reject invalid credentials.
- A successful login should redirect the user to the homepage.
- A logout option should be available to end the session.

### Test Scenario

**Scenario 1: Successful Login**
- **Given** a user is on the login screen
- **And** the user has a valid account 
- **When** the user enters those valid credentials and taps “Login”
- **Then** the system should display the homepage.

**Scenario 2: Invalid Login**
- **Given** the user is on the login screen
- **And** the user has typed an incorrect password or email/phone number
- **When** the user taps “Login”
- **Then** the system should display an “Invalid credentials” error message
- **And** the user remains on the login screen.



## User Story 2

"As a volunteer, I want to search and filter volunteer opportunities so that I can find roles based on my location and interests."

### Acceptance Criteria
- The volunteer can input keywords or locations to filter opportunities.
- The volunteer can filter results by specific skills or areas of interest .
- The results should update in real-time or upon clicking a “Search”/“Filter” button.
- Opportunities must display essential info (title, location, required skills).

### Test Scenario

**Scenario 1: Searching by Location**
- **Given** the volunteer is logged into the application
- **And** is on the search page for opportunities
- **When** the volunteer enters “Porto” in the location field and taps “Search”
- **Then** only opportunities located in Porto should appear in the results.


**Scenario 2: Searching by interest**
  - **Given** the volunteer is logged into the application
  - **And** is on the search page for opportunities
  - **When** the volunteer selects an interest filter (e.g., “Healthcare”)
  - **Then** the system should display only the opportunities tagged with “Healthcare”.

---

## User Story 3

**"As a volunteer, I want to apply for a specific volunteer opportunity so that I can utilize my specialized skills effectively."**

### Acceptance Criteria
- A volunteer must be logged in before applying.
- The system should validate if the opportunity is still open.
- Upon applying, the volunteer should receive a confirmation or an error message (if something goes wrong or the position is closed).
- The system should track the volunteer’s application status (Pending, Accepted, Rejected, etc.).

### Test Scenario

**Scenario 1: Applying to an Open Opportunity**
- **Given** the volunteer is logged in
- **And** the volunteer is viewing a specific open opportunity
- **When** the volunteer taps the “Apply” button
- **Then** the system should show a success message and mark the volunteer’s application as “Pending”.

**Scenario 2: Attempting to Apply to a Closed Opportunity**
- **Given** the volunteer is logged in
- **And** the volunteer is viewing an opportunity that has been marked as “Closed”
- **When** the volunteer taps the “Apply” button
- **Then** the system should display an “Opportunity is closed” error message
  And the volunteer should not be able to proceed.

**Scenario 3: Attempting to Re-Apply**
- **Given** the volunteer is logged in
- **And** the volunteer has already applied to a specific opportunity (status is “Pending”)
- **When** the volunteer tries to apply again
- **Then** the system should display a message like “You have already applied”
- **And** the volunteer’s status should remain “Pending” without changes.

**Scenario 4: Applying Without Required Skills**
- **Given** the volunteer is logged in
- **And** the opportunity specifies certain mandatory skills
- **And** the volunteer’s profile is missing at least one of those required skills
- **When** the volunteer taps “Apply”
- **Then** the system should display a warning (e.g., “You do not meet the required skills”)
- **And** the volunteer should not be able to complete the application.
---

## User Story 4

**"As a volunteer, I want to see a history of the volunteer work I have done so that I can add it to my CV."**

### Acceptance Criteria
- The volunteer can access a “History” or “Past Events” section.
- Each completed volunteer event should display date, role, organization, and total hours.
- The system should allow the volunteer to view a summary of all past contributions in one place.

**Scenario 1: Viewing History with Completed Events**
- **Given** the volunteer is logged in
- **And** the volunteer has previously completed two events:
    | Event Name       | Date          | Hours |
    | Beach Cleanup    | 2025-03-10    | 4     |
    | Food Drive       | 2025-02-27    | 3     |
- **When** the volunteer navigates to the "History" page
- **Then** the system should display a list of completed events
- **And** each event should show its name, date, and total hours contributed
- **And** the total hours volunteered should be correctly summed (e.g., 7 hours).

**Scenario 2: No Completed Events in History**
- **Given** the volunteer is logged in
- **And** the volunteer has not yet participated in any events
- **When** the volunteer navigates to the "History" page
- **Then** the system should display a message like "No completed events yet"
- **And** no entries should be listed.

---

## User Story 5

**"As an organization, I want to create and post a request for volunteers so that I can quickly find people willing to help."**

### Acceptance Criteria
- The organization can create a new volunteer opportunity request by filling out necessary fields (title, description, location, required skills, etc.).
- The system should validate required fields before posting.
- Once posted, the opportunity appears in the volunteer’s search results.

**Scenario 1: Successfully Creating a Volunteer Request**
- **Given** the organization is logged in
- **And** the organization is on the "Create Opportunity" page
- **When** the organization fills in all required fields
- **And** clicks the "Post" button
- **Then** the system should confirm that the volunteer request was created
- **And** the new opportunity should appear in the volunteers' search results.

**Scenario 2: Missing Required Fields**
- **Given** the organization is logged in
- **And** the organization is on the "Create Opportunity" page
- **When** the organization leaves the "Title" field empty
- **And** clicks the "Post" button
- **Then** the system should display an error message "Title is required"
- **And** the opportunity should not be created.

---

## User Story 6

**"As an organization, I want to review and accept volunteer applications so that I can ensure I select the right volunteers for my needs."**

### Acceptance Criteria
- The organization can see a list of pending applications.
- The organization can accept or reject each volunteer application.
- Upon acceptance, the volunteer’s status updates to “Accepted” and a notification is sent.

**Scenario 1: Accepting a Volunteer Application**
- **Given** the organization is logged in
- **And** there is at least one volunteer application with the status "Pending"
- **When** the organization navigates to the "Applications" page
- **And** clicks the "Accept" button for a specific volunteer
- **Then** the system should update that volunteer's application status to "Accepted"
- **And** the volunteer should receive a notification indicating they have been accepted.

**Scenario 2: Rejecting a Volunteer Application**
- **Given** the organization is logged in
- **And** there is at least one volunteer application with the status "Pending"
- **When** the organization navigates to the "Applications" page
- **And** clicks the "Reject" button for a specific volunteer
- **Then** the system should update that volunteer's application status to "Rejected"
- **And** the volunteer should receive a notification indicating they have been rejected.


---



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


### Physical architecture
<!--
The goal of this subsection is to document the high-level physical structure of the software system (machines, connections, software components installed, and their dependencies) using UML deployment diagrams (Deployment View) or component diagrams (Implementation View), separate or integrated, showing the physical structure of the system.

It should describe also the technologies considered and justify the selections made. Examples of technologies relevant for ESOF are, for example, frameworks for mobile applications (such as Flutter).

Example of _UML deployment diagram_ showing a _deployment view_ of the Eletronic Ticketing System (please notice that, instead of software components, one should represent their physical/executable manifestations for deployment, called artifacts in UML; the diagram should be accompanied by a short description of each node and artifact):

![DeploymentView](https://user-images.githubusercontent.com/9655877/160592491-20e85af9-0758-4e1e-a704-0db1be3ee65d.png)
-->


### Vertical prototype
<!--
To help on validating all the architectural, design and technological decisions made, we usually implement a vertical prototype, a thin vertical slice of the system integrating as much technologies we can.

In this subsection please describe which feature, or part of it, you have implemented, and how, together with a snapshot of the user interface, if applicable.

At this phase, instead of a complete user story, you can simply implement a small part of a feature that demonstrates thay you can use the technology, for example, show a screen with the app credits (name and authors).
-->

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

### Sprint 1

### Sprint 2

### Sprint 3

### Sprint 4

### Final Release

