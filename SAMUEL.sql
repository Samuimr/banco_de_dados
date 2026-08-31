CREATE DATABASE hospital2;
USE hospital2;

CREATE TABLE pacientes(
id_pac VARCHAR(8) NOT NULL PRIMARY KEY,
nome_pac VARCHAR(100) NOT NULL,
cpf_pac VARCHAR(11) NOT NULL,
endereco_pac VARCHAR(100) NOT NULL,
idade_pac INT NOT NULL,
contato_pac VARCHAR(100) NOT NULL,
data_nasc DATE NOT NULL
);

CREATE TABLE medico(
id_medico VARCHAR(8) NOT NULL PRIMARY KEY,
nome_medico VARCHAR(100) NOT NULL,
cpf_medico VARCHAR(11) NOT NULL,
especializacao_med VARCHAR(100) NOT NULL,
cpf_pac VARCHAR(11) NOT NULL,
id_pac_fk VARCHAR(8) NOT NULL,
CONSTRAINT medico_paciente_fk FOREIGN KEY (id_pac_fk)
REFERENCES pacientes(id_pac)
);

CREATE TABLE enfermeiros(
id_enfer VARCHAR(8) NOT NULL PRIMARY KEY,
nome_enfer VARCHAR(100) NOT NULL,
cpf_enfer VARCHAR(11) NOT NULL,
cpf_pac_fk VARCHAR(11) NOT NULL,
CONSTRAINT enfermeiros_pacientes_fk FOREIGN KEY (cpf_pac_fk)
REFERENCES pacientes(id_pac)
);

CREATE TABLE farmaceuticos(
id_farm VARCHAR(8) NOT NULL PRIMARY KEY,
nome_farm VARCHAR(100) NOT NULL,
cpf_farm VARCHAR(11) NOT NULL,
cpf_enfer_fk VARCHAR(11) NOT NULL,
nome_remedio VARCHAR(100) NOT NULL,
CONSTRAINT farmaceuticos_enfemeiros_fk FOREIGN KEY (cpf_enfer_fk)
REFERENCES enfermeiros(id_enfer)
);

CREATE TABLE remedio(
id_remedio VARCHAR(8) NOT NULL PRIMARY KEY,
nome_remedio VARCHAR(100) NOT NULL,
qntd_remedio DECIMAL(4,2) NOT NULL,
dtv_remedio DATE NOT NULL,
horario_remedio TIME NOT NULL,
cpf_pac_fk VARCHAR(11) NOT NULL,
CONSTRAINT remedio_paciente_fk FOREIGN KEY (cpf_pac_fk)
REFERENCES pacientes(id_pac)
);
