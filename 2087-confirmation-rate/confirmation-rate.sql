select u.user_id,
round(avg(
    case
        when c.action = 'confirmed' then 1.0
        else 0.0
    end
), 2) as confirmation_rate
from Signups u
left join Confirmations c on 
c.user_id = u.user_id
group by u.user_id