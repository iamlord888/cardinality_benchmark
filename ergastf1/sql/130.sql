select count(*) from pitstops erg_pit, laptimes erg_lap, driverstandings erg_drivsta where (erg_pit.raceid = erg_lap.raceid) and (erg_pit.raceid = erg_drivsta.raceid) and (erg_lap.driverid < 50);
