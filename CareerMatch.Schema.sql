-- CareerMatch SQL Server schema (schema-only export)
-- Source: supplied database definition, November 2026.
-- 14 CREATE TABLE statements; 17 foreign-key declarations.
-- No rows or live secrets are included. Select an empty target database before running.
-- This script creates tables and constraints. It is not an incremental migration.

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CVs](
	[CVId] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [int] NOT NULL,
	[OriginalFileName] [nvarchar](255) NOT NULL,
	[StoredFileName] [nvarchar](255) NOT NULL,
	[FilePath] [nvarchar](500) NOT NULL,
	[ExtractedText] [nvarchar](max) NOT NULL,
	[UploadedAt] [datetime2](7) NOT NULL,
	[PrimaryRole] [nvarchar](100) NULL,
	[CVTextHash] [nvarchar](64) NULL,
	[ExperienceLevel] [nvarchar](20) NOT NULL,
	[ProfessionalYearsOfExperience] [decimal](4, 1) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[CVId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ExtractedCVSkills](
	[ExtractedCVSkillId] [int] IDENTITY(1,1) NOT NULL,
	[CVId] [int] NOT NULL,
	[SkillId] [int] NOT NULL,
	[YearsOfExperience] [decimal](4, 1) NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ExtractedCVSkillId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_ExtractedCVSkills_CV_Skill] UNIQUE NONCLUSTERED 
(
	[CVId] ASC,
	[SkillId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GeneratedCoverLetters](
	[GeneratedCoverLetterId] [int] IDENTITY(1,1) NOT NULL,
	[ApplicationId] [int] NOT NULL,
	[CoverLetterText] [nvarchar](max) NOT NULL,
	[GeneratedAt] [datetime2](7) NOT NULL,
	[GeneratedPdfFileName] [nvarchar](255) NULL,
	[GeneratedPdfFilePath] [nvarchar](1000) NULL,
PRIMARY KEY CLUSTERED 
(
	[GeneratedCoverLetterId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GeneratedCVs](
	[GeneratedCVId] [int] IDENTITY(1,1) NOT NULL,
	[ApplicationId] [int] NOT NULL,
	[GeneratedCVText] [nvarchar](max) NOT NULL,
	[GeneratedAt] [datetime2](7) NOT NULL,
	[GeneratedPdfFileName] [nvarchar](255) NULL,
	[GeneratedPdfFilePath] [nvarchar](1000) NULL,
PRIMARY KEY CLUSTERED 
(
	[GeneratedCVId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GeneratedInterviewQuestions](
	[GeneratedInterviewQuestionId] [int] IDENTITY(1,1) NOT NULL,
	[ApplicationId] [int] NOT NULL,
	[GeneratedQuestions] [nvarchar](max) NOT NULL,
	[GeneratedAt] [datetime2](7) NOT NULL,
	[GeneratedPdfFileName] [nvarchar](255) NULL,
	[GeneratedPdfPath] [nvarchar](1000) NULL,
PRIMARY KEY CLUSTERED 
(
	[GeneratedInterviewQuestionId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_GeneratedInterviewQuestions_ApplicationId] UNIQUE NONCLUSTERED 
(
	[ApplicationId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[JobApplications](
	[ApplicationId] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [int] NOT NULL,
	[JobId] [int] NOT NULL,
	[CVId] [int] NULL,
	[ApplicationStatus] [nvarchar](20) NOT NULL,
	[AppliedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ApplicationId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_JobApplications_User_Job] UNIQUE NONCLUSTERED 
(
	[UserId] ASC,
	[JobId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[JobMatches](
	[JobMatchId] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [int] NOT NULL,
	[CVId] [int] NOT NULL,
	[JobId] [int] NOT NULL,
	[FinalScore] [decimal](5, 2) NOT NULL,
	[MatchExplanation] [nvarchar](max) NULL,
	[CreatedAt] [datetime] NOT NULL,
	[Recommendation] [nvarchar](max) NULL,
	[CVTextHash] [nvarchar](64) NULL,
	[DescriptionHash] [nvarchar](64) NULL,
PRIMARY KEY CLUSTERED 
(
	[JobMatchId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[JobRequiredSkills](
	[JobRequiredSkillId] [int] IDENTITY(1,1) NOT NULL,
	[JobId] [int] NOT NULL,
	[SkillId] [int] NOT NULL,
	[RequiredYears] [decimal](4, 1) NULL,
	[Importance] [nvarchar](20) NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[JobRequiredSkillId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_JobRequiredSkills_Job_Skill] UNIQUE NONCLUSTERED 
(
	[JobId] ASC,
	[SkillId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Jobs](
	[JobId] [int] IDENTITY(1,1) NOT NULL,
	[ExternalJobId] [nvarchar](1000) NOT NULL,
	[Title] [nvarchar](200) NOT NULL,
	[CompanyName] [nvarchar](200) NOT NULL,
	[Country] [nvarchar](100) NOT NULL,
	[City] [nvarchar](100) NULL,
	[Description] [nvarchar](max) NOT NULL,
	[JobUrl] [nvarchar](1000) NOT NULL,
	[EmploymentType] [nvarchar](20) NULL,
	[WorkMode] [nvarchar](20) NULL,
	[PostedDate] [datetime2](7) NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
	[DescriptionHash] [nvarchar](200) NULL,
	[PrimaryRole] [nvarchar](100) NULL,
	[ClassificationHash] [varchar](64) NULL,
	[ClassifiedAt] [datetime2](7) NULL,
PRIMARY KEY CLUSTERED 
(
	[JobId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[ExternalJobId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[JobSearchCache](
	[CacheId] [int] IDENTITY(1,1) NOT NULL,
	[CacheKey] [char](64) NOT NULL,
	[JobIdsJson] [nvarchar](max) NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
	[ExpiresAt] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_JobSearchCache] PRIMARY KEY CLUSTERED 
(
	[CacheId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_JobSearchCache_CacheKey] UNIQUE NONCLUSTERED 
(
	[CacheKey] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PasswordResetTokens](
	[PasswordResetTokenId] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [int] NOT NULL,
	[TokenHash] [varchar](64) NOT NULL,
	[ExpiresAt] [datetime2](7) NOT NULL,
	[IsUsed] [bit] NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
	[UsedAt] [datetime2](7) NULL,
 CONSTRAINT [PK_PasswordResetTokens] PRIMARY KEY CLUSTERED 
(
	[PasswordResetTokenId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SavedJobs](
	[SavedJobId] [int] IDENTITY(1,1) NOT NULL,
	[UserId] [int] NOT NULL,
	[JobId] [int] NOT NULL,
	[SavedAt] [datetime2](7) NOT NULL,
	[MatchScoreAtSave] [decimal](5, 2) NULL,
	[SavedMatchExplanation] [nvarchar](max) NULL,
	[SavedRecommendation] [nvarchar](500) NULL,
PRIMARY KEY CLUSTERED 
(
	[SavedJobId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_SavedJobs_User_Job] UNIQUE NONCLUSTERED 
(
	[UserId] ASC,
	[JobId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Skills](
	[SkillId] [int] IDENTITY(1,1) NOT NULL,
	[SkillName] [nvarchar](100) NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[SkillId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[SkillName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[UserId] [int] IDENTITY(1,1) NOT NULL,
	[FullName] [nvarchar](100) NOT NULL,
	[Email] [nvarchar](150) NOT NULL,
	[PasswordHash] [nvarchar](max) NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[UserId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
ALTER TABLE [dbo].[CVs] ADD  DEFAULT (getdate()) FOR [UploadedAt]
GO
ALTER TABLE [dbo].[CVs] ADD  CONSTRAINT [DF_CVs_ExperienceLevel]  DEFAULT ('Unknown') FOR [ExperienceLevel]
GO
ALTER TABLE [dbo].[CVs] ADD  CONSTRAINT [DF_CVs_ProfessionalYearsOfExperience]  DEFAULT ((0)) FOR [ProfessionalYearsOfExperience]
GO
ALTER TABLE [dbo].[ExtractedCVSkills] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[GeneratedCoverLetters] ADD  DEFAULT (getdate()) FOR [GeneratedAt]
GO
ALTER TABLE [dbo].[GeneratedCVs] ADD  DEFAULT (getdate()) FOR [GeneratedAt]
GO
ALTER TABLE [dbo].[GeneratedInterviewQuestions] ADD  DEFAULT (getdate()) FOR [GeneratedAt]
GO
ALTER TABLE [dbo].[JobApplications] ADD  DEFAULT (getdate()) FOR [AppliedAt]
GO
ALTER TABLE [dbo].[JobMatches] ADD  DEFAULT ((0)) FOR [FinalScore]
GO
ALTER TABLE [dbo].[JobMatches] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[JobRequiredSkills] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Jobs] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[JobSearchCache] ADD  CONSTRAINT [DF_JobSearchCache_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[PasswordResetTokens] ADD  CONSTRAINT [DF_PasswordResetTokens_IsUsed]  DEFAULT ((0)) FOR [IsUsed]
GO
ALTER TABLE [dbo].[PasswordResetTokens] ADD  CONSTRAINT [DF_PasswordResetTokens_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[SavedJobs] ADD  DEFAULT (getdate()) FOR [SavedAt]
GO
ALTER TABLE [dbo].[Skills] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT (getdate()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[CVs]  WITH CHECK ADD  CONSTRAINT [FK_CVs_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[Users] ([UserId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[CVs] CHECK CONSTRAINT [FK_CVs_Users]
GO
ALTER TABLE [dbo].[ExtractedCVSkills]  WITH CHECK ADD  CONSTRAINT [FK_ExtractedCVSkills_CVs] FOREIGN KEY([CVId])
REFERENCES [dbo].[CVs] ([CVId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ExtractedCVSkills] CHECK CONSTRAINT [FK_ExtractedCVSkills_CVs]
GO
ALTER TABLE [dbo].[ExtractedCVSkills]  WITH CHECK ADD  CONSTRAINT [FK_ExtractedCVSkills_Skills] FOREIGN KEY([SkillId])
REFERENCES [dbo].[Skills] ([SkillId])
GO
ALTER TABLE [dbo].[ExtractedCVSkills] CHECK CONSTRAINT [FK_ExtractedCVSkills_Skills]
GO
ALTER TABLE [dbo].[GeneratedCoverLetters]  WITH CHECK ADD  CONSTRAINT [FK_CoverLetters_JobApplications] FOREIGN KEY([ApplicationId])
REFERENCES [dbo].[JobApplications] ([ApplicationId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[GeneratedCoverLetters] CHECK CONSTRAINT [FK_CoverLetters_JobApplications]
GO
ALTER TABLE [dbo].[GeneratedCVs]  WITH CHECK ADD  CONSTRAINT [FK_GeneratedCVs_JobApplications] FOREIGN KEY([ApplicationId])
REFERENCES [dbo].[JobApplications] ([ApplicationId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[GeneratedCVs] CHECK CONSTRAINT [FK_GeneratedCVs_JobApplications]
GO
ALTER TABLE [dbo].[GeneratedInterviewQuestions]  WITH CHECK ADD  CONSTRAINT [FK_GeneratedInterviewQuestions_JobApplications] FOREIGN KEY([ApplicationId])
REFERENCES [dbo].[JobApplications] ([ApplicationId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[GeneratedInterviewQuestions] CHECK CONSTRAINT [FK_GeneratedInterviewQuestions_JobApplications]
GO
ALTER TABLE [dbo].[JobApplications]  WITH CHECK ADD  CONSTRAINT [FK_JobApplications_CVs] FOREIGN KEY([CVId])
REFERENCES [dbo].[CVs] ([CVId])
GO
ALTER TABLE [dbo].[JobApplications] CHECK CONSTRAINT [FK_JobApplications_CVs]
GO
ALTER TABLE [dbo].[JobApplications]  WITH CHECK ADD  CONSTRAINT [FK_JobApplications_Jobs] FOREIGN KEY([JobId])
REFERENCES [dbo].[Jobs] ([JobId])
GO
ALTER TABLE [dbo].[JobApplications] CHECK CONSTRAINT [FK_JobApplications_Jobs]
GO
ALTER TABLE [dbo].[JobApplications]  WITH CHECK ADD  CONSTRAINT [FK_JobApplications_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[Users] ([UserId])
GO
ALTER TABLE [dbo].[JobApplications] CHECK CONSTRAINT [FK_JobApplications_Users]
GO
ALTER TABLE [dbo].[JobMatches]  WITH CHECK ADD  CONSTRAINT [FK_JobMatches_CVs] FOREIGN KEY([CVId])
REFERENCES [dbo].[CVs] ([CVId])
GO
ALTER TABLE [dbo].[JobMatches] CHECK CONSTRAINT [FK_JobMatches_CVs]
GO
ALTER TABLE [dbo].[JobMatches]  WITH CHECK ADD  CONSTRAINT [FK_JobMatches_Jobs] FOREIGN KEY([JobId])
REFERENCES [dbo].[Jobs] ([JobId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[JobMatches] CHECK CONSTRAINT [FK_JobMatches_Jobs]
GO
ALTER TABLE [dbo].[JobMatches]  WITH CHECK ADD  CONSTRAINT [FK_JobMatches_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[Users] ([UserId])
GO
ALTER TABLE [dbo].[JobMatches] CHECK CONSTRAINT [FK_JobMatches_Users]
GO
ALTER TABLE [dbo].[JobRequiredSkills]  WITH CHECK ADD  CONSTRAINT [FK_JobRequiredSkills_Jobs] FOREIGN KEY([JobId])
REFERENCES [dbo].[Jobs] ([JobId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[JobRequiredSkills] CHECK CONSTRAINT [FK_JobRequiredSkills_Jobs]
GO
ALTER TABLE [dbo].[JobRequiredSkills]  WITH CHECK ADD  CONSTRAINT [FK_JobRequiredSkills_Skills] FOREIGN KEY([SkillId])
REFERENCES [dbo].[Skills] ([SkillId])
GO
ALTER TABLE [dbo].[JobRequiredSkills] CHECK CONSTRAINT [FK_JobRequiredSkills_Skills]
GO
ALTER TABLE [dbo].[PasswordResetTokens]  WITH CHECK ADD  CONSTRAINT [FK_PasswordResetTokens_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[Users] ([UserId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[PasswordResetTokens] CHECK CONSTRAINT [FK_PasswordResetTokens_Users]
GO
ALTER TABLE [dbo].[SavedJobs]  WITH CHECK ADD  CONSTRAINT [FK_SavedJobs_Jobs] FOREIGN KEY([JobId])
REFERENCES [dbo].[Jobs] ([JobId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[SavedJobs] CHECK CONSTRAINT [FK_SavedJobs_Jobs]
GO
ALTER TABLE [dbo].[SavedJobs]  WITH CHECK ADD  CONSTRAINT [FK_SavedJobs_Users] FOREIGN KEY([UserId])
REFERENCES [dbo].[Users] ([UserId])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[SavedJobs] CHECK CONSTRAINT [FK_SavedJobs_Users]
GO
ALTER TABLE [dbo].[CVs]  WITH CHECK ADD  CONSTRAINT [CK_CVs_ExperienceLevel] CHECK  (([ExperienceLevel]='Unknown' OR [ExperienceLevel]='Lead' OR [ExperienceLevel]='Senior' OR [ExperienceLevel]='Mid' OR [ExperienceLevel]='Entry'))
GO
ALTER TABLE [dbo].[CVs] CHECK CONSTRAINT [CK_CVs_ExperienceLevel]
GO
ALTER TABLE [dbo].[JobApplications]  WITH CHECK ADD CHECK  (([ApplicationStatus]='Accepted' OR [ApplicationStatus]='Rejected' OR [ApplicationStatus]='Interview' OR [ApplicationStatus]='Applied'))
GO
ALTER TABLE [dbo].[JobRequiredSkills]  WITH CHECK ADD CHECK  (([Importance]='Nice-to-have' OR [Importance]='Preferred' OR [Importance]='Required'))
GO
ALTER TABLE [dbo].[Jobs]  WITH CHECK ADD CHECK  (([EmploymentType]='Contract' OR [EmploymentType]='Part-time' OR [EmploymentType]='Full-time' OR [EmploymentType]='Internship'))
GO
ALTER TABLE [dbo].[Jobs]  WITH CHECK ADD CHECK  (([WorkMode]='On-site' OR [WorkMode]='Hybrid' OR [WorkMode]='Remote'))
GO
ALTER TABLE [dbo].[JobSearchCache]  WITH CHECK ADD  CONSTRAINT [CK_JobSearchCache_JobIdsJson_IsJson] CHECK  ((isjson([JobIdsJson])=(1)))
GO
ALTER TABLE [dbo].[JobSearchCache] CHECK CONSTRAINT [CK_JobSearchCache_JobIdsJson_IsJson]
GO
