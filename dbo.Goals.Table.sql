USE [FootballLeagueDBNew]
GO
/****** Object:  Table [dbo].[Goals]    Script Date: 3/2/2026 1:20:39 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Goals](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[MatchId] [int] NOT NULL,
	[GoalDate] [datetime] NOT NULL,
	[ScoringTeamId] [int] NOT NULL,
	[ScoringPlayerId] [int] NOT NULL,
	[GoalkeeperId] [int] NOT NULL,
	[IsCounted] [bit] NOT NULL,
	[IsOwnGoal] [bit] NOT NULL,
	[IsPenalty] [bit] NOT NULL,
	[ScoreMinute] [nvarchar](10) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Goals] ADD  DEFAULT ((1)) FOR [IsCounted]
GO
ALTER TABLE [dbo].[Goals] ADD  DEFAULT ((0)) FOR [IsOwnGoal]
GO
ALTER TABLE [dbo].[Goals] ADD  DEFAULT ((0)) FOR [IsPenalty]
GO
ALTER TABLE [dbo].[Goals]  WITH CHECK ADD FOREIGN KEY([GoalkeeperId])
REFERENCES [dbo].[Players] ([Id])
GO
ALTER TABLE [dbo].[Goals]  WITH CHECK ADD  CONSTRAINT [FK__Goals__MatchId__693CA210] FOREIGN KEY([MatchId])
REFERENCES [dbo].[Matches] ([Id])
GO
ALTER TABLE [dbo].[Goals] CHECK CONSTRAINT [FK__Goals__MatchId__693CA210]
GO
ALTER TABLE [dbo].[Goals]  WITH CHECK ADD FOREIGN KEY([ScoringPlayerId])
REFERENCES [dbo].[Players] ([Id])
GO
ALTER TABLE [dbo].[Goals]  WITH CHECK ADD FOREIGN KEY([ScoringTeamId])
REFERENCES [dbo].[Clubs] ([Id])
GO
