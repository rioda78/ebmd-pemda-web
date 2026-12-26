--
-- PostgreSQL database dump
--

\restrict NXQLgrC5bO0aU3Dpi4Ws2Pc2xioNK31fIkap1oL0WMmAN61S1Mbhq8A7gBoH2Wv

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: pg_trgm; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_trgm WITH SCHEMA public;


--
-- Name: EXTENSION pg_trgm; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_trgm IS 'text similarity measurement and index searching based on trigrams';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: alert_ops; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alert_ops (
    id bigint NOT NULL,
    severity character varying(255) DEFAULT 'warning'::character varying NOT NULL,
    category character varying(255) DEFAULT 'system'::character varying NOT NULL,
    title character varying(255) NOT NULL,
    message text NOT NULL,
    is_resolved boolean DEFAULT false NOT NULL,
    resolved_at timestamp(6) without time zone,
    resolved_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: alert_ops_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alert_ops_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alert_ops_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alert_ops_id_seq OWNED BY public.alert_ops.id;


--
-- Name: token_api; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.token_api (
    id bigint CONSTRAINT api_tokens_id_not_null NOT NULL,
    pemda_id bigint,
    name character varying(120) CONSTRAINT api_tokens_name_not_null NOT NULL,
    token_prefix character varying(16) CONSTRAINT api_tokens_token_prefix_not_null NOT NULL,
    token_hash character varying(64) CONSTRAINT api_tokens_token_hash_not_null NOT NULL,
    scopes character varying(160) DEFAULT 'read:summary'::character varying CONSTRAINT api_tokens_scopes_not_null NOT NULL,
    expires_at timestamp(6) without time zone,
    last_used_at timestamp(6) without time zone,
    revoked_at timestamp(6) without time zone,
    created_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: api_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.api_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: api_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.api_tokens_id_seq OWNED BY public.token_api.id;


--
-- Name: arsip_aset; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.arsip_aset (
    id bigint CONSTRAINT assets_archived_id_not_null NOT NULL,
    original_asset_id bigint CONSTRAINT assets_archived_original_asset_id_not_null NOT NULL,
    nibar character varying(80) CONSTRAINT assets_archived_nibar_not_null NOT NULL,
    asset_code character varying(50) CONSTRAINT assets_archived_asset_code_not_null NOT NULL,
    name character varying(255) CONSTRAINT assets_archived_name_not_null NOT NULL,
    kib_type character varying(30) CONSTRAINT assets_archived_kib_type_not_null NOT NULL,
    skpd_id bigint CONSTRAINT assets_archived_skpd_id_not_null NOT NULL,
    acquisition_year smallint CONSTRAINT assets_archived_acquisition_year_not_null NOT NULL,
    acquisition_value numeric(18,2) CONSTRAINT assets_archived_acquisition_value_not_null NOT NULL,
    book_value numeric(18,2) CONSTRAINT assets_archived_book_value_not_null NOT NULL,
    disposal_reference character varying(150),
    archived_by bigint,
    archived_at timestamp(6) without time zone CONSTRAINT assets_archived_archived_at_not_null NOT NULL,
    full_snapshot json CONSTRAINT assets_archived_full_snapshot_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: arsip_wilayah; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.arsip_wilayah (
    id bigint CONSTRAINT region_code_archives_id_not_null NOT NULL,
    region_level character varying(20) CONSTRAINT region_code_archives_region_level_not_null NOT NULL,
    region_id bigint,
    old_code character varying(20) CONSTRAINT region_code_archives_old_code_not_null NOT NULL,
    old_name character varying(150) CONSTRAINT region_code_archives_old_name_not_null NOT NULL,
    old_parent_code character varying(20),
    new_code character varying(20),
    new_name character varying(150),
    change_type character varying(30) DEFAULT 'pemekaran'::character varying CONSTRAINT region_code_archives_change_type_not_null NOT NULL,
    regulation_ref character varying(150),
    effective_date date,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: aset; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.aset (
    id bigint CONSTRAINT assets_id_not_null NOT NULL,
    nibar character varying(50) CONSTRAINT assets_nibar_not_null NOT NULL,
    register_number character varying(30) CONSTRAINT assets_register_number_not_null NOT NULL,
    classification_id bigint CONSTRAINT assets_classification_id_not_null NOT NULL,
    asset_code character varying(30) CONSTRAINT assets_asset_code_not_null NOT NULL,
    name character varying(255) CONSTRAINT assets_name_not_null NOT NULL,
    specification_name character varying(255),
    kib_type character varying(20) CONSTRAINT assets_kib_type_not_null NOT NULL,
    skpd_id bigint CONSTRAINT assets_skpd_id_not_null NOT NULL,
    work_unit_id bigint,
    province_id bigint,
    regency_id bigint,
    district_id bigint,
    village_id bigint,
    address text,
    acquisition_source character varying(40) DEFAULT 'apbd'::character varying CONSTRAINT assets_acquisition_source_not_null NOT NULL,
    acquisition_year smallint CONSTRAINT assets_acquisition_year_not_null NOT NULL,
    acquisition_date date,
    acquisition_value numeric(18,2) DEFAULT '0'::numeric CONSTRAINT assets_acquisition_value_not_null NOT NULL,
    book_value numeric(18,2) DEFAULT '0'::numeric CONSTRAINT assets_book_value_not_null NOT NULL,
    quantity numeric(14,2) DEFAULT '1'::numeric CONSTRAINT assets_quantity_not_null NOT NULL,
    unit character varying(30) DEFAULT 'unit'::character varying CONSTRAINT assets_unit_not_null NOT NULL,
    condition character varying(20) DEFAULT 'baik'::character varying CONSTRAINT assets_condition_not_null NOT NULL,
    usage_status character varying(40) DEFAULT 'belum_ditetapkan'::character varying CONSTRAINT assets_usage_status_not_null NOT NULL,
    usage_decree_number character varying(100),
    usage_decree_date date,
    kdp_status character varying(20),
    is_atr boolean DEFAULT false CONSTRAINT assets_is_atr_not_null NOT NULL,
    details jsonb DEFAULT '{}'::jsonb CONSTRAINT assets_details_not_null NOT NULL,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint,
    room_id bigint,
    is_intracomptable boolean DEFAULT true CONSTRAINT assets_is_intracomptable_not_null NOT NULL,
    photo_storage_key character varying(255),
    photo_original_name character varying(255),
    photo_sha256 character varying(64),
    photo_mime_type character varying(80),
    uuid character varying(36) DEFAULT (gen_random_uuid())::text CONSTRAINT assets_uuid_not_null NOT NULL,
    tgl_pembukuan date,
    kd_pemilik smallint DEFAULT 12 NOT NULL,
    no_sp2d character varying(100),
    nilai_sisa numeric(18,2) DEFAULT 0 NOT NULL,
    kd_masalah smallint,
    ket_masalah text,
    id_pemda_simda character varying(60),
    is_aset_lain_lain boolean DEFAULT false NOT NULL,
    tgl_reklas_lain_lain date,
    alasan_reklas_lain_lain text
);


--
-- Name: kebijakan_kap; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kebijakan_kap (
    id bigint CONSTRAINT asset_capitalization_policies_id_not_null NOT NULL,
    effective_year smallint CONSTRAINT asset_capitalization_policies_effective_year_not_null NOT NULL,
    regulation_ref character varying(150) CONSTRAINT asset_capitalization_policies_regulation_ref_not_null NOT NULL,
    kib_type character varying(20) CONSTRAINT asset_capitalization_policies_kib_type_not_null NOT NULL,
    classification_code character varying(30),
    min_acquisition_value numeric(18,2) DEFAULT '0'::numeric CONSTRAINT asset_capitalization_policies_min_acquisition_value_not_null NOT NULL,
    min_subsequent_value numeric(18,2) DEFAULT '0'::numeric CONSTRAINT asset_capitalization_policies_min_subsequent_value_not_null NOT NULL,
    adds_useful_life boolean DEFAULT true CONSTRAINT asset_capitalization_policies_adds_useful_life_not_null NOT NULL,
    is_active boolean DEFAULT true CONSTRAINT asset_capitalization_policies_is_active_not_null NOT NULL,
    notes text,
    updated_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: asset_capitalization_policies_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asset_capitalization_policies_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_capitalization_policies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asset_capitalization_policies_id_seq OWNED BY public.kebijakan_kap.id;


--
-- Name: sensus_aset; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sensus_aset (
    id bigint CONSTRAINT asset_censuses_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT asset_censuses_asset_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT asset_censuses_skpd_id_not_null NOT NULL,
    census_year smallint CONSTRAINT asset_censuses_census_year_not_null NOT NULL,
    finding_status character varying(40) CONSTRAINT asset_censuses_finding_status_not_null NOT NULL,
    latitude numeric(10,7),
    longitude numeric(10,7),
    photo_path character varying(255),
    notes text,
    scanned_by bigint,
    scanned_at timestamp(6) without time zone CONSTRAINT asset_censuses_scanned_at_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: asset_censuses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asset_censuses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_censuses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asset_censuses_id_seq OWNED BY public.sensus_aset.id;


--
-- Name: kode_barang; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kode_barang (
    id bigint CONSTRAINT asset_classifications_id_not_null NOT NULL,
    code character varying(30) CONSTRAINT asset_classifications_code_not_null NOT NULL,
    parent_code character varying(30),
    level smallint CONSTRAINT asset_classifications_level_not_null NOT NULL,
    name character varying(255) CONSTRAINT asset_classifications_name_not_null NOT NULL,
    kib_type character varying(20),
    useful_life_years smallint,
    regulation_ref character varying(60) DEFAULT 'Permendagri 108/2016'::character varying CONSTRAINT asset_classifications_regulation_ref_not_null NOT NULL,
    is_active boolean DEFAULT true CONSTRAINT asset_classifications_is_active_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: asset_classifications_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asset_classifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_classifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asset_classifications_id_seq OWNED BY public.kode_barang.id;


--
-- Name: penyusutan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.penyusutan (
    id bigint CONSTRAINT asset_depreciations_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT asset_depreciations_asset_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT asset_depreciations_skpd_id_not_null NOT NULL,
    fiscal_year smallint CONSTRAINT asset_depreciations_fiscal_year_not_null NOT NULL,
    semester smallint DEFAULT '2'::smallint CONSTRAINT asset_depreciations_semester_not_null NOT NULL,
    useful_life_years smallint CONSTRAINT asset_depreciations_useful_life_years_not_null NOT NULL,
    acquisition_value numeric(18,2) CONSTRAINT asset_depreciations_acquisition_value_not_null NOT NULL,
    annual_depreciation numeric(18,2) CONSTRAINT asset_depreciations_annual_depreciation_not_null NOT NULL,
    accumulated_depreciation numeric(18,2) CONSTRAINT asset_depreciations_accumulated_depreciation_not_null NOT NULL,
    ending_book_value numeric(18,2) CONSTRAINT asset_depreciations_ending_book_value_not_null NOT NULL,
    computed_by bigint,
    computed_at timestamp(6) without time zone CONSTRAINT asset_depreciations_computed_at_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: asset_depreciations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asset_depreciations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_depreciations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asset_depreciations_id_seq OWNED BY public.penyusutan.id;


--
-- Name: penghapusan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.penghapusan (
    id bigint CONSTRAINT asset_disposals_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT asset_disposals_asset_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT asset_disposals_skpd_id_not_null NOT NULL,
    action_category character varying(30) CONSTRAINT asset_disposals_action_category_not_null NOT NULL,
    disposal_type character varying(40) CONSTRAINT asset_disposals_disposal_type_not_null NOT NULL,
    reason_category character varying(40),
    reason_detail text,
    appraisal_value numeric(18,2) DEFAULT '0'::numeric CONSTRAINT asset_disposals_appraisal_value_not_null NOT NULL,
    limit_or_sale_value numeric(18,2) DEFAULT '0'::numeric CONSTRAINT asset_disposals_limit_or_sale_value_not_null NOT NULL,
    requires_dprd_approval boolean DEFAULT false CONSTRAINT asset_disposals_requires_dprd_approval_not_null NOT NULL,
    has_approval boolean DEFAULT false CONSTRAINT asset_disposals_has_approval_not_null NOT NULL,
    approval_authority character varying(40),
    decree_number character varying(100),
    decree_date date,
    bast_number character varying(100),
    bast_date date,
    recipient_or_buyer character varying(200),
    status character varying(30) DEFAULT 'usulan'::character varying CONSTRAINT asset_disposals_status_not_null NOT NULL,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: asset_disposals_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asset_disposals_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_disposals_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asset_disposals_id_seq OWNED BY public.penghapusan.id;


--
-- Name: riwayat_aset; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.riwayat_aset (
    id bigint CONSTRAINT asset_histories_id_not_null NOT NULL,
    asset_id bigint,
    asset_nibar character varying(50) CONSTRAINT asset_histories_asset_nibar_not_null NOT NULL,
    event_type character varying(40) CONSTRAINT asset_histories_event_type_not_null NOT NULL,
    reference_number character varying(120),
    from_skpd_id bigint,
    to_skpd_id bigint,
    previous_condition character varying(20),
    new_condition character varying(20),
    previous_usage_status character varying(40),
    new_usage_status character varying(40),
    previous_value numeric(18,2),
    new_value numeric(18,2),
    summary text CONSTRAINT asset_histories_summary_not_null NOT NULL,
    before_snapshot jsonb,
    after_snapshot jsonb,
    actor_id bigint,
    occurred_at timestamp(6) without time zone CONSTRAINT asset_histories_occurred_at_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: asset_histories_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asset_histories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_histories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asset_histories_id_seq OWNED BY public.riwayat_aset.id;


--
-- Name: pemeliharaan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pemeliharaan (
    id bigint CONSTRAINT asset_maintenances_id_not_null NOT NULL,
    pemda_id bigint,
    asset_id bigint CONSTRAINT asset_maintenances_asset_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT asset_maintenances_skpd_id_not_null NOT NULL,
    maintenance_date date CONSTRAINT asset_maintenances_maintenance_date_not_null NOT NULL,
    maintenance_type character varying(40) CONSTRAINT asset_maintenances_maintenance_type_not_null NOT NULL,
    vendor_name character varying(180),
    cost numeric(18,2) CONSTRAINT asset_maintenances_cost_not_null NOT NULL,
    adds_useful_life boolean DEFAULT false CONSTRAINT asset_maintenances_adds_useful_life_not_null NOT NULL,
    is_capitalized boolean DEFAULT false CONSTRAINT asset_maintenances_is_capitalized_not_null NOT NULL,
    next_due_date date,
    notes text,
    recorded_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: asset_maintenances_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asset_maintenances_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_maintenances_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asset_maintenances_id_seq OWNED BY public.pemeliharaan.id;


--
-- Name: pemantauan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pemantauan (
    id bigint CONSTRAINT asset_monitorings_id_not_null NOT NULL,
    fiscal_year smallint CONSTRAINT asset_monitorings_fiscal_year_not_null NOT NULL,
    activity_type character varying(30) CONSTRAINT asset_monitorings_activity_type_not_null NOT NULL,
    schedule_type character varying(20) DEFAULT 'periodik'::character varying CONSTRAINT asset_monitorings_schedule_type_not_null NOT NULL,
    scope character varying(40) CONSTRAINT asset_monitorings_scope_not_null NOT NULL,
    skpd_id bigint CONSTRAINT asset_monitorings_skpd_id_not_null NOT NULL,
    asset_id bigint,
    examiner_type character varying(40),
    audit_type character varying(60),
    finding_summary text CONSTRAINT asset_monitorings_finding_summary_not_null NOT NULL,
    recommendation text,
    follow_up_status character varying(30) DEFAULT 'belum_ditindaklanjuti'::character varying CONSTRAINT asset_monitorings_follow_up_status_not_null NOT NULL,
    apip_request_number character varying(100),
    reported_date date,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: asset_monitorings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asset_monitorings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_monitorings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asset_monitorings_id_seq OWNED BY public.pemantauan.id;


--
-- Name: dok_aset; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dok_aset (
    id bigint CONSTRAINT asset_ownership_documents_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT asset_ownership_documents_asset_id_not_null NOT NULL,
    doc_type character varying(40) CONSTRAINT asset_ownership_documents_doc_type_not_null NOT NULL,
    doc_name character varying(200) CONSTRAINT asset_ownership_documents_doc_name_not_null NOT NULL,
    doc_number character varying(100),
    doc_date date,
    issuer character varying(150),
    storage_media character varying(30) DEFAULT 'brankas'::character varying CONSTRAINT asset_ownership_documents_storage_media_not_null NOT NULL,
    storage_location character varying(200),
    digital_file_path character varying(255),
    bast_handover_number character varying(100),
    bast_handover_date date,
    is_on_loan boolean DEFAULT false CONSTRAINT asset_ownership_documents_is_on_loan_not_null NOT NULL,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: asset_ownership_documents_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asset_ownership_documents_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_ownership_documents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asset_ownership_documents_id_seq OWNED BY public.dok_aset.id;


--
-- Name: pengingat_aset; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pengingat_aset (
    id bigint CONSTRAINT asset_reminders_id_not_null NOT NULL,
    asset_id bigint,
    skpd_id bigint,
    reminder_type character varying(40) CONSTRAINT asset_reminders_reminder_type_not_null NOT NULL,
    title character varying(200) CONSTRAINT asset_reminders_title_not_null NOT NULL,
    description text,
    due_date timestamp(6) without time zone CONSTRAINT asset_reminders_due_date_not_null NOT NULL,
    status character varying(20) DEFAULT 'pending'::character varying CONSTRAINT asset_reminders_status_not_null NOT NULL,
    sent_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: asset_reminders_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asset_reminders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_reminders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asset_reminders_id_seq OWNED BY public.pengingat_aset.id;


--
-- Name: pemanfaatan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pemanfaatan (
    id bigint CONSTRAINT asset_utilizations_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT asset_utilizations_asset_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT asset_utilizations_skpd_id_not_null NOT NULL,
    utilization_type character varying(20) CONSTRAINT asset_utilizations_utilization_type_not_null NOT NULL,
    partner_name character varying(200) CONSTRAINT asset_utilizations_partner_name_not_null NOT NULL,
    partner_category character varying(50),
    partner_npwp character varying(30),
    business_group character varying(40),
    base_rate numeric(18,2) DEFAULT '0'::numeric CONSTRAINT asset_utilizations_base_rate_not_null NOT NULL,
    adjustment_factor_pct numeric(6,2) DEFAULT '100'::numeric CONSTRAINT asset_utilizations_adjustment_factor_pct_not_null NOT NULL,
    periodicity_factor_pct numeric(6,2) DEFAULT '100'::numeric CONSTRAINT asset_utilizations_periodicity_factor_pct_not_null NOT NULL,
    agreed_amount numeric(18,2) DEFAULT '0'::numeric CONSTRAINT asset_utilizations_agreed_amount_not_null NOT NULL,
    payment_scheme character varying(30) DEFAULT 'sekaligus'::character varying CONSTRAINT asset_utilizations_payment_scheme_not_null NOT NULL,
    has_approval boolean DEFAULT false CONSTRAINT asset_utilizations_has_approval_not_null NOT NULL,
    approval_number character varying(100),
    approval_date date,
    agreement_number character varying(100),
    start_date date,
    end_date date,
    is_disaster_relief boolean DEFAULT false CONSTRAINT asset_utilizations_is_disaster_relief_not_null NOT NULL,
    status character varying(30) DEFAULT 'usulan'::character varying CONSTRAINT asset_utilizations_status_not_null NOT NULL,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: asset_utilizations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asset_utilizations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_utilizations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asset_utilizations_id_seq OWNED BY public.pemanfaatan.id;


--
-- Name: assets_archived_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.assets_archived_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: assets_archived_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.assets_archived_id_seq OWNED BY public.arsip_aset.id;


--
-- Name: assets_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.assets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: assets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.assets_id_seq OWNED BY public.aset.id;


--
-- Name: asuransi_bmd; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.asuransi_bmd (
    id bigint NOT NULL,
    pemda_id bigint,
    asset_id bigint NOT NULL,
    perusahaan_asuransi character varying(180) NOT NULL,
    no_polis character varying(120) NOT NULL,
    nilai_premi numeric(18,2) DEFAULT '0'::numeric NOT NULL,
    nilai_pertanggungan numeric(20,2) DEFAULT '0'::numeric NOT NULL,
    tgl_mulai date NOT NULL,
    tgl_berakhir date NOT NULL,
    status character varying(24) DEFAULT 'aktif'::character varying NOT NULL,
    catatan text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: asuransi_bmd_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.asuransi_bmd_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asuransi_bmd_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.asuransi_bmd_id_seq OWNED BY public.asuransi_bmd.id;


--
-- Name: aturan_umur_kap; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.aturan_umur_kap (
    id bigint CONSTRAINT capitalization_life_rules_id_not_null NOT NULL,
    pemda_id bigint,
    kib_type character varying(24) CONSTRAINT capitalization_life_rules_kib_type_not_null NOT NULL,
    min_percent numeric(6,2) CONSTRAINT capitalization_life_rules_min_percent_not_null NOT NULL,
    max_percent numeric(6,2) CONSTRAINT capitalization_life_rules_max_percent_not_null NOT NULL,
    added_useful_life_years smallint CONSTRAINT capitalization_life_rules_added_useful_life_years_not_null NOT NULL,
    regulation_ref character varying(160),
    is_active boolean DEFAULT true CONSTRAINT capitalization_life_rules_is_active_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    asset_code_prefix character varying(30)
);


--
-- Name: log_audit; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.log_audit (
    id bigint CONSTRAINT audit_logs_id_not_null NOT NULL,
    user_id bigint,
    user_name character varying(150),
    user_role character varying(50),
    module character varying(60) CONSTRAINT audit_logs_module_not_null NOT NULL,
    action character varying(60) CONSTRAINT audit_logs_action_not_null NOT NULL,
    entity_type character varying(80),
    entity_id character varying(80),
    summary text CONSTRAINT audit_logs_summary_not_null NOT NULL,
    ip_address character varying(45),
    user_agent character varying(255),
    metadata json,
    occurred_at timestamp(6) without time zone CONSTRAINT audit_logs_occurred_at_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint,
    prev_hash character varying(64),
    record_hash character varying(64)
);


--
-- Name: audit_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.audit_logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: audit_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.audit_logs_id_seq OWNED BY public.log_audit.id;


--
-- Name: log_audit_partisi; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.log_audit_partisi (
    id bigint CONSTRAINT audit_logs_partitioned_id_not_null NOT NULL,
    user_id bigint,
    user_name character varying(150),
    user_role character varying(50),
    module character varying(60) CONSTRAINT audit_logs_partitioned_module_not_null NOT NULL,
    action character varying(60) CONSTRAINT audit_logs_partitioned_action_not_null NOT NULL,
    entity_type character varying(80),
    entity_id character varying(80),
    summary text CONSTRAINT audit_logs_partitioned_summary_not_null NOT NULL,
    ip_address character varying(45),
    metadata jsonb,
    occurred_at timestamp with time zone CONSTRAINT audit_logs_partitioned_occurred_at_not_null NOT NULL
)
PARTITION BY RANGE (occurred_at);


--
-- Name: audit_logs_partitioned_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.audit_logs_partitioned_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: audit_logs_partitioned_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.audit_logs_partitioned_id_seq OWNED BY public.log_audit_partisi.id;


--
-- Name: audit_logs_p_2025; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.audit_logs_p_2025 (
    id bigint DEFAULT nextval('public.audit_logs_partitioned_id_seq'::regclass) CONSTRAINT audit_logs_partitioned_id_not_null NOT NULL,
    user_id bigint,
    user_name character varying(150),
    user_role character varying(50),
    module character varying(60) CONSTRAINT audit_logs_partitioned_module_not_null NOT NULL,
    action character varying(60) CONSTRAINT audit_logs_partitioned_action_not_null NOT NULL,
    entity_type character varying(80),
    entity_id character varying(80),
    summary text CONSTRAINT audit_logs_partitioned_summary_not_null NOT NULL,
    ip_address character varying(45),
    metadata jsonb,
    occurred_at timestamp with time zone CONSTRAINT audit_logs_partitioned_occurred_at_not_null NOT NULL
);


--
-- Name: audit_logs_p_2026; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.audit_logs_p_2026 (
    id bigint DEFAULT nextval('public.audit_logs_partitioned_id_seq'::regclass) CONSTRAINT audit_logs_partitioned_id_not_null NOT NULL,
    user_id bigint,
    user_name character varying(150),
    user_role character varying(50),
    module character varying(60) CONSTRAINT audit_logs_partitioned_module_not_null NOT NULL,
    action character varying(60) CONSTRAINT audit_logs_partitioned_action_not_null NOT NULL,
    entity_type character varying(80),
    entity_id character varying(80),
    summary text CONSTRAINT audit_logs_partitioned_summary_not_null NOT NULL,
    ip_address character varying(45),
    metadata jsonb,
    occurred_at timestamp with time zone CONSTRAINT audit_logs_partitioned_occurred_at_not_null NOT NULL
);


--
-- Name: audit_logs_p_2027; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.audit_logs_p_2027 (
    id bigint DEFAULT nextval('public.audit_logs_partitioned_id_seq'::regclass) CONSTRAINT audit_logs_partitioned_id_not_null NOT NULL,
    user_id bigint,
    user_name character varying(150),
    user_role character varying(50),
    module character varying(60) CONSTRAINT audit_logs_partitioned_module_not_null NOT NULL,
    action character varying(60) CONSTRAINT audit_logs_partitioned_action_not_null NOT NULL,
    entity_type character varying(80),
    entity_id character varying(80),
    summary text CONSTRAINT audit_logs_partitioned_summary_not_null NOT NULL,
    ip_address character varying(45),
    metadata jsonb,
    occurred_at timestamp with time zone CONSTRAINT audit_logs_partitioned_occurred_at_not_null NOT NULL
);


--
-- Name: audit_logs_p_default; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.audit_logs_p_default (
    id bigint DEFAULT nextval('public.audit_logs_partitioned_id_seq'::regclass) CONSTRAINT audit_logs_partitioned_id_not_null NOT NULL,
    user_id bigint,
    user_name character varying(150),
    user_role character varying(50),
    module character varying(60) CONSTRAINT audit_logs_partitioned_module_not_null NOT NULL,
    action character varying(60) CONSTRAINT audit_logs_partitioned_action_not_null NOT NULL,
    entity_type character varying(80),
    entity_id character varying(80),
    summary text CONSTRAINT audit_logs_partitioned_summary_not_null NOT NULL,
    ip_address character varying(45),
    metadata jsonb,
    occurred_at timestamp with time zone CONSTRAINT audit_logs_partitioned_occurred_at_not_null NOT NULL
);


--
-- Name: baca_notif; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.baca_notif (
    id bigint CONSTRAINT pemda_notification_reads_id_not_null NOT NULL,
    notification_id bigint CONSTRAINT pemda_notification_reads_notification_id_not_null NOT NULL,
    user_id bigint CONSTRAINT pemda_notification_reads_user_id_not_null NOT NULL,
    read_at timestamp(6) without time zone CONSTRAINT pemda_notification_reads_read_at_not_null NOT NULL
);


--
-- Name: backup_db; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.backup_db (
    id bigint NOT NULL,
    uuid character varying(255) DEFAULT (gen_random_uuid())::text NOT NULL,
    file_name character varying(255) NOT NULL,
    engine character varying(255) DEFAULT 'sql_snapshot'::character varying NOT NULL,
    size_bytes bigint DEFAULT '0'::bigint NOT NULL,
    sha256_hash character varying(255) DEFAULT ''::character varying NOT NULL,
    is_encrypted boolean DEFAULT false NOT NULL,
    status character varying(255) DEFAULT 'completed'::character varying NOT NULL,
    trigger_source character varying(255) DEFAULT 'manual'::character varying NOT NULL,
    notes text,
    error_message text,
    created_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: backup_db_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.backup_db_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: backup_db_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.backup_db_id_seq OWNED BY public.backup_db.id;


--
-- Name: pemusnahan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pemusnahan (
    id bigint CONSTRAINT bmd_destructions_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT bmd_destructions_asset_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT bmd_destructions_skpd_id_not_null NOT NULL,
    fiscal_year smallint CONSTRAINT bmd_destructions_fiscal_year_not_null NOT NULL,
    destruction_method character varying(40) CONSTRAINT bmd_destructions_destruction_method_not_null NOT NULL,
    ba_number character varying(120) CONSTRAINT bmd_destructions_ba_number_not_null NOT NULL,
    destruction_date date,
    reason text CONSTRAINT bmd_destructions_reason_not_null NOT NULL,
    posting_status character varying(20) DEFAULT 'draft'::character varying CONSTRAINT bmd_destructions_posting_status_not_null NOT NULL,
    approved_by bigint,
    approved_at timestamp(6) without time zone,
    posted_by bigint,
    posted_at timestamp(6) without time zone,
    rejection_notes text,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: bmd_destructions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.bmd_destructions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bmd_destructions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.bmd_destructions_id_seq OWNED BY public.pemusnahan.id;


--
-- Name: pengadaan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pengadaan (
    id bigint CONSTRAINT bmd_procurements_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT bmd_procurements_skpd_id_not_null NOT NULL,
    rkbmd_plan_id bigint,
    fiscal_year smallint CONSTRAINT bmd_procurements_fiscal_year_not_null NOT NULL,
    bast_number character varying(120) CONSTRAINT bmd_procurements_bast_number_not_null NOT NULL,
    bast_date date,
    vendor_name character varying(180),
    classification_id bigint CONSTRAINT bmd_procurements_classification_id_not_null NOT NULL,
    kib_type character varying(30) CONSTRAINT bmd_procurements_kib_type_not_null NOT NULL,
    item_name character varying(255) CONSTRAINT bmd_procurements_item_name_not_null NOT NULL,
    specification_name character varying(255),
    quantity numeric(14,2) DEFAULT '1'::numeric CONSTRAINT bmd_procurements_quantity_not_null NOT NULL,
    unit character varying(40) DEFAULT 'unit'::character varying CONSTRAINT bmd_procurements_unit_not_null NOT NULL,
    acquisition_value numeric(18,2) CONSTRAINT bmd_procurements_acquisition_value_not_null NOT NULL,
    posting_status character varying(20) DEFAULT 'draft'::character varying CONSTRAINT bmd_procurements_posting_status_not_null NOT NULL,
    posted_asset_id bigint,
    approved_by bigint,
    approved_at timestamp(6) without time zone,
    posted_by bigint,
    posted_at timestamp(6) without time zone,
    rejection_notes text,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint,
    sp2d_number character varying(120),
    sp2d_date date,
    supporting_cost numeric(18,2) DEFAULT '0'::numeric CONSTRAINT bmd_procurements_supporting_cost_not_null NOT NULL,
    posting_mode character varying(20) DEFAULT 'aset_baru'::character varying CONSTRAINT bmd_procurements_posting_mode_not_null NOT NULL,
    target_asset_id bigint,
    sub_kegiatan_id bigint,
    kode_sub_kegiatan character varying(40)
);


--
-- Name: bmd_procurements_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.bmd_procurements_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bmd_procurements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.bmd_procurements_id_seq OWNED BY public.pengadaan.id;


--
-- Name: mutasi_bmd; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mutasi_bmd (
    id bigint CONSTRAINT bmd_transfers_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT bmd_transfers_asset_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT bmd_transfers_skpd_id_not_null NOT NULL,
    valuation_id bigint,
    fiscal_year smallint CONSTRAINT bmd_transfers_fiscal_year_not_null NOT NULL,
    transfer_type character varying(40) CONSTRAINT bmd_transfers_transfer_type_not_null NOT NULL,
    recipient_name character varying(180) CONSTRAINT bmd_transfers_recipient_name_not_null NOT NULL,
    transfer_value numeric(18,2) CONSTRAINT bmd_transfers_transfer_value_not_null NOT NULL,
    decree_number character varying(120) CONSTRAINT bmd_transfers_decree_number_not_null NOT NULL,
    posting_status character varying(20) DEFAULT 'draft'::character varying CONSTRAINT bmd_transfers_posting_status_not_null NOT NULL,
    approved_by bigint,
    approved_at timestamp(6) without time zone,
    posted_by bigint,
    posted_at timestamp(6) without time zone,
    rejection_notes text,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: bmd_transfers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.bmd_transfers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bmd_transfers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.bmd_transfers_id_seq OWNED BY public.mutasi_bmd.id;


--
-- Name: penggunaan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.penggunaan (
    id bigint CONSTRAINT bmd_usage_assignments_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT bmd_usage_assignments_asset_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT bmd_usage_assignments_skpd_id_not_null NOT NULL,
    fiscal_year smallint CONSTRAINT bmd_usage_assignments_fiscal_year_not_null NOT NULL,
    decree_number character varying(120) CONSTRAINT bmd_usage_assignments_decree_number_not_null NOT NULL,
    decree_date date,
    usage_status character varying(40) CONSTRAINT bmd_usage_assignments_usage_status_not_null NOT NULL,
    posting_status character varying(20) DEFAULT 'draft'::character varying CONSTRAINT bmd_usage_assignments_posting_status_not_null NOT NULL,
    approved_by bigint,
    approved_at timestamp(6) without time zone,
    posted_by bigint,
    posted_at timestamp(6) without time zone,
    rejection_notes text,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: bmd_usage_assignments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.bmd_usage_assignments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bmd_usage_assignments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.bmd_usage_assignments_id_seq OWNED BY public.penggunaan.id;


--
-- Name: penilaian; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.penilaian (
    id bigint CONSTRAINT bmd_valuations_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT bmd_valuations_asset_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT bmd_valuations_skpd_id_not_null NOT NULL,
    fiscal_year smallint CONSTRAINT bmd_valuations_fiscal_year_not_null NOT NULL,
    valuation_date date,
    appraiser_name character varying(180) CONSTRAINT bmd_valuations_appraiser_name_not_null NOT NULL,
    valuation_method character varying(80) DEFAULT 'nilai_wajar'::character varying CONSTRAINT bmd_valuations_valuation_method_not_null NOT NULL,
    fair_value numeric(18,2) CONSTRAINT bmd_valuations_fair_value_not_null NOT NULL,
    report_number character varying(120) CONSTRAINT bmd_valuations_report_number_not_null NOT NULL,
    posting_status character varying(20) DEFAULT 'draft'::character varying CONSTRAINT bmd_valuations_posting_status_not_null NOT NULL,
    approved_by bigint,
    approved_at timestamp(6) without time zone,
    posted_by bigint,
    posted_at timestamp(6) without time zone,
    rejection_notes text,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: bmd_valuations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.bmd_valuations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bmd_valuations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.bmd_valuations_id_seq OWNED BY public.penilaian.id;


--
-- Name: cache; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration timestamp(6) without time zone NOT NULL
);


--
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration timestamp(6) without time zone NOT NULL
);


--
-- Name: rekon_sipd; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rekon_sipd (
    id bigint CONSTRAINT capital_reconciliations_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT capital_reconciliations_skpd_id_not_null NOT NULL,
    fiscal_year smallint CONSTRAINT capital_reconciliations_fiscal_year_not_null NOT NULL,
    bar_number character varying(120) CONSTRAINT capital_reconciliations_bar_number_not_null NOT NULL,
    sipd_capital_expenditure numeric(18,2) CONSTRAINT capital_reconciliations_sipd_capital_expenditure_not_null NOT NULL,
    bmd_recorded_total numeric(18,2) CONSTRAINT capital_reconciliations_bmd_recorded_total_not_null NOT NULL,
    variance_amount numeric(18,2) CONSTRAINT capital_reconciliations_variance_amount_not_null NOT NULL,
    status character varying(30) DEFAULT 'selisih'::character varying CONSTRAINT capital_reconciliations_status_not_null NOT NULL,
    notes text,
    reconciled_by bigint,
    reconciled_at timestamp(6) without time zone CONSTRAINT capital_reconciliations_reconciled_at_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: capital_reconciliations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.capital_reconciliations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: capital_reconciliations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.capital_reconciliations_id_seq OWNED BY public.rekon_sipd.id;


--
-- Name: capitalization_life_rules_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.capitalization_life_rules_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: capitalization_life_rules_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.capitalization_life_rules_id_seq OWNED BY public.aturan_umur_kap.id;


--
-- Name: desa_kel; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.desa_kel (
    id bigint CONSTRAINT villages_id_not_null NOT NULL,
    district_id bigint CONSTRAINT villages_district_id_not_null NOT NULL,
    code character varying(20) CONSTRAINT villages_code_not_null NOT NULL,
    name character varying(150) CONSTRAINT villages_name_not_null NOT NULL,
    type character varying(20) DEFAULT 'desa'::character varying CONSTRAINT villages_type_not_null NOT NULL,
    postal_code character varying(10),
    kepmendagri_version character varying(20) DEFAULT '2025'::character varying CONSTRAINT villages_kepmendagri_version_not_null NOT NULL,
    is_active boolean DEFAULT true CONSTRAINT villages_is_active_not_null NOT NULL,
    archived_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: izin_perangkat; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.izin_perangkat (
    id bigint CONSTRAINT device_login_approvals_id_not_null NOT NULL,
    user_id bigint CONSTRAINT device_login_approvals_user_id_not_null NOT NULL,
    token character varying(80) CONSTRAINT device_login_approvals_token_not_null NOT NULL,
    device_info character varying(255),
    ip_address character varying(64),
    status character varying(20) DEFAULT 'pending'::character varying CONSTRAINT device_login_approvals_status_not_null NOT NULL,
    expires_at timestamp(6) without time zone CONSTRAINT device_login_approvals_expires_at_not_null NOT NULL,
    decided_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: device_login_approvals_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.device_login_approvals_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: device_login_approvals_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.device_login_approvals_id_seq OWNED BY public.izin_perangkat.id;


--
-- Name: kecamatan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kecamatan (
    id bigint CONSTRAINT districts_id_not_null NOT NULL,
    regency_id bigint CONSTRAINT districts_regency_id_not_null NOT NULL,
    code character varying(15) CONSTRAINT districts_code_not_null NOT NULL,
    name character varying(150) CONSTRAINT districts_name_not_null NOT NULL,
    kepmendagri_version character varying(20) DEFAULT '2025'::character varying CONSTRAINT districts_kepmendagri_version_not_null NOT NULL,
    is_active boolean DEFAULT true CONSTRAINT districts_is_active_not_null NOT NULL,
    archived_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: districts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.districts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: districts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.districts_id_seq OWNED BY public.kecamatan.id;


--
-- Name: pinjam_dok; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pinjam_dok (
    id bigint CONSTRAINT document_loans_id_not_null NOT NULL,
    document_id bigint CONSTRAINT document_loans_document_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT document_loans_skpd_id_not_null NOT NULL,
    borrower_name character varying(150) CONSTRAINT document_loans_borrower_name_not_null NOT NULL,
    borrower_nip character varying(30),
    purpose_category character varying(40) CONSTRAINT document_loans_purpose_category_not_null NOT NULL,
    purpose_detail text CONSTRAINT document_loans_purpose_detail_not_null NOT NULL,
    approver_role character varying(40) CONSTRAINT document_loans_approver_role_not_null NOT NULL,
    approval_status character varying(20) DEFAULT 'pending'::character varying CONSTRAINT document_loans_approval_status_not_null NOT NULL,
    bast_loan_number character varying(100),
    loan_date date,
    due_date date,
    extended_due_date date,
    bast_return_number character varying(100),
    returned_date date,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: document_loans_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.document_loans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: document_loans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.document_loans_id_seq OWNED BY public.pinjam_dok.id;


--
-- Name: verifikasi_dok; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.verifikasi_dok (
    id bigint CONSTRAINT document_verifications_id_not_null NOT NULL,
    pemda_id bigint,
    document_type character varying(40) CONSTRAINT document_verifications_document_type_not_null NOT NULL,
    document_number character varying(120) CONSTRAINT document_verifications_document_number_not_null NOT NULL,
    title character varying(255) CONSTRAINT document_verifications_title_not_null NOT NULL,
    verification_hash character varying(64) CONSTRAINT document_verifications_verification_hash_not_null NOT NULL,
    signer_name character varying(180) CONSTRAINT document_verifications_signer_name_not_null NOT NULL,
    signer_title character varying(180) CONSTRAINT document_verifications_signer_title_not_null NOT NULL,
    tte_status character varying(30) DEFAULT 'verified'::character varying CONSTRAINT document_verifications_tte_status_not_null NOT NULL,
    issued_at timestamp(6) without time zone CONSTRAINT document_verifications_issued_at_not_null NOT NULL,
    created_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: document_verifications_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.document_verifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: document_verifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.document_verifications_id_seq OWNED BY public.verifikasi_dok.id;


--
-- Name: dokumen_tte; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dokumen_tte (
    id bigint NOT NULL,
    pemda_id bigint,
    source_type character varying(255) DEFAULT 'surat_bmd'::character varying NOT NULL,
    source_id bigint,
    nomor_dokumen character varying(255) NOT NULL,
    judul_dokumen character varying(255) NOT NULL,
    penandatangan_nama character varying(255) NOT NULL,
    penandatangan_nip character varying(255),
    penandatangan_nik_masked character varying(255),
    provider character varying(255) DEFAULT 'simulasi_lokal'::character varying NOT NULL,
    status character varying(255) DEFAULT 'signed'::character varying NOT NULL,
    document_sha256 character varying(255) NOT NULL,
    signature_token character varying(255) NOT NULL,
    signed_at timestamp(6) without time zone NOT NULL,
    signed_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: dokumen_tte_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.dokumen_tte_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: dokumen_tte_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.dokumen_tte_id_seq OWNED BY public.dokumen_tte.id;


--
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    job_id character varying(36) NOT NULL,
    connection character varying(255) NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    error text NOT NULL,
    failed_at timestamp(6) without time zone NOT NULL
);


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- Name: grup_role; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.grup_role (
    id bigint CONSTRAINT role_groups_id_not_null NOT NULL,
    code character varying(60) CONSTRAINT role_groups_code_not_null NOT NULL,
    name character varying(120) CONSTRAINT role_groups_name_not_null NOT NULL,
    base_role character varying(40) CONSTRAINT role_groups_base_role_not_null NOT NULL,
    description text,
    is_active boolean DEFAULT true CONSTRAINT role_groups_is_active_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: temuan_sensus; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.temuan_sensus (
    id bigint CONSTRAINT inventory_findings_id_not_null NOT NULL,
    pemda_id bigint,
    skpd_id bigint CONSTRAINT inventory_findings_skpd_id_not_null NOT NULL,
    bahi_number character varying(120) CONSTRAINT inventory_findings_bahi_number_not_null NOT NULL,
    bahi_date date CONSTRAINT inventory_findings_bahi_date_not_null NOT NULL,
    classification_id bigint CONSTRAINT inventory_findings_classification_id_not_null NOT NULL,
    kib_type character varying(24) CONSTRAINT inventory_findings_kib_type_not_null NOT NULL,
    item_name character varying(255) CONSTRAINT inventory_findings_item_name_not_null NOT NULL,
    specification_name character varying(255),
    acquisition_year smallint CONSTRAINT inventory_findings_acquisition_year_not_null NOT NULL,
    estimated_value numeric(20,2) CONSTRAINT inventory_findings_estimated_value_not_null NOT NULL,
    condition character varying(30) DEFAULT 'baik'::character varying CONSTRAINT inventory_findings_condition_not_null NOT NULL,
    posting_status character varying(24) DEFAULT 'draft'::character varying CONSTRAINT inventory_findings_posting_status_not_null NOT NULL,
    approved_by bigint,
    approved_at timestamp(6) without time zone,
    posted_by bigint,
    posted_at timestamp(6) without time zone,
    posted_asset_id bigint,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: inventory_findings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.inventory_findings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: inventory_findings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.inventory_findings_id_seq OWNED BY public.temuan_sensus.id;


--
-- Name: persediaan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.persediaan (
    id bigint CONSTRAINT inventory_items_id_not_null NOT NULL,
    pemda_id bigint,
    skpd_id bigint CONSTRAINT inventory_items_skpd_id_not_null NOT NULL,
    item_code character varying(60) CONSTRAINT inventory_items_item_code_not_null NOT NULL,
    item_name character varying(200) CONSTRAINT inventory_items_item_name_not_null NOT NULL,
    category character varying(60) DEFAULT 'atk'::character varying CONSTRAINT inventory_items_category_not_null NOT NULL,
    unit character varying(30) DEFAULT 'pcs'::character varying CONSTRAINT inventory_items_unit_not_null NOT NULL,
    current_stock numeric(16,2) DEFAULT '0'::numeric CONSTRAINT inventory_items_current_stock_not_null NOT NULL,
    last_unit_price numeric(18,2) DEFAULT '0'::numeric CONSTRAINT inventory_items_last_unit_price_not_null NOT NULL,
    valuation_method character varying(32) DEFAULT 'last_purchase_price'::character varying CONSTRAINT inventory_items_valuation_method_not_null NOT NULL,
    nearest_expiry_date date,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    min_stock numeric(14,2) DEFAULT 5 NOT NULL,
    location_rack character varying(120)
);


--
-- Name: inventory_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.inventory_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: inventory_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.inventory_items_id_seq OWNED BY public.persediaan.id;


--
-- Name: mutasi_persediaan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mutasi_persediaan (
    id bigint CONSTRAINT inventory_stock_movements_id_not_null NOT NULL,
    inventory_item_id bigint CONSTRAINT inventory_stock_movements_inventory_item_id_not_null NOT NULL,
    movement_type character varying(24) CONSTRAINT inventory_stock_movements_movement_type_not_null NOT NULL,
    quantity numeric(16,2) CONSTRAINT inventory_stock_movements_quantity_not_null NOT NULL,
    unit_price numeric(18,2) DEFAULT '0'::numeric CONSTRAINT inventory_stock_movements_unit_price_not_null NOT NULL,
    expiry_date date,
    reference_number character varying(120),
    notes text,
    actor_id bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: inventory_stock_movements_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.inventory_stock_movements_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: inventory_stock_movements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.inventory_stock_movements_id_seq OWNED BY public.mutasi_persediaan.id;


--
-- Name: job_batch_jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.job_batch_jobs (
    batch_id character varying(36) NOT NULL,
    job_id character varying(36) NOT NULL,
    status character varying(16) NOT NULL
);


--
-- Name: job_batches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.job_batches (
    id character varying(36) NOT NULL,
    name character varying(255),
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    options text NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    cancelled_at timestamp(6) without time zone,
    finished_at timestamp(6) without time zone
);


--
-- Name: jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts integer DEFAULT 0 NOT NULL,
    reserved_at timestamp(6) without time zone,
    available_at timestamp(6) without time zone NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);


--
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- Name: jurnal_koreksi; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.jurnal_koreksi (
    id bigint NOT NULL,
    pemda_id bigint,
    skpd_id bigint NOT NULL,
    no_jurnal character varying(120) NOT NULL,
    tgl_jurnal date NOT NULL,
    jenis_koreksi character varying(40) DEFAULT 'belanja_barang_ke_aset'::character varying NOT NULL,
    kode_rek_asal character varying(60) NOT NULL,
    kode_rek_tujuan character varying(60) NOT NULL,
    classification_id bigint NOT NULL,
    kib_type character varying(24) NOT NULL,
    nama_barang character varying(255) NOT NULL,
    tahun_perolehan smallint NOT NULL,
    nilai_koreksi numeric(20,2) NOT NULL,
    status character varying(24) DEFAULT 'draft'::character varying NOT NULL,
    aset_hasil_id bigint,
    keterangan text,
    actor_id bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: jurnal_koreksi_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.jurnal_koreksi_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: jurnal_koreksi_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.jurnal_koreksi_id_seq OWNED BY public.jurnal_koreksi.id;


--
-- Name: kab_kota; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kab_kota (
    id bigint CONSTRAINT regencies_id_not_null NOT NULL,
    province_id bigint CONSTRAINT regencies_province_id_not_null NOT NULL,
    code character varying(10) CONSTRAINT regencies_code_not_null NOT NULL,
    name character varying(150) CONSTRAINT regencies_name_not_null NOT NULL,
    type character varying(20) DEFAULT 'kabupaten'::character varying CONSTRAINT regencies_type_not_null NOT NULL,
    kepmendagri_version character varying(20) DEFAULT '2025'::character varying CONSTRAINT regencies_kepmendagri_version_not_null NOT NULL,
    is_active boolean DEFAULT true CONSTRAINT regencies_is_active_not_null NOT NULL,
    archived_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: kib_a; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kib_a (
    id bigint CONSTRAINT kib_a_tanah_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT kib_a_tanah_asset_id_not_null NOT NULL,
    tahun_perolehan smallint CONSTRAINT kib_a_tanah_tahun_perolehan_not_null NOT NULL,
    masa_manfaat_tahun smallint,
    luas_m2 numeric(14,2) DEFAULT '0'::numeric CONSTRAINT kib_a_tanah_luas_m2_not_null NOT NULL,
    hak_tanah character varying(80),
    tanggal_sertifikat date,
    nomor_sertifikat character varying(120),
    penggunaan_tanah character varying(150),
    batas_utara character varying(150),
    batas_selatan character varying(150),
    batas_timur character varying(150),
    batas_barat character varying(150),
    koordinat_lat numeric(10,7),
    koordinat_lng numeric(10,7),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: kib_a_tanah_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.kib_a_tanah_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: kib_a_tanah_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.kib_a_tanah_id_seq OWNED BY public.kib_a.id;


--
-- Name: kib_atb; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kib_atb (
    id bigint CONSTRAINT kib_atb_aset_tak_berwujud_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT kib_atb_aset_tak_berwujud_asset_id_not_null NOT NULL,
    tahun_perolehan smallint CONSTRAINT kib_atb_aset_tak_berwujud_tahun_perolehan_not_null NOT NULL,
    masa_manfaat_tahun smallint,
    jenis_atb character varying(80),
    nomor_lisensi character varying(120),
    penyedia character varying(150),
    versi character varying(60),
    masa_berlaku_mulai date,
    masa_berlaku_akhir date,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: kib_atb_aset_tak_berwujud_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.kib_atb_aset_tak_berwujud_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: kib_atb_aset_tak_berwujud_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.kib_atb_aset_tak_berwujud_id_seq OWNED BY public.kib_atb.id;


--
-- Name: kib_b; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kib_b (
    id bigint CONSTRAINT kib_b_peralatan_mesin_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT kib_b_peralatan_mesin_asset_id_not_null NOT NULL,
    tahun_perolehan smallint CONSTRAINT kib_b_peralatan_mesin_tahun_perolehan_not_null NOT NULL,
    masa_manfaat_tahun smallint,
    jenis_kendaraan character varying(60),
    jenis_bahan_bakar character varying(40),
    merk character varying(120),
    tipe character varying(120),
    ukuran_cc character varying(80),
    bahan character varying(100),
    nomor_pabrik character varying(120),
    nomor_rangka character varying(120),
    nomor_mesin character varying(120),
    nomor_polisi character varying(40),
    nomor_bpkb character varying(120),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: kib_b_peralatan_mesin_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.kib_b_peralatan_mesin_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: kib_b_peralatan_mesin_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.kib_b_peralatan_mesin_id_seq OWNED BY public.kib_b.id;


--
-- Name: kib_c; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kib_c (
    id bigint CONSTRAINT kib_c_gedung_bangunan_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT kib_c_gedung_bangunan_asset_id_not_null NOT NULL,
    tahun_perolehan smallint CONSTRAINT kib_c_gedung_bangunan_tahun_perolehan_not_null NOT NULL,
    masa_manfaat_tahun smallint,
    bertingkat boolean DEFAULT false CONSTRAINT kib_c_gedung_bangunan_bertingkat_not_null NOT NULL,
    beton boolean DEFAULT true CONSTRAINT kib_c_gedung_bangunan_beton_not_null NOT NULL,
    jumlah_lantai smallint DEFAULT '1'::smallint CONSTRAINT kib_c_gedung_bangunan_jumlah_lantai_not_null NOT NULL,
    luas_lantai_m2 numeric(14,2) DEFAULT '0'::numeric CONSTRAINT kib_c_gedung_bangunan_luas_lantai_m2_not_null NOT NULL,
    luas_tanah_m2 numeric(14,2) DEFAULT '0'::numeric CONSTRAINT kib_c_gedung_bangunan_luas_tanah_m2_not_null NOT NULL,
    status_tanah character varying(100),
    nomor_kode_tanah character varying(100),
    dokumen_tanggal date,
    dokumen_nomor character varying(120),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    tanah_asset_id bigint
);


--
-- Name: kib_c_gedung_bangunan_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.kib_c_gedung_bangunan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: kib_c_gedung_bangunan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.kib_c_gedung_bangunan_id_seq OWNED BY public.kib_c.id;


--
-- Name: kib_d; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kib_d (
    id bigint CONSTRAINT kib_d_jalan_irigasi_jaringan_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT kib_d_jalan_irigasi_jaringan_asset_id_not_null NOT NULL,
    tahun_perolehan smallint CONSTRAINT kib_d_jalan_irigasi_jaringan_tahun_perolehan_not_null NOT NULL,
    masa_manfaat_tahun smallint,
    konstruksi character varying(120),
    panjang_km numeric(12,3) DEFAULT '0'::numeric CONSTRAINT kib_d_jalan_irigasi_jaringan_panjang_km_not_null NOT NULL,
    lebar_m numeric(10,2) DEFAULT '0'::numeric CONSTRAINT kib_d_jalan_irigasi_jaringan_lebar_m_not_null NOT NULL,
    luas_m2 numeric(14,2) DEFAULT '0'::numeric CONSTRAINT kib_d_jalan_irigasi_jaringan_luas_m2_not_null NOT NULL,
    dokumen_tanggal date,
    dokumen_nomor character varying(120),
    status_tanah character varying(100),
    nomor_kode_tanah character varying(100),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    tanah_asset_id bigint
);


--
-- Name: kib_d_jalan_irigasi_jaringan_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.kib_d_jalan_irigasi_jaringan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: kib_d_jalan_irigasi_jaringan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.kib_d_jalan_irigasi_jaringan_id_seq OWNED BY public.kib_d.id;


--
-- Name: kib_e; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kib_e (
    id bigint CONSTRAINT kib_e_aset_tetap_lainnya_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT kib_e_aset_tetap_lainnya_asset_id_not_null NOT NULL,
    tahun_perolehan smallint CONSTRAINT kib_e_aset_tetap_lainnya_tahun_perolehan_not_null NOT NULL,
    masa_manfaat_tahun smallint,
    judul_buku character varying(200),
    pencipta_buku character varying(150),
    spesifikasi_buku character varying(150),
    asal_daerah_seni character varying(120),
    pencipta_seni character varying(150),
    bahan_seni character varying(100),
    jenis_hewan_tumbuhan character varying(120),
    ukuran_hewan_tumbuhan character varying(100),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: kib_e_aset_tetap_lainnya_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.kib_e_aset_tetap_lainnya_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: kib_e_aset_tetap_lainnya_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.kib_e_aset_tetap_lainnya_id_seq OWNED BY public.kib_e.id;


--
-- Name: kib_f; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kib_f (
    id bigint CONSTRAINT kib_f_kdp_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT kib_f_kdp_asset_id_not_null NOT NULL,
    tahun_perolehan smallint CONSTRAINT kib_f_kdp_tahun_perolehan_not_null NOT NULL,
    masa_manfaat_tahun smallint,
    bangunan_type character varying(80),
    bertingkat boolean DEFAULT false CONSTRAINT kib_f_kdp_bertingkat_not_null NOT NULL,
    beton boolean DEFAULT true CONSTRAINT kib_f_kdp_beton_not_null NOT NULL,
    luas_m2 numeric(14,2) DEFAULT '0'::numeric CONSTRAINT kib_f_kdp_luas_m2_not_null NOT NULL,
    dokumen_tanggal date,
    dokumen_nomor character varying(120),
    tanggal_mulai date,
    status_tanah character varying(100),
    nomor_kode_tanah character varying(100),
    persentase_fisik numeric(5,2) DEFAULT '0'::numeric CONSTRAINT kib_f_kdp_persentase_fisik_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: kib_f_kdp_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.kib_f_kdp_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: kib_f_kdp_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.kib_f_kdp_id_seq OWNED BY public.kib_f.id;


--
-- Name: konfig_notif; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.konfig_notif (
    id bigint CONSTRAINT pemda_notification_configs_id_not_null NOT NULL,
    pemda_id bigint,
    in_app_enabled boolean DEFAULT true CONSTRAINT pemda_notification_configs_in_app_enabled_not_null NOT NULL,
    email_enabled boolean DEFAULT false CONSTRAINT pemda_notification_configs_email_enabled_not_null NOT NULL,
    whatsapp_enabled boolean DEFAULT false CONSTRAINT pemda_notification_configs_whatsapp_enabled_not_null NOT NULL,
    sms_enabled boolean DEFAULT false CONSTRAINT pemda_notification_configs_sms_enabled_not_null NOT NULL,
    webhook_url character varying(255),
    allow_urgent_popup boolean DEFAULT true CONSTRAINT pemda_notification_configs_allow_urgent_popup_not_null NOT NULL,
    updated_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: kunci_tahun; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.kunci_tahun (
    id bigint CONSTRAINT skpd_year_locks_id_not_null NOT NULL,
    skpd_id bigint,
    fiscal_year smallint CONSTRAINT skpd_year_locks_fiscal_year_not_null NOT NULL,
    is_locked boolean DEFAULT true CONSTRAINT skpd_year_locks_is_locked_not_null NOT NULL,
    locked_by bigint,
    locked_at timestamp(6) without time zone,
    reason text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint
);


--
-- Name: lampiran_surat; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lampiran_surat (
    id bigint CONSTRAINT official_letter_assets_id_not_null NOT NULL,
    official_letter_id bigint CONSTRAINT official_letter_assets_official_letter_id_not_null NOT NULL,
    asset_id bigint CONSTRAINT official_letter_assets_asset_id_not_null NOT NULL,
    item_notes character varying(255),
    attached_value numeric(20,2) DEFAULT '0'::numeric CONSTRAINT official_letter_assets_attached_value_not_null NOT NULL,
    attached_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: sertifikat_tanah; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sertifikat_tanah (
    id bigint CONSTRAINT land_certifications_id_not_null NOT NULL,
    pemda_id bigint,
    asset_id bigint CONSTRAINT land_certifications_asset_id_not_null NOT NULL,
    stage character varying(32) DEFAULT 'identifikasi'::character varying CONSTRAINT land_certifications_stage_not_null NOT NULL,
    bpn_file_number character varying(120),
    certificate_number character varying(120),
    dispute_status character varying(32) DEFAULT 'aman'::character varying CONSTRAINT land_certifications_dispute_status_not_null NOT NULL,
    target_year smallint,
    dispute_notes text,
    updated_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: land_certifications_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.land_certifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: land_certifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.land_certifications_id_seq OWNED BY public.sertifikat_tanah.id;


--
-- Name: langganan_pemda; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.langganan_pemda (
    id bigint CONSTRAINT pemda_subscriptions_id_not_null NOT NULL,
    pemda_profile_id bigint,
    subscription_year smallint CONSTRAINT pemda_subscriptions_subscription_year_not_null NOT NULL,
    plan_name character varying(40) DEFAULT 'enterprise'::character varying CONSTRAINT pemda_subscriptions_plan_name_not_null NOT NULL,
    license_key character varying(100) CONSTRAINT pemda_subscriptions_license_key_not_null NOT NULL,
    status character varying(30) DEFAULT 'active'::character varying CONSTRAINT pemda_subscriptions_status_not_null NOT NULL,
    starts_at timestamp(6) without time zone CONSTRAINT pemda_subscriptions_starts_at_not_null NOT NULL,
    expires_at timestamp(6) without time zone CONSTRAINT pemda_subscriptions_expires_at_not_null NOT NULL,
    max_users integer DEFAULT 500 CONSTRAINT pemda_subscriptions_max_users_not_null NOT NULL,
    max_skpds integer DEFAULT 100 CONSTRAINT pemda_subscriptions_max_skpds_not_null NOT NULL,
    max_assets integer DEFAULT 100000 CONSTRAINT pemda_subscriptions_max_assets_not_null NOT NULL,
    activated_by bigint,
    activated_at timestamp(6) without time zone,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: log_sipd; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.log_sipd (
    id bigint CONSTRAINT sipd_webhook_logs_id_not_null NOT NULL,
    pemda_id bigint,
    sp2d_number character varying(120) CONSTRAINT sipd_webhook_logs_sp2d_number_not_null NOT NULL,
    status character varying(24) DEFAULT 'processed'::character varying CONSTRAINT sipd_webhook_logs_status_not_null NOT NULL,
    created_procurement_id bigint,
    payload text,
    error_message text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: minat_idle; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.minat_idle (
    id bigint CONSTRAINT utilization_inquiries_id_not_null NOT NULL,
    pemda_id bigint,
    asset_id bigint CONSTRAINT utilization_inquiries_asset_id_not_null NOT NULL,
    applicant_name character varying(180) CONSTRAINT utilization_inquiries_applicant_name_not_null NOT NULL,
    organization_name character varying(180),
    phone character varying(40) CONSTRAINT utilization_inquiries_phone_not_null NOT NULL,
    email character varying(150) CONSTRAINT utilization_inquiries_email_not_null NOT NULL,
    proposed_scheme character varying(40) CONSTRAINT utilization_inquiries_proposed_scheme_not_null NOT NULL,
    proposed_offer numeric(18,2),
    message text,
    status character varying(30) DEFAULT 'baru'::character varying CONSTRAINT utilization_inquiries_status_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: nama_opd_tahun; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.nama_opd_tahun (
    id bigint CONSTRAINT skpd_year_names_id_not_null NOT NULL,
    pemda_id bigint,
    skpd_id bigint CONSTRAINT skpd_year_names_skpd_id_not_null NOT NULL,
    work_unit_id bigint,
    unit_level character varying(24) DEFAULT 'skpd'::character varying CONSTRAINT skpd_year_names_unit_level_not_null NOT NULL,
    fiscal_year smallint CONSTRAINT skpd_year_names_fiscal_year_not_null NOT NULL,
    skpd_code character varying(60) CONSTRAINT skpd_year_names_skpd_code_not_null NOT NULL,
    skpd_name character varying(220) CONSTRAINT skpd_year_names_skpd_name_not_null NOT NULL,
    head_name character varying(160),
    head_nip character varying(40),
    sotk_regulation_ref character varying(180),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    effective_from date,
    effective_to date,
    parent_skpd_id bigint,
    event_type character varying(24) DEFAULT 'normal'::character varying CONSTRAINT skpd_year_names_event_type_not_null NOT NULL
);


--
-- Name: notif_pemda; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notif_pemda (
    id bigint CONSTRAINT pemda_notifications_id_not_null NOT NULL,
    pemda_id bigint,
    sender_id bigint CONSTRAINT pemda_notifications_sender_id_not_null NOT NULL,
    target_scope character varying(24) DEFAULT 'all_pemda'::character varying CONSTRAINT pemda_notifications_target_scope_not_null NOT NULL,
    target_skpd_id bigint,
    target_role character varying(40),
    target_user_id bigint,
    title character varying(180) CONSTRAINT pemda_notifications_title_not_null NOT NULL,
    body text CONSTRAINT pemda_notifications_body_not_null NOT NULL,
    priority character varying(20) DEFAULT 'info'::character varying CONSTRAINT pemda_notifications_priority_not_null NOT NULL,
    channels character varying(120) DEFAULT 'in_app'::character varying CONSTRAINT pemda_notifications_channels_not_null NOT NULL,
    expires_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: official_letter_assets_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.official_letter_assets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: official_letter_assets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.official_letter_assets_id_seq OWNED BY public.lampiran_surat.id;


--
-- Name: surat_bmd; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.surat_bmd (
    id bigint CONSTRAINT official_letters_id_not_null NOT NULL,
    pemda_id bigint,
    skpd_id bigint,
    letter_type character varying(40) CONSTRAINT official_letters_letter_type_not_null NOT NULL,
    letter_number character varying(120) CONSTRAINT official_letters_letter_number_not_null NOT NULL,
    letter_date date CONSTRAINT official_letters_letter_date_not_null NOT NULL,
    subject character varying(255) CONSTRAINT official_letters_subject_not_null NOT NULL,
    signer_name character varying(160),
    signer_title character varying(160),
    counterparty_name character varying(200),
    attachment_path character varying(255),
    status character varying(24) DEFAULT 'draft'::character varying CONSTRAINT official_letters_status_not_null NOT NULL,
    notes text,
    created_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    uuid character varying(36) DEFAULT (gen_random_uuid())::text CONSTRAINT official_letters_uuid_not_null NOT NULL
);


--
-- Name: official_letters_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.official_letters_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: official_letters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.official_letters_id_seq OWNED BY public.surat_bmd.id;


--
-- Name: opd; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.opd (
    id bigint CONSTRAINT skpds_id_not_null NOT NULL,
    code character varying(30) CONSTRAINT skpds_code_not_null NOT NULL,
    name character varying(200) CONSTRAINT skpds_name_not_null NOT NULL,
    short_name character varying(60),
    head_name character varying(150),
    head_nip character varying(30),
    province_id bigint,
    regency_id bigint,
    district_id bigint,
    village_id bigint,
    address text,
    is_active boolean DEFAULT true CONSTRAINT skpds_is_active_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    pemda_id bigint,
    uuid character varying(36) DEFAULT (gen_random_uuid())::text CONSTRAINT skpds_uuid_not_null NOT NULL,
    urusan_id bigint,
    bidang_urusan_id bigint,
    kode_organisasi character varying(40),
    no_urut_skpd character varying(4),
    no_urut_unit character varying(6)
);


--
-- Name: riwayat_sandi; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.riwayat_sandi (
    id bigint CONSTRAINT password_histories_id_not_null NOT NULL,
    user_id bigint CONSTRAINT password_histories_user_id_not_null NOT NULL,
    password_hash character varying(255) CONSTRAINT password_histories_password_hash_not_null NOT NULL,
    created_at timestamp(6) without time zone CONSTRAINT password_histories_created_at_not_null NOT NULL
);


--
-- Name: password_histories_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.password_histories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: password_histories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.password_histories_id_seq OWNED BY public.riwayat_sandi.id;


--
-- Name: pemda_notification_configs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pemda_notification_configs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pemda_notification_configs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pemda_notification_configs_id_seq OWNED BY public.konfig_notif.id;


--
-- Name: pemda_notification_reads_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pemda_notification_reads_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pemda_notification_reads_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pemda_notification_reads_id_seq OWNED BY public.baca_notif.id;


--
-- Name: pemda_notifications_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pemda_notifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pemda_notifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pemda_notifications_id_seq OWNED BY public.notif_pemda.id;


--
-- Name: profil_pemda; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.profil_pemda (
    id bigint CONSTRAINT pemda_profiles_id_not_null NOT NULL,
    government_level character varying(20) DEFAULT 'kabupaten'::character varying CONSTRAINT pemda_profiles_government_level_not_null NOT NULL,
    pemda_name character varying(200) CONSTRAINT pemda_profiles_pemda_name_not_null NOT NULL,
    province_id bigint,
    regency_id bigint,
    logo_path character varying(255),
    head_title character varying(60) DEFAULT 'Bupati'::character varying CONSTRAINT pemda_profiles_head_title_not_null NOT NULL,
    head_name character varying(150),
    deputy_head_title character varying(60) DEFAULT 'Wakil Bupati'::character varying CONSTRAINT pemda_profiles_deputy_head_title_not_null NOT NULL,
    deputy_head_name character varying(150),
    sekda_name character varying(150),
    sekda_nip character varying(30),
    ppb_title character varying(120) DEFAULT 'Kepala BPKAD'::character varying CONSTRAINT pemda_profiles_ppb_title_not_null NOT NULL,
    ppb_name character varying(150),
    ppb_nip character varying(30),
    pengurus_barang_name character varying(150),
    pengurus_barang_nip character varying(30),
    office_address text,
    city_name character varying(100),
    postal_code character varying(10),
    phone character varying(40),
    email character varying(120),
    website character varying(150),
    updated_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    login_device_mode_override character varying(24) DEFAULT 'inherit'::character varying CONSTRAINT pemda_profiles_login_device_mode_override_not_null NOT NULL,
    one_device_one_username_override character varying(16) DEFAULT 'inherit'::character varying CONSTRAINT pemda_profiles_one_device_one_username_override_not_null NOT NULL,
    uuid character varying(36) DEFAULT (gen_random_uuid())::text CONSTRAINT pemda_profiles_uuid_not_null NOT NULL,
    allowed_ip_cidrs_override text,
    working_hours_override character varying(24),
    dashboard_layout text
);


--
-- Name: pemda_profiles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pemda_profiles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pemda_profiles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pemda_profiles_id_seq OWNED BY public.profil_pemda.id;


--
-- Name: pemda_subscriptions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pemda_subscriptions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pemda_subscriptions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pemda_subscriptions_id_seq OWNED BY public.langganan_pemda.id;


--
-- Name: pengaturan_keamanan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pengaturan_keamanan (
    id bigint CONSTRAINT security_settings_id_not_null NOT NULL,
    two_factor_enabled boolean DEFAULT false CONSTRAINT security_settings_two_factor_enabled_not_null NOT NULL,
    two_factor_enforced_for_admins boolean DEFAULT false CONSTRAINT security_settings_two_factor_enforced_for_admins_not_null NOT NULL,
    two_factor_allow_email boolean DEFAULT true CONSTRAINT security_settings_two_factor_allow_email_not_null NOT NULL,
    two_factor_allow_sms boolean DEFAULT false CONSTRAINT security_settings_two_factor_allow_sms_not_null NOT NULL,
    two_factor_allow_whatsapp boolean DEFAULT false CONSTRAINT security_settings_two_factor_allow_whatsapp_not_null NOT NULL,
    two_factor_otp_ttl_minutes smallint DEFAULT '5'::smallint CONSTRAINT security_settings_two_factor_otp_ttl_minutes_not_null NOT NULL,
    sso_enabled boolean DEFAULT false CONSTRAINT security_settings_sso_enabled_not_null NOT NULL,
    sso_google_enabled boolean DEFAULT false CONSTRAINT security_settings_sso_google_enabled_not_null NOT NULL,
    sso_microsoft_enabled boolean DEFAULT false CONSTRAINT security_settings_sso_microsoft_enabled_not_null NOT NULL,
    sso_github_enabled boolean DEFAULT false CONSTRAINT security_settings_sso_github_enabled_not_null NOT NULL,
    sso_auto_register boolean DEFAULT false CONSTRAINT security_settings_sso_auto_register_not_null NOT NULL,
    allow_self_registration boolean DEFAULT true CONSTRAINT security_settings_allow_self_registration_not_null NOT NULL,
    session_idle_timeout_minutes smallint DEFAULT '120'::smallint CONSTRAINT security_settings_session_idle_timeout_minutes_not_null NOT NULL,
    audit_logging_enabled boolean DEFAULT true CONSTRAINT security_settings_audit_logging_enabled_not_null NOT NULL,
    updated_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    login_device_mode character varying(24) DEFAULT 'multi_device'::character varying CONSTRAINT security_settings_login_device_mode_not_null NOT NULL,
    enforce_one_device_one_username boolean DEFAULT false CONSTRAINT security_settings_enforce_one_device_one_username_not_null NOT NULL,
    ip_allowlist_enabled boolean DEFAULT false CONSTRAINT security_settings_ip_allowlist_enabled_not_null NOT NULL,
    allowed_ip_cidrs text,
    working_hours_enabled boolean DEFAULT false CONSTRAINT security_settings_working_hours_enabled_not_null NOT NULL,
    working_hours_start character varying(5) DEFAULT '07:00'::character varying CONSTRAINT security_settings_working_hours_start_not_null NOT NULL,
    working_hours_end character varying(5) DEFAULT '18:00'::character varying CONSTRAINT security_settings_working_hours_end_not_null NOT NULL,
    enforce_maker_checker boolean DEFAULT false CONSTRAINT security_settings_enforce_maker_checker_not_null NOT NULL,
    password_max_age_days smallint DEFAULT '0'::smallint CONSTRAINT security_settings_password_max_age_days_not_null NOT NULL,
    password_history_count smallint DEFAULT '5'::smallint CONSTRAINT security_settings_password_history_count_not_null NOT NULL,
    max_failed_login_attempts smallint DEFAULT '5'::smallint CONSTRAINT security_settings_max_failed_login_attempts_not_null NOT NULL,
    lockout_duration_minutes smallint DEFAULT '30'::smallint CONSTRAINT security_settings_lockout_duration_minutes_not_null NOT NULL
);


--
-- Name: pengaturan_ops; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pengaturan_ops (
    id bigint NOT NULL,
    maintenance_enabled boolean DEFAULT false NOT NULL,
    maintenance_message character varying(255) DEFAULT 'Sistem e-BMD sedang dalam pemeliharaan terjadwal. Mohon tunggu beberapa saat.'::character varying NOT NULL,
    maintenance_until character varying(255),
    offsite_sync_dir character varying(255),
    alert_email character varying(255),
    alert_webhook_url character varying(255),
    disk_alert_threshold_pct smallint DEFAULT '15'::smallint NOT NULL,
    retention_archive_years smallint DEFAULT '5'::smallint NOT NULL,
    updated_by bigint,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: pengaturan_ops_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pengaturan_ops_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pengaturan_ops_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pengaturan_ops_id_seq OWNED BY public.pengaturan_ops.id;


--
-- Name: penugasan_kend; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.penugasan_kend (
    id bigint CONSTRAINT vehicle_custodies_id_not_null NOT NULL,
    pemda_id bigint,
    asset_id bigint CONSTRAINT vehicle_custodies_asset_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT vehicle_custodies_skpd_id_not_null NOT NULL,
    holder_name character varying(180) CONSTRAINT vehicle_custodies_holder_name_not_null NOT NULL,
    holder_nip character varying(40),
    holder_position character varying(180),
    assignment_letter_no character varying(120) CONSTRAINT vehicle_custodies_assignment_letter_no_not_null NOT NULL,
    assigned_at date CONSTRAINT vehicle_custodies_assigned_at_not_null NOT NULL,
    returned_at date,
    custody_status character varying(40) DEFAULT 'aktif'::character varying CONSTRAINT vehicle_custodies_custody_status_not_null NOT NULL,
    stnk_expires_at date,
    kir_expires_at date,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: permintaan_persediaan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.permintaan_persediaan (
    id bigint NOT NULL,
    pemda_id bigint,
    skpd_id bigint NOT NULL,
    inventory_item_id bigint NOT NULL,
    request_number character varying(255) NOT NULL,
    requester_name character varying(255) NOT NULL,
    requester_unit character varying(255),
    requested_qty numeric(14,2) DEFAULT '1'::numeric NOT NULL,
    approved_qty numeric(14,2) DEFAULT '0'::numeric NOT NULL,
    purpose character varying(255),
    status character varying(255) DEFAULT 'diajukan'::character varying NOT NULL,
    approved_by bigint,
    approved_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: permintaan_persediaan_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.permintaan_persediaan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: permintaan_persediaan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.permintaan_persediaan_id_seq OWNED BY public.permintaan_persediaan.id;


--
-- Name: pinjam_aset; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pinjam_aset (
    id bigint NOT NULL,
    pemda_id bigint,
    skpd_id bigint NOT NULL,
    asset_id bigint NOT NULL,
    nama_peminjam character varying(255) NOT NULL,
    nip_peminjam character varying(255),
    keperluan character varying(255) NOT NULL,
    tgl_mulai date NOT NULL,
    tgl_selesai date NOT NULL,
    status character varying(255) DEFAULT 'diajukan'::character varying NOT NULL,
    kondisi_kembali character varying(255),
    catatan text,
    approved_by bigint,
    approved_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: pinjam_aset_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pinjam_aset_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pinjam_aset_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pinjam_aset_id_seq OWNED BY public.pinjam_aset.id;


--
-- Name: progres_kdp; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.progres_kdp (
    id bigint NOT NULL,
    pemda_id bigint,
    asset_id bigint NOT NULL,
    termin_ke smallint DEFAULT '1'::smallint NOT NULL,
    progres_fisik numeric(5,2) DEFAULT '0'::numeric NOT NULL,
    nilai_termin numeric(20,2) DEFAULT '0'::numeric NOT NULL,
    no_pho_fho character varying(120),
    tgl_pho_fho date,
    target_kib character varying(16) DEFAULT 'kib_c'::character varying NOT NULL,
    status character varying(24) DEFAULT 'berjalan'::character varying NOT NULL,
    aset_hasil_id bigint,
    catatan text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: progres_kdp_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.progres_kdp_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: progres_kdp_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.progres_kdp_id_seq OWNED BY public.progres_kdp.id;


--
-- Name: provinsi; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.provinsi (
    id bigint CONSTRAINT provinces_id_not_null NOT NULL,
    code character varying(10) CONSTRAINT provinces_code_not_null NOT NULL,
    name character varying(150) CONSTRAINT provinces_name_not_null NOT NULL,
    kepmendagri_version character varying(20) DEFAULT '2025'::character varying CONSTRAINT provinces_kepmendagri_version_not_null NOT NULL,
    is_active boolean DEFAULT true CONSTRAINT provinces_is_active_not_null NOT NULL,
    archived_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: provinces_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.provinces_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: provinces_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.provinces_id_seq OWNED BY public.provinsi.id;


--
-- Name: psu_pengembang; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.psu_pengembang (
    id bigint NOT NULL,
    pemda_id bigint,
    skpd_id bigint NOT NULL,
    nama_pengembang character varying(180) NOT NULL,
    nama_perumahan character varying(180) NOT NULL,
    jenis_psu character varying(32) DEFAULT 'jalan_saluran'::character varying NOT NULL,
    luas_m2 numeric(14,2) DEFAULT '0'::numeric NOT NULL,
    nilai_taksiran numeric(20,2) DEFAULT '0'::numeric NOT NULL,
    no_bast_psu character varying(120),
    tgl_bast_psu date,
    status character varying(24) DEFAULT 'usulan'::character varying NOT NULL,
    aset_hasil_id bigint,
    catatan text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: psu_pengembang_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.psu_pengembang_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: psu_pengembang_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.psu_pengembang_id_seq OWNED BY public.psu_pengembang.id;


--
-- Name: ref_akun; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_akun (
    id bigint NOT NULL,
    kd_akun character varying(10) NOT NULL,
    nm_akun character varying(200) NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_akun_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_akun_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_akun_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_akun_id_seq OWNED BY public.ref_akun.id;


--
-- Name: ref_alasan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_alasan (
    id bigint NOT NULL,
    kd_alasan smallint NOT NULL,
    ur_alasan character varying(255) NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_alasan_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_alasan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_alasan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_alasan_id_seq OWNED BY public.ref_alasan.id;


--
-- Name: ref_bidang_urusan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_bidang_urusan (
    id bigint NOT NULL,
    urusan_id bigint NOT NULL,
    kode_bidang character varying(255) NOT NULL,
    nama_bidang character varying(255) NOT NULL,
    referensi_regulasi character varying(255) DEFAULT 'Kepmendagri 900.1.15.5-1317/2023'::character varying NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_bidang_urusan_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_bidang_urusan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_bidang_urusan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_bidang_urusan_id_seq OWNED BY public.ref_bidang_urusan.id;


--
-- Name: ref_jenis; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_jenis (
    id bigint NOT NULL,
    kelompok_id bigint NOT NULL,
    kd_akun character varying(10) NOT NULL,
    kd_kelompok character varying(10) NOT NULL,
    kd_jenis character varying(10) NOT NULL,
    kode_gabungan character varying(40) NOT NULL,
    nm_jenis character varying(200) NOT NULL,
    kib_type character varying(30),
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_jenis_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_jenis_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_jenis_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_jenis_id_seq OWNED BY public.ref_jenis.id;


--
-- Name: ref_kegiatan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_kegiatan (
    id bigint NOT NULL,
    program_id bigint NOT NULL,
    kode_kegiatan character varying(255) NOT NULL,
    nama_kegiatan character varying(255) NOT NULL,
    tingkat_pemda character varying(255) DEFAULT 'kab_kota'::character varying NOT NULL,
    referensi_regulasi character varying(255) DEFAULT 'Kepmendagri 900.1.15.5-1317/2023'::character varying NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_kegiatan_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_kegiatan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_kegiatan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_kegiatan_id_seq OWNED BY public.ref_kegiatan.id;


--
-- Name: ref_kelompok; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_kelompok (
    id bigint NOT NULL,
    akun_id bigint NOT NULL,
    kd_akun character varying(10) NOT NULL,
    kd_kelompok character varying(10) NOT NULL,
    kode_gabungan character varying(30) NOT NULL,
    nm_kelompok character varying(200) NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_kelompok_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_kelompok_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_kelompok_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_kelompok_id_seq OWNED BY public.ref_kelompok.id;


--
-- Name: ref_obyek; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_obyek (
    id bigint NOT NULL,
    jenis_id bigint NOT NULL,
    kd_akun character varying(10) NOT NULL,
    kd_kelompok character varying(10) NOT NULL,
    kd_jenis character varying(10) NOT NULL,
    kd_obyek character varying(10) NOT NULL,
    kode_gabungan character varying(50) NOT NULL,
    nm_obyek character varying(250) NOT NULL,
    kib_type character varying(30),
    masa_manfaat_tahun smallint,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_obyek_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_obyek_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_obyek_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_obyek_id_seq OWNED BY public.ref_obyek.id;


--
-- Name: ref_pemilik; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_pemilik (
    id bigint NOT NULL,
    kd_pemilik smallint NOT NULL,
    nm_pemilik character varying(255) NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_pemilik_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_pemilik_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_pemilik_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_pemilik_id_seq OWNED BY public.ref_pemilik.id;


--
-- Name: ref_program; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_program (
    id bigint NOT NULL,
    bidang_urusan_id bigint NOT NULL,
    kode_program character varying(255) NOT NULL,
    nama_program character varying(255) NOT NULL,
    tingkat_pemda character varying(255) DEFAULT 'umum'::character varying NOT NULL,
    referensi_regulasi character varying(255) DEFAULT 'Kepmendagri 900.1.15.5-1317/2023'::character varying NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_program_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_program_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_program_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_program_id_seq OWNED BY public.ref_program.id;


--
-- Name: ref_rinc_obyek; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_rinc_obyek (
    id bigint NOT NULL,
    obyek_id bigint NOT NULL,
    kd_akun character varying(10) NOT NULL,
    kd_kelompok character varying(10) NOT NULL,
    kd_jenis character varying(10) NOT NULL,
    kd_obyek character varying(10) NOT NULL,
    kd_rinc_obyek character varying(10) NOT NULL,
    kode_gabungan character varying(60) NOT NULL,
    nm_rinc_obyek character varying(255) NOT NULL,
    kib_type character varying(30),
    masa_manfaat_tahun smallint,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_rinc_obyek_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_rinc_obyek_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_rinc_obyek_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_rinc_obyek_id_seq OWNED BY public.ref_rinc_obyek.id;


--
-- Name: ref_riwayat; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_riwayat (
    id bigint NOT NULL,
    kd_riwayat smallint NOT NULL,
    nm_riwayat character varying(255) NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_riwayat_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_riwayat_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_riwayat_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_riwayat_id_seq OWNED BY public.ref_riwayat.id;


--
-- Name: ref_sub_kegiatan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_sub_kegiatan (
    id bigint NOT NULL,
    kegiatan_id bigint NOT NULL,
    kode_sub_kegiatan character varying(255) NOT NULL,
    nama_sub_kegiatan character varying(255) NOT NULL,
    kinerja character varying(255),
    indikator character varying(255),
    satuan character varying(255),
    tingkat_pemda character varying(255) DEFAULT 'kab_kota'::character varying NOT NULL,
    referensi_regulasi character varying(255) DEFAULT 'Kepmendagri 900.1.15.5-1317/2023'::character varying NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_sub_kegiatan_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_sub_kegiatan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_sub_kegiatan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_sub_kegiatan_id_seq OWNED BY public.ref_sub_kegiatan.id;


--
-- Name: ref_sub_rinc_obyek; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_sub_rinc_obyek (
    id bigint NOT NULL,
    rinc_obyek_id bigint NOT NULL,
    kd_akun character varying(10) NOT NULL,
    kd_kelompok character varying(10) NOT NULL,
    kd_jenis character varying(10) NOT NULL,
    kd_obyek character varying(10) NOT NULL,
    kd_rinc_obyek character varying(10) NOT NULL,
    kd_sub_rinc_obyek character varying(10) NOT NULL,
    kode_gabungan character varying(70) NOT NULL,
    nm_sub_rinc_obyek character varying(255) NOT NULL,
    kib_type character varying(30),
    masa_manfaat_tahun smallint,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_sub_rinc_obyek_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_sub_rinc_obyek_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_sub_rinc_obyek_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_sub_rinc_obyek_id_seq OWNED BY public.ref_sub_rinc_obyek.id;


--
-- Name: ref_sub_sub_rinc_obyek; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_sub_sub_rinc_obyek (
    id bigint NOT NULL,
    sub_rinc_obyek_id bigint NOT NULL,
    kd_akun character varying(10) NOT NULL,
    kd_kelompok character varying(10) NOT NULL,
    kd_jenis character varying(10) NOT NULL,
    kd_obyek character varying(10) NOT NULL,
    kd_rinc_obyek character varying(10) NOT NULL,
    kd_sub_rinc_obyek character varying(10) NOT NULL,
    kd_sub_sub_rinc_obyek character varying(10) NOT NULL,
    kode_gabungan character varying(80) NOT NULL,
    nm_sub_sub_rinc_obyek character varying(255) NOT NULL,
    kib_type character varying(30),
    masa_manfaat_tahun smallint,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_sub_sub_rinc_obyek_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_sub_sub_rinc_obyek_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_sub_sub_rinc_obyek_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_sub_sub_rinc_obyek_id_seq OWNED BY public.ref_sub_sub_rinc_obyek.id;


--
-- Name: ref_urusan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ref_urusan (
    id bigint NOT NULL,
    kode_urusan character varying(255) NOT NULL,
    nama_urusan character varying(255) NOT NULL,
    jenis character varying(255) DEFAULT 'urusan'::character varying NOT NULL,
    referensi_regulasi character varying(255) DEFAULT 'Kepmendagri 900.1.15.5-1317/2023'::character varying NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: ref_urusan_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ref_urusan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ref_urusan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ref_urusan_id_seq OWNED BY public.ref_urusan.id;


--
-- Name: regencies_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.regencies_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: regencies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.regencies_id_seq OWNED BY public.kab_kota.id;


--
-- Name: sk_admin_wil; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sk_admin_wil (
    id bigint CONSTRAINT region_admin_decrees_id_not_null NOT NULL,
    user_id bigint CONSTRAINT region_admin_decrees_user_id_not_null NOT NULL,
    assigned_role character varying(40) CONSTRAINT region_admin_decrees_assigned_role_not_null NOT NULL,
    province_id bigint,
    regency_id bigint,
    skpd_id bigint,
    decree_number character varying(120) CONSTRAINT region_admin_decrees_decree_number_not_null NOT NULL,
    decree_date date CONSTRAINT region_admin_decrees_decree_date_not_null NOT NULL,
    decree_title character varying(255) CONSTRAINT region_admin_decrees_decree_title_not_null NOT NULL,
    issuer_title character varying(150),
    valid_from date CONSTRAINT region_admin_decrees_valid_from_not_null NOT NULL,
    valid_until date,
    file_path character varying(255),
    status character varying(20) DEFAULT 'aktif'::character varying CONSTRAINT region_admin_decrees_status_not_null NOT NULL,
    created_by bigint,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: region_admin_decrees_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.region_admin_decrees_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: region_admin_decrees_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.region_admin_decrees_id_seq OWNED BY public.sk_admin_wil.id;


--
-- Name: region_code_archives_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.region_code_archives_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: region_code_archives_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.region_code_archives_id_seq OWNED BY public.arsip_wilayah.id;


--
-- Name: rekap_opd_kib; Type: MATERIALIZED VIEW; Schema: public; Owner: -
--

CREATE MATERIALIZED VIEW public.rekap_opd_kib AS
 SELECT skpd_id,
    kib_type,
    acquisition_year,
    count(*) AS asset_count,
    (COALESCE(sum(acquisition_value), (0)::numeric))::numeric(20,2) AS total_acquisition_value,
    (COALESCE(sum(book_value), (0)::numeric))::numeric(20,2) AS total_book_value,
    count(*) FILTER (WHERE ((condition)::text = 'baik'::text)) AS baik_count,
    count(*) FILTER (WHERE ((condition)::text = 'rusak_ringan'::text)) AS rusak_ringan_count,
    count(*) FILTER (WHERE ((condition)::text = 'rusak_berat'::text)) AS rusak_berat_count
   FROM public.aset
  GROUP BY skpd_id, kib_type, acquisition_year
  WITH NO DATA;


--
-- Name: rkbmd; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rkbmd (
    id bigint CONSTRAINT rkbmd_plans_id_not_null NOT NULL,
    fiscal_year smallint CONSTRAINT rkbmd_plans_fiscal_year_not_null NOT NULL,
    plan_type character varying(30) CONSTRAINT rkbmd_plans_plan_type_not_null NOT NULL,
    skpd_id bigint CONSTRAINT rkbmd_plans_skpd_id_not_null NOT NULL,
    work_unit_id bigint,
    classification_id bigint CONSTRAINT rkbmd_plans_classification_id_not_null NOT NULL,
    asset_id bigint,
    specification_name character varying(255),
    quantity numeric(14,2) DEFAULT '1'::numeric CONSTRAINT rkbmd_plans_quantity_not_null NOT NULL,
    unit character varying(30) DEFAULT 'unit'::character varying CONSTRAINT rkbmd_plans_unit_not_null NOT NULL,
    estimated_value numeric(18,2) DEFAULT '0'::numeric CONSTRAINT rkbmd_plans_estimated_value_not_null NOT NULL,
    proposed_scheme character varying(40),
    duration_text character varying(60),
    purpose_or_reason text,
    approval_status character varying(30) DEFAULT 'draft'::character varying CONSTRAINT rkbmd_plans_approval_status_not_null NOT NULL,
    notes text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    posting_status character varying(20) DEFAULT 'draft'::character varying CONSTRAINT rkbmd_plans_posting_status_not_null NOT NULL,
    approved_by bigint,
    approved_at timestamp(6) without time zone,
    posted_by bigint,
    posted_at timestamp(6) without time zone,
    rejection_notes text,
    pemda_id bigint,
    sub_kegiatan_id bigint,
    kode_sub_kegiatan character varying(40)
);


--
-- Name: rkbmd_plans_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.rkbmd_plans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: rkbmd_plans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.rkbmd_plans_id_seq OWNED BY public.rkbmd.id;


--
-- Name: role_group_users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.role_group_users (
    id bigint NOT NULL,
    role_group_id bigint NOT NULL,
    user_id bigint NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: role_group_users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.role_group_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: role_group_users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.role_group_users_id_seq OWNED BY public.role_group_users.id;


--
-- Name: role_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.role_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: role_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.role_groups_id_seq OWNED BY public.grup_role.id;


--
-- Name: ruangan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ruangan (
    id bigint CONSTRAINT rooms_id_not_null NOT NULL,
    pemda_id bigint,
    skpd_id bigint CONSTRAINT rooms_skpd_id_not_null NOT NULL,
    work_unit_id bigint,
    room_code character varying(40) CONSTRAINT rooms_room_code_not_null NOT NULL,
    room_name character varying(180) CONSTRAINT rooms_room_name_not_null NOT NULL,
    pic_name character varying(180),
    pic_nip character varying(40),
    pic_position character varying(150),
    is_active boolean DEFAULT true CONSTRAINT rooms_is_active_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    uuid character varying(36) DEFAULT (gen_random_uuid())::text CONSTRAINT rooms_uuid_not_null NOT NULL
);


--
-- Name: rooms_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.rooms_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: rooms_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.rooms_id_seq OWNED BY public.ruangan.id;


--
-- Name: rumah_dinas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rumah_dinas (
    id bigint NOT NULL,
    pemda_id bigint,
    asset_id bigint NOT NULL,
    skpd_id bigint NOT NULL,
    golongan character varying(16) DEFAULT 'gol_ii'::character varying NOT NULL,
    no_sip character varying(120) NOT NULL,
    nama_penghuni character varying(160) NOT NULL,
    nip_penghuni character varying(40),
    status_pegawai character varying(32) DEFAULT 'aktif'::character varying NOT NULL,
    tgl_mulai_huni date NOT NULL,
    tgl_berakhir_sip date,
    tarif_sewa_bulanan numeric(16,2) DEFAULT '0'::numeric NOT NULL,
    status_hunian character varying(24) DEFAULT 'dihuni'::character varying NOT NULL,
    catatan text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: rumah_dinas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.rumah_dinas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: rumah_dinas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.rumah_dinas_id_seq OWNED BY public.rumah_dinas.id;


--
-- Name: saldo_akhir_tahun; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.saldo_akhir_tahun (
    id bigint NOT NULL,
    pemda_id bigint,
    skpd_id bigint NOT NULL,
    fiscal_year smallint NOT NULL,
    kib_type character varying(255) NOT NULL,
    is_intracomptable boolean DEFAULT true NOT NULL,
    is_aset_lain_lain boolean DEFAULT false NOT NULL,
    asset_count integer DEFAULT 0 NOT NULL,
    total_acquisition numeric(18,2) DEFAULT '0'::numeric NOT NULL,
    total_accum_dep numeric(18,2) DEFAULT '0'::numeric NOT NULL,
    total_book_value numeric(18,2) DEFAULT '0'::numeric NOT NULL,
    frozen_by bigint,
    frozen_at timestamp(6) without time zone NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: saldo_akhir_tahun_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.saldo_akhir_tahun_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: saldo_akhir_tahun_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.saldo_akhir_tahun_id_seq OWNED BY public.saldo_akhir_tahun.id;


--
-- Name: security_settings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.security_settings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: security_settings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.security_settings_id_seq OWNED BY public.pengaturan_keamanan.id;


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity timestamp(6) without time zone NOT NULL
);


--
-- Name: sewa_pad; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sewa_pad (
    id bigint NOT NULL,
    pemda_id bigint,
    skpd_id bigint NOT NULL,
    asset_id bigint NOT NULL,
    no_perjanjian character varying(255) NOT NULL,
    nama_penyewa character varying(255) NOT NULL,
    jenis_usaha character varying(255) DEFAULT 'bisnis'::character varying NOT NULL,
    periodesitas character varying(255) DEFAULT 'tahunan'::character varying NOT NULL,
    nilai_wajar numeric(18,2) DEFAULT '0'::numeric NOT NULL,
    faktor_penyesuai numeric(6,4) DEFAULT '1'::numeric NOT NULL,
    tarif_sewa_estimasi numeric(18,2) DEFAULT '0'::numeric NOT NULL,
    nilai_kontrak numeric(18,2) DEFAULT '0'::numeric NOT NULL,
    tgl_mulai date NOT NULL,
    tgl_berakhir date NOT NULL,
    status_setor_pad character varying(255) DEFAULT 'belum_setor'::character varying NOT NULL,
    no_sts_pad character varying(255),
    jumlah_disetor numeric(18,2) DEFAULT '0'::numeric NOT NULL,
    catatan text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: sewa_pad_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sewa_pad_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sewa_pad_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sewa_pad_id_seq OWNED BY public.sewa_pad.id;


--
-- Name: sipd_webhook_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sipd_webhook_logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sipd_webhook_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sipd_webhook_logs_id_seq OWNED BY public.log_sipd.id;


--
-- Name: skpd_year_locks_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.skpd_year_locks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: skpd_year_locks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.skpd_year_locks_id_seq OWNED BY public.kunci_tahun.id;


--
-- Name: skpd_year_names_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.skpd_year_names_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: skpd_year_names_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.skpd_year_names_id_seq OWNED BY public.nama_opd_tahun.id;


--
-- Name: skpds_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.skpds_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: skpds_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.skpds_id_seq OWNED BY public.opd.id;


--
-- Name: sp2d_pengadaan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sp2d_pengadaan (
    id bigint NOT NULL,
    pemda_id bigint,
    procurement_id bigint NOT NULL,
    termin_label character varying(255) DEFAULT 'Termin 1'::character varying NOT NULL,
    no_sp2d character varying(255) NOT NULL,
    tgl_sp2d date NOT NULL,
    nilai_sp2d numeric(18,2) DEFAULT '0'::numeric NOT NULL,
    jenis_belanja character varying(255) DEFAULT 'pokok'::character varying NOT NULL,
    catatan text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: sp2d_pengadaan_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sp2d_pengadaan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sp2d_pengadaan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sp2d_pengadaan_id_seq OWNED BY public.sp2d_pengadaan.id;


--
-- Name: tantangan_2fa; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tantangan_2fa (
    id bigint CONSTRAINT two_factor_challenges_id_not_null NOT NULL,
    user_id bigint CONSTRAINT two_factor_challenges_user_id_not_null NOT NULL,
    channel character varying(20) CONSTRAINT two_factor_challenges_channel_not_null NOT NULL,
    destination character varying(150) CONSTRAINT two_factor_challenges_destination_not_null NOT NULL,
    code_hash character varying(255) CONSTRAINT two_factor_challenges_code_hash_not_null NOT NULL,
    expires_at timestamp(6) without time zone CONSTRAINT two_factor_challenges_expires_at_not_null NOT NULL,
    attempts smallint DEFAULT '0'::smallint CONSTRAINT two_factor_challenges_attempts_not_null NOT NULL,
    verified_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: tgr_bmd; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tgr_bmd (
    id bigint NOT NULL,
    pemda_id bigint,
    asset_id bigint NOT NULL,
    skpd_id bigint NOT NULL,
    no_sktjm character varying(120) NOT NULL,
    nama_penanggung character varying(160) NOT NULL,
    nip_penanggung character varying(40),
    nilai_kerugian numeric(20,2) NOT NULL,
    nilai_terbayar numeric(20,2) DEFAULT '0'::numeric NOT NULL,
    status character varying(24) DEFAULT 'proses'::character varying NOT NULL,
    catatan text,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: tgr_bmd_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.tgr_bmd_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tgr_bmd_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.tgr_bmd_id_seq OWNED BY public.tgr_bmd.id;


--
-- Name: tiket_bantuan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tiket_bantuan (
    id bigint NOT NULL,
    pemda_id bigint,
    skpd_id bigint,
    user_id bigint NOT NULL,
    ticket_number character varying(255) NOT NULL,
    category character varying(255) DEFAULT 'error_bug'::character varying NOT NULL,
    priority character varying(255) DEFAULT 'normal'::character varying NOT NULL,
    subject character varying(255) NOT NULL,
    description text NOT NULL,
    page_url character varying(255),
    error_detail text,
    status character varying(255) DEFAULT 'open'::character varying NOT NULL,
    admin_response text,
    resolved_by bigint,
    resolved_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: tiket_bantuan_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.tiket_bantuan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tiket_bantuan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.tiket_bantuan_id_seq OWNED BY public.tiket_bantuan.id;


--
-- Name: two_factor_challenges_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.two_factor_challenges_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: two_factor_challenges_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.two_factor_challenges_id_seq OWNED BY public.tantangan_2fa.id;


--
-- Name: unit_kerja; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.unit_kerja (
    id bigint CONSTRAINT work_units_id_not_null NOT NULL,
    skpd_id bigint CONSTRAINT work_units_skpd_id_not_null NOT NULL,
    code character varying(30) CONSTRAINT work_units_code_not_null NOT NULL,
    name character varying(200) CONSTRAINT work_units_name_not_null NOT NULL,
    head_name character varying(150),
    head_nip character varying(30),
    address text,
    is_active boolean DEFAULT true CONSTRAINT work_units_is_active_not_null NOT NULL,
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    email_verified_at timestamp(6) without time zone,
    password character varying(255),
    remember_token character varying(100),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone,
    role character varying(255) DEFAULT 'operator_opd'::character varying NOT NULL,
    phone character varying(30),
    whatsapp_number character varying(30),
    two_factor_enabled boolean DEFAULT false NOT NULL,
    two_factor_channel character varying(20) DEFAULT 'email'::character varying NOT NULL,
    provider character varying(30),
    provider_id character varying(120),
    skpd_id bigint,
    account_status character varying(20) DEFAULT 'active'::character varying NOT NULL,
    activated_by bigint,
    activated_at timestamp(6) without time zone,
    access_mode character varying(30) DEFAULT 'read_write'::character varying NOT NULL,
    access_starts_at timestamp(6) without time zone,
    access_expires_at timestamp(6) without time zone,
    region_province_id bigint,
    region_regency_id bigint,
    allowed_menus json,
    pemda_id bigint,
    active_session_token character varying(80),
    active_device_info character varying(255),
    active_session_at timestamp(6) without time zone,
    device_policy_override character varying(24) DEFAULT 'inherit'::character varying NOT NULL,
    bound_device_id character varying(80),
    failed_login_attempts smallint DEFAULT '0'::smallint NOT NULL,
    locked_until timestamp(6) without time zone,
    password_changed_at timestamp(6) without time zone,
    must_change_password boolean DEFAULT false NOT NULL
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: utilization_inquiries_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.utilization_inquiries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: utilization_inquiries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.utilization_inquiries_id_seq OWNED BY public.minat_idle.id;


--
-- Name: vehicle_custodies_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.vehicle_custodies_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: vehicle_custodies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.vehicle_custodies_id_seq OWNED BY public.penugasan_kend.id;


--
-- Name: villages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.villages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: villages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.villages_id_seq OWNED BY public.desa_kel.id;


--
-- Name: work_units_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.work_units_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: work_units_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.work_units_id_seq OWNED BY public.unit_kerja.id;


--
-- Name: audit_logs_p_2025; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_audit_partisi ATTACH PARTITION public.audit_logs_p_2025 FOR VALUES FROM ('2025-01-01 08:00:00+08') TO ('2026-01-01 08:00:00+08');


--
-- Name: audit_logs_p_2026; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_audit_partisi ATTACH PARTITION public.audit_logs_p_2026 FOR VALUES FROM ('2026-01-01 08:00:00+08') TO ('2027-01-01 08:00:00+08');


--
-- Name: audit_logs_p_2027; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_audit_partisi ATTACH PARTITION public.audit_logs_p_2027 FOR VALUES FROM ('2027-01-01 08:00:00+08') TO ('2028-01-01 08:00:00+08');


--
-- Name: audit_logs_p_default; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_audit_partisi ATTACH PARTITION public.audit_logs_p_default DEFAULT;


--
-- Name: alert_ops id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alert_ops ALTER COLUMN id SET DEFAULT nextval('public.alert_ops_id_seq'::regclass);


--
-- Name: arsip_aset id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.arsip_aset ALTER COLUMN id SET DEFAULT nextval('public.assets_archived_id_seq'::regclass);


--
-- Name: arsip_wilayah id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.arsip_wilayah ALTER COLUMN id SET DEFAULT nextval('public.region_code_archives_id_seq'::regclass);


--
-- Name: aset id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aset ALTER COLUMN id SET DEFAULT nextval('public.assets_id_seq'::regclass);


--
-- Name: asuransi_bmd id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asuransi_bmd ALTER COLUMN id SET DEFAULT nextval('public.asuransi_bmd_id_seq'::regclass);


--
-- Name: aturan_umur_kap id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aturan_umur_kap ALTER COLUMN id SET DEFAULT nextval('public.capitalization_life_rules_id_seq'::regclass);


--
-- Name: baca_notif id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.baca_notif ALTER COLUMN id SET DEFAULT nextval('public.pemda_notification_reads_id_seq'::regclass);


--
-- Name: backup_db id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.backup_db ALTER COLUMN id SET DEFAULT nextval('public.backup_db_id_seq'::regclass);


--
-- Name: desa_kel id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.desa_kel ALTER COLUMN id SET DEFAULT nextval('public.villages_id_seq'::regclass);


--
-- Name: dok_aset id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dok_aset ALTER COLUMN id SET DEFAULT nextval('public.asset_ownership_documents_id_seq'::regclass);


--
-- Name: dokumen_tte id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dokumen_tte ALTER COLUMN id SET DEFAULT nextval('public.dokumen_tte_id_seq'::regclass);


--
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- Name: grup_role id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grup_role ALTER COLUMN id SET DEFAULT nextval('public.role_groups_id_seq'::regclass);


--
-- Name: izin_perangkat id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.izin_perangkat ALTER COLUMN id SET DEFAULT nextval('public.device_login_approvals_id_seq'::regclass);


--
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- Name: jurnal_koreksi id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jurnal_koreksi ALTER COLUMN id SET DEFAULT nextval('public.jurnal_koreksi_id_seq'::regclass);


--
-- Name: kab_kota id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kab_kota ALTER COLUMN id SET DEFAULT nextval('public.regencies_id_seq'::regclass);


--
-- Name: kebijakan_kap id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kebijakan_kap ALTER COLUMN id SET DEFAULT nextval('public.asset_capitalization_policies_id_seq'::regclass);


--
-- Name: kecamatan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kecamatan ALTER COLUMN id SET DEFAULT nextval('public.districts_id_seq'::regclass);


--
-- Name: kib_a id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_a ALTER COLUMN id SET DEFAULT nextval('public.kib_a_tanah_id_seq'::regclass);


--
-- Name: kib_atb id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_atb ALTER COLUMN id SET DEFAULT nextval('public.kib_atb_aset_tak_berwujud_id_seq'::regclass);


--
-- Name: kib_b id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_b ALTER COLUMN id SET DEFAULT nextval('public.kib_b_peralatan_mesin_id_seq'::regclass);


--
-- Name: kib_c id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_c ALTER COLUMN id SET DEFAULT nextval('public.kib_c_gedung_bangunan_id_seq'::regclass);


--
-- Name: kib_d id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_d ALTER COLUMN id SET DEFAULT nextval('public.kib_d_jalan_irigasi_jaringan_id_seq'::regclass);


--
-- Name: kib_e id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_e ALTER COLUMN id SET DEFAULT nextval('public.kib_e_aset_tetap_lainnya_id_seq'::regclass);


--
-- Name: kib_f id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_f ALTER COLUMN id SET DEFAULT nextval('public.kib_f_kdp_id_seq'::regclass);


--
-- Name: kode_barang id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kode_barang ALTER COLUMN id SET DEFAULT nextval('public.asset_classifications_id_seq'::regclass);


--
-- Name: konfig_notif id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.konfig_notif ALTER COLUMN id SET DEFAULT nextval('public.pemda_notification_configs_id_seq'::regclass);


--
-- Name: kunci_tahun id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kunci_tahun ALTER COLUMN id SET DEFAULT nextval('public.skpd_year_locks_id_seq'::regclass);


--
-- Name: lampiran_surat id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lampiran_surat ALTER COLUMN id SET DEFAULT nextval('public.official_letter_assets_id_seq'::regclass);


--
-- Name: langganan_pemda id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.langganan_pemda ALTER COLUMN id SET DEFAULT nextval('public.pemda_subscriptions_id_seq'::regclass);


--
-- Name: log_audit id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_audit ALTER COLUMN id SET DEFAULT nextval('public.audit_logs_id_seq'::regclass);


--
-- Name: log_audit_partisi id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_audit_partisi ALTER COLUMN id SET DEFAULT nextval('public.audit_logs_partitioned_id_seq'::regclass);


--
-- Name: log_sipd id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_sipd ALTER COLUMN id SET DEFAULT nextval('public.sipd_webhook_logs_id_seq'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: minat_idle id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.minat_idle ALTER COLUMN id SET DEFAULT nextval('public.utilization_inquiries_id_seq'::regclass);


--
-- Name: mutasi_bmd id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mutasi_bmd ALTER COLUMN id SET DEFAULT nextval('public.bmd_transfers_id_seq'::regclass);


--
-- Name: mutasi_persediaan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mutasi_persediaan ALTER COLUMN id SET DEFAULT nextval('public.inventory_stock_movements_id_seq'::regclass);


--
-- Name: nama_opd_tahun id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nama_opd_tahun ALTER COLUMN id SET DEFAULT nextval('public.skpd_year_names_id_seq'::regclass);


--
-- Name: notif_pemda id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notif_pemda ALTER COLUMN id SET DEFAULT nextval('public.pemda_notifications_id_seq'::regclass);


--
-- Name: opd id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.opd ALTER COLUMN id SET DEFAULT nextval('public.skpds_id_seq'::regclass);


--
-- Name: pemanfaatan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemanfaatan ALTER COLUMN id SET DEFAULT nextval('public.asset_utilizations_id_seq'::regclass);


--
-- Name: pemantauan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemantauan ALTER COLUMN id SET DEFAULT nextval('public.asset_monitorings_id_seq'::regclass);


--
-- Name: pemeliharaan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemeliharaan ALTER COLUMN id SET DEFAULT nextval('public.asset_maintenances_id_seq'::regclass);


--
-- Name: pemusnahan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemusnahan ALTER COLUMN id SET DEFAULT nextval('public.bmd_destructions_id_seq'::regclass);


--
-- Name: pengadaan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengadaan ALTER COLUMN id SET DEFAULT nextval('public.bmd_procurements_id_seq'::regclass);


--
-- Name: pengaturan_keamanan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengaturan_keamanan ALTER COLUMN id SET DEFAULT nextval('public.security_settings_id_seq'::regclass);


--
-- Name: pengaturan_ops id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengaturan_ops ALTER COLUMN id SET DEFAULT nextval('public.pengaturan_ops_id_seq'::regclass);


--
-- Name: penggunaan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penggunaan ALTER COLUMN id SET DEFAULT nextval('public.bmd_usage_assignments_id_seq'::regclass);


--
-- Name: penghapusan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penghapusan ALTER COLUMN id SET DEFAULT nextval('public.asset_disposals_id_seq'::regclass);


--
-- Name: pengingat_aset id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengingat_aset ALTER COLUMN id SET DEFAULT nextval('public.asset_reminders_id_seq'::regclass);


--
-- Name: penilaian id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penilaian ALTER COLUMN id SET DEFAULT nextval('public.bmd_valuations_id_seq'::regclass);


--
-- Name: penugasan_kend id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penugasan_kend ALTER COLUMN id SET DEFAULT nextval('public.vehicle_custodies_id_seq'::regclass);


--
-- Name: penyusutan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penyusutan ALTER COLUMN id SET DEFAULT nextval('public.asset_depreciations_id_seq'::regclass);


--
-- Name: permintaan_persediaan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permintaan_persediaan ALTER COLUMN id SET DEFAULT nextval('public.permintaan_persediaan_id_seq'::regclass);


--
-- Name: persediaan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persediaan ALTER COLUMN id SET DEFAULT nextval('public.inventory_items_id_seq'::regclass);


--
-- Name: pinjam_aset id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pinjam_aset ALTER COLUMN id SET DEFAULT nextval('public.pinjam_aset_id_seq'::regclass);


--
-- Name: pinjam_dok id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pinjam_dok ALTER COLUMN id SET DEFAULT nextval('public.document_loans_id_seq'::regclass);


--
-- Name: profil_pemda id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profil_pemda ALTER COLUMN id SET DEFAULT nextval('public.pemda_profiles_id_seq'::regclass);


--
-- Name: progres_kdp id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progres_kdp ALTER COLUMN id SET DEFAULT nextval('public.progres_kdp_id_seq'::regclass);


--
-- Name: provinsi id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.provinsi ALTER COLUMN id SET DEFAULT nextval('public.provinces_id_seq'::regclass);


--
-- Name: psu_pengembang id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.psu_pengembang ALTER COLUMN id SET DEFAULT nextval('public.psu_pengembang_id_seq'::regclass);


--
-- Name: ref_akun id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_akun ALTER COLUMN id SET DEFAULT nextval('public.ref_akun_id_seq'::regclass);


--
-- Name: ref_alasan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_alasan ALTER COLUMN id SET DEFAULT nextval('public.ref_alasan_id_seq'::regclass);


--
-- Name: ref_bidang_urusan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_bidang_urusan ALTER COLUMN id SET DEFAULT nextval('public.ref_bidang_urusan_id_seq'::regclass);


--
-- Name: ref_jenis id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_jenis ALTER COLUMN id SET DEFAULT nextval('public.ref_jenis_id_seq'::regclass);


--
-- Name: ref_kegiatan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_kegiatan ALTER COLUMN id SET DEFAULT nextval('public.ref_kegiatan_id_seq'::regclass);


--
-- Name: ref_kelompok id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_kelompok ALTER COLUMN id SET DEFAULT nextval('public.ref_kelompok_id_seq'::regclass);


--
-- Name: ref_obyek id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_obyek ALTER COLUMN id SET DEFAULT nextval('public.ref_obyek_id_seq'::regclass);


--
-- Name: ref_pemilik id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_pemilik ALTER COLUMN id SET DEFAULT nextval('public.ref_pemilik_id_seq'::regclass);


--
-- Name: ref_program id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_program ALTER COLUMN id SET DEFAULT nextval('public.ref_program_id_seq'::regclass);


--
-- Name: ref_rinc_obyek id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_rinc_obyek ALTER COLUMN id SET DEFAULT nextval('public.ref_rinc_obyek_id_seq'::regclass);


--
-- Name: ref_riwayat id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_riwayat ALTER COLUMN id SET DEFAULT nextval('public.ref_riwayat_id_seq'::regclass);


--
-- Name: ref_sub_kegiatan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_sub_kegiatan ALTER COLUMN id SET DEFAULT nextval('public.ref_sub_kegiatan_id_seq'::regclass);


--
-- Name: ref_sub_rinc_obyek id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_sub_rinc_obyek ALTER COLUMN id SET DEFAULT nextval('public.ref_sub_rinc_obyek_id_seq'::regclass);


--
-- Name: ref_sub_sub_rinc_obyek id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_sub_sub_rinc_obyek ALTER COLUMN id SET DEFAULT nextval('public.ref_sub_sub_rinc_obyek_id_seq'::regclass);


--
-- Name: ref_urusan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_urusan ALTER COLUMN id SET DEFAULT nextval('public.ref_urusan_id_seq'::regclass);


--
-- Name: rekon_sipd id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rekon_sipd ALTER COLUMN id SET DEFAULT nextval('public.capital_reconciliations_id_seq'::regclass);


--
-- Name: riwayat_aset id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.riwayat_aset ALTER COLUMN id SET DEFAULT nextval('public.asset_histories_id_seq'::regclass);


--
-- Name: riwayat_sandi id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.riwayat_sandi ALTER COLUMN id SET DEFAULT nextval('public.password_histories_id_seq'::regclass);


--
-- Name: rkbmd id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rkbmd ALTER COLUMN id SET DEFAULT nextval('public.rkbmd_plans_id_seq'::regclass);


--
-- Name: role_group_users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_group_users ALTER COLUMN id SET DEFAULT nextval('public.role_group_users_id_seq'::regclass);


--
-- Name: ruangan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ruangan ALTER COLUMN id SET DEFAULT nextval('public.rooms_id_seq'::regclass);


--
-- Name: rumah_dinas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rumah_dinas ALTER COLUMN id SET DEFAULT nextval('public.rumah_dinas_id_seq'::regclass);


--
-- Name: saldo_akhir_tahun id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.saldo_akhir_tahun ALTER COLUMN id SET DEFAULT nextval('public.saldo_akhir_tahun_id_seq'::regclass);


--
-- Name: sensus_aset id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sensus_aset ALTER COLUMN id SET DEFAULT nextval('public.asset_censuses_id_seq'::regclass);


--
-- Name: sertifikat_tanah id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sertifikat_tanah ALTER COLUMN id SET DEFAULT nextval('public.land_certifications_id_seq'::regclass);


--
-- Name: sewa_pad id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sewa_pad ALTER COLUMN id SET DEFAULT nextval('public.sewa_pad_id_seq'::regclass);


--
-- Name: sk_admin_wil id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sk_admin_wil ALTER COLUMN id SET DEFAULT nextval('public.region_admin_decrees_id_seq'::regclass);


--
-- Name: sp2d_pengadaan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sp2d_pengadaan ALTER COLUMN id SET DEFAULT nextval('public.sp2d_pengadaan_id_seq'::regclass);


--
-- Name: surat_bmd id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.surat_bmd ALTER COLUMN id SET DEFAULT nextval('public.official_letters_id_seq'::regclass);


--
-- Name: tantangan_2fa id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tantangan_2fa ALTER COLUMN id SET DEFAULT nextval('public.two_factor_challenges_id_seq'::regclass);


--
-- Name: temuan_sensus id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.temuan_sensus ALTER COLUMN id SET DEFAULT nextval('public.inventory_findings_id_seq'::regclass);


--
-- Name: tgr_bmd id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tgr_bmd ALTER COLUMN id SET DEFAULT nextval('public.tgr_bmd_id_seq'::regclass);


--
-- Name: tiket_bantuan id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tiket_bantuan ALTER COLUMN id SET DEFAULT nextval('public.tiket_bantuan_id_seq'::regclass);


--
-- Name: token_api id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.token_api ALTER COLUMN id SET DEFAULT nextval('public.api_tokens_id_seq'::regclass);


--
-- Name: unit_kerja id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.unit_kerja ALTER COLUMN id SET DEFAULT nextval('public.work_units_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: verifikasi_dok id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verifikasi_dok ALTER COLUMN id SET DEFAULT nextval('public.document_verifications_id_seq'::regclass);


--
-- Name: alert_ops alert_ops_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alert_ops
    ADD CONSTRAINT alert_ops_pkey PRIMARY KEY (id);


--
-- Name: token_api api_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.token_api
    ADD CONSTRAINT api_tokens_pkey PRIMARY KEY (id);


--
-- Name: token_api api_tokens_token_hash_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.token_api
    ADD CONSTRAINT api_tokens_token_hash_unique UNIQUE (token_hash);


--
-- Name: kebijakan_kap asset_capitalization_policies_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kebijakan_kap
    ADD CONSTRAINT asset_capitalization_policies_pkey PRIMARY KEY (id);


--
-- Name: sensus_aset asset_censuses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sensus_aset
    ADD CONSTRAINT asset_censuses_pkey PRIMARY KEY (id);


--
-- Name: kode_barang asset_classifications_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kode_barang
    ADD CONSTRAINT asset_classifications_code_unique UNIQUE (code);


--
-- Name: kode_barang asset_classifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kode_barang
    ADD CONSTRAINT asset_classifications_pkey PRIMARY KEY (id);


--
-- Name: penyusutan asset_depreciations_asset_id_fiscal_year_semester_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penyusutan
    ADD CONSTRAINT asset_depreciations_asset_id_fiscal_year_semester_unique UNIQUE (asset_id, fiscal_year, semester);


--
-- Name: penyusutan asset_depreciations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penyusutan
    ADD CONSTRAINT asset_depreciations_pkey PRIMARY KEY (id);


--
-- Name: penghapusan asset_disposals_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penghapusan
    ADD CONSTRAINT asset_disposals_pkey PRIMARY KEY (id);


--
-- Name: riwayat_aset asset_histories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.riwayat_aset
    ADD CONSTRAINT asset_histories_pkey PRIMARY KEY (id);


--
-- Name: pemeliharaan asset_maintenances_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemeliharaan
    ADD CONSTRAINT asset_maintenances_pkey PRIMARY KEY (id);


--
-- Name: pemantauan asset_monitorings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemantauan
    ADD CONSTRAINT asset_monitorings_pkey PRIMARY KEY (id);


--
-- Name: dok_aset asset_ownership_documents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dok_aset
    ADD CONSTRAINT asset_ownership_documents_pkey PRIMARY KEY (id);


--
-- Name: pengingat_aset asset_reminders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengingat_aset
    ADD CONSTRAINT asset_reminders_pkey PRIMARY KEY (id);


--
-- Name: pemanfaatan asset_utilizations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemanfaatan
    ADD CONSTRAINT asset_utilizations_pkey PRIMARY KEY (id);


--
-- Name: arsip_aset assets_archived_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.arsip_aset
    ADD CONSTRAINT assets_archived_pkey PRIMARY KEY (id);


--
-- Name: aset assets_nibar_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aset
    ADD CONSTRAINT assets_nibar_unique UNIQUE (nibar);


--
-- Name: aset assets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aset
    ADD CONSTRAINT assets_pkey PRIMARY KEY (id);


--
-- Name: asuransi_bmd asuransi_bmd_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asuransi_bmd
    ADD CONSTRAINT asuransi_bmd_pkey PRIMARY KEY (id);


--
-- Name: log_audit_partisi audit_logs_partitioned_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_audit_partisi
    ADD CONSTRAINT audit_logs_partitioned_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: audit_logs_p_2025 audit_logs_p_2025_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs_p_2025
    ADD CONSTRAINT audit_logs_p_2025_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: audit_logs_p_2026 audit_logs_p_2026_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs_p_2026
    ADD CONSTRAINT audit_logs_p_2026_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: audit_logs_p_2027 audit_logs_p_2027_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs_p_2027
    ADD CONSTRAINT audit_logs_p_2027_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: audit_logs_p_default audit_logs_p_default_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs_p_default
    ADD CONSTRAINT audit_logs_p_default_pkey PRIMARY KEY (id, occurred_at);


--
-- Name: log_audit audit_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_audit
    ADD CONSTRAINT audit_logs_pkey PRIMARY KEY (id);


--
-- Name: backup_db backup_db_file_name_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.backup_db
    ADD CONSTRAINT backup_db_file_name_unique UNIQUE (file_name);


--
-- Name: backup_db backup_db_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.backup_db
    ADD CONSTRAINT backup_db_pkey PRIMARY KEY (id);


--
-- Name: backup_db backup_db_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.backup_db
    ADD CONSTRAINT backup_db_uuid_unique UNIQUE (uuid);


--
-- Name: pemusnahan bmd_destructions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemusnahan
    ADD CONSTRAINT bmd_destructions_pkey PRIMARY KEY (id);


--
-- Name: pengadaan bmd_procurements_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengadaan
    ADD CONSTRAINT bmd_procurements_pkey PRIMARY KEY (id);


--
-- Name: mutasi_bmd bmd_transfers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mutasi_bmd
    ADD CONSTRAINT bmd_transfers_pkey PRIMARY KEY (id);


--
-- Name: penggunaan bmd_usage_assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penggunaan
    ADD CONSTRAINT bmd_usage_assignments_pkey PRIMARY KEY (id);


--
-- Name: penilaian bmd_valuations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penilaian
    ADD CONSTRAINT bmd_valuations_pkey PRIMARY KEY (id);


--
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- Name: rekon_sipd capital_reconciliations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rekon_sipd
    ADD CONSTRAINT capital_reconciliations_pkey PRIMARY KEY (id);


--
-- Name: aturan_umur_kap capitalization_life_rules_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aturan_umur_kap
    ADD CONSTRAINT capitalization_life_rules_pkey PRIMARY KEY (id);


--
-- Name: izin_perangkat device_login_approvals_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.izin_perangkat
    ADD CONSTRAINT device_login_approvals_pkey PRIMARY KEY (id);


--
-- Name: izin_perangkat device_login_approvals_token_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.izin_perangkat
    ADD CONSTRAINT device_login_approvals_token_unique UNIQUE (token);


--
-- Name: kecamatan districts_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kecamatan
    ADD CONSTRAINT districts_code_unique UNIQUE (code);


--
-- Name: kecamatan districts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kecamatan
    ADD CONSTRAINT districts_pkey PRIMARY KEY (id);


--
-- Name: pinjam_dok document_loans_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pinjam_dok
    ADD CONSTRAINT document_loans_pkey PRIMARY KEY (id);


--
-- Name: verifikasi_dok document_verifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verifikasi_dok
    ADD CONSTRAINT document_verifications_pkey PRIMARY KEY (id);


--
-- Name: verifikasi_dok document_verifications_verification_hash_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verifikasi_dok
    ADD CONSTRAINT document_verifications_verification_hash_unique UNIQUE (verification_hash);


--
-- Name: dokumen_tte dokumen_tte_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dokumen_tte
    ADD CONSTRAINT dokumen_tte_pkey PRIMARY KEY (id);


--
-- Name: dokumen_tte dokumen_tte_signature_token_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dokumen_tte
    ADD CONSTRAINT dokumen_tte_signature_token_unique UNIQUE (signature_token);


--
-- Name: failed_jobs failed_jobs_job_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_job_id_unique UNIQUE (job_id);


--
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- Name: temuan_sensus inventory_findings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.temuan_sensus
    ADD CONSTRAINT inventory_findings_pkey PRIMARY KEY (id);


--
-- Name: persediaan inventory_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persediaan
    ADD CONSTRAINT inventory_items_pkey PRIMARY KEY (id);


--
-- Name: persediaan inventory_items_skpd_id_item_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persediaan
    ADD CONSTRAINT inventory_items_skpd_id_item_code_unique UNIQUE (skpd_id, item_code);


--
-- Name: mutasi_persediaan inventory_stock_movements_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mutasi_persediaan
    ADD CONSTRAINT inventory_stock_movements_pkey PRIMARY KEY (id);


--
-- Name: job_batch_jobs job_batch_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.job_batch_jobs
    ADD CONSTRAINT job_batch_jobs_pkey PRIMARY KEY (batch_id, job_id);


--
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- Name: jurnal_koreksi jurnal_koreksi_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jurnal_koreksi
    ADD CONSTRAINT jurnal_koreksi_pkey PRIMARY KEY (id);


--
-- Name: kib_a kib_a_tanah_asset_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_a
    ADD CONSTRAINT kib_a_tanah_asset_id_unique UNIQUE (asset_id);


--
-- Name: kib_a kib_a_tanah_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_a
    ADD CONSTRAINT kib_a_tanah_pkey PRIMARY KEY (id);


--
-- Name: kib_atb kib_atb_aset_tak_berwujud_asset_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_atb
    ADD CONSTRAINT kib_atb_aset_tak_berwujud_asset_id_unique UNIQUE (asset_id);


--
-- Name: kib_atb kib_atb_aset_tak_berwujud_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_atb
    ADD CONSTRAINT kib_atb_aset_tak_berwujud_pkey PRIMARY KEY (id);


--
-- Name: kib_b kib_b_peralatan_mesin_asset_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_b
    ADD CONSTRAINT kib_b_peralatan_mesin_asset_id_unique UNIQUE (asset_id);


--
-- Name: kib_b kib_b_peralatan_mesin_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_b
    ADD CONSTRAINT kib_b_peralatan_mesin_pkey PRIMARY KEY (id);


--
-- Name: kib_c kib_c_gedung_bangunan_asset_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_c
    ADD CONSTRAINT kib_c_gedung_bangunan_asset_id_unique UNIQUE (asset_id);


--
-- Name: kib_c kib_c_gedung_bangunan_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_c
    ADD CONSTRAINT kib_c_gedung_bangunan_pkey PRIMARY KEY (id);


--
-- Name: kib_d kib_d_jalan_irigasi_jaringan_asset_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_d
    ADD CONSTRAINT kib_d_jalan_irigasi_jaringan_asset_id_unique UNIQUE (asset_id);


--
-- Name: kib_d kib_d_jalan_irigasi_jaringan_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_d
    ADD CONSTRAINT kib_d_jalan_irigasi_jaringan_pkey PRIMARY KEY (id);


--
-- Name: kib_e kib_e_aset_tetap_lainnya_asset_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_e
    ADD CONSTRAINT kib_e_aset_tetap_lainnya_asset_id_unique UNIQUE (asset_id);


--
-- Name: kib_e kib_e_aset_tetap_lainnya_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_e
    ADD CONSTRAINT kib_e_aset_tetap_lainnya_pkey PRIMARY KEY (id);


--
-- Name: kib_f kib_f_kdp_asset_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_f
    ADD CONSTRAINT kib_f_kdp_asset_id_unique UNIQUE (asset_id);


--
-- Name: kib_f kib_f_kdp_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_f
    ADD CONSTRAINT kib_f_kdp_pkey PRIMARY KEY (id);


--
-- Name: sertifikat_tanah land_certifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sertifikat_tanah
    ADD CONSTRAINT land_certifications_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: lampiran_surat official_letter_assets_official_letter_id_asset_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lampiran_surat
    ADD CONSTRAINT official_letter_assets_official_letter_id_asset_id_unique UNIQUE (official_letter_id, asset_id);


--
-- Name: lampiran_surat official_letter_assets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lampiran_surat
    ADD CONSTRAINT official_letter_assets_pkey PRIMARY KEY (id);


--
-- Name: surat_bmd official_letters_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.surat_bmd
    ADD CONSTRAINT official_letters_pkey PRIMARY KEY (id);


--
-- Name: riwayat_sandi password_histories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.riwayat_sandi
    ADD CONSTRAINT password_histories_pkey PRIMARY KEY (id);


--
-- Name: konfig_notif pemda_notification_configs_pemda_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.konfig_notif
    ADD CONSTRAINT pemda_notification_configs_pemda_id_unique UNIQUE (pemda_id);


--
-- Name: konfig_notif pemda_notification_configs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.konfig_notif
    ADD CONSTRAINT pemda_notification_configs_pkey PRIMARY KEY (id);


--
-- Name: baca_notif pemda_notification_reads_notification_id_user_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.baca_notif
    ADD CONSTRAINT pemda_notification_reads_notification_id_user_id_unique UNIQUE (notification_id, user_id);


--
-- Name: baca_notif pemda_notification_reads_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.baca_notif
    ADD CONSTRAINT pemda_notification_reads_pkey PRIMARY KEY (id);


--
-- Name: notif_pemda pemda_notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notif_pemda
    ADD CONSTRAINT pemda_notifications_pkey PRIMARY KEY (id);


--
-- Name: profil_pemda pemda_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profil_pemda
    ADD CONSTRAINT pemda_profiles_pkey PRIMARY KEY (id);


--
-- Name: langganan_pemda pemda_subscriptions_license_key_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.langganan_pemda
    ADD CONSTRAINT pemda_subscriptions_license_key_unique UNIQUE (license_key);


--
-- Name: langganan_pemda pemda_subscriptions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.langganan_pemda
    ADD CONSTRAINT pemda_subscriptions_pkey PRIMARY KEY (id);


--
-- Name: pengaturan_ops pengaturan_ops_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengaturan_ops
    ADD CONSTRAINT pengaturan_ops_pkey PRIMARY KEY (id);


--
-- Name: permintaan_persediaan permintaan_persediaan_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permintaan_persediaan
    ADD CONSTRAINT permintaan_persediaan_pkey PRIMARY KEY (id);


--
-- Name: permintaan_persediaan permintaan_persediaan_request_number_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permintaan_persediaan
    ADD CONSTRAINT permintaan_persediaan_request_number_unique UNIQUE (request_number);


--
-- Name: pinjam_aset pinjam_aset_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pinjam_aset
    ADD CONSTRAINT pinjam_aset_pkey PRIMARY KEY (id);


--
-- Name: progres_kdp progres_kdp_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progres_kdp
    ADD CONSTRAINT progres_kdp_pkey PRIMARY KEY (id);


--
-- Name: provinsi provinces_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.provinsi
    ADD CONSTRAINT provinces_code_unique UNIQUE (code);


--
-- Name: provinsi provinces_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.provinsi
    ADD CONSTRAINT provinces_pkey PRIMARY KEY (id);


--
-- Name: psu_pengembang psu_pengembang_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.psu_pengembang
    ADD CONSTRAINT psu_pengembang_pkey PRIMARY KEY (id);


--
-- Name: ref_akun ref_akun_kd_akun_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_akun
    ADD CONSTRAINT ref_akun_kd_akun_unique UNIQUE (kd_akun);


--
-- Name: ref_akun ref_akun_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_akun
    ADD CONSTRAINT ref_akun_pkey PRIMARY KEY (id);


--
-- Name: ref_alasan ref_alasan_kd_alasan_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_alasan
    ADD CONSTRAINT ref_alasan_kd_alasan_unique UNIQUE (kd_alasan);


--
-- Name: ref_alasan ref_alasan_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_alasan
    ADD CONSTRAINT ref_alasan_pkey PRIMARY KEY (id);


--
-- Name: ref_bidang_urusan ref_bidang_urusan_kode_bidang_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_bidang_urusan
    ADD CONSTRAINT ref_bidang_urusan_kode_bidang_unique UNIQUE (kode_bidang);


--
-- Name: ref_bidang_urusan ref_bidang_urusan_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_bidang_urusan
    ADD CONSTRAINT ref_bidang_urusan_pkey PRIMARY KEY (id);


--
-- Name: ref_jenis ref_jenis_kode_gabungan_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_jenis
    ADD CONSTRAINT ref_jenis_kode_gabungan_unique UNIQUE (kode_gabungan);


--
-- Name: ref_jenis ref_jenis_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_jenis
    ADD CONSTRAINT ref_jenis_pkey PRIMARY KEY (id);


--
-- Name: ref_kegiatan ref_kegiatan_kode_kegiatan_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_kegiatan
    ADD CONSTRAINT ref_kegiatan_kode_kegiatan_unique UNIQUE (kode_kegiatan);


--
-- Name: ref_kegiatan ref_kegiatan_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_kegiatan
    ADD CONSTRAINT ref_kegiatan_pkey PRIMARY KEY (id);


--
-- Name: ref_kelompok ref_kelompok_kode_gabungan_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_kelompok
    ADD CONSTRAINT ref_kelompok_kode_gabungan_unique UNIQUE (kode_gabungan);


--
-- Name: ref_kelompok ref_kelompok_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_kelompok
    ADD CONSTRAINT ref_kelompok_pkey PRIMARY KEY (id);


--
-- Name: ref_obyek ref_obyek_kode_gabungan_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_obyek
    ADD CONSTRAINT ref_obyek_kode_gabungan_unique UNIQUE (kode_gabungan);


--
-- Name: ref_obyek ref_obyek_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_obyek
    ADD CONSTRAINT ref_obyek_pkey PRIMARY KEY (id);


--
-- Name: ref_pemilik ref_pemilik_kd_pemilik_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_pemilik
    ADD CONSTRAINT ref_pemilik_kd_pemilik_unique UNIQUE (kd_pemilik);


--
-- Name: ref_pemilik ref_pemilik_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_pemilik
    ADD CONSTRAINT ref_pemilik_pkey PRIMARY KEY (id);


--
-- Name: ref_program ref_program_kode_program_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_program
    ADD CONSTRAINT ref_program_kode_program_unique UNIQUE (kode_program);


--
-- Name: ref_program ref_program_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_program
    ADD CONSTRAINT ref_program_pkey PRIMARY KEY (id);


--
-- Name: ref_rinc_obyek ref_rinc_obyek_kode_gabungan_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_rinc_obyek
    ADD CONSTRAINT ref_rinc_obyek_kode_gabungan_unique UNIQUE (kode_gabungan);


--
-- Name: ref_rinc_obyek ref_rinc_obyek_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_rinc_obyek
    ADD CONSTRAINT ref_rinc_obyek_pkey PRIMARY KEY (id);


--
-- Name: ref_riwayat ref_riwayat_kd_riwayat_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_riwayat
    ADD CONSTRAINT ref_riwayat_kd_riwayat_unique UNIQUE (kd_riwayat);


--
-- Name: ref_riwayat ref_riwayat_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_riwayat
    ADD CONSTRAINT ref_riwayat_pkey PRIMARY KEY (id);


--
-- Name: ref_sub_kegiatan ref_sub_kegiatan_kode_sub_kegiatan_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_sub_kegiatan
    ADD CONSTRAINT ref_sub_kegiatan_kode_sub_kegiatan_unique UNIQUE (kode_sub_kegiatan);


--
-- Name: ref_sub_kegiatan ref_sub_kegiatan_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_sub_kegiatan
    ADD CONSTRAINT ref_sub_kegiatan_pkey PRIMARY KEY (id);


--
-- Name: ref_sub_rinc_obyek ref_sub_rinc_obyek_kode_gabungan_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_sub_rinc_obyek
    ADD CONSTRAINT ref_sub_rinc_obyek_kode_gabungan_unique UNIQUE (kode_gabungan);


--
-- Name: ref_sub_rinc_obyek ref_sub_rinc_obyek_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_sub_rinc_obyek
    ADD CONSTRAINT ref_sub_rinc_obyek_pkey PRIMARY KEY (id);


--
-- Name: ref_sub_sub_rinc_obyek ref_sub_sub_rinc_obyek_kode_gabungan_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_sub_sub_rinc_obyek
    ADD CONSTRAINT ref_sub_sub_rinc_obyek_kode_gabungan_unique UNIQUE (kode_gabungan);


--
-- Name: ref_sub_sub_rinc_obyek ref_sub_sub_rinc_obyek_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_sub_sub_rinc_obyek
    ADD CONSTRAINT ref_sub_sub_rinc_obyek_pkey PRIMARY KEY (id);


--
-- Name: ref_urusan ref_urusan_kode_urusan_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_urusan
    ADD CONSTRAINT ref_urusan_kode_urusan_unique UNIQUE (kode_urusan);


--
-- Name: ref_urusan ref_urusan_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_urusan
    ADD CONSTRAINT ref_urusan_pkey PRIMARY KEY (id);


--
-- Name: kab_kota regencies_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kab_kota
    ADD CONSTRAINT regencies_code_unique UNIQUE (code);


--
-- Name: kab_kota regencies_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kab_kota
    ADD CONSTRAINT regencies_pkey PRIMARY KEY (id);


--
-- Name: sk_admin_wil region_admin_decrees_decree_number_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sk_admin_wil
    ADD CONSTRAINT region_admin_decrees_decree_number_unique UNIQUE (decree_number);


--
-- Name: sk_admin_wil region_admin_decrees_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sk_admin_wil
    ADD CONSTRAINT region_admin_decrees_pkey PRIMARY KEY (id);


--
-- Name: arsip_wilayah region_code_archives_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.arsip_wilayah
    ADD CONSTRAINT region_code_archives_pkey PRIMARY KEY (id);


--
-- Name: rkbmd rkbmd_plans_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rkbmd
    ADD CONSTRAINT rkbmd_plans_pkey PRIMARY KEY (id);


--
-- Name: role_group_users role_group_users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_group_users
    ADD CONSTRAINT role_group_users_pkey PRIMARY KEY (id);


--
-- Name: role_group_users role_group_users_role_group_id_user_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_group_users
    ADD CONSTRAINT role_group_users_role_group_id_user_id_unique UNIQUE (role_group_id, user_id);


--
-- Name: grup_role role_groups_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grup_role
    ADD CONSTRAINT role_groups_code_unique UNIQUE (code);


--
-- Name: grup_role role_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grup_role
    ADD CONSTRAINT role_groups_pkey PRIMARY KEY (id);


--
-- Name: ruangan rooms_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ruangan
    ADD CONSTRAINT rooms_pkey PRIMARY KEY (id);


--
-- Name: ruangan rooms_skpd_id_room_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ruangan
    ADD CONSTRAINT rooms_skpd_id_room_code_unique UNIQUE (skpd_id, room_code);


--
-- Name: rumah_dinas rumah_dinas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rumah_dinas
    ADD CONSTRAINT rumah_dinas_pkey PRIMARY KEY (id);


--
-- Name: saldo_akhir_tahun saldo_akhir_tahun_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.saldo_akhir_tahun
    ADD CONSTRAINT saldo_akhir_tahun_pkey PRIMARY KEY (id);


--
-- Name: pengaturan_keamanan security_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengaturan_keamanan
    ADD CONSTRAINT security_settings_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sewa_pad sewa_pad_no_perjanjian_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sewa_pad
    ADD CONSTRAINT sewa_pad_no_perjanjian_unique UNIQUE (no_perjanjian);


--
-- Name: sewa_pad sewa_pad_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sewa_pad
    ADD CONSTRAINT sewa_pad_pkey PRIMARY KEY (id);


--
-- Name: log_sipd sipd_webhook_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_sipd
    ADD CONSTRAINT sipd_webhook_logs_pkey PRIMARY KEY (id);


--
-- Name: kunci_tahun skpd_year_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kunci_tahun
    ADD CONSTRAINT skpd_year_locks_pkey PRIMARY KEY (id);


--
-- Name: kunci_tahun skpd_year_locks_skpd_id_fiscal_year_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kunci_tahun
    ADD CONSTRAINT skpd_year_locks_skpd_id_fiscal_year_unique UNIQUE (skpd_id, fiscal_year);


--
-- Name: nama_opd_tahun skpd_year_names_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nama_opd_tahun
    ADD CONSTRAINT skpd_year_names_pkey PRIMARY KEY (id);


--
-- Name: opd skpds_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.opd
    ADD CONSTRAINT skpds_pkey PRIMARY KEY (id);


--
-- Name: sp2d_pengadaan sp2d_pengadaan_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sp2d_pengadaan
    ADD CONSTRAINT sp2d_pengadaan_pkey PRIMARY KEY (id);


--
-- Name: tgr_bmd tgr_bmd_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tgr_bmd
    ADD CONSTRAINT tgr_bmd_pkey PRIMARY KEY (id);


--
-- Name: tiket_bantuan tiket_bantuan_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tiket_bantuan
    ADD CONSTRAINT tiket_bantuan_pkey PRIMARY KEY (id);


--
-- Name: tiket_bantuan tiket_bantuan_ticket_number_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tiket_bantuan
    ADD CONSTRAINT tiket_bantuan_ticket_number_unique UNIQUE (ticket_number);


--
-- Name: tantangan_2fa two_factor_challenges_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tantangan_2fa
    ADD CONSTRAINT two_factor_challenges_pkey PRIMARY KEY (id);


--
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_provider_provider_id_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_provider_provider_id_unique UNIQUE (provider, provider_id);


--
-- Name: minat_idle utilization_inquiries_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.minat_idle
    ADD CONSTRAINT utilization_inquiries_pkey PRIMARY KEY (id);


--
-- Name: penugasan_kend vehicle_custodies_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penugasan_kend
    ADD CONSTRAINT vehicle_custodies_pkey PRIMARY KEY (id);


--
-- Name: desa_kel villages_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.desa_kel
    ADD CONSTRAINT villages_code_unique UNIQUE (code);


--
-- Name: desa_kel villages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.desa_kel
    ADD CONSTRAINT villages_pkey PRIMARY KEY (id);


--
-- Name: unit_kerja work_units_code_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.unit_kerja
    ADD CONSTRAINT work_units_code_unique UNIQUE (code);


--
-- Name: unit_kerja work_units_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.unit_kerja
    ADD CONSTRAINT work_units_pkey PRIMARY KEY (id);


--
-- Name: alert_ops_is_resolved_severity_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX alert_ops_is_resolved_severity_index ON public.alert_ops USING btree (is_resolved, severity);


--
-- Name: api_tokens_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX api_tokens_pemda_id_index ON public.token_api USING btree (pemda_id);


--
-- Name: aset_lain_lain_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX aset_lain_lain_idx ON public.aset USING btree (pemda_id, is_aset_lain_lain);


--
-- Name: aset_pemda_simda_uniq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX aset_pemda_simda_uniq ON public.aset USING btree (COALESCE(pemda_id, (0)::bigint), id_pemda_simda) WHERE (id_pemda_simda IS NOT NULL);


--
-- Name: asset_capitalization_policies_classification_code_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_capitalization_policies_classification_code_index ON public.kebijakan_kap USING btree (classification_code);


--
-- Name: asset_capitalization_policies_is_active_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_capitalization_policies_is_active_index ON public.kebijakan_kap USING btree (is_active);


--
-- Name: asset_capitalization_policies_kib_type_effective_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_capitalization_policies_kib_type_effective_year_index ON public.kebijakan_kap USING btree (kib_type, effective_year);


--
-- Name: asset_capitalization_policies_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_capitalization_policies_pemda_id_index ON public.kebijakan_kap USING btree (pemda_id);


--
-- Name: asset_censuses_finding_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_censuses_finding_status_index ON public.sensus_aset USING btree (finding_status);


--
-- Name: asset_censuses_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_censuses_pemda_id_index ON public.sensus_aset USING btree (pemda_id);


--
-- Name: asset_censuses_skpd_id_census_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_censuses_skpd_id_census_year_index ON public.sensus_aset USING btree (skpd_id, census_year);


--
-- Name: asset_classifications_kib_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_classifications_kib_type_index ON public.kode_barang USING btree (kib_type);


--
-- Name: asset_classifications_level_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_classifications_level_index ON public.kode_barang USING btree (level);


--
-- Name: asset_classifications_parent_code_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_classifications_parent_code_index ON public.kode_barang USING btree (parent_code);


--
-- Name: asset_depreciations_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_depreciations_pemda_id_index ON public.penyusutan USING btree (pemda_id);


--
-- Name: asset_depreciations_skpd_id_fiscal_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_depreciations_skpd_id_fiscal_year_index ON public.penyusutan USING btree (skpd_id, fiscal_year);


--
-- Name: asset_disposals_action_category_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_disposals_action_category_index ON public.penghapusan USING btree (action_category);


--
-- Name: asset_disposals_asset_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_disposals_asset_id_index ON public.penghapusan USING btree (asset_id);


--
-- Name: asset_disposals_disposal_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_disposals_disposal_type_index ON public.penghapusan USING btree (disposal_type);


--
-- Name: asset_disposals_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_disposals_pemda_id_index ON public.penghapusan USING btree (pemda_id);


--
-- Name: asset_disposals_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_disposals_skpd_id_index ON public.penghapusan USING btree (skpd_id);


--
-- Name: asset_disposals_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_disposals_status_index ON public.penghapusan USING btree (status);


--
-- Name: asset_histories_asset_id_occurred_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_histories_asset_id_occurred_at_index ON public.riwayat_aset USING btree (asset_id, occurred_at);


--
-- Name: asset_histories_asset_nibar_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_histories_asset_nibar_index ON public.riwayat_aset USING btree (asset_nibar);


--
-- Name: asset_histories_event_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_histories_event_type_index ON public.riwayat_aset USING btree (event_type);


--
-- Name: asset_histories_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_histories_pemda_id_index ON public.riwayat_aset USING btree (pemda_id);


--
-- Name: asset_maintenances_asset_id_maintenance_date_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_maintenances_asset_id_maintenance_date_index ON public.pemeliharaan USING btree (asset_id, maintenance_date);


--
-- Name: asset_maintenances_pemda_id_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_maintenances_pemda_id_skpd_id_index ON public.pemeliharaan USING btree (pemda_id, skpd_id);


--
-- Name: asset_monitorings_fiscal_year_activity_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_monitorings_fiscal_year_activity_type_index ON public.pemantauan USING btree (fiscal_year, activity_type);


--
-- Name: asset_monitorings_follow_up_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_monitorings_follow_up_status_index ON public.pemantauan USING btree (follow_up_status);


--
-- Name: asset_monitorings_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_monitorings_pemda_id_index ON public.pemantauan USING btree (pemda_id);


--
-- Name: asset_monitorings_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_monitorings_skpd_id_index ON public.pemantauan USING btree (skpd_id);


--
-- Name: asset_ownership_documents_asset_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_ownership_documents_asset_id_index ON public.dok_aset USING btree (asset_id);


--
-- Name: asset_ownership_documents_doc_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_ownership_documents_doc_type_index ON public.dok_aset USING btree (doc_type);


--
-- Name: asset_ownership_documents_is_on_loan_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_ownership_documents_is_on_loan_index ON public.dok_aset USING btree (is_on_loan);


--
-- Name: asset_ownership_documents_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_ownership_documents_pemda_id_index ON public.dok_aset USING btree (pemda_id);


--
-- Name: asset_reminders_due_date_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_reminders_due_date_index ON public.pengingat_aset USING btree (due_date);


--
-- Name: asset_reminders_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_reminders_pemda_id_index ON public.pengingat_aset USING btree (pemda_id);


--
-- Name: asset_reminders_reminder_type_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_reminders_reminder_type_status_index ON public.pengingat_aset USING btree (reminder_type, status);


--
-- Name: asset_utilizations_asset_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_utilizations_asset_id_index ON public.pemanfaatan USING btree (asset_id);


--
-- Name: asset_utilizations_has_approval_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_utilizations_has_approval_index ON public.pemanfaatan USING btree (has_approval);


--
-- Name: asset_utilizations_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_utilizations_pemda_id_index ON public.pemanfaatan USING btree (pemda_id);


--
-- Name: asset_utilizations_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_utilizations_skpd_id_index ON public.pemanfaatan USING btree (skpd_id);


--
-- Name: asset_utilizations_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_utilizations_status_index ON public.pemanfaatan USING btree (status);


--
-- Name: asset_utilizations_utilization_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asset_utilizations_utilization_type_index ON public.pemanfaatan USING btree (utilization_type);


--
-- Name: assets_acquisition_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_acquisition_year_index ON public.aset USING btree (acquisition_year);


--
-- Name: assets_archived_archived_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_archived_archived_at_index ON public.arsip_aset USING btree (archived_at);


--
-- Name: assets_archived_nibar_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_archived_nibar_index ON public.arsip_aset USING btree (nibar);


--
-- Name: assets_archived_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_archived_pemda_id_index ON public.arsip_aset USING btree (pemda_id);


--
-- Name: assets_archived_skpd_id_acquisition_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_archived_skpd_id_acquisition_year_index ON public.arsip_aset USING btree (skpd_id, acquisition_year);


--
-- Name: assets_asset_code_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_asset_code_index ON public.aset USING btree (asset_code);


--
-- Name: assets_condition_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_condition_index ON public.aset USING btree (condition);


--
-- Name: assets_is_intracomptable_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_is_intracomptable_index ON public.aset USING btree (is_intracomptable);


--
-- Name: assets_kib_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_kib_type_index ON public.aset USING btree (kib_type);


--
-- Name: assets_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_pemda_id_index ON public.aset USING btree (pemda_id);


--
-- Name: assets_room_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_room_id_index ON public.aset USING btree (room_id);


--
-- Name: assets_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_skpd_id_index ON public.aset USING btree (skpd_id);


--
-- Name: assets_usage_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_usage_status_index ON public.aset USING btree (usage_status);


--
-- Name: assets_work_unit_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX assets_work_unit_id_index ON public.aset USING btree (work_unit_id);


--
-- Name: asuransi_bmd_pemda_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX asuransi_bmd_pemda_id_status_index ON public.asuransi_bmd USING btree (pemda_id, status);


--
-- Name: aturan_umur_kap_prefix_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX aturan_umur_kap_prefix_idx ON public.aturan_umur_kap USING btree (asset_code_prefix, kib_type);


--
-- Name: audit_logs_entity_type_entity_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX audit_logs_entity_type_entity_id_index ON public.log_audit USING btree (entity_type, entity_id);


--
-- Name: audit_logs_module_action_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX audit_logs_module_action_index ON public.log_audit USING btree (module, action);


--
-- Name: audit_logs_occurred_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX audit_logs_occurred_at_index ON public.log_audit USING btree (occurred_at);


--
-- Name: audit_logs_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX audit_logs_pemda_id_index ON public.log_audit USING btree (pemda_id);


--
-- Name: audit_logs_record_hash_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX audit_logs_record_hash_index ON public.log_audit USING btree (record_hash);


--
-- Name: audit_logs_user_id_occurred_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX audit_logs_user_id_occurred_at_index ON public.log_audit USING btree (user_id, occurred_at);


--
-- Name: backup_db_status_created_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX backup_db_status_created_at_index ON public.backup_db USING btree (status, created_at);


--
-- Name: bmd_destructions_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_destructions_pemda_id_index ON public.pemusnahan USING btree (pemda_id);


--
-- Name: bmd_destructions_posting_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_destructions_posting_status_index ON public.pemusnahan USING btree (posting_status);


--
-- Name: bmd_destructions_skpd_id_fiscal_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_destructions_skpd_id_fiscal_year_index ON public.pemusnahan USING btree (skpd_id, fiscal_year);


--
-- Name: bmd_procurements_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_procurements_pemda_id_index ON public.pengadaan USING btree (pemda_id);


--
-- Name: bmd_procurements_posting_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_procurements_posting_status_index ON public.pengadaan USING btree (posting_status);


--
-- Name: bmd_procurements_skpd_id_fiscal_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_procurements_skpd_id_fiscal_year_index ON public.pengadaan USING btree (skpd_id, fiscal_year);


--
-- Name: bmd_transfers_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_transfers_pemda_id_index ON public.mutasi_bmd USING btree (pemda_id);


--
-- Name: bmd_transfers_posting_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_transfers_posting_status_index ON public.mutasi_bmd USING btree (posting_status);


--
-- Name: bmd_transfers_skpd_id_fiscal_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_transfers_skpd_id_fiscal_year_index ON public.mutasi_bmd USING btree (skpd_id, fiscal_year);


--
-- Name: bmd_usage_assignments_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_usage_assignments_pemda_id_index ON public.penggunaan USING btree (pemda_id);


--
-- Name: bmd_usage_assignments_posting_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_usage_assignments_posting_status_index ON public.penggunaan USING btree (posting_status);


--
-- Name: bmd_usage_assignments_skpd_id_fiscal_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_usage_assignments_skpd_id_fiscal_year_index ON public.penggunaan USING btree (skpd_id, fiscal_year);


--
-- Name: bmd_valuations_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_valuations_pemda_id_index ON public.penilaian USING btree (pemda_id);


--
-- Name: bmd_valuations_posting_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_valuations_posting_status_index ON public.penilaian USING btree (posting_status);


--
-- Name: bmd_valuations_skpd_id_fiscal_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bmd_valuations_skpd_id_fiscal_year_index ON public.penilaian USING btree (skpd_id, fiscal_year);


--
-- Name: cache_expiration_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX cache_expiration_index ON public.cache USING btree (expiration);


--
-- Name: cache_locks_expiration_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX cache_locks_expiration_index ON public.cache_locks USING btree (expiration);


--
-- Name: capital_reconciliations_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX capital_reconciliations_pemda_id_index ON public.rekon_sipd USING btree (pemda_id);


--
-- Name: capital_reconciliations_skpd_id_fiscal_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX capital_reconciliations_skpd_id_fiscal_year_index ON public.rekon_sipd USING btree (skpd_id, fiscal_year);


--
-- Name: capital_reconciliations_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX capital_reconciliations_status_index ON public.rekon_sipd USING btree (status);


--
-- Name: capitalization_life_rules_pemda_id_kib_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX capitalization_life_rules_pemda_id_kib_type_index ON public.aturan_umur_kap USING btree (pemda_id, kib_type);


--
-- Name: device_login_approvals_user_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX device_login_approvals_user_id_status_index ON public.izin_perangkat USING btree (user_id, status);


--
-- Name: districts_is_active_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX districts_is_active_index ON public.kecamatan USING btree (is_active);


--
-- Name: districts_name_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX districts_name_index ON public.kecamatan USING btree (name);


--
-- Name: districts_regency_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX districts_regency_id_index ON public.kecamatan USING btree (regency_id);


--
-- Name: document_loans_approval_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX document_loans_approval_status_index ON public.pinjam_dok USING btree (approval_status);


--
-- Name: document_loans_document_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX document_loans_document_id_index ON public.pinjam_dok USING btree (document_id);


--
-- Name: document_loans_due_date_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX document_loans_due_date_index ON public.pinjam_dok USING btree (due_date);


--
-- Name: document_loans_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX document_loans_skpd_id_index ON public.pinjam_dok USING btree (skpd_id);


--
-- Name: document_verifications_pemda_id_document_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX document_verifications_pemda_id_document_type_index ON public.verifikasi_dok USING btree (pemda_id, document_type);


--
-- Name: dokumen_tte_pemda_id_source_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX dokumen_tte_pemda_id_source_type_index ON public.dokumen_tte USING btree (pemda_id, source_type);


--
-- Name: failed_jobs_connection_queue_failed_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX failed_jobs_connection_queue_failed_at_index ON public.failed_jobs USING btree (connection, queue, failed_at);


--
-- Name: idx_aset_classification_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_aset_classification_id ON public.aset USING btree (classification_id);


--
-- Name: idx_aset_code_prefix; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_aset_code_prefix ON public.aset USING btree (pemda_id, asset_code varchar_pattern_ops);


--
-- Name: idx_aset_no_sp2d; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_aset_no_sp2d ON public.aset USING btree (no_sp2d) WHERE (no_sp2d IS NOT NULL);


--
-- Name: idx_aset_tenant_kib_intra_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_aset_tenant_kib_intra_active ON public.aset USING btree (pemda_id, kib_type, is_intracomptable) WHERE (is_aset_lain_lain = false);


--
-- Name: idx_aset_tenant_skpd_kib_year; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_aset_tenant_skpd_kib_year ON public.aset USING btree (pemda_id, skpd_id, kib_type, acquisition_year);


--
-- Name: idx_aset_tenant_skpd_room; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_aset_tenant_skpd_room ON public.aset USING btree (pemda_id, skpd_id, room_id) WHERE (room_id IS NOT NULL);


--
-- Name: idx_aset_wilayah; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_aset_wilayah ON public.aset USING btree (province_id, regency_id, district_id, village_id);


--
-- Name: idx_assets_active_condition; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_assets_active_condition ON public.aset USING btree (skpd_id, kib_type) WHERE ((condition)::text <> 'rusak_berat'::text);


--
-- Name: idx_assets_name_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_assets_name_trgm ON public.aset USING gin (name public.gin_trgm_ops);


--
-- Name: idx_assets_nibar_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_assets_nibar_trgm ON public.aset USING gin (nibar public.gin_trgm_ops);


--
-- Name: idx_assets_opd_kib_year_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_assets_opd_kib_year_id ON public.aset USING btree (skpd_id, kib_type, acquisition_year, id DESC);


--
-- Name: idx_assets_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_assets_uuid ON public.aset USING btree (uuid);


--
-- Name: idx_backup_db_status_created; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_backup_db_status_created ON public.backup_db USING btree (status, created_at DESC);


--
-- Name: idx_bmd_opd_kib_summaries_pk; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_bmd_opd_kib_summaries_pk ON public.rekap_opd_kib USING btree (skpd_id, kib_type, acquisition_year);


--
-- Name: idx_destructions_pending_posting; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_destructions_pending_posting ON public.pemusnahan USING btree (skpd_id, fiscal_year) WHERE ((posting_status)::text <> 'posted'::text);


--
-- Name: idx_dokumen_tte_source; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dokumen_tte_source ON public.dokumen_tte USING btree (source_type, source_id);


--
-- Name: idx_jurnal_koreksi_tenant_skpd_year; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_jurnal_koreksi_tenant_skpd_year ON public.jurnal_koreksi USING btree (pemda_id, skpd_id, tahun_perolehan, status);


--
-- Name: idx_kib_a_sertifikat; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_kib_a_sertifikat ON public.kib_a USING btree (nomor_sertifikat) WHERE (nomor_sertifikat IS NOT NULL);


--
-- Name: idx_log_audit_tenant_created; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_log_audit_tenant_created ON public.log_audit USING btree (pemda_id, created_at DESC);


--
-- Name: idx_official_letters_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_official_letters_uuid ON public.surat_bmd USING btree (uuid);


--
-- Name: idx_opd_pemda_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_opd_pemda_active ON public.opd USING btree (pemda_id, is_active);


--
-- Name: idx_opd_urusan_bidang; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_opd_urusan_bidang ON public.opd USING btree (urusan_id, bidang_urusan_id);


--
-- Name: idx_pemda_profiles_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_pemda_profiles_uuid ON public.profil_pemda USING btree (uuid);


--
-- Name: idx_pengadaan_sub_kegiatan_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pengadaan_sub_kegiatan_id ON public.pengadaan USING btree (sub_kegiatan_id) WHERE (sub_kegiatan_id IS NOT NULL);


--
-- Name: idx_pengadaan_tenant_skpd_year_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pengadaan_tenant_skpd_year_status ON public.pengadaan USING btree (pemda_id, skpd_id, fiscal_year, posting_status);


--
-- Name: idx_penyusutan_tenant_year_sem_skpd; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_penyusutan_tenant_year_sem_skpd ON public.penyusutan USING btree (pemda_id, fiscal_year, semester, skpd_id);


--
-- Name: idx_pinjam_aset_overlap_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pinjam_aset_overlap_active ON public.pinjam_aset USING btree (asset_id, tgl_mulai, tgl_selesai) WHERE ((status)::text = ANY ((ARRAY['pending'::character varying, 'disetujui'::character varying, 'dipinjam'::character varying])::text[]));


--
-- Name: idx_procurements_pending_posting; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_procurements_pending_posting ON public.pengadaan USING btree (skpd_id, fiscal_year) WHERE ((posting_status)::text <> 'posted'::text);


--
-- Name: idx_ref_bidang_urusan_urusan_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ref_bidang_urusan_urusan_id ON public.ref_bidang_urusan USING btree (urusan_id);


--
-- Name: idx_ref_kegiatan_program_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ref_kegiatan_program_id ON public.ref_kegiatan USING btree (program_id);


--
-- Name: idx_ref_program_bidang_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ref_program_bidang_id ON public.ref_program USING btree (bidang_urusan_id);


--
-- Name: idx_ref_sub_kegiatan_kegiatan_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ref_sub_kegiatan_kegiatan_id ON public.ref_sub_kegiatan USING btree (kegiatan_id);


--
-- Name: idx_riwayat_aset_tenant_asset_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_riwayat_aset_tenant_asset_time ON public.riwayat_aset USING btree (pemda_id, asset_id, occurred_at DESC);


--
-- Name: idx_rkbmd_pending_posting; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rkbmd_pending_posting ON public.rkbmd USING btree (skpd_id, fiscal_year) WHERE ((posting_status)::text <> 'posted'::text);


--
-- Name: idx_rkbmd_sub_kegiatan_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rkbmd_sub_kegiatan_id ON public.rkbmd USING btree (sub_kegiatan_id) WHERE (sub_kegiatan_id IS NOT NULL);


--
-- Name: idx_rkbmd_tenant_skpd_year_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_rkbmd_tenant_skpd_year_status ON public.rkbmd USING btree (pemda_id, skpd_id, fiscal_year, posting_status);


--
-- Name: idx_rooms_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_rooms_uuid ON public.ruangan USING btree (uuid);


--
-- Name: idx_saldo_akhir_tenant_year_skpd_kib; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_saldo_akhir_tenant_year_skpd_kib ON public.saldo_akhir_tahun USING btree (pemda_id, fiscal_year, skpd_id, kib_type);


--
-- Name: idx_sewa_pad_asset_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_sewa_pad_asset_status ON public.sewa_pad USING btree (asset_id, status_setor_pad);


--
-- Name: idx_skpds_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_skpds_uuid ON public.opd USING btree (uuid);


--
-- Name: idx_sp2d_pengadaan_pemda_tgl; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_sp2d_pengadaan_pemda_tgl ON public.sp2d_pengadaan USING btree (pemda_id, tgl_sp2d);


--
-- Name: idx_tiket_bantuan_tenant_created; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_tiket_bantuan_tenant_created ON public.tiket_bantuan USING btree (pemda_id, status, created_at DESC);


--
-- Name: idx_transfers_pending_posting; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transfers_pending_posting ON public.mutasi_bmd USING btree (skpd_id, fiscal_year) WHERE ((posting_status)::text <> 'posted'::text);


--
-- Name: idx_usages_pending_posting; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_usages_pending_posting ON public.penggunaan USING btree (skpd_id, fiscal_year) WHERE ((posting_status)::text <> 'posted'::text);


--
-- Name: idx_valuations_pending_posting; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_valuations_pending_posting ON public.penilaian USING btree (skpd_id, fiscal_year) WHERE ((posting_status)::text <> 'posted'::text);


--
-- Name: inventory_findings_pemda_id_posting_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX inventory_findings_pemda_id_posting_status_index ON public.temuan_sensus USING btree (pemda_id, posting_status);


--
-- Name: inventory_items_pemda_id_category_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX inventory_items_pemda_id_category_index ON public.persediaan USING btree (pemda_id, category);


--
-- Name: inventory_stock_movements_inventory_item_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX inventory_stock_movements_inventory_item_id_index ON public.mutasi_persediaan USING btree (inventory_item_id);


--
-- Name: jobs_queue_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX jobs_queue_id_index ON public.jobs USING btree (queue, id);


--
-- Name: jurnal_koreksi_pemda_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX jurnal_koreksi_pemda_id_status_index ON public.jurnal_koreksi USING btree (pemda_id, status);


--
-- Name: kib_a_tanah_tahun_perolehan_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX kib_a_tanah_tahun_perolehan_index ON public.kib_a USING btree (tahun_perolehan);


--
-- Name: kib_atb_aset_tak_berwujud_tahun_perolehan_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX kib_atb_aset_tak_berwujud_tahun_perolehan_index ON public.kib_atb USING btree (tahun_perolehan);


--
-- Name: kib_b_peralatan_mesin_nomor_bpkb_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX kib_b_peralatan_mesin_nomor_bpkb_index ON public.kib_b USING btree (nomor_bpkb);


--
-- Name: kib_b_peralatan_mesin_nomor_polisi_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX kib_b_peralatan_mesin_nomor_polisi_index ON public.kib_b USING btree (nomor_polisi);


--
-- Name: kib_b_peralatan_mesin_tahun_perolehan_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX kib_b_peralatan_mesin_tahun_perolehan_index ON public.kib_b USING btree (tahun_perolehan);


--
-- Name: kib_c_gedung_bangunan_tahun_perolehan_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX kib_c_gedung_bangunan_tahun_perolehan_index ON public.kib_c USING btree (tahun_perolehan);


--
-- Name: kib_c_tanah_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX kib_c_tanah_idx ON public.kib_c USING btree (tanah_asset_id);


--
-- Name: kib_d_jalan_irigasi_jaringan_tahun_perolehan_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX kib_d_jalan_irigasi_jaringan_tahun_perolehan_index ON public.kib_d USING btree (tahun_perolehan);


--
-- Name: kib_d_tanah_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX kib_d_tanah_idx ON public.kib_d USING btree (tanah_asset_id);


--
-- Name: kib_e_aset_tetap_lainnya_tahun_perolehan_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX kib_e_aset_tetap_lainnya_tahun_perolehan_index ON public.kib_e USING btree (tahun_perolehan);


--
-- Name: kib_f_kdp_tahun_perolehan_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX kib_f_kdp_tahun_perolehan_index ON public.kib_f USING btree (tahun_perolehan);


--
-- Name: land_certifications_dispute_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX land_certifications_dispute_status_index ON public.sertifikat_tanah USING btree (dispute_status);


--
-- Name: land_certifications_pemda_id_stage_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX land_certifications_pemda_id_stage_index ON public.sertifikat_tanah USING btree (pemda_id, stage);


--
-- Name: official_letter_assets_asset_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX official_letter_assets_asset_id_index ON public.lampiran_surat USING btree (asset_id);


--
-- Name: official_letters_letter_number_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX official_letters_letter_number_index ON public.surat_bmd USING btree (letter_number);


--
-- Name: official_letters_pemda_id_letter_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX official_letters_pemda_id_letter_type_index ON public.surat_bmd USING btree (pemda_id, letter_type);


--
-- Name: opd_pemda_code_uniq; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX opd_pemda_code_uniq ON public.opd USING btree (COALESCE(pemda_id, (0)::bigint), code);


--
-- Name: opd_pemda_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX opd_pemda_id_idx ON public.opd USING btree (pemda_id, id);


--
-- Name: password_histories_user_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX password_histories_user_id_index ON public.riwayat_sandi USING btree (user_id);


--
-- Name: pemda_notifications_pemda_id_target_scope_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX pemda_notifications_pemda_id_target_scope_index ON public.notif_pemda USING btree (pemda_id, target_scope);


--
-- Name: pemda_subscriptions_expires_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX pemda_subscriptions_expires_at_index ON public.langganan_pemda USING btree (expires_at);


--
-- Name: pemda_subscriptions_subscription_year_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX pemda_subscriptions_subscription_year_status_index ON public.langganan_pemda USING btree (subscription_year, status);


--
-- Name: permintaan_persediaan_inventory_item_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX permintaan_persediaan_inventory_item_id_index ON public.permintaan_persediaan USING btree (inventory_item_id);


--
-- Name: permintaan_persediaan_pemda_id_skpd_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX permintaan_persediaan_pemda_id_skpd_id_status_index ON public.permintaan_persediaan USING btree (pemda_id, skpd_id, status);


--
-- Name: pinjam_aset_asset_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX pinjam_aset_asset_id_status_index ON public.pinjam_aset USING btree (asset_id, status);


--
-- Name: pinjam_aset_pemda_id_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX pinjam_aset_pemda_id_skpd_id_index ON public.pinjam_aset USING btree (pemda_id, skpd_id);


--
-- Name: progres_kdp_pemda_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX progres_kdp_pemda_id_status_index ON public.progres_kdp USING btree (pemda_id, status);


--
-- Name: provinces_is_active_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX provinces_is_active_index ON public.provinsi USING btree (is_active);


--
-- Name: provinces_name_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX provinces_name_index ON public.provinsi USING btree (name);


--
-- Name: psu_pengembang_pemda_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX psu_pengembang_pemda_id_status_index ON public.psu_pengembang USING btree (pemda_id, status);


--
-- Name: ref_bidang_urusan_urusan_id_kode_bidang_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ref_bidang_urusan_urusan_id_kode_bidang_index ON public.ref_bidang_urusan USING btree (urusan_id, kode_bidang);


--
-- Name: ref_jenis_kd_akun_kd_kelompok_kd_jenis_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ref_jenis_kd_akun_kd_kelompok_kd_jenis_index ON public.ref_jenis USING btree (kd_akun, kd_kelompok, kd_jenis);


--
-- Name: ref_kegiatan_program_id_kode_kegiatan_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ref_kegiatan_program_id_kode_kegiatan_index ON public.ref_kegiatan USING btree (program_id, kode_kegiatan);


--
-- Name: ref_kelompok_kd_akun_kd_kelompok_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ref_kelompok_kd_akun_kd_kelompok_index ON public.ref_kelompok USING btree (kd_akun, kd_kelompok);


--
-- Name: ref_obyek_kd_akun_kd_kelompok_kd_jenis_kd_obyek_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ref_obyek_kd_akun_kd_kelompok_kd_jenis_kd_obyek_index ON public.ref_obyek USING btree (kd_akun, kd_kelompok, kd_jenis, kd_obyek);


--
-- Name: ref_program_bidang_urusan_id_kode_program_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ref_program_bidang_urusan_id_kode_program_index ON public.ref_program USING btree (bidang_urusan_id, kode_program);


--
-- Name: ref_rinc_obyek_kd_akun_kd_kelompok_kd_jenis_kd_obyek_kd_rinc_ob; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ref_rinc_obyek_kd_akun_kd_kelompok_kd_jenis_kd_obyek_kd_rinc_ob ON public.ref_rinc_obyek USING btree (kd_akun, kd_kelompok, kd_jenis, kd_obyek, kd_rinc_obyek);


--
-- Name: ref_sub_kegiatan_kegiatan_id_kode_sub_kegiatan_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ref_sub_kegiatan_kegiatan_id_kode_sub_kegiatan_index ON public.ref_sub_kegiatan USING btree (kegiatan_id, kode_sub_kegiatan);


--
-- Name: ref_sub_rinc_obyek_kd_akun_kd_kelompok_kd_jenis_kd_obyek_kd_rin; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ref_sub_rinc_obyek_kd_akun_kd_kelompok_kd_jenis_kd_obyek_kd_rin ON public.ref_sub_rinc_obyek USING btree (kd_akun, kd_kelompok, kd_jenis, kd_obyek, kd_rinc_obyek, kd_sub_rinc_obyek);


--
-- Name: ref_sub_sub_rinc_obyek_kode_gabungan_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ref_sub_sub_rinc_obyek_kode_gabungan_index ON public.ref_sub_sub_rinc_obyek USING btree (kode_gabungan);


--
-- Name: regencies_is_active_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX regencies_is_active_index ON public.kab_kota USING btree (is_active);


--
-- Name: regencies_name_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX regencies_name_index ON public.kab_kota USING btree (name);


--
-- Name: regencies_province_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX regencies_province_id_index ON public.kab_kota USING btree (province_id);


--
-- Name: region_admin_decrees_province_id_regency_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX region_admin_decrees_province_id_regency_id_index ON public.sk_admin_wil USING btree (province_id, regency_id);


--
-- Name: region_admin_decrees_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX region_admin_decrees_status_index ON public.sk_admin_wil USING btree (status);


--
-- Name: region_admin_decrees_user_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX region_admin_decrees_user_id_index ON public.sk_admin_wil USING btree (user_id);


--
-- Name: region_admin_decrees_valid_from_valid_until_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX region_admin_decrees_valid_from_valid_until_index ON public.sk_admin_wil USING btree (valid_from, valid_until);


--
-- Name: region_code_archives_change_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX region_code_archives_change_type_index ON public.arsip_wilayah USING btree (change_type);


--
-- Name: region_code_archives_new_code_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX region_code_archives_new_code_index ON public.arsip_wilayah USING btree (new_code);


--
-- Name: region_code_archives_old_code_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX region_code_archives_old_code_index ON public.arsip_wilayah USING btree (old_code);


--
-- Name: region_code_archives_region_level_region_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX region_code_archives_region_level_region_id_index ON public.arsip_wilayah USING btree (region_level, region_id);


--
-- Name: rkbmd_plans_approval_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX rkbmd_plans_approval_status_index ON public.rkbmd USING btree (approval_status);


--
-- Name: rkbmd_plans_fiscal_year_plan_type_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX rkbmd_plans_fiscal_year_plan_type_index ON public.rkbmd USING btree (fiscal_year, plan_type);


--
-- Name: rkbmd_plans_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX rkbmd_plans_pemda_id_index ON public.rkbmd USING btree (pemda_id);


--
-- Name: rkbmd_plans_posting_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX rkbmd_plans_posting_status_index ON public.rkbmd USING btree (posting_status);


--
-- Name: rkbmd_plans_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX rkbmd_plans_skpd_id_index ON public.rkbmd USING btree (skpd_id);


--
-- Name: role_group_users_user_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX role_group_users_user_id_index ON public.role_group_users USING btree (user_id);


--
-- Name: role_groups_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX role_groups_pemda_id_index ON public.grup_role USING btree (pemda_id);


--
-- Name: rooms_pemda_id_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX rooms_pemda_id_skpd_id_index ON public.ruangan USING btree (pemda_id, skpd_id);


--
-- Name: rumah_dinas_pemda_id_status_hunian_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX rumah_dinas_pemda_id_status_hunian_index ON public.rumah_dinas USING btree (pemda_id, status_hunian);


--
-- Name: rumah_dinas_status_pegawai_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX rumah_dinas_status_pegawai_index ON public.rumah_dinas USING btree (status_pegawai);


--
-- Name: saldo_akhir_tahun_fiscal_year_pemda_id_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX saldo_akhir_tahun_fiscal_year_pemda_id_skpd_id_index ON public.saldo_akhir_tahun USING btree (fiscal_year, pemda_id, skpd_id);


--
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- Name: sewa_pad_pemda_id_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sewa_pad_pemda_id_skpd_id_index ON public.sewa_pad USING btree (pemda_id, skpd_id);


--
-- Name: sipd_webhook_logs_pemda_id_sp2d_number_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sipd_webhook_logs_pemda_id_sp2d_number_index ON public.log_sipd USING btree (pemda_id, sp2d_number);


--
-- Name: skpd_year_locks_fiscal_year_is_locked_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX skpd_year_locks_fiscal_year_is_locked_index ON public.kunci_tahun USING btree (fiscal_year, is_locked);


--
-- Name: skpd_year_locks_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX skpd_year_locks_pemda_id_index ON public.kunci_tahun USING btree (pemda_id);


--
-- Name: skpd_year_names_pemda_id_fiscal_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX skpd_year_names_pemda_id_fiscal_year_index ON public.nama_opd_tahun USING btree (pemda_id, fiscal_year);


--
-- Name: skpd_year_names_skpd_id_fiscal_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX skpd_year_names_skpd_id_fiscal_year_index ON public.nama_opd_tahun USING btree (skpd_id, fiscal_year);


--
-- Name: skpd_year_names_work_unit_id_fiscal_year_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX skpd_year_names_work_unit_id_fiscal_year_index ON public.nama_opd_tahun USING btree (work_unit_id, fiscal_year);


--
-- Name: skpds_is_active_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX skpds_is_active_index ON public.opd USING btree (is_active);


--
-- Name: skpds_name_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX skpds_name_index ON public.opd USING btree (name);


--
-- Name: skpds_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX skpds_pemda_id_index ON public.opd USING btree (pemda_id);


--
-- Name: sp2d_pengadaan_procurement_id_no_sp2d_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sp2d_pengadaan_procurement_id_no_sp2d_index ON public.sp2d_pengadaan USING btree (procurement_id, no_sp2d);


--
-- Name: tgr_bmd_pemda_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX tgr_bmd_pemda_id_status_index ON public.tgr_bmd USING btree (pemda_id, status);


--
-- Name: tiket_bantuan_pemda_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX tiket_bantuan_pemda_id_status_index ON public.tiket_bantuan USING btree (pemda_id, status);


--
-- Name: tiket_bantuan_user_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX tiket_bantuan_user_id_index ON public.tiket_bantuan USING btree (user_id);


--
-- Name: two_factor_challenges_user_id_expires_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX two_factor_challenges_user_id_expires_at_index ON public.tantangan_2fa USING btree (user_id, expires_at);


--
-- Name: users_access_expires_at_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_access_expires_at_index ON public.users USING btree (access_expires_at);


--
-- Name: users_access_mode_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_access_mode_index ON public.users USING btree (access_mode);


--
-- Name: users_account_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_account_status_index ON public.users USING btree (account_status);


--
-- Name: users_bound_device_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_bound_device_id_index ON public.users USING btree (bound_device_id);


--
-- Name: users_pemda_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_pemda_id_index ON public.users USING btree (pemda_id);


--
-- Name: users_region_province_id_region_regency_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_region_province_id_region_regency_id_index ON public.users USING btree (region_province_id, region_regency_id);


--
-- Name: users_role_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_role_index ON public.users USING btree (role);


--
-- Name: users_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX users_skpd_id_index ON public.users USING btree (skpd_id);


--
-- Name: utilization_inquiries_asset_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX utilization_inquiries_asset_id_status_index ON public.minat_idle USING btree (asset_id, status);


--
-- Name: vehicle_custodies_asset_id_custody_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX vehicle_custodies_asset_id_custody_status_index ON public.penugasan_kend USING btree (asset_id, custody_status);


--
-- Name: vehicle_custodies_pemda_id_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX vehicle_custodies_pemda_id_skpd_id_index ON public.penugasan_kend USING btree (pemda_id, skpd_id);


--
-- Name: villages_district_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX villages_district_id_index ON public.desa_kel USING btree (district_id);


--
-- Name: villages_is_active_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX villages_is_active_index ON public.desa_kel USING btree (is_active);


--
-- Name: villages_name_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX villages_name_index ON public.desa_kel USING btree (name);


--
-- Name: work_units_is_active_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX work_units_is_active_index ON public.unit_kerja USING btree (is_active);


--
-- Name: work_units_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX work_units_skpd_id_index ON public.unit_kerja USING btree (skpd_id);


--
-- Name: audit_logs_p_2025_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.audit_logs_partitioned_pkey ATTACH PARTITION public.audit_logs_p_2025_pkey;


--
-- Name: audit_logs_p_2026_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.audit_logs_partitioned_pkey ATTACH PARTITION public.audit_logs_p_2026_pkey;


--
-- Name: audit_logs_p_2027_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.audit_logs_partitioned_pkey ATTACH PARTITION public.audit_logs_p_2027_pkey;


--
-- Name: audit_logs_p_default_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.audit_logs_partitioned_pkey ATTACH PARTITION public.audit_logs_p_default_pkey;


--
-- Name: token_api api_tokens_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.token_api
    ADD CONSTRAINT api_tokens_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: token_api api_tokens_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.token_api
    ADD CONSTRAINT api_tokens_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: kebijakan_kap asset_capitalization_policies_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kebijakan_kap
    ADD CONSTRAINT asset_capitalization_policies_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: kebijakan_kap asset_capitalization_policies_updated_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kebijakan_kap
    ADD CONSTRAINT asset_capitalization_policies_updated_by_foreign FOREIGN KEY (updated_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: sensus_aset asset_censuses_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sensus_aset
    ADD CONSTRAINT asset_censuses_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: sensus_aset asset_censuses_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sensus_aset
    ADD CONSTRAINT asset_censuses_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: sensus_aset asset_censuses_scanned_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sensus_aset
    ADD CONSTRAINT asset_censuses_scanned_by_foreign FOREIGN KEY (scanned_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: sensus_aset asset_censuses_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sensus_aset
    ADD CONSTRAINT asset_censuses_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: penyusutan asset_depreciations_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penyusutan
    ADD CONSTRAINT asset_depreciations_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: penyusutan asset_depreciations_computed_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penyusutan
    ADD CONSTRAINT asset_depreciations_computed_by_foreign FOREIGN KEY (computed_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: penyusutan asset_depreciations_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penyusutan
    ADD CONSTRAINT asset_depreciations_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: penyusutan asset_depreciations_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penyusutan
    ADD CONSTRAINT asset_depreciations_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: penghapusan asset_disposals_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penghapusan
    ADD CONSTRAINT asset_disposals_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE RESTRICT;


--
-- Name: penghapusan asset_disposals_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penghapusan
    ADD CONSTRAINT asset_disposals_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: penghapusan asset_disposals_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penghapusan
    ADD CONSTRAINT asset_disposals_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: riwayat_aset asset_histories_actor_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.riwayat_aset
    ADD CONSTRAINT asset_histories_actor_id_foreign FOREIGN KEY (actor_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: riwayat_aset asset_histories_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.riwayat_aset
    ADD CONSTRAINT asset_histories_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE SET NULL;


--
-- Name: riwayat_aset asset_histories_from_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.riwayat_aset
    ADD CONSTRAINT asset_histories_from_skpd_id_foreign FOREIGN KEY (from_skpd_id) REFERENCES public.opd(id) ON DELETE SET NULL;


--
-- Name: riwayat_aset asset_histories_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.riwayat_aset
    ADD CONSTRAINT asset_histories_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: riwayat_aset asset_histories_to_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.riwayat_aset
    ADD CONSTRAINT asset_histories_to_skpd_id_foreign FOREIGN KEY (to_skpd_id) REFERENCES public.opd(id) ON DELETE SET NULL;


--
-- Name: pemeliharaan asset_maintenances_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemeliharaan
    ADD CONSTRAINT asset_maintenances_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: pemeliharaan asset_maintenances_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemeliharaan
    ADD CONSTRAINT asset_maintenances_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: pemeliharaan asset_maintenances_recorded_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemeliharaan
    ADD CONSTRAINT asset_maintenances_recorded_by_foreign FOREIGN KEY (recorded_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: pemeliharaan asset_maintenances_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemeliharaan
    ADD CONSTRAINT asset_maintenances_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: pemantauan asset_monitorings_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemantauan
    ADD CONSTRAINT asset_monitorings_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE RESTRICT;


--
-- Name: pemantauan asset_monitorings_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemantauan
    ADD CONSTRAINT asset_monitorings_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: pemantauan asset_monitorings_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemantauan
    ADD CONSTRAINT asset_monitorings_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: dok_aset asset_ownership_documents_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dok_aset
    ADD CONSTRAINT asset_ownership_documents_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE RESTRICT;


--
-- Name: dok_aset asset_ownership_documents_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dok_aset
    ADD CONSTRAINT asset_ownership_documents_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: pengingat_aset asset_reminders_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengingat_aset
    ADD CONSTRAINT asset_reminders_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: pengingat_aset asset_reminders_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengingat_aset
    ADD CONSTRAINT asset_reminders_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: pengingat_aset asset_reminders_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengingat_aset
    ADD CONSTRAINT asset_reminders_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE SET NULL;


--
-- Name: pemanfaatan asset_utilizations_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemanfaatan
    ADD CONSTRAINT asset_utilizations_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE RESTRICT;


--
-- Name: pemanfaatan asset_utilizations_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemanfaatan
    ADD CONSTRAINT asset_utilizations_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: pemanfaatan asset_utilizations_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemanfaatan
    ADD CONSTRAINT asset_utilizations_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: arsip_aset assets_archived_archived_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.arsip_aset
    ADD CONSTRAINT assets_archived_archived_by_foreign FOREIGN KEY (archived_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: arsip_aset assets_archived_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.arsip_aset
    ADD CONSTRAINT assets_archived_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: aset assets_classification_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aset
    ADD CONSTRAINT assets_classification_id_foreign FOREIGN KEY (classification_id) REFERENCES public.kode_barang(id) ON DELETE RESTRICT;


--
-- Name: aset assets_district_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aset
    ADD CONSTRAINT assets_district_id_foreign FOREIGN KEY (district_id) REFERENCES public.kecamatan(id) ON DELETE RESTRICT;


--
-- Name: aset assets_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aset
    ADD CONSTRAINT assets_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: aset assets_province_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aset
    ADD CONSTRAINT assets_province_id_foreign FOREIGN KEY (province_id) REFERENCES public.provinsi(id) ON DELETE RESTRICT;


--
-- Name: aset assets_regency_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aset
    ADD CONSTRAINT assets_regency_id_foreign FOREIGN KEY (regency_id) REFERENCES public.kab_kota(id) ON DELETE RESTRICT;


--
-- Name: aset assets_room_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aset
    ADD CONSTRAINT assets_room_id_foreign FOREIGN KEY (room_id) REFERENCES public.ruangan(id) ON DELETE SET NULL;


--
-- Name: aset assets_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aset
    ADD CONSTRAINT assets_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: aset assets_village_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aset
    ADD CONSTRAINT assets_village_id_foreign FOREIGN KEY (village_id) REFERENCES public.desa_kel(id) ON DELETE RESTRICT;


--
-- Name: aset assets_work_unit_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aset
    ADD CONSTRAINT assets_work_unit_id_foreign FOREIGN KEY (work_unit_id) REFERENCES public.unit_kerja(id) ON DELETE RESTRICT;


--
-- Name: asuransi_bmd asuransi_bmd_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asuransi_bmd
    ADD CONSTRAINT asuransi_bmd_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: asuransi_bmd asuransi_bmd_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.asuransi_bmd
    ADD CONSTRAINT asuransi_bmd_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: log_audit audit_logs_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_audit
    ADD CONSTRAINT audit_logs_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: log_audit audit_logs_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_audit
    ADD CONSTRAINT audit_logs_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: pemusnahan bmd_destructions_approved_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemusnahan
    ADD CONSTRAINT bmd_destructions_approved_by_foreign FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: pemusnahan bmd_destructions_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemusnahan
    ADD CONSTRAINT bmd_destructions_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: pemusnahan bmd_destructions_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemusnahan
    ADD CONSTRAINT bmd_destructions_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: pemusnahan bmd_destructions_posted_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemusnahan
    ADD CONSTRAINT bmd_destructions_posted_by_foreign FOREIGN KEY (posted_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: pemusnahan bmd_destructions_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pemusnahan
    ADD CONSTRAINT bmd_destructions_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: pengadaan bmd_procurements_approved_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengadaan
    ADD CONSTRAINT bmd_procurements_approved_by_foreign FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: pengadaan bmd_procurements_classification_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengadaan
    ADD CONSTRAINT bmd_procurements_classification_id_foreign FOREIGN KEY (classification_id) REFERENCES public.kode_barang(id) ON DELETE RESTRICT;


--
-- Name: pengadaan bmd_procurements_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengadaan
    ADD CONSTRAINT bmd_procurements_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: pengadaan bmd_procurements_posted_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengadaan
    ADD CONSTRAINT bmd_procurements_posted_asset_id_foreign FOREIGN KEY (posted_asset_id) REFERENCES public.aset(id) ON DELETE SET NULL;


--
-- Name: pengadaan bmd_procurements_posted_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengadaan
    ADD CONSTRAINT bmd_procurements_posted_by_foreign FOREIGN KEY (posted_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: pengadaan bmd_procurements_rkbmd_plan_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengadaan
    ADD CONSTRAINT bmd_procurements_rkbmd_plan_id_foreign FOREIGN KEY (rkbmd_plan_id) REFERENCES public.rkbmd(id) ON DELETE SET NULL;


--
-- Name: pengadaan bmd_procurements_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengadaan
    ADD CONSTRAINT bmd_procurements_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: pengadaan bmd_procurements_target_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengadaan
    ADD CONSTRAINT bmd_procurements_target_asset_id_foreign FOREIGN KEY (target_asset_id) REFERENCES public.aset(id) ON DELETE SET NULL;


--
-- Name: mutasi_bmd bmd_transfers_approved_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mutasi_bmd
    ADD CONSTRAINT bmd_transfers_approved_by_foreign FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: mutasi_bmd bmd_transfers_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mutasi_bmd
    ADD CONSTRAINT bmd_transfers_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: mutasi_bmd bmd_transfers_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mutasi_bmd
    ADD CONSTRAINT bmd_transfers_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: mutasi_bmd bmd_transfers_posted_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mutasi_bmd
    ADD CONSTRAINT bmd_transfers_posted_by_foreign FOREIGN KEY (posted_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: mutasi_bmd bmd_transfers_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mutasi_bmd
    ADD CONSTRAINT bmd_transfers_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: mutasi_bmd bmd_transfers_valuation_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mutasi_bmd
    ADD CONSTRAINT bmd_transfers_valuation_id_foreign FOREIGN KEY (valuation_id) REFERENCES public.penilaian(id) ON DELETE SET NULL;


--
-- Name: penggunaan bmd_usage_assignments_approved_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penggunaan
    ADD CONSTRAINT bmd_usage_assignments_approved_by_foreign FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: penggunaan bmd_usage_assignments_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penggunaan
    ADD CONSTRAINT bmd_usage_assignments_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: penggunaan bmd_usage_assignments_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penggunaan
    ADD CONSTRAINT bmd_usage_assignments_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: penggunaan bmd_usage_assignments_posted_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penggunaan
    ADD CONSTRAINT bmd_usage_assignments_posted_by_foreign FOREIGN KEY (posted_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: penggunaan bmd_usage_assignments_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penggunaan
    ADD CONSTRAINT bmd_usage_assignments_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: penilaian bmd_valuations_approved_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penilaian
    ADD CONSTRAINT bmd_valuations_approved_by_foreign FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: penilaian bmd_valuations_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penilaian
    ADD CONSTRAINT bmd_valuations_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: penilaian bmd_valuations_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penilaian
    ADD CONSTRAINT bmd_valuations_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: penilaian bmd_valuations_posted_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penilaian
    ADD CONSTRAINT bmd_valuations_posted_by_foreign FOREIGN KEY (posted_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: penilaian bmd_valuations_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penilaian
    ADD CONSTRAINT bmd_valuations_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: rekon_sipd capital_reconciliations_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rekon_sipd
    ADD CONSTRAINT capital_reconciliations_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: rekon_sipd capital_reconciliations_reconciled_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rekon_sipd
    ADD CONSTRAINT capital_reconciliations_reconciled_by_foreign FOREIGN KEY (reconciled_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: rekon_sipd capital_reconciliations_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rekon_sipd
    ADD CONSTRAINT capital_reconciliations_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: aturan_umur_kap capitalization_life_rules_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.aturan_umur_kap
    ADD CONSTRAINT capitalization_life_rules_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: izin_perangkat device_login_approvals_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.izin_perangkat
    ADD CONSTRAINT device_login_approvals_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: kecamatan districts_regency_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kecamatan
    ADD CONSTRAINT districts_regency_id_foreign FOREIGN KEY (regency_id) REFERENCES public.kab_kota(id) ON DELETE RESTRICT;


--
-- Name: pinjam_dok document_loans_document_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pinjam_dok
    ADD CONSTRAINT document_loans_document_id_foreign FOREIGN KEY (document_id) REFERENCES public.dok_aset(id) ON DELETE RESTRICT;


--
-- Name: pinjam_dok document_loans_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pinjam_dok
    ADD CONSTRAINT document_loans_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: verifikasi_dok document_verifications_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verifikasi_dok
    ADD CONSTRAINT document_verifications_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: verifikasi_dok document_verifications_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verifikasi_dok
    ADD CONSTRAINT document_verifications_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: backup_db fk_backup_db_created_by; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.backup_db
    ADD CONSTRAINT fk_backup_db_created_by FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: dokumen_tte fk_dokumen_tte_pemda; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dokumen_tte
    ADD CONSTRAINT fk_dokumen_tte_pemda FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: dokumen_tte fk_dokumen_tte_signed_by; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dokumen_tte
    ADD CONSTRAINT fk_dokumen_tte_signed_by FOREIGN KEY (signed_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: kib_c fk_kib_c_tanah_asset; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_c
    ADD CONSTRAINT fk_kib_c_tanah_asset FOREIGN KEY (tanah_asset_id) REFERENCES public.aset(id) ON DELETE SET NULL;


--
-- Name: kib_d fk_kib_d_tanah_asset; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_d
    ADD CONSTRAINT fk_kib_d_tanah_asset FOREIGN KEY (tanah_asset_id) REFERENCES public.aset(id) ON DELETE SET NULL;


--
-- Name: opd fk_opd_bidang_urusan; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.opd
    ADD CONSTRAINT fk_opd_bidang_urusan FOREIGN KEY (bidang_urusan_id) REFERENCES public.ref_bidang_urusan(id) ON DELETE SET NULL;


--
-- Name: opd fk_opd_urusan; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.opd
    ADD CONSTRAINT fk_opd_urusan FOREIGN KEY (urusan_id) REFERENCES public.ref_urusan(id) ON DELETE SET NULL;


--
-- Name: pengadaan fk_pengadaan_sub_kegiatan; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengadaan
    ADD CONSTRAINT fk_pengadaan_sub_kegiatan FOREIGN KEY (sub_kegiatan_id) REFERENCES public.ref_sub_kegiatan(id) ON DELETE SET NULL;


--
-- Name: pengaturan_ops fk_pengaturan_ops_updated_by; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengaturan_ops
    ADD CONSTRAINT fk_pengaturan_ops_updated_by FOREIGN KEY (updated_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: permintaan_persediaan fk_permintaan_persediaan_approver; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permintaan_persediaan
    ADD CONSTRAINT fk_permintaan_persediaan_approver FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: permintaan_persediaan fk_permintaan_persediaan_item; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permintaan_persediaan
    ADD CONSTRAINT fk_permintaan_persediaan_item FOREIGN KEY (inventory_item_id) REFERENCES public.persediaan(id) ON DELETE CASCADE;


--
-- Name: permintaan_persediaan fk_permintaan_persediaan_pemda; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permintaan_persediaan
    ADD CONSTRAINT fk_permintaan_persediaan_pemda FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: permintaan_persediaan fk_permintaan_persediaan_skpd; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permintaan_persediaan
    ADD CONSTRAINT fk_permintaan_persediaan_skpd FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE CASCADE;


--
-- Name: pinjam_aset fk_pinjam_aset_approved_by; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pinjam_aset
    ADD CONSTRAINT fk_pinjam_aset_approved_by FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: pinjam_aset fk_pinjam_aset_asset; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pinjam_aset
    ADD CONSTRAINT fk_pinjam_aset_asset FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: pinjam_aset fk_pinjam_aset_pemda; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pinjam_aset
    ADD CONSTRAINT fk_pinjam_aset_pemda FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: pinjam_aset fk_pinjam_aset_skpd; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pinjam_aset
    ADD CONSTRAINT fk_pinjam_aset_skpd FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: ref_bidang_urusan fk_ref_bidang_urusan_urusan; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_bidang_urusan
    ADD CONSTRAINT fk_ref_bidang_urusan_urusan FOREIGN KEY (urusan_id) REFERENCES public.ref_urusan(id) ON DELETE CASCADE;


--
-- Name: ref_kegiatan fk_ref_kegiatan_program; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_kegiatan
    ADD CONSTRAINT fk_ref_kegiatan_program FOREIGN KEY (program_id) REFERENCES public.ref_program(id) ON DELETE CASCADE;


--
-- Name: ref_program fk_ref_program_bidang_urusan; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_program
    ADD CONSTRAINT fk_ref_program_bidang_urusan FOREIGN KEY (bidang_urusan_id) REFERENCES public.ref_bidang_urusan(id) ON DELETE CASCADE;


--
-- Name: ref_sub_kegiatan fk_ref_sub_kegiatan_kegiatan; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_sub_kegiatan
    ADD CONSTRAINT fk_ref_sub_kegiatan_kegiatan FOREIGN KEY (kegiatan_id) REFERENCES public.ref_kegiatan(id) ON DELETE CASCADE;


--
-- Name: rkbmd fk_rkbmd_sub_kegiatan; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rkbmd
    ADD CONSTRAINT fk_rkbmd_sub_kegiatan FOREIGN KEY (sub_kegiatan_id) REFERENCES public.ref_sub_kegiatan(id) ON DELETE SET NULL;


--
-- Name: saldo_akhir_tahun fk_saldo_akhir_tahun_pemda; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.saldo_akhir_tahun
    ADD CONSTRAINT fk_saldo_akhir_tahun_pemda FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: saldo_akhir_tahun fk_saldo_akhir_tahun_skpd; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.saldo_akhir_tahun
    ADD CONSTRAINT fk_saldo_akhir_tahun_skpd FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE CASCADE;


--
-- Name: sewa_pad fk_sewa_pad_asset; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sewa_pad
    ADD CONSTRAINT fk_sewa_pad_asset FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: sewa_pad fk_sewa_pad_pemda; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sewa_pad
    ADD CONSTRAINT fk_sewa_pad_pemda FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: sewa_pad fk_sewa_pad_skpd; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sewa_pad
    ADD CONSTRAINT fk_sewa_pad_skpd FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: sp2d_pengadaan fk_sp2d_pengadaan_pemda; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sp2d_pengadaan
    ADD CONSTRAINT fk_sp2d_pengadaan_pemda FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: sp2d_pengadaan fk_sp2d_pengadaan_procurement; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sp2d_pengadaan
    ADD CONSTRAINT fk_sp2d_pengadaan_procurement FOREIGN KEY (procurement_id) REFERENCES public.pengadaan(id) ON DELETE CASCADE;


--
-- Name: tiket_bantuan fk_tiket_bantuan_pemda; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tiket_bantuan
    ADD CONSTRAINT fk_tiket_bantuan_pemda FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: tiket_bantuan fk_tiket_bantuan_resolved_by; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tiket_bantuan
    ADD CONSTRAINT fk_tiket_bantuan_resolved_by FOREIGN KEY (resolved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: tiket_bantuan fk_tiket_bantuan_skpd; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tiket_bantuan
    ADD CONSTRAINT fk_tiket_bantuan_skpd FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE SET NULL;


--
-- Name: tiket_bantuan fk_tiket_bantuan_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tiket_bantuan
    ADD CONSTRAINT fk_tiket_bantuan_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: temuan_sensus inventory_findings_approved_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.temuan_sensus
    ADD CONSTRAINT inventory_findings_approved_by_foreign FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: temuan_sensus inventory_findings_classification_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.temuan_sensus
    ADD CONSTRAINT inventory_findings_classification_id_foreign FOREIGN KEY (classification_id) REFERENCES public.kode_barang(id) ON DELETE RESTRICT;


--
-- Name: temuan_sensus inventory_findings_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.temuan_sensus
    ADD CONSTRAINT inventory_findings_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: temuan_sensus inventory_findings_posted_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.temuan_sensus
    ADD CONSTRAINT inventory_findings_posted_asset_id_foreign FOREIGN KEY (posted_asset_id) REFERENCES public.aset(id) ON DELETE SET NULL;


--
-- Name: temuan_sensus inventory_findings_posted_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.temuan_sensus
    ADD CONSTRAINT inventory_findings_posted_by_foreign FOREIGN KEY (posted_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: temuan_sensus inventory_findings_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.temuan_sensus
    ADD CONSTRAINT inventory_findings_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE CASCADE;


--
-- Name: persediaan inventory_items_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persediaan
    ADD CONSTRAINT inventory_items_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: persediaan inventory_items_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persediaan
    ADD CONSTRAINT inventory_items_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE CASCADE;


--
-- Name: mutasi_persediaan inventory_stock_movements_actor_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mutasi_persediaan
    ADD CONSTRAINT inventory_stock_movements_actor_id_foreign FOREIGN KEY (actor_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: mutasi_persediaan inventory_stock_movements_inventory_item_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mutasi_persediaan
    ADD CONSTRAINT inventory_stock_movements_inventory_item_id_foreign FOREIGN KEY (inventory_item_id) REFERENCES public.persediaan(id) ON DELETE CASCADE;


--
-- Name: jurnal_koreksi jurnal_koreksi_actor_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jurnal_koreksi
    ADD CONSTRAINT jurnal_koreksi_actor_id_foreign FOREIGN KEY (actor_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: jurnal_koreksi jurnal_koreksi_aset_hasil_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jurnal_koreksi
    ADD CONSTRAINT jurnal_koreksi_aset_hasil_id_foreign FOREIGN KEY (aset_hasil_id) REFERENCES public.aset(id) ON DELETE SET NULL;


--
-- Name: jurnal_koreksi jurnal_koreksi_classification_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jurnal_koreksi
    ADD CONSTRAINT jurnal_koreksi_classification_id_foreign FOREIGN KEY (classification_id) REFERENCES public.kode_barang(id) ON DELETE RESTRICT;


--
-- Name: jurnal_koreksi jurnal_koreksi_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jurnal_koreksi
    ADD CONSTRAINT jurnal_koreksi_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: jurnal_koreksi jurnal_koreksi_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jurnal_koreksi
    ADD CONSTRAINT jurnal_koreksi_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE CASCADE;


--
-- Name: kib_a kib_a_tanah_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_a
    ADD CONSTRAINT kib_a_tanah_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: kib_atb kib_atb_aset_tak_berwujud_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_atb
    ADD CONSTRAINT kib_atb_aset_tak_berwujud_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: kib_b kib_b_peralatan_mesin_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_b
    ADD CONSTRAINT kib_b_peralatan_mesin_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: kib_c kib_c_gedung_bangunan_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_c
    ADD CONSTRAINT kib_c_gedung_bangunan_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: kib_d kib_d_jalan_irigasi_jaringan_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_d
    ADD CONSTRAINT kib_d_jalan_irigasi_jaringan_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: kib_e kib_e_aset_tetap_lainnya_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_e
    ADD CONSTRAINT kib_e_aset_tetap_lainnya_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: kib_f kib_f_kdp_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kib_f
    ADD CONSTRAINT kib_f_kdp_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: sertifikat_tanah land_certifications_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sertifikat_tanah
    ADD CONSTRAINT land_certifications_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: sertifikat_tanah land_certifications_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sertifikat_tanah
    ADD CONSTRAINT land_certifications_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: sertifikat_tanah land_certifications_updated_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sertifikat_tanah
    ADD CONSTRAINT land_certifications_updated_by_foreign FOREIGN KEY (updated_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: lampiran_surat official_letter_assets_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lampiran_surat
    ADD CONSTRAINT official_letter_assets_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: lampiran_surat official_letter_assets_attached_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lampiran_surat
    ADD CONSTRAINT official_letter_assets_attached_by_foreign FOREIGN KEY (attached_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: lampiran_surat official_letter_assets_official_letter_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lampiran_surat
    ADD CONSTRAINT official_letter_assets_official_letter_id_foreign FOREIGN KEY (official_letter_id) REFERENCES public.surat_bmd(id) ON DELETE CASCADE;


--
-- Name: surat_bmd official_letters_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.surat_bmd
    ADD CONSTRAINT official_letters_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: surat_bmd official_letters_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.surat_bmd
    ADD CONSTRAINT official_letters_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: surat_bmd official_letters_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.surat_bmd
    ADD CONSTRAINT official_letters_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE SET NULL;


--
-- Name: riwayat_sandi password_histories_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.riwayat_sandi
    ADD CONSTRAINT password_histories_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: konfig_notif pemda_notification_configs_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.konfig_notif
    ADD CONSTRAINT pemda_notification_configs_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: konfig_notif pemda_notification_configs_updated_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.konfig_notif
    ADD CONSTRAINT pemda_notification_configs_updated_by_foreign FOREIGN KEY (updated_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: baca_notif pemda_notification_reads_notification_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.baca_notif
    ADD CONSTRAINT pemda_notification_reads_notification_id_foreign FOREIGN KEY (notification_id) REFERENCES public.notif_pemda(id) ON DELETE CASCADE;


--
-- Name: baca_notif pemda_notification_reads_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.baca_notif
    ADD CONSTRAINT pemda_notification_reads_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: notif_pemda pemda_notifications_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notif_pemda
    ADD CONSTRAINT pemda_notifications_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: notif_pemda pemda_notifications_sender_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notif_pemda
    ADD CONSTRAINT pemda_notifications_sender_id_foreign FOREIGN KEY (sender_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: notif_pemda pemda_notifications_target_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notif_pemda
    ADD CONSTRAINT pemda_notifications_target_skpd_id_foreign FOREIGN KEY (target_skpd_id) REFERENCES public.opd(id) ON DELETE SET NULL;


--
-- Name: notif_pemda pemda_notifications_target_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notif_pemda
    ADD CONSTRAINT pemda_notifications_target_user_id_foreign FOREIGN KEY (target_user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: profil_pemda pemda_profiles_province_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profil_pemda
    ADD CONSTRAINT pemda_profiles_province_id_foreign FOREIGN KEY (province_id) REFERENCES public.provinsi(id) ON DELETE RESTRICT;


--
-- Name: profil_pemda pemda_profiles_regency_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profil_pemda
    ADD CONSTRAINT pemda_profiles_regency_id_foreign FOREIGN KEY (regency_id) REFERENCES public.kab_kota(id) ON DELETE RESTRICT;


--
-- Name: profil_pemda pemda_profiles_updated_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profil_pemda
    ADD CONSTRAINT pemda_profiles_updated_by_foreign FOREIGN KEY (updated_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: langganan_pemda pemda_subscriptions_activated_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.langganan_pemda
    ADD CONSTRAINT pemda_subscriptions_activated_by_foreign FOREIGN KEY (activated_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: langganan_pemda pemda_subscriptions_pemda_profile_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.langganan_pemda
    ADD CONSTRAINT pemda_subscriptions_pemda_profile_id_foreign FOREIGN KEY (pemda_profile_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: progres_kdp progres_kdp_aset_hasil_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progres_kdp
    ADD CONSTRAINT progres_kdp_aset_hasil_id_foreign FOREIGN KEY (aset_hasil_id) REFERENCES public.aset(id) ON DELETE SET NULL;


--
-- Name: progres_kdp progres_kdp_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progres_kdp
    ADD CONSTRAINT progres_kdp_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: progres_kdp progres_kdp_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.progres_kdp
    ADD CONSTRAINT progres_kdp_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: psu_pengembang psu_pengembang_aset_hasil_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.psu_pengembang
    ADD CONSTRAINT psu_pengembang_aset_hasil_id_foreign FOREIGN KEY (aset_hasil_id) REFERENCES public.aset(id) ON DELETE SET NULL;


--
-- Name: psu_pengembang psu_pengembang_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.psu_pengembang
    ADD CONSTRAINT psu_pengembang_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: psu_pengembang psu_pengembang_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.psu_pengembang
    ADD CONSTRAINT psu_pengembang_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE CASCADE;


--
-- Name: ref_jenis ref_jenis_kelompok_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_jenis
    ADD CONSTRAINT ref_jenis_kelompok_id_foreign FOREIGN KEY (kelompok_id) REFERENCES public.ref_kelompok(id) ON DELETE CASCADE;


--
-- Name: ref_kelompok ref_kelompok_akun_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_kelompok
    ADD CONSTRAINT ref_kelompok_akun_id_foreign FOREIGN KEY (akun_id) REFERENCES public.ref_akun(id) ON DELETE CASCADE;


--
-- Name: ref_obyek ref_obyek_jenis_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_obyek
    ADD CONSTRAINT ref_obyek_jenis_id_foreign FOREIGN KEY (jenis_id) REFERENCES public.ref_jenis(id) ON DELETE CASCADE;


--
-- Name: ref_rinc_obyek ref_rinc_obyek_obyek_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_rinc_obyek
    ADD CONSTRAINT ref_rinc_obyek_obyek_id_foreign FOREIGN KEY (obyek_id) REFERENCES public.ref_obyek(id) ON DELETE CASCADE;


--
-- Name: ref_sub_rinc_obyek ref_sub_rinc_obyek_rinc_obyek_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_sub_rinc_obyek
    ADD CONSTRAINT ref_sub_rinc_obyek_rinc_obyek_id_foreign FOREIGN KEY (rinc_obyek_id) REFERENCES public.ref_rinc_obyek(id) ON DELETE CASCADE;


--
-- Name: ref_sub_sub_rinc_obyek ref_sub_sub_rinc_obyek_sub_rinc_obyek_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ref_sub_sub_rinc_obyek
    ADD CONSTRAINT ref_sub_sub_rinc_obyek_sub_rinc_obyek_id_foreign FOREIGN KEY (sub_rinc_obyek_id) REFERENCES public.ref_sub_rinc_obyek(id) ON DELETE CASCADE;


--
-- Name: kab_kota regencies_province_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kab_kota
    ADD CONSTRAINT regencies_province_id_foreign FOREIGN KEY (province_id) REFERENCES public.provinsi(id) ON DELETE RESTRICT;


--
-- Name: sk_admin_wil region_admin_decrees_created_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sk_admin_wil
    ADD CONSTRAINT region_admin_decrees_created_by_foreign FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: sk_admin_wil region_admin_decrees_province_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sk_admin_wil
    ADD CONSTRAINT region_admin_decrees_province_id_foreign FOREIGN KEY (province_id) REFERENCES public.provinsi(id) ON DELETE RESTRICT;


--
-- Name: sk_admin_wil region_admin_decrees_regency_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sk_admin_wil
    ADD CONSTRAINT region_admin_decrees_regency_id_foreign FOREIGN KEY (regency_id) REFERENCES public.kab_kota(id) ON DELETE RESTRICT;


--
-- Name: sk_admin_wil region_admin_decrees_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sk_admin_wil
    ADD CONSTRAINT region_admin_decrees_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: sk_admin_wil region_admin_decrees_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sk_admin_wil
    ADD CONSTRAINT region_admin_decrees_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE RESTRICT;


--
-- Name: rkbmd rkbmd_plans_approved_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rkbmd
    ADD CONSTRAINT rkbmd_plans_approved_by_foreign FOREIGN KEY (approved_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: rkbmd rkbmd_plans_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rkbmd
    ADD CONSTRAINT rkbmd_plans_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE RESTRICT;


--
-- Name: rkbmd rkbmd_plans_classification_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rkbmd
    ADD CONSTRAINT rkbmd_plans_classification_id_foreign FOREIGN KEY (classification_id) REFERENCES public.kode_barang(id) ON DELETE RESTRICT;


--
-- Name: rkbmd rkbmd_plans_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rkbmd
    ADD CONSTRAINT rkbmd_plans_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: rkbmd rkbmd_plans_posted_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rkbmd
    ADD CONSTRAINT rkbmd_plans_posted_by_foreign FOREIGN KEY (posted_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: rkbmd rkbmd_plans_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rkbmd
    ADD CONSTRAINT rkbmd_plans_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: rkbmd rkbmd_plans_work_unit_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rkbmd
    ADD CONSTRAINT rkbmd_plans_work_unit_id_foreign FOREIGN KEY (work_unit_id) REFERENCES public.unit_kerja(id) ON DELETE RESTRICT;


--
-- Name: role_group_users role_group_users_role_group_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_group_users
    ADD CONSTRAINT role_group_users_role_group_id_foreign FOREIGN KEY (role_group_id) REFERENCES public.grup_role(id) ON DELETE CASCADE;


--
-- Name: role_group_users role_group_users_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_group_users
    ADD CONSTRAINT role_group_users_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: grup_role role_groups_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grup_role
    ADD CONSTRAINT role_groups_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: ruangan rooms_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ruangan
    ADD CONSTRAINT rooms_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: ruangan rooms_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ruangan
    ADD CONSTRAINT rooms_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE CASCADE;


--
-- Name: ruangan rooms_work_unit_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ruangan
    ADD CONSTRAINT rooms_work_unit_id_foreign FOREIGN KEY (work_unit_id) REFERENCES public.unit_kerja(id) ON DELETE SET NULL;


--
-- Name: rumah_dinas rumah_dinas_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rumah_dinas
    ADD CONSTRAINT rumah_dinas_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: rumah_dinas rumah_dinas_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rumah_dinas
    ADD CONSTRAINT rumah_dinas_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: rumah_dinas rumah_dinas_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rumah_dinas
    ADD CONSTRAINT rumah_dinas_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE CASCADE;


--
-- Name: pengaturan_keamanan security_settings_updated_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pengaturan_keamanan
    ADD CONSTRAINT security_settings_updated_by_foreign FOREIGN KEY (updated_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: log_sipd sipd_webhook_logs_created_procurement_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_sipd
    ADD CONSTRAINT sipd_webhook_logs_created_procurement_id_foreign FOREIGN KEY (created_procurement_id) REFERENCES public.pengadaan(id) ON DELETE SET NULL;


--
-- Name: log_sipd sipd_webhook_logs_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.log_sipd
    ADD CONSTRAINT sipd_webhook_logs_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: kunci_tahun skpd_year_locks_locked_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kunci_tahun
    ADD CONSTRAINT skpd_year_locks_locked_by_foreign FOREIGN KEY (locked_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: kunci_tahun skpd_year_locks_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kunci_tahun
    ADD CONSTRAINT skpd_year_locks_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: kunci_tahun skpd_year_locks_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.kunci_tahun
    ADD CONSTRAINT skpd_year_locks_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: nama_opd_tahun skpd_year_names_parent_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nama_opd_tahun
    ADD CONSTRAINT skpd_year_names_parent_skpd_id_foreign FOREIGN KEY (parent_skpd_id) REFERENCES public.opd(id) ON DELETE SET NULL;


--
-- Name: nama_opd_tahun skpd_year_names_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nama_opd_tahun
    ADD CONSTRAINT skpd_year_names_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: nama_opd_tahun skpd_year_names_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nama_opd_tahun
    ADD CONSTRAINT skpd_year_names_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE CASCADE;


--
-- Name: nama_opd_tahun skpd_year_names_work_unit_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.nama_opd_tahun
    ADD CONSTRAINT skpd_year_names_work_unit_id_foreign FOREIGN KEY (work_unit_id) REFERENCES public.unit_kerja(id) ON DELETE SET NULL;


--
-- Name: opd skpds_district_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.opd
    ADD CONSTRAINT skpds_district_id_foreign FOREIGN KEY (district_id) REFERENCES public.kecamatan(id) ON DELETE RESTRICT;


--
-- Name: opd skpds_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.opd
    ADD CONSTRAINT skpds_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: opd skpds_province_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.opd
    ADD CONSTRAINT skpds_province_id_foreign FOREIGN KEY (province_id) REFERENCES public.provinsi(id) ON DELETE RESTRICT;


--
-- Name: opd skpds_regency_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.opd
    ADD CONSTRAINT skpds_regency_id_foreign FOREIGN KEY (regency_id) REFERENCES public.kab_kota(id) ON DELETE RESTRICT;


--
-- Name: opd skpds_village_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.opd
    ADD CONSTRAINT skpds_village_id_foreign FOREIGN KEY (village_id) REFERENCES public.desa_kel(id) ON DELETE RESTRICT;


--
-- Name: tgr_bmd tgr_bmd_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tgr_bmd
    ADD CONSTRAINT tgr_bmd_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: tgr_bmd tgr_bmd_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tgr_bmd
    ADD CONSTRAINT tgr_bmd_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE CASCADE;


--
-- Name: tgr_bmd tgr_bmd_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tgr_bmd
    ADD CONSTRAINT tgr_bmd_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE CASCADE;


--
-- Name: tantangan_2fa two_factor_challenges_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tantangan_2fa
    ADD CONSTRAINT two_factor_challenges_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: users users_activated_by_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_activated_by_foreign FOREIGN KEY (activated_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: users users_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: users users_region_province_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_region_province_id_foreign FOREIGN KEY (region_province_id) REFERENCES public.provinsi(id) ON DELETE SET NULL;


--
-- Name: users users_region_regency_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_region_regency_id_foreign FOREIGN KEY (region_regency_id) REFERENCES public.kab_kota(id) ON DELETE SET NULL;


--
-- Name: users users_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE SET NULL;


--
-- Name: minat_idle utilization_inquiries_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.minat_idle
    ADD CONSTRAINT utilization_inquiries_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: minat_idle utilization_inquiries_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.minat_idle
    ADD CONSTRAINT utilization_inquiries_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: penugasan_kend vehicle_custodies_asset_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penugasan_kend
    ADD CONSTRAINT vehicle_custodies_asset_id_foreign FOREIGN KEY (asset_id) REFERENCES public.aset(id) ON DELETE CASCADE;


--
-- Name: penugasan_kend vehicle_custodies_pemda_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penugasan_kend
    ADD CONSTRAINT vehicle_custodies_pemda_id_foreign FOREIGN KEY (pemda_id) REFERENCES public.profil_pemda(id) ON DELETE SET NULL;


--
-- Name: penugasan_kend vehicle_custodies_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.penugasan_kend
    ADD CONSTRAINT vehicle_custodies_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: desa_kel villages_district_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.desa_kel
    ADD CONSTRAINT villages_district_id_foreign FOREIGN KEY (district_id) REFERENCES public.kecamatan(id) ON DELETE RESTRICT;


--
-- Name: unit_kerja work_units_skpd_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.unit_kerja
    ADD CONSTRAINT work_units_skpd_id_foreign FOREIGN KEY (skpd_id) REFERENCES public.opd(id) ON DELETE RESTRICT;


--
-- Name: bar_rekonsiliasi; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bar_rekonsiliasi (
    id bigint NOT NULL,
    pemda_id bigint,
    skpd_id bigint DEFAULT 0 NOT NULL,
    fiscal_year smallint NOT NULL,
    semester smallint DEFAULT 2 NOT NULL,
    bar_number character varying(255) NOT NULL,
    total_bmd_acq numeric(18,2) DEFAULT 0 NOT NULL,
    total_bmd_book numeric(18,2) DEFAULT 0 NOT NULL,
    sipd_realisasi numeric(18,2) DEFAULT 0 NOT NULL,
    bmd_tahun_ini numeric(18,2) DEFAULT 0 NOT NULL,
    selisih numeric(18,2) DEFAULT 0 NOT NULL,
    status character varying(255) DEFAULT 'diajukan_opd'::character varying NOT NULL,
    submitted_by bigint,
    submitted_by_name character varying(255),
    submitted_at timestamp(6) without time zone,
    approved_by bigint,
    approved_by_name character varying(255),
    approved_at timestamp(6) without time zone,
    notes text,
    verification_hash character varying(255),
    created_at timestamp(6) without time zone,
    updated_at timestamp(6) without time zone
);


--
-- Name: bar_rekonsiliasi_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.bar_rekonsiliasi_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bar_rekonsiliasi_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.bar_rekonsiliasi_id_seq OWNED BY public.bar_rekonsiliasi.id;


--
-- Name: bar_rekonsiliasi id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bar_rekonsiliasi ALTER COLUMN id SET DEFAULT nextval('public.bar_rekonsiliasi_id_seq'::regclass);


--
-- Name: bar_rekonsiliasi bar_rekonsiliasi_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bar_rekonsiliasi
    ADD CONSTRAINT bar_rekonsiliasi_pkey PRIMARY KEY (id);


--
-- Name: bar_rekonsiliasi bar_rekonsiliasi_bar_number_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bar_rekonsiliasi
    ADD CONSTRAINT bar_rekonsiliasi_bar_number_unique UNIQUE (bar_number);


--
-- Name: bar_rekonsiliasi_fiscal_year_semester_skpd_id_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bar_rekonsiliasi_fiscal_year_semester_skpd_id_index ON public.bar_rekonsiliasi USING btree (fiscal_year, semester, skpd_id);


--
-- Name: bar_rekonsiliasi_pemda_id_status_index; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX bar_rekonsiliasi_pemda_id_status_index ON public.bar_rekonsiliasi USING btree (pemda_id, status);


--
-- PostgreSQL database dump complete
--

\unrestrict NXQLgrC5bO0aU3Dpi4Ws2Pc2xioNK31fIkap1oL0WMmAN61S1Mbhq8A7gBoH2Wv
