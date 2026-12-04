-- Tablas del contexto monitoring, tomadas de las migraciones Flyway: sgt/V5__field_sheets.sql,
-- sgt/V7__field_sheet_readings.sql y sgt/V8__anchor_batches.sql

CREATE TABLE field_sheets (
    id UUID PRIMARY KEY,
    code VARCHAR(12) NOT NULL UNIQUE CHECK (code ~ '^FI-[0-9]{4}-[0-9]{4}$'),
    task_code VARCHAR(20) NOT NULL,
    beneficiary_document_type VARCHAR(20),
    beneficiary_document_number VARCHAR(12),
    evaluation_date TIMESTAMP,
    securement_date TIMESTAMP,
    reading_status VARCHAR(13) NOT NULL CHECK (reading_status IN ('NOT_REQUESTED', 'STARTED', 'DONE', 'FAILED')),
    reading_attempts INTEGER CHECK (reading_attempts >= 1),
    read_beneficiary_document_type VARCHAR(20),
    read_beneficiary_document_number VARCHAR(12),
    read_evaluation_date TIMESTAMP,
    read_securement_date TIMESTAMP,
    scan_key TEXT NOT NULL,
    scan_size BIGINT NOT NULL CHECK (scan_size > 0),
    scan_fingerprint VARCHAR(64) CHECK (scan_fingerprint ~ '^[0-9a-f]{64}$'),
    submitted_by UUID NOT NULL,
    submission_date TIMESTAMP NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('SUBMITTED', 'DELIVERED', 'APPROVED', 'REJECTED', 'VOIDED')),
    reviewed_by UUID,
    review_date TIMESTAMP,
    CHECK ((reviewed_by IS NULL) = (review_date IS NULL)),
    CHECK ((beneficiary_document_type IS NULL) = (beneficiary_document_number IS NULL)),
    CHECK (status <> 'APPROVED' OR (beneficiary_document_type IS NOT NULL AND evaluation_date IS NOT NULL)),
    CHECK ((reading_status = 'STARTED') = (reading_attempts IS NOT NULL)),
    CHECK ((read_beneficiary_document_type IS NULL) = (read_beneficiary_document_number IS NULL)),
    CHECK (reading_status = 'DONE' OR (read_beneficiary_document_type IS NULL AND read_evaluation_date IS NULL AND read_securement_date IS NULL))
);

CREATE TABLE field_sheet_supplies (
    field_sheet_id UUID NOT NULL REFERENCES field_sheets (id) ON DELETE CASCADE,
    position INTEGER NOT NULL,
    name TEXT NOT NULL,
    amount NUMERIC NOT NULL CHECK (amount >= 0),
    unit VARCHAR(20) NOT NULL,
    PRIMARY KEY (field_sheet_id, position)
);

CREATE TABLE field_sheet_read_supplies (
    field_sheet_id UUID NOT NULL REFERENCES field_sheets (id) ON DELETE CASCADE,
    position INTEGER NOT NULL,
    name TEXT NOT NULL,
    amount NUMERIC NOT NULL CHECK (amount >= 0),
    unit VARCHAR(20) NOT NULL,
    PRIMARY KEY (field_sheet_id, position)
);

CREATE TABLE anchor_batches (
    id UUID PRIMARY KEY,
    root VARCHAR(64) NOT NULL CHECK (root ~ '^[0-9a-f]{64}$'),
    transaction_hash VARCHAR(66) NOT NULL UNIQUE CHECK (transaction_hash ~ '^0x[0-9a-f]{64}$'),
    chain_id BIGINT NOT NULL CHECK (chain_id > 0),
    sent_at TIMESTAMP WITH TIME ZONE NOT NULL,
    status VARCHAR(9) NOT NULL CHECK (status IN ('SENT', 'CONFIRMED', 'FAILED')),
    block_number BIGINT CHECK (block_number >= 0),
    mined_at TIMESTAMP WITH TIME ZONE,
    CHECK ((status = 'CONFIRMED') = (block_number IS NOT NULL)),
    CHECK ((block_number IS NULL) = (mined_at IS NULL))
);

CREATE INDEX anchor_batches_sent ON anchor_batches (status) WHERE status = 'SENT';

CREATE TABLE anchor_batch_fingerprints (
    anchor_batch_id UUID NOT NULL REFERENCES anchor_batches (id) ON DELETE CASCADE,
    position INTEGER NOT NULL,
    field_sheet_id UUID NOT NULL REFERENCES field_sheets (id),
    fingerprint VARCHAR(64) NOT NULL CHECK (fingerprint ~ '^[0-9a-f]{64}$'),
    PRIMARY KEY (anchor_batch_id, position),
    UNIQUE (anchor_batch_id, field_sheet_id)
);

CREATE INDEX anchor_batch_fingerprints_field_sheet ON anchor_batch_fingerprints (field_sheet_id);
