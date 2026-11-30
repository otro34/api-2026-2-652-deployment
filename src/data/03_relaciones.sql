-- Script de relaciones y llaves foráneas
-- Definición Sequelize: relaciones.js (Marca.hasMany(Modelo) / Modelo.belongsTo(Marca))

ALTER TABLE modelos
    ADD COLUMN IF NOT EXISTS "marcaId" INTEGER;

ALTER TABLE modelos
    ADD CONSTRAINT fk_modelos_marca
    FOREIGN KEY ("marcaId")
    REFERENCES marcas (id)
    ON DELETE SET NULL
    ON UPDATE CASCADE;

CREATE INDEX IF NOT EXISTS idx_modelos_marca_id ON modelos ("marcaId");
