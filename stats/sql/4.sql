select count(*) from comments as st_c, posthistory as st_ph where st_c.userid = st_ph.userid and st_ph.creationdate >= 1284436747 and st_ph.posthistorytypeid = 1;
