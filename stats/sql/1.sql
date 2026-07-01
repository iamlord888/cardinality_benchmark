select count(*) from badges as st_b, users as st_u where st_b.userid = st_u.id and st_u.upvotes >= 0;
