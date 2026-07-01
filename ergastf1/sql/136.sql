select count(*) from results erg_res, constructorresults erg_conres where (erg_res.constructorid = erg_conres.constructorid) and (erg_res.milliseconds < 10015265);
