create database hn_k24_cntt1_lathephong_003;
use hn_k24_cntt1_lathephong_003;
drop table if exists Appointment;
drop table if exists Department;
drop table if exists Doctor;
drop table if exists Patient;
create table Patient(
    patient_id varchar(5) primary key not null,
    patient_full_name varchar(100) not null,
    patient_dob date not null ,
    patient_gender varchar(10) not null ,
    patient_phone varchar(10) not null unique
);

create table Doctor(
    doctor_id varchar(5) primary key not null ,
    doctor_full_name varchar(100) not null,
    doctor_specialty varchar(100) not null,
    doctor_phone varchar(15)
);

create table Department(
    department_id varchar(5) primary key not null,
    department_name varchar(100) not null unique,
    department_location varchar(100) not null
);

create table Appointment(
    appointment_id int primary key auto_increment not null,
    patient_id varchar(5) not null,
    foreign key(patient_id) references Patient(patient_id),
    doctor_id varchar(5) not null,
    foreign key(doctor_id) references Doctor(doctor_id),
    department_id varchar(5) not null ,
    foreign key(department_id) references Department(department_id),
    appointment_date date not null,
    appointment_status varchar(20) not null
);

insert into Patient(patient_id, patient_full_name, patient_dob, patient_gender, patient_phone)
values('P001','Nguyễn Văn An','1995-03-15','Nam', '0912345678'),
      ('P002', 'Trần Thị Bích', '1998-07-22', 'Nữ', '0923456789'),
      ('P003','Lê Hoàng Minh','1987-11-05','Nam','0934567890'),
      ('P004','Phạm Thu Hà','2000-01-18','Nữ','0945678901'),
      ('P005', 'Võ Quốc Huy', '1992-09-30', 'Nam', '0956789012');

insert into Doctor(doctor_id, doctor_full_name, doctor_specialty, doctor_phone)
values ('D001', 'BS. Nguyễn Thanh Tùng', 'Nội khoa', '0901112222'),
       ('D002', 'BS. Trần Minh Đức', 'Ngoại khoa', '0902223333'),
       ('D003', 'BS. Lê Thị Lan', 'Nhi khoa', '0903334444'),
       ('D004', 'BS. Phạm Quốc Bảo', 'Tim mạch', '0904445555'),
       ('D005', 'BS. Võ Hoàng Yến', 'Da liễu', '0905556666');

insert into Department(department_id, department_name, department_location)
values ('DP01', 'Khoa Nội', 'Tầng 1'),
       ('DP02', 'Khoa Ngoại', 'Tầng 2'),
       ('DP03', 'Khoa Nhi', 'Tầng 3'),
       ('DP04', 'Khoa Tim mạch', 'Tầng 4'),
       ('DP05', 'Khoa Da liễu', 'Tầng 5');

insert into Appointment(appointment_id, patient_id, doctor_id, department_id, appointment_date, appointment_status)
values ('1', 'P001', 'D001', 'DP01', '2025-10-01', 'Completed'),
       ('2', 'P002', 'D002', 'DP02', '2025-10-02', 'Completed'),
       ('3', 'P003', 'D003', 'DP03', '2025-10-03', 'Pending'),
       ('4', 'P004', 'D004', 'DP04', '2025-10-04', 'Cancelled'),
       ('5', 'P005', 'D005', 'DP05', '2025-10-05', 'Completed');
-- Cập nhật thông tin bệnh nhân. Hãy viết câu lệnh cập nhật số điện thoại của khách hàng có patient_id = 'P003' thành "096536868".
update Patient
set patient_phone = '096536868'
where patient_id = 'P003';

--  Do khách hàng đã thay đổi giờ hẹn, nên lịch hẹn có appointment_id = 3 bị huỷ, Hãy viết câu lệnh cập nhật appointment_status thành "Cancelled"
update Appointment
set appointment_status = 'Cancelled'
where appointment_id = '3';

-- Xóa dữ liệu có điều kiện. Viết câu lệnh xóa tất cả các bản ghi trong bảng Appointment có appointment_status là "Cancelled" và appointment_date trước ngày “2025-10-04”.
delete from Appointment
where appointment_status = 'Cancelled' and appointment_date < '2025-10-04';

--  Liệt kê danh sách lịch hẹn: appointment_id, appointment_date, appointment_status có trạng thái là 'Completed' và ngày hẹn sau ngày “2025-10-01”.
select appointment_id, appointment_date, appointment_status
from Appointment
where appointment_date > '2025-10-05';

--  Lấy thông tin patient_full_name, patient_phone, patient_gender, của những bệnh nhân có số điện thoại bắt đầu bằng “09”.
select patient_full_name, patient_gender, patient_phone
from Patient
where patient_phone like '09%';

--  Hiển thị danh sách tất cả các lịch hẹn gồm: appointment_id, patient_id, appointment_date. Kết quả sắp xếp theo (appointment_date) giảm dần.
select appointment_id, patient_id, appointment_date
from Appointment
order by appointment_date desc;

-- Lấy 3 bản ghi đầu tiên trong bảng Appointment có appointment_status là 'Completed'.
select * from Appointment
where appointment_status = 'Completed'
limit 3 offset 0;

-- Hiển thị thông tin gồm mã bệnh nhân (patient_id) và họ tên bệnh nhân (patient_full_name) từ bảng Patient, bỏ qua 2 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo (sử dụng LIMIT và OFFSET).
select patient_id, patient_full_name
from Patient
limit 3 offset 2;

--  Hiển thị danh sách lịch hẹn gồm: appointment_id, patient_full_name (từ bảng Patient), doctor_id và appointment_date. Chỉ lấy những lịch hẹn có appointment_status = 'Completed'.
select A.appointment_id, P.patient_full_name, A.doctor_id, A.appointment_date
from Appointment as A join Patient as P on A.patient_id = P.patient_id
where A.appointment_status = 'Completed';

--   Liệt kê tất cả các bác sĩ trong hệ thống gồm: doctor_id, doctor_full_name và appointment_id tương ứng (nếu có). Kết quả phải bao gồm cả những bác sĩ chưa từng có lịch hẹn.
select D.doctor_id, D.doctor_full_name, A.appointment_id
from Doctor as D left join Appointment as A on D.doctor_id = A.doctor_id;

--    Tính tổng số lịch hẹn theo từng (appointment_status). Kết quả hiển thị 2 cột: appointment_status và Total_Appointment.
select appointment_status, count(appointment_id) as Total_Appoinment
from Appointment
group by appointment_status;

--   Thống kê số lượng lịch hẹn của mỗi bệnh nhân. Hiển thị patient_id và Count_Appointment. Chỉ hiện những bệnh nhân có từ 2 lịch hẹn trở lên.
select patient_id, count(appointment_id) as Count_Appointmen
from Appointment
group by patient_id
having Count(appointment_id) >= 2;
