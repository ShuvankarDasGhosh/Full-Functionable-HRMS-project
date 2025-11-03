USE [HumanResourceManagement]
GO

INSERT INTO [dbo].[AspNetUsers]
           ([Id]
           ,[UserName]
           ,[NormalizedUserName]
           ,[Email]
           ,[NormalizedEmail]
           ,[EmailConfirmed]
           ,[PasswordHash]
           ,[SecurityStamp]
           ,[ConcurrencyStamp]
           ,[PhoneNumber]
           ,[PhoneNumberConfirmed]
           ,[TwoFactorEnabled]
           ,[LockoutEnd]
           ,[LockoutEnabled]
           ,[AccessFailedCount])
     VALUES
           (2	
           ,'Bruno Mars'
           ,'Bruno Mars'
           ,'john.doe@example.com'
           ,'john.doe@example.com'
           ,1
           ,null
           ,'DC8B6637-6725-41A5-A37C-292D234D356C'
           ,null
           ,null
           ,0
           ,0
           ,null
           ,0
           ,0)
GO


