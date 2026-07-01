select count(*) from posts as st_p, tags as st_t, votes as st_v where st_p.id = st_t.excerptpostid and st_p.owneruserid = st_v.userid and st_p.creationdate >= 1279562465;
