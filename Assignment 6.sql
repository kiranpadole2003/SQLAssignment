create database kp;

use kp;

create table BRANCH (
	Br_ID int auto_increment primary key,
    Br_Name varchar(50),
    Br_City varchar(50)
);

INSERT INTO BRANCH (Br_Name, Br_City) VALUES
('Main Branch', 'Mumbai'),
('MG Road Branch', 'Pune'),
('Connaught Place Branch', 'Delhi'),
('Banjara Hills Branch', 'Hyderabad'),
('Park Street Branch', 'Kolkata'),
('Brigade Road Branch', 'Bangalore'),
('Hazratganj Branch', 'Lucknow'),
('Sector 17 Branch', 'Chandigarh'),
('Anna Nagar Branch', 'Chennai'),
('Ashram Road Branch', 'Ahmedabad');

Drop table BRANCH;


create table CUSTOMER (
	Cust_No int auto_increment primary key,
    Cust_Name varchar(50),
    Cust_Addr varchar(50),
    Cust_City varchar(50)
);

INSERT INTO CUSTOMER (Cust_Name, Cust_Addr, Cust_City) VALUES
('Anaya Master', '578
Thaman Marg', 'Jabalpur'),
('Arnav Yadav', '89
Sridhar Chowk', 'Berhampur'),
('Ryan Toor', '182, Cherian', 'Chandigarh'),
('Riaan Sani', '51
Zachariah Circle', 'Visakhapatnam'),
('Hrishita De', 'H.No. 950
Bajaj', 'Udupi'),
('Rohan D’Alia', 'H.No. 791, Guha Street', 'Kamarhati'),
('Ishaan Datta', 'H.No. 989
Chatterjee Path', 'Allahabad'),
('Farhan Rao', '09/56
Kurian Ganj', 'Tumkur'),
('Rania Keer', '65
Bhakta Street', 'Bilaspur'),
('Tarini Loke', '52/64, Mandal Nagar', 'Silchar'),
('Shray Balan', '45/02, Gokhale Street', 'Berhampore'),
('Pihu Bal', '23/926, Dave Marg', 'Malda'),
('Lakshay Ramaswamy', 'H.No. 013, Vaidya', 'Gurgaon'),
('Ishita Ganesan', '55/909
Saran Path', 'Thrissur'),
('Aayush Bedi', 'H.No. 61
Cherian Chowk', 'Dhanbad'),
('Vritika Gandhi', '92
Kar Zila', 'Hajipur'),
('Amani Dora', 'H.No. 08
Bahri Zila', 'Vadodara'),
('Alia Dhar', '48/15, Shetty Nagar', 'Adoni'),
('Advika Chad', '075, Rajan Marg', 'Durg'),
('Saira Chauhan', '865
Chaudhary Zila', 'Srinagar'),
('Fateh Bhandari', '143, Deol Circle', 'Guwahati'),
('Shray Ben', '639, Bora Zila', 'Karimnagar'),
('Manjari Setty', '14/846
Varty Nagar', 'Serampore'),
('Adira Brar', '30/25
Bose Zila', 'Agartala'),
('Ivan Barad', '13
Sathe Street', 'Thoothukudi'),
('Tushar Sur', '28/283, Lad Chowk', 'Nellore'),
('Samaira Chaudry', '11/33, Bumb Path', 'Machilipatnam'),
('Kabir Mahal', '57/706
Sen Street', 'Bhavnagar'),
('Divit Grewal', '17
Yadav Path', 'Kottayam'),
('Renee Dixit', 'H.No. 139, Setty Chowk', 'Parbhani'),
('Aarush Ratta', 'H.No. 986
Jhaveri', 'Bhilwara'),
('Uthkarsh Basu', '99
Konda', 'Bangalore'),
('Bhamini Deep', 'H.No. 18, Sarna Chowk', 'Dewas'),
('Anahi Dugal', '04/954, Tella Nagar', 'Kota'),
('Anahita Shah', '74/49
Devan Road', 'Ludhiana'),
('Prerak Dave', 'H.No. 83
Mani Zila', 'Bahraich'),
('Priyansh Brar', 'H.No. 65
Kaul Marg', 'Guwahati'),
('Nishith Sastry', 'H.No. 230
Sawhney Chowk', 'Darbhanga'),
('Emir Wali', 'H.No. 62, Kurian Nagar', 'Nanded'),
('Samarth Rajan', '20
Keer Circle', 'Sikar'),
('Prerak Balay', '34/327, Sunder Nagar', 'Bhagalpur'),
('Manjari Sheth', 'H.No. 75
Arora', 'Burhanpur'),
('Raunak Gole', '486, Bakshi Road', 'Rewa'),
('Tiya Ram', 'H.No. 570, Mall Nagar', 'Bahraich'),
('Jhanvi Vig', '18/262, Biswas Path', 'Berhampore'),
('Zeeshan Dugar', '536, Choudhury Zila', 'Ongole'),
('Divit Madan', '01/49, Deshmukh Path', 'Belgaum'),
('Divit Tak', '38/92, Varghese Chowk', 'Mehsana'),
('Anay Ramachandran', '53
Sahni Path', 'Katni'),
('Aaina Vasa', 'H.No. 87
Barad Marg', 'Rajkot'),
('Riaan Ganesan', '28/517
Khalsa Zila', 'Ballia'),
('Eshani Mane', '11, Kaul Chowk', 'Thrissur'),
('Arnav Kalla', 'H.No. 53, Tripathi Circle', 'Tiruchirappalli'),
('Raunak Anand', '19/294, Batra Road', 'Bally'),
('Jivika Saraf', '48, Chand', 'Karawal Nagar'),
('Diya Kumer', 'H.No. 50
Chaudhary Ganj', 'Sangli-Miraj & Kupwad'),
('Azad Basu', 'H.No. 48
Kumer Marg', 'Amravati'),
('Tarini Tripathi', '31, Ray Street', 'Medininagar'),
('Dhanuk Deshpande', '19/45
Shukla Nagar', 'Gandhidham'),
('Yuvraj  Rajagopalan', 'H.No. 486, Bhargava Marg', 'South Dumdum'),
('Taimur Kade', 'H.No. 069
Aurora Street', 'Bihar Sharif'),
('Arhaan Korpal', '64/699
Mander Ganj', 'Satara'),
('Sahil Bali', '59/41
Kade Path', 'Kolhapur'),
('Samarth Behl', 'H.No. 588, Sandal Ganj', 'Bilaspur'),
('Jiya Shankar', 'H.No. 852, Sood Zila', 'Bhubaneswar'),
('Prerak Chakraborty', 'H.No. 066, Comar Circle', 'Bhubaneswar'),
('Advik Salvi', 'H.No. 85, Bal Ganj', 'Berhampore'),
('Taimur Kanda', 'H.No. 228, Kata Path', 'Bongaigaon'),
('Nirvi Iyer', '07
Karpe Path', 'Bokaro'),
('Misha Wali', 'H.No. 148, Sethi Nagar', 'Shahjahanpur'),
('Anvi Sengupta', 'H.No. 58, Badami Nagar', 'Sangli-Miraj & Kupwad'),
('Vidur Chawla', '42/455, Chahal Ganj', 'Kamarhati'),
('Aarav Gola', '90/436
Thakkar Road', 'Udaipur'),
('Umang Dutta', 'H.No. 101
Babu Path', 'Bellary'),
('Indranil Sengupta', '672
Ramachandran Chowk', 'Arrah'),
('Rhea Bala', 'H.No. 30
Wali Nagar', 'Burhanpur'),
('Lakshit Chana', '53/20, Lal Nagar', 'Gulbarga'),
('Zara Kari', '11/33
Batta Path', 'Munger'),
('Lagan Chaudry', '93/144
Wali Nagar', 'Shahjahanpur'),
('Uthkarsh Guha', '71
Ahuja Road', 'Jabalpur'),
('Samar Maharaj', '73/051
Apte Road', 'Sikar'),
('Miraya Dugar', '78, Saini Nagar', 'Phagwara'),
('Eshani Agarwal', '45/211, Mander Circle', 'Davanagere'),
('Mishti Jain', '65/21, Biswas', 'Akola'),
('Zara Kashyap', '83
Bumb Nagar', 'Tinsukia'),
('Suhana Dutt', '532, Sahni Street', 'Orai'),
('Samiha Deep', '61
Kota Road', 'Vijayawada'),
('Uthkarsh Choudhury', 'H.No. 82, Savant Street', 'Bikaner'),
('Jivin Chander', '89
Sood Road', 'Satara'),
('Ivan Jhaveri', '85/48
Chauhan', 'Amroha'),
('Priyansh Sunder', 'H.No. 502, Bir Zila', 'Hazaribagh'),
('Kavya Bhakta', '94
Bhakta Path', 'Ujjain'),
('Shlok Magar', '53/15, Dey', 'Madhyamgram'),
('Ritvik Goel', '88/20
Goda Circle', 'Imphal'),
('Saanvi Khurana', '02/90
Mander Circle', 'Tezpur'),
('Trisha Boase', '74
Vohra Marg', 'Karaikudi'),
('Vivaan Sundaram', 'H.No. 77
Buch Ganj', 'Tinsukia'),
('Taran Iyengar', '56/35, Aurora Nagar', 'Guna'),
('Aarna Sen', 'H.No. 191
Sharma Street', 'Bhiwani'),
('Kartik Kade', '74
Sharaf Path', 'Mehsana');

select * from CUSTOMER;


Create table ACCOUNT (
	Acc_No int auto_increment primary key,
    Acc_Type varchar(20) check (Acc_Type in('Loan', 'Deposit')),
    Acc_Amt float 
);
    

