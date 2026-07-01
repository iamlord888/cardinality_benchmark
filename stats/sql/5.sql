select count(*) from comments as st_c, votes as st_v where st_c.userid = st_v.userid and st_c.score = 0;
