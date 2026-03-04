USE [FootballLeagueDBNew]
GO
/****** Object:  Table [dbo].[Matches]    Script Date: 3/2/2026 1:20:39 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Matches](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[HomeTeamId] [int] NOT NULL,
	[AwayTeamId] [int] NOT NULL,
	[StadiumId] [int] NOT NULL,
	[MatchStartDate] [datetime] NOT NULL,
	[MatchEndDate] [datetime] NOT NULL,
	[HomeTeamScore] [smallint] NOT NULL,
	[AwayTeamScore] [smallint] NOT NULL,
	[IsPenaltyShootOut] [bit] NOT NULL,
 CONSTRAINT [PK__Matches__3214EC07D23A40D0] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Matches] ADD  CONSTRAINT [DF__Matches__IsPenal__60A75C0F]  DEFAULT ((0)) FOR [IsPenaltyShootOut]
GO
ALTER TABLE [dbo].[Matches]  WITH CHECK ADD  CONSTRAINT [FK__Matches__AwayTea__628FA481] FOREIGN KEY([AwayTeamId])
REFERENCES [dbo].[Clubs] ([Id])
GO
ALTER TABLE [dbo].[Matches] CHECK CONSTRAINT [FK__Matches__AwayTea__628FA481]
GO
ALTER TABLE [dbo].[Matches]  WITH CHECK ADD  CONSTRAINT [FK__Matches__HomeTea__619B8048] FOREIGN KEY([HomeTeamId])
REFERENCES [dbo].[Clubs] ([Id])
GO
ALTER TABLE [dbo].[Matches] CHECK CONSTRAINT [FK__Matches__HomeTea__619B8048]
GO
ALTER TABLE [dbo].[Matches]  WITH CHECK ADD  CONSTRAINT [FK__Matches__Stadium__6383C8BA] FOREIGN KEY([StadiumId])
REFERENCES [dbo].[Stadiums] ([Id])
GO
ALTER TABLE [dbo].[Matches] CHECK CONSTRAINT [FK__Matches__Stadium__6383C8BA]
GO
