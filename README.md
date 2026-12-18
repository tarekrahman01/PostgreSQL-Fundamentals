# 🎮 GTA 6 Mission Tracking System – Database Design (ERD)

## Overview & Objectives

This is a beginner-level assignment on database design using a **GTA 6 Mission Tracking System**.

You will design an **Entity Relationship Diagram (ERD)** that includes **One-to-Many** and **Many-to-One** relationships, identify **Primary Keys** and **Foreign Keys**, and map game operations to database tables.

---

## Database Design & Business Logic

You are asked to design a database for a GTA 6 mission tracking system. The system manages **Players**, **Missions**, and **Mission Attempts**.

### Business Logic – What Your Database Must Handle

#### Players Table Must Store:

- Player ID (primary key)
- Username (*must be unique*)
- Email (*must be unique*)
- Character name (*Jason / Lucia*)
- Player level
- Account status (*Active / Banned*)

#### Missions Table Must Store:

- Mission ID (primary key)
- Mission title
- City / location (*e.g., Vice City, Leonida Keys*)
- Difficulty (*Easy / Medium / Hard*)
- Reward money
- Mission status (*Available / Locked*)

#### Mission Attempts Table Must Store:

- Attempt ID (primary key)
- Which player made the attempt (link to the Players table)
- Which mission was attempted (link to the Missions table)
- Start date
- Completion date (*NULL if not completed*)
- Score
- Attempt status (*In Progress / Completed / Failed*)

---

## ERD Design
* ERD Design URL -- https://drawsql.app/draw?t=346223d8-ef69-4070-87b8-1583bc5f69ed&view=1
### Required Tables

Your ERD must include the following tables:

- **Players**
- **Missions**
- **Mission_Attempts**

### Relationship Requirements

#### One to Many:

- One **Player** can have many **Mission Attempts**.

#### Many to One:

- Many **Mission Attempts** can belong to one **Mission**.

#### One to One (logical):

- Each **Mission Attempt** record connects exactly one player and one mission.

> Players and Missions have a Many-to-Many relationship, which is resolved using the **Mission_Attempts** junction table.

### ERD Must Include:

✅ Primary Keys
✅ Foreign Keys
✅ Correct relationship cardinality
✅ Status fields for players, missions, and attempts

---

## Submission Checklist

✅ ERD diagram (DrawSQL or any tool)
✅ Primary Keys and Foreign Keys marked
✅ Relationship cardinality shown