select count(*) from laptimes erg_lap, target erg_tar, qualifying erg_qua where (erg_lap.driverid = erg_tar.driverid) and (erg_lap.driverid = erg_qua.driverid) and (erg_qua.position = 1);
