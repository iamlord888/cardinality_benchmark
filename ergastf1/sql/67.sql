select count(*) from laptimes erg_lap, pitstops erg_pit, qualifying erg_qua where (erg_lap.driverid = erg_pit.driverid) and (erg_lap.driverid = erg_qua.driverid) and (erg_qua.constructorid = 9);
