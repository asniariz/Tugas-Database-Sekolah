DROP TABLE IF EXISTS nilai;
DROP TABLE IF EXISTS siswa;

CREATE TABLE siswa (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(50) NOT NULL,
    umur INT CHECK (umur > 0),
    jurusan VARCHAR(50) NOT NULL
);

CREATE TABLE nilai (
    id SERIAL PRIMARY KEY,
    siswa_id INT NOT NULL,
    mata_pelajaran VARCHAR(50) NOT NULL,
    nilai INT CHECK (nilai BETWEEN 0 AND 100),
    FOREIGN KEY (siswa_id) REFERENCES siswa(id)
);

INSERT INTO siswa (nama, umur, jurusan) VALUES
('Andi Wardana', 16, 'IPA'),
('Budi Santoso', 17, 'IPS'),
('Citra Dewi', 16, 'IPA'),
('Doni Pratama', 17, 'Bahasa'),
('Eka Putri', 16, 'IPS');

INSERT INTO nilai (siswa_id, mata_pelajaran, nilai) VALUES
(1, 'Matematika', 85),
(1, 'Fisika', 90),
(2, 'Ekonomi', 78),
(3, 'Sosiologi', 82),
(3, 'Biologi', 92),
(4, 'Bahasa Indonesia', 88),
(5, 'Matematika', 81);

SELECT * FROM siswa;

SELECT * FROM nilai;

SELECT s.nama, s.jurusan, n.mata_pelajaran, n.nilai
FROM siswa s
JOIN nilai n ON s.id = n.siswa_id
ORDER BY s.id;
