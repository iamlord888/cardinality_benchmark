select count(*) from posts as st_p, users as st_u, votes as st_v where st_p.owneruserid = st_u.id and st_u.id = st_v.userid and st_p.commentcount >= 0 and st_u.creationdate >= 1292364024;
