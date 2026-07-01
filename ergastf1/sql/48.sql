select count(*) from drivers erg_driv, pitstops erg_pit, qualifying erg_qua where (erg_driv.driverid = erg_pit.driverid) and (erg_driv.driverid = erg_qua.driverid) and (erg_qua.qualifyid < 1516);
