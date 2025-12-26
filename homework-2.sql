# 1.Вибрати усіх клієнтів, чиє ім'я має менше ніж 6 символів.
select * from client where length(FirstName) < 6;

# 2.Вибрати львівські відділення банку.
select * from department where DepartmentCity = 'Lviv';

# 3.Вибрати клієнтів з вищою освітою та посортувати по прізвищу.
select * from client where client.Education = 'high' order by LastName;

# 4.Виконати сортування у зворотньому порядку над таблицею Заявка і вивести 5 останніх елементів.
select * from application order by idApplication desc limit 5;

# 5.Вивести усіх клієнтів, чиє прізвище закінчується на OV чи OVA.
select * from client where LastName like '%ov' or LastName like '%va';

# 6.Вивести клієнтів банку, які обслуговуються київськими відділеннями.
select idClient, FirstName, LastName, DepartmentCity from client join department on client.Department_idDepartment = department.idDepartment where department.DepartmentCity = 'Kyiv';

# 7.Знайти унікальні імена клієнтів.
select distinct FirstName from client;

# 8.Вивести дані про клієнтів, які мають кредит більше ніж на 5000 гривень.
select * from client join application a on client.Department_idDepartment = a.idApplication where a.Sum > 5000;

# 9.Порахувати кількість клієнтів усіх відділень та лише львівських відділень.
select (select count(*) from client join department d on client.Department_idDepartment = d.idDepartment) as allClients,
       (select count(*) from client join department d on client.Department_idDepartment = d.idDepartment where DepartmentCity = 'Lviv') as lvivClients;

# 10.Знайти кредити, які мають найбільшу суму для кожного клієнта окремо.
select max(Sum) as max_credit, client.* from client join application a on client.idClient = a.Client_idClient group by client.idClient;

# 11. Визначити кількість заявок на крдеит для кожного клієнта.
select count(*) as creditsCount, idClient, FirstName, LastName from client join application a on client.idClient = a.Client_idClient group by idClient;

# 12. Визначити найбільший та найменший кредити.
select min(Sum) as minCreditSum, max(Sum) as maxCreditSum from application;

# 13. Порахувати кількість кредитів для клієнтів,які мають вищу освіту.
select count(*) as creditsCount, idClient, FirstName, LastName, Education from client join application a on client.idClient = a.Client_idClient where Education = 'high' group by idClient;

# 14. Вивести дані про клієнта, в якого середня сума кредитів найвища.
select avg(Sum) as avgCreditSum, client.* from client join application a on client.idClient = a.Client_idClient group by idClient order by avgCreditSum desc limit 1;

# 15. Вивести відділення, яке видало в кредити найбільше грошей
select max(Sum) as maxCreditSum, idDepartment, DepartmentCity from department d
    join client c on c.Department_idDepartment = d.idDepartment
    join application a on a.Client_idClient = c.idClient
        group by idDepartment
        order by maxCreditSum desc
        limit 1;

# 16. Вивести відділення, яке видало найбільший кредит.
select max(Sum) as maxCreditSum, department.* from department
    join client c on c.Department_idDepartment = idDepartment
    join application a on a.Client_idClient = c.idClient
        group by idDepartment
        order by maxCreditSum desc
        limit 1;

# 17. Усім клієнтам, які мають вищу освіту, встановити усі їхні кредити у розмірі 6000 грн.
update application join client c on Client_idClient = c.idClient set Sum = 6000 where Education = 'high';

# 18. Усіх клієнтів київських відділень пересилити до Києва.
update client join department d on Department_idDepartment = d.idDepartment set City = 'Kyiv' where DepartmentCity = 'Kyiv';

# 19. Видалити усі кредити, які є повернені.
delete from application where CreditState = 'Returned';

# 20. Видалити кредити клієнтів, в яких друга літера прізвища є голосною.
delete application from application
    join client c on Client_idClient = c.idClient
    where
        LastName like '_e%' or
        LastName like '_y%' or
        LastName like '_u%' or
        LastName like '_o%' or
        LastName like '_a%';
#or
delete application from application join client c on c.idClient = application.Client_idClient where LastName regexp '^.[eyuoa].*';

# 21.Знайти львівські відділення, які видали кредитів на загальну суму більше ніж 5000
select sum(Sum) as sumOfCredits, DepartmentCity, idDepartment
    from department
        join client c on idDepartment = c.Department_idDepartment
        join application a on a.Client_idClient = c.idClient
            where DepartmentCity = 'Lviv'
            group by idDepartment
            having sumOfCredits > 5000;

# 22.Знайти клієнтів, які повністю погасили кредити на суму більше ніж 5000
select idClient, FirstName, LastName, CreditState, Sum
    from client
        join application a on client.idClient = a.Client_idClient
            where CreditState = 'Returned'
                and a.Sum > 5000;

# 23.Знайти максимальний неповернений кредит.
select application.*
    from application
        where CreditState = 'Not returned'
            order by Sum desc
            limit 1;

# 24.Знайти клієнта, сума кредиту якого найменша
select client.*, Sum
    from client
        join application a on client.idClient = a.Client_idClient
            order by Sum
            limit 1;

# 25.Знайти кредити, сума яких більша за середнє значення усіх кредитів
select * from application where Sum > (select avg(Sum) from application);

# 26. Знайти клієнтів, які є з того самого міста, що і клієнт, який взяв найбільшу кількість кредитів
select *
    from client
        where City = (
            select City from client
                join application a
                    on client.idClient = a.Client_idClient
                        group by idclient
                        order by count(*) desc
                        limit 1);

# 27. Місто клієнта з найбільшою кількістю кредитів
select c.City, count(*) AS count
    from client c
        join application a
            on a.Client_idClient = c.idClient
                group by c.idClient, c.City
                order by count desc
                limit 1;