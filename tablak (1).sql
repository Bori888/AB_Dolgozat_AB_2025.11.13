CREATE TABLE futok (
  fid int NOT NULL,
  fnev varchar(17) NOT NULL,
  szulev int NOT NULL,
  szulho int NOT NULL,
  csapat int NOT NULL,
  ffi bit NOT NULL,
  CONSTRAINT pk_futok PRIMARY KEY (fid)
);

CREATE TABLE eredmenyek (
  futo int,
  kor int NOT NULL,
  ido int NOT NULL,
  CONSTRAINT pk_eredmenyek PRIMARY KEY (futo, kor),
  CONSTRAINT fk_futoeredmenyek FOREIGN KEY (futo) REFERENCES futok(fid)
);


-- 1) Naplótábla létrehozása
CREATE TABLE korido_naplo (
  id INT AUTO_INCREMENT PRIMARY KEY,
  muvelet ENUM('INSERT','UPDATE','DELETE') NOT NULL,
  futo INT NOT NULL,
  kor INT NOT NULL,
  regi_ido INT NULL,
  uj_ido INT NULL,
  muvelet_ideje TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  felhasznalo VARCHAR(128) NOT NULL
);

