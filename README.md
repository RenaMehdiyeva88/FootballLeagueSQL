# FootballLeagueSQL

A collection of T-SQL scripts defining the relational database schema for a football (soccer) league management system. It covers countries, cities, clubs, stadiums, players, referees, matches, and goals, with foreign key relationships linking them together.

## Features

- Table definitions for:
  - **Countries** and **Cities** (location data)
  - **Clubs** (linked to a country, with foundation date)
  - **Stadiums** (linked to a club/city)
  - **Nationalities**
  - **Players** and **Referees**
  - **Matches** (home/away teams, stadium, scores, penalty shoot-out flag, start/end date)
  - **Goals** (linked to a match, scoring team/player, goalkeeper, own goal / penalty / counted flags, score minute)
- Primary keys and identity columns for every table
- Foreign key constraints enforcing referential integrity between related tables (e.g. Matches → Clubs, Goals → Matches/Players/Clubs)
- Default constraints for boolean flags (e.g. `IsCounted`, `IsOwnGoal`, `IsPenalty`, `IsPenaltyShootOut`)

## Technologies

- T-SQL (Transact-SQL)
- Microsoft SQL Server

## Requirements

- Microsoft SQL Server (or SQL Server Express / LocalDB)
- SQL Server Management Studio (SSMS) or Azure Data Studio to run the scripts

## Installation and Run

git clone https://github.com/RenaMehdiyeva88/FootballLeagueSQL.git
cd FootballLeagueSQL

1. Create a database named `FootballLeagueDBNew` in SQL Server (or update the `USE [FootballLeagueDBNew]` line in each script to match your own database name).
2. Run the table creation scripts in an order that respects foreign key dependencies, for example:
   - dbo.Countries.Table.sql
   - dbo.Cities.Table.sql
   - dbo.Clubs.Table.sql
   - dbo.Stadiums.Table.sql
   - dbo.Nationalities.Table.sql
   - dbo.Players.Table.sql
   - dbo.Referees.Table.sql
   - dbo.Matches.Table.sql
   - dbo.Goals.Table.sql

## Project Structure

FootballLeagueSQL/
├── dbo.Countries.Table.sql
├── dbo.Cities.Table.sql
├── dbo.Clubs.Table.sql
├── dbo.Stadiums.Table.sql
├── dbo.Nationalities.Table.sql
├── dbo.Players.Table.sql
├── dbo.Referees.Table.sql
├── dbo.Matches.Table.sql
├── dbo.Goals.Table.sql
└── README.md

## Author

RenaMehdiyeva88 (https://github.com/RenaMehdiyeva88)
