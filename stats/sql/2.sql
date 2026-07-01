select count(*) from badges as st_b, comments as st_c where st_b.userid = st_c.userid and st_b.date <= 1410417186 and st_c.score = 0;
