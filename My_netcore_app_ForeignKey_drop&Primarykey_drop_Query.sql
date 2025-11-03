SELECT TOP (1000) [Id]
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
      ,[AccessFailedCount]
  FROM [HumanResourceManagement].[dbo].[AspNetUsers]

  SELECT TOP (1000) [Id]
      ,[FirstName]
      ,[LastName]
      ,[Email]
      ,[Password]
      ,[Role]
      ,[Department]
      ,[Position]
      ,[Course]
      ,[ContactNumber]
  FROM [HumanResourceManagement].[dbo].[Users]


  Update AspNetUsers Set UserName='alice.wonderland@example.com' , NormalizedUserName='ALICE.WONDERLAND@EXAMPLE.COM' WHERE Id ='7C8DAEE1-97E9-438D-AB50-80E9868571F7' 

ALTER TABLE AspNetUsers
ALTER COLUMN Id nvarchar(256) Not Null;


ALTER TABLE AspNetUserTokens DROP CONSTRAINT FK_AspNetUserTokens_AspNetUsers_UserId;
ALTER TABLE AspNetUserRoles DROP CONSTRAINT FK_AspNetUserRoles_AspNetUsers_UserId;
ALTER TABLE AspNetUserLogins DROP CONSTRAINT FK_AspNetUserLogins_AspNetUsers_UserId;
ALTER TABLE AspNetUserClaims DROP CONSTRAINT FK_AspNetUserClaims_AspNetUsers_UserId;


ALTER TABLE AspNetUsers DROP CONSTRAINT PK_AspNetUsers;

ALTER TABLE AspNetUsers 
ADD CONSTRAINT PK_AspNetUsers PRIMARY KEY (Id);


ALTER TABLE AspNetUsers ADD CONSTRAINT PK_AspNetUsers PRIMARY KEY (Id);

Alter table Users Alter Column Email nvarchar(256) not null

ALTER TABLE AspNetUsers DROP CONSTRAINT PK_AspNetUsers;



ALTER TABLE Users 
ADD CONSTRAINT FK_Users_AspNetUsers_Email 
FOREIGN KEY (Email) REFERENCES AspNetUsers(Email);

ALTER TABLE AspNetUsers 
ADD CONSTRAINT UQ_AspNetUsers_Email UNIQUE (Email);


DROP INDEX IX_Users_Email ON Users;


ALTER TABLE Users 
ADD CONSTRAINT UQ_Users_Email UNIQUE (Email);





sp_help 'AspNetUsers';
