select count(*) from comments as st_c, posthistory as st_ph, posts as st_p where st_c.postid = st_p.id and st_p.id = st_ph.postid and st_p.commentcount <= 25 and st_p.commentcount >= 0;
