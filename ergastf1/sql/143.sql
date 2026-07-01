select count(*) from races erg_rac, laptimes erg_lap, target erg_tar where (erg_rac.raceid = erg_lap.raceid) and (erg_rac.raceid = erg_tar.raceid) and (erg_rac.circuitid = 9);
