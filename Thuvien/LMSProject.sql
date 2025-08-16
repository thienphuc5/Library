--Login
Create table admin_login_tbl
(
username nvarchar(50) primary key,
password nvarchar(50),
full_name nvarchar(50)
)
Create table author_master_tbl
(
author_id nchar(10) primary key,
author_name nvarchar(50)
)
select * from book_master_tbl
Create table book_master_tbl
(
book_id nchar(10) primary key,
book_name nvarchar(Max),
genre nvarchar(Max),
author_name nvarchar(Max),
author_id nchar(10),
publisher_id nchar(10),
publisher_name nvarchar(50),
publisher_date nvarchar(50),
language nvarchar(50),
edition nvarchar(Max),
book_cost nchar(10),
no_of_pages nchar(10),
book_description nvarchar(Max),
Total_Stock nchar(10),
Available_stock nchar(10) ,
book_img_link nvarchar(max)
)

drop table book_master_tbl


Create table publisher_master_tbl
(
publisher_id nchar(10) primary key,
publisher_name nvarchar(Max)
)

Create table Book_issue_tbl
(
member_id nvarchar(50),
member_name nvarchar(50),
book_id nvarchar(50),
book_name nvarchar(50),
issue_date nvarchar(50),
due_date nvarchar(50)
)
drop table member_master_tbl
Create table member_master_tbl
(
full_name nvarchar(50),
dob nvarchar(50),
phone_number nvarchar(50),
email nvarchar(50),
country nvarchar(50),
city nvarchar(50),
pincode nvarchar(50),
full_address nvarchar(Max),
member_id nvarchar(50),
password nvarchar(50),
account_status nvarchar(50)
)

select * from member_master_tbl

create procedure sp_UserLogin
(
@member_id [nvarchar](50),
@password [nvarchar](50)
)
as
begin
set nocount on;
select full_name,member_id,password,account_status from member_master_tbl where member_id=@member_id and password=@password
end
go


INSERT INTO dbo.member_master_tbl 
(full_name, dob, phone_number, email, country, city, pincode, full_address, member_id, password, account_status) 
VALUES  
(N'Nguyễn Văn A', '1995-06-15', '0987654321', 'nguyenvana@example.com', N'Vietnam', N'Hanoi', '100000', N'123 Đường ABC, Hà Nội', '1001', 'password123', 'pending'),
(N'Trần Thị B', '1998-12-22', '0978123456', 'tranthib@example.com', N'Vietnam', N'Ho Chi Minh', '700000', N'456 Đường XYZ, TP HCM', '1002', 'securepass456', 'pending'),
(N'Phạm Văn C', '2000-05-10', '0901345678', 'phamvanc@example.com', N'Vietnam', N'Da Nang', '550000', N'789 Đường LMN, Đà Nẵng', '1003', 'mypassword789', 'pending');


DELETE FROM dbo.member_master_tbl WHERE member_id = '1003';

----------------------------
select * from admin_login_tbl

create procedure sp_AdminLogin
(
@username [nvarchar](50),
@password [nvarchar](50)
)
as
begin
set nocount on;
select username,password,full_name from admin_login_tbl where username=@username and password=@password
end
go

INSERT INTO admin_login_tbl (username, password, full_name)
VALUES 
('admin01', '123456', N'Nguyễn Văn A');

DELETE FROM admin_login_tbl 
WHERE username = 'admin01';

---------------------------------------
select * from member_master_tbl

truncate table member_master_tbl

select * from member_master_tbl Where member_id=@id and email=@email

alter procedure sp_CheckDuplicateMember
(
@member_id [nvarchar](50),
@email [nvarchar](50)
)
as
begin
set nocount on;
select * from member_master_tbl Where member_id=@member_id and email=@email

end
go
--------------------
create procedure sp_InsertSignup
(
@full_name nvarchar(50),
@dob nvarchar(50),
@phone_number nvarchar(50),
@email nvarchar(50),
@country nvarchar(50),
@city nvarchar(50),
@pincode nvarchar(50),
@full_address nvarchar(max),
@member_id [nvarchar](50),
@password nvarchar(50),
@account_status [nvarchar](50)
)
as
begin


insert into member_master_tbl(full_name,dob,phone_number,email,country,city,pincode,full_address,member_id,password,account_status)
values(@full_name,@dob,@phone_number,@email,@country,@city,@pincode,@full_address,@member_id,@password,@account_status)
end
go

DROP PROCEDURE IF EXISTS sp_InsertSignup;
----------------

Create procedure sp_InsertAuthor
(
@id nchar(10),
@name nvarchar(50)
)
as
begin
Insert into author_master_tbl(author_id,author_name)Values(@id,@name)
end
go
-----------------------
Create procedure spGetAuthor
as
begin
set nocount on;
select author_id,author_name from author_master_tbl
end
go

select * from author_master_tbl

select max(author_id)as ID from author_master_tbl

-----------------------------------
Create procedure spGetAuthorByID
(
@id nchar(10)
)
as
begin
set nocount on;
select author_id,author_name from author_master_tbl where author_id=@id
end
go
------------------
create procedure sp_UpdateAuthor
(
@id nchar(10),
@name nvarchar(50)
)
as
begin
update author_master_tbl set author_name=@name where author_id=@id
end
go

DROP PROCEDURE sp_UpdatetAuthor;
--------------------------------

create procedure sp_DeleteAuthor
(
@id nchar(10)
)
as
begin
delete from author_master_tbl where author_id=@id
end
go

-----------------------------
create procedure sp_InsertPublisher
(
@id nchar(10),
@name nvarchar(max)
)
as
begin
Insert into publisher_master_tbl (publisher_id,publisher_name) values(@id,@name)
end
go
SELECT * FROM Book_issue_tbl
DELETE FROM Book_issue_tbl WHERE member_id=1002
----------------------------
Create procedure sp_getPublisher
as
begin
set nocount on;
select publisher_id,publisher_name from publisher_master_tbl order by publisher_name asc
end
go
SELECT * FROM publisher_master_tbl;


-------------------------
Create procedure sp_getPublisherByID
(
@id nchar(10)
)
as
begin
set nocount on;
select publisher_id,publisher_name from publisher_master_tbl where publisher_id=@id
end
go
---------------------------
Create procedure sp_DeletePublisherByID
(
@id nchar(10)
)
as
begin
delete from publisher_master_tbl where publisher_id=@id
end
go
-------------------------------------------
create procedure sp_UpdatePublisher
(
@id nchar(10),
@name nvarchar(max)
)
as
begin
Update publisher_master_tbl set publisher_name=@name where publisher_id=@id
end
go

select * from publisher_master_tbl
---------------------

create proc sp_getMemberByID
(
@id nvarchar(50)
)
as
begin
set nocount on;
select full_name,dob,phone_number,email,country,city,pincode,full_address from member_master_tbl where member_id=@id
end
go

select * from member_master_tbl
--------------------

create procedure sp_UpdateMemberStatus_ByID
(
@id nvarchar(50),
@qrType nvarchar(50)
)
as
  begin
     if @qrType='Active'
	 begin 
	 update member_master_tbl set account_status='Acitve' where member_id=@id
	 end
	   if @qrType='Pending'
	 begin 
	 update member_master_tbl set account_status='Pending' where member_id=@id
	 end
	   if @qrType='Deactive'
	 begin 
	 update member_master_tbl set account_status='Deacitve' where member_id=@id
	 end
	   if @qrType='Delete'
	 begin 
	 delete from member_master_tbl where member_id=@id
	 end
  end
Go
--------------------------------
alter proc sp_getMember_AllRecords
as
begin
set nocount on;
select member_id, full_name,dob,phone_number,email,country,city,pincode,full_address,account_status from member_master_tbl order by member_id
end
go
---------------------------------------
create proc sp_getMember_AllRecords
as
begin
set nocount on;
select member_id, full_name,dob,phone_number,email,country,city,pincode,full_address,account_status from member_master_tbl order by member_id
end
go
-----------------------
create proc sp_getMember_ByID
(
@ID nchar(10)
)
as
begin
set nocount on;
select member_id,full_name,dob,phone_number,email,country,city,pincode,full_address,account_status from member_master_tbl  where member_id = @ID
end
go


-----------------------------------
create proc sp_DeleteMemberByID
(

@member_id int
)
as
begin
delete from member_master_tbl where member_id = @member_id
end
go
select * from member_master_tbl
-----------------------------
drop procedure sp_Insert_Up_Del_BookInventory
alter procedure sp_Insert_Up_Del_BookInventory
(
@book_id nchar(10)=null,
@book_name nvarchar(max)=null,
@genre nvarchar(max)=null,
@author_name nvarchar(max)=null,
@publisher_name nvarchar(max)=null,
@publish_date nvarchar(50)=null,
@language nvarchar(50)=null,
@edition nvarchar(50)=null,
@book_cost nchar(10)=null,
@no_of_pages nchar(10)=null,
@book_description nvarchar(max)=null,
@Total_stock nchar(10)=null,
@Available_stock nchar(10)=null,
@book_img_link nvarchar(max)=null,
@StatementType nvarchar(20) = ''
)
As
Begin
         IF @StatementType = 'Insert'
    BEGIN
        INSERT INTO book_master_tbl
        (book_id,
         book_name,
         genre,
         author_name,
         publisher_name,
         publisher_date,
         language,
         edition,
         book_cost,
         no_of_pages,
         book_description,
		 Total_stock,
		 Available_stock,
         book_img_link)
        values (@book_id,
                @book_name,
				@genre,
                @author_name,
                @publisher_name,
                @publish_date,
                @language,
                @edition,
                @book_cost,
                @no_of_pages,
                @book_description,
				@Total_stock,
				@Available_stock,
                @book_img_link)
END

  IF @StatementType = 'Select'

 Begin
    SELECT book_id,book_name,genre,author_name,publisher_name,publisher_date
	      ,language,edition,book_cost,no_of_pages,book_description,Total_stock,Available_stock, book_img_link 
		  from book_master_tbl
  END
  IF @StatementType = 'SelectByID'
        BEGIN
            SELECT book_id,book_name,genre,author_name,publisher_name,publisher_date,
			       language,edition,book_cost,no_of_pages,book_description,Total_stock,Available_stock,book_img_link 
				   from book_master_tbl where book_id=@book_id
        END

  If @StatementType = 'Update'
   BEGIN
        UPDATE book_master_tbl
		Set    book_name = @book_name,
		       genre = @genre,
			   author_name = @author_name,
			   publisher_name = @publisher_name,
			   publisher_date = @publish_date,
			   language = @language,
			   edition = @edition,
			   book_cost = @book_cost,
			   no_of_pages = @no_of_pages,
			   book_description = @book_description,
			   Total_stock=@Total_stock,
			   Available_stock=@Available_stock,
			   book_img_link = @book_img_link
        WHERE  book_id = @book_id
	END
  ELSE IF @StatementType = 'Delete'
    BEGIN
	   DELETE FROM book_master_tbl
	   WHERE book_id = @book_id
    END

END
GO



truncate table book_master_tbl
select * from book_master_tbl



SELECT * FROM book_master_tbl;

SELECT HAS_PERMS_BY_NAME('book_master_tbl', 'OBJECT', 'INSERT')

----------------------------------
alter procedure spgetBookBYID
(
@book_id nchar(10)
)
as
begin
SELECT book_id,book_name,genre,author_name,publisher_name,publisher_date,
language,edition,book_cost,no_of_pages,book_description,Total_stock,
COALESCE(Available_stock,0)as Available_stock,book_img_link 
from book_master_tbl where book_id=@book_id
end
go
drop procedure spgetBookBYID

exec spgetBookBYID 3
--------------------------------------
Create procedure sp_GetIssueBook
AS
BEGIN
SET NOCOUNT ON
SELECT member_id,member_name,book_id,book_name,issue_date,due_date FROM Book_issue_tbl
END
GO
--------------------------------------------
alter proc sp_CheckBookStockExist
 (
 @book_id nchar(10)=null
 )
 as
 begin
 set nocount on
 SELECT book_id,book_name,genre,author_name,publisher_name,publisher_date,
			       language,edition,book_cost,no_of_pages,book_description,Total_stock,
				   Available_stock,book_img_link 
				   from book_master_tbl where book_id=@book_id and Available_stock > 0
 end
 Go
 --------------------------------------------------
  create proc sp_checkIssueexistOrnot
 (
 @mid nchar(10),
 @bid nchar(10)
 )
 as
 begin
 select * from book_issue_tbl where member_id=@mid and book_id=@bid
 end
 go

 select * from Book_master_tbl
 ---------------------------------------------------------
 create proc sp_InsertBookIssue
 (
 @member_id nvarchar(50),
 @member_name nvarchar(50),
 @book_id nvarchar(50),
 @book_name nvarchar(50),
 @issue_date nvarchar(50),
 @due_date nvarchar(50)
 )
 as
 begin
 Insert into book_issue_tbl(member_id,member_name,book_id,book_name,issue_date,due_date) 
 values(@member_id,@member_name,@book_id,@book_name,@issue_date,@due_date)
 end
 go
 ---------------------------------------
  create proc sp_UpdateIssueBookStock
 ( 
 @book_id nvarchar(50) 
 )
 as
 begin
 update book_master_tbl set Available_stock=Available_stock-1 where book_id=@book_id
 end

 select * from Book_issue_tbl

 --------------------------------------------------
 Create Procedure sp_returnBook_Updatestock
(
  @member_id nvarchar(50), 
  @book_id nvarchar(50)
)
As
Begin
   Begin Transaction
      Delete from book_issue_tbl where member_id=@member_id and book_id=@book_id;
      Update book_master_tbl set Available_stock = Available_stock+1 WHERE book_id=@book_id;
   Commit Transaction;
End;
 ------number day calculate for fine
   select * from book_issue_tbl
   select issue_date,due_date from book_issue_tbl

  select DATEDIFF(DAY,convert(nvarchar,issue_date,101),convert(nvarchar,due_date,101))AS number_of_day  
  from book_issue_tbl where book_id=2 and member_id=1002


  ---------------ngay tre
  select DATEDIFF(DAY,convert(nvarchar,due_date,101),convert(nvarchar,GETDATE(),101))AS number_of_day  
  from book_issue_tbl where book_id=2 and member_id=1002
   ---------------------------------------------
    create procedure sp_GetNumOfDay
  (
  @book_id nvarchar(50),
  @member_id nvarchar(50)
  )
  as
  begin
  select DATEDIFF(DAY,convert(nvarchar,due_date,101),convert(nvarchar,GETDATE(),101))AS number_of_day  
  from book_issue_tbl where book_id=@book_id and member_id=@member_id
  end
  go
  -----------------------------------------------
  drop table BookFineRecord
   create TABLE BookFineRecord 
   (
    RecordID INT IDENTITY(1,1) PRIMARY KEY,
    book_id nvarchar(50) NOT NULL,
	member_id nvarchar(50) NOT NULL,
	member_fullname nvarchar(50) ,
    FineAmount DECIMAL(10, 2) NOT NULL,
    FinePaymentDate DATE NOT NULL,
    FineStatus nvarchar(50),
	email nvarchar(50) ,
	full_address nvarchar(50) ,
	city nvarchar(50) ,
	country nvarchar(50) ,
	pincode nvarchar(50) ,
	paymentoption nvarchar(50) ,
	nameoncard nvarchar(50) ,
	cardnumber nvarchar(50) ,
	expmonth nvarchar(50) ,
	expyear nvarchar(50) ,
	cvv nvarchar(50) ,
	
);
select * from  BookFineRecord
delete BookFineRecord WHERE RecordID = 3
-----------------------------------------------------
alter procedure sp_InsertFineDetials
(
    @book_id nvarchar(50) ,
	@member_id nvarchar(50) ,
	@member_fullname nvarchar(50) ,
    @FineAmount DECIMAL(10, 2) ,
	@email nvarchar(50) ,
	@full_address nvarchar(50) ,
	@city nvarchar(50) ,
	@country nvarchar(50) ,
	@pincode nvarchar(50) ,
	@paymentoption nvarchar(50) ,
	@nameoncard nvarchar(50) ,
	@cardnumber nvarchar(50) ,
	@expmonth nvarchar(50) ,
	@expyear nvarchar(50) ,
	@cvv nvarchar(50) 
)
as
begin
Insert into BookFineRecord(book_id,member_id,member_fullname, FineAmount,FinePaymentDate ,
                          FineStatus ,email,full_address,city ,country,pincode  ,
						  paymentoption ,nameoncard ,cardnumber ,expmonth ,expyear ,cvv
						  ) 

	        values(@book_id,@member_id,@member_fullname, @FineAmount,GETDATE() ,
                          'Paid' ,@email,@full_address,@city ,@country,@pincode  ,
						  @paymentoption ,@nameoncard ,@cardnumber ,@expmonth ,@expyear ,@cvv)
end
go


ALTER TABLE Book_issue_tbl
ADD CONSTRAINT FK_BookIssue_Member
FOREIGN KEY (member_id) REFERENCES member_master_tbl(member_id);

ALTER TABLE BookFineRecord
ADD CONSTRAINT FK_BookFine_Member
FOREIGN KEY (member_id) REFERENCES member_master_tbl(member_id);

ALTER TABLE book_master_tbl
add FOREIGN KEY (publisher_id) REFERENCES publisher_master_tbl(publisher_id)
 
 
 add FOREIGN KEY (author_id) REFERENCES author_master_tbl(author_id)

ALTER TABLE BookFineRecord
ADD CONSTRAINT FK_BookFine_Book
FOREIGN KEY (book_id) REFERENCES book_master_tbl(book_id);

ALTER TABLE Book_issue_tbl
DROP CONSTRAINT FK_BookIssue_Member;

ALTER TABLE BookFineRecord
DROP CONSTRAINT FK_BookFine_Member;

ALTER TABLE BookFineRecord
DROP CONSTRAINT FK_BookFine_Book;

ALTER TABLE book_master_tbl
DROP CONSTRAINT FK_book_master_tbl_publisher;

ALTER TABLE book_master_tbl
DROP CONSTRAINT FK_book_master_tbl_author;

SELECT name, OBJECT_NAME(parent_object_id) AS TableName
FROM sys.foreign_keys
WHERE OBJECT_NAME(parent_object_id) IN ('Book_issue_tbl', 'BookFineRecord', 'book_master_tbl');

ALTER TABLE book_master_tbl
DROP CONSTRAINT FK__book_mast__autho__59C55456;

ALTER TABLE book_master_tbl
DROP CONSTRAINT FK__book_mast__publi__5AB9788F;



select * from member_master_tbl
drop procedure sp_getMemberProfileByID
Create procedure sp_getMemberProfileByID
(
@member_id nvarchar(50)
)
as
begin
Select member_id,full_name,dob,phone_number,email,country,city,pincode,full_address,password,account_status 
from member_master_tbl
where member_id=@member_id 
end
go
---------------------------------------------
SELECT member_id, account_status FROM member_master_tbl WHERE member_id = '1001';
EXEC sp_getMemberProfileByID @member_id = '1001';


SELECT * FROM member_master_tbl WHERE member_id = '1001' 
-- Thử chạy stored procedure trực tiếp
EXEC sp_getMemberProfileByID @member_id = '1001' 
SELECT * FROM member_master_tbl WHERE member_id = '1001' AND account_status = 'Active';

SELECT * 
FROM member_master_tbl 
WHERE member_id = '1001';
select * from member_master_tbl
create proc sp_UpdateMember_Profile
(
@full_name nvarchar(50),
@dob nvarchar(50),
@Phone_number nvarchar(50),
@email nvarchar(50),
@country nvarchar(50),
@City nvarchar(50),
@Pincode nvarchar(50),
@full_address nvarchar(Max),
@member_id nvarchar(50),
@password nvarchar(50)
)
as
begin
update member_master_tbl set full_name=@full_name,dob=@dob,phone_number=@Phone_number,email=@email,country=@country,city=@City,pincode=@Pincode,
full_address=@full_address,password = @password where member_id=@member_id
end
go

select * from Book_issue_tbl
------------------------------------------------------------------
create procedure sp_GetUserIssueBookDetails
(
@mid nvarchar(50)
)
as
begin
set nocount on
select member_id,member_name,book_id,book_name,issue_date,due_date from Book_issue_tbl where member_id=@mid
end
go
EXEC sp_getMemberProfileByID @member_id = 'giá_trị_session_mid'
drop procedure sp_FineDetails
create procedure sp_FineDetails
(
@member_id nvarchar(50)
)
as
begin
select t1.member_fullname,t1.book_id,t2.book_name,t1.FineAmount,t1.FinePaymentDate,t1.FineStatus from BookFineRecord as t1
inner join book_master_tbl as t2 on t1.book_id=t2.book_id
where member_id=@member_id
end
go
EXEC sp_FineDetails @member_id = '1001';

create procedure sp_GetAllIssueBookDetails_ForAdmin
as
begin
set nocount on
select member_id,member_name,book_id,book_name,issue_date,due_date from book_issue_tbl
end
go

create procedure sp_FineDetails_forAdmin

as
begin
select t1.member_fullname,t1.book_id,t2.book_name,t1.FineAmount,t1.FinePaymentDate,t1.FineStatus from BookFineRecord as t1
inner join book_master_tbl as t2 on t1.book_id=t2.book_id
end
go