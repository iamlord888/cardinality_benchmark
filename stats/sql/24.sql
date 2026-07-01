select count(*) from badges as st_b, users as st_u, votes as st_v where st_b.userid = st_u.id and st_u.id = st_v.userid and st_u.downvotes = 0 and st_v.bountyamount <= 50 and st_v.bountyamount >= 0;
