-- The trust and safety team at Airbnb discovered that some users registered multiple accounts with the same email address — violating platform policy and potentially enabling fraud.
-- Find all email addresses that appear more than once in the users table. Return email and account_count. Order by account_count descending.

select email, count(*) as account_count from users
group by email
having count(*) > 1

