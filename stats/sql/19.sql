select count(*) from postlinks as st_pl, posts as st_p, users as st_u where st_p.id = st_pl.postid and st_p.owneruserid = st_u.id and st_p.commentcount <= 17 and st_u.creationdate <= 1410477136;
