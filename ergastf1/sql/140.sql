select count(*) from qualifying erg_qua, laptimes erg_lap, pitstops erg_pit where (erg_qua.driverid = erg_lap.driverid) and (erg_qua.driverid = erg_pit.driverid) and (erg_pit.raceid < 872);
