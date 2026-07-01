select count(*) from qualifying erg_qua, results erg_res, target erg_tar where (erg_qua.driverid = erg_res.driverid) and (erg_qua.driverid = erg_tar.driverid) and (erg_res.fastestlap = 53);
