select count(*) from badges as st_b, posthistory as st_ph, users as st_u, votes as st_v where st_b.userid = st_ph.userid and st_ph.userid = st_u.id and st_u.id = st_v.userid and st_u.views >= 0;
