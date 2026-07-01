select count(*) from laptimes erg_lap, pitstops erg_pit where (erg_lap.driverid = erg_pit.driverid) and (erg_lap.raceid >= 292);
