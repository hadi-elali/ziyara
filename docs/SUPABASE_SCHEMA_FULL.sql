-- Al-Batoul / Ziyarah | LOKALER Schemaabzug, Audit 30.11.2026
-- Isoliertes Supabase PostgreSQL 17.6, alle 89 Arbeitsbaum-Migrationen bis 20261129000000.
-- pg_dump --schema-only; Anwendungsschema, verwaltete SQL-Schemata, Grants und Publikationen.
-- Enthält keine Tabellenzeilen, Vault-Werte, Rollenpasswörter oder produktiven Cron-Kommandos.
-- PostgreSQL-Erweiterungsobjekte werden über CREATE EXTENSION wiedergegeben.
-- Prüfartefakt. Initialisierung erfolgt weiterhin mit Supabase und den Migrationen.

--
-- PostgreSQL database dump
--

\restrict l35WVpLdHBsblb2uk37LSFjfWx7uCnvDTHRfSOSMmPaBDiu2sug0I9Jf7h6Cxz7

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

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
-- Name: _realtime; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA _realtime;


ALTER SCHEMA _realtime OWNER TO postgres;

--
-- Name: auth; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA auth;


ALTER SCHEMA auth OWNER TO supabase_admin;

--
-- Name: extensions; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA extensions;


ALTER SCHEMA extensions OWNER TO postgres;

--
-- Name: graphql; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql;


ALTER SCHEMA graphql OWNER TO supabase_admin;

--
-- Name: graphql_public; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql_public;


ALTER SCHEMA graphql_public OWNER TO supabase_admin;

--
-- Name: pg_net; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_net WITH SCHEMA extensions;


--
-- Name: EXTENSION pg_net; Type: COMMENT; Schema: -; Owner:
--

COMMENT ON EXTENSION pg_net IS 'Async HTTP';


--
-- Name: pgbouncer; Type: SCHEMA; Schema: -; Owner: pgbouncer
--

CREATE SCHEMA pgbouncer;


ALTER SCHEMA pgbouncer OWNER TO pgbouncer;

--
-- Name: phase5_test; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA phase5_test;


ALTER SCHEMA phase5_test OWNER TO postgres;

--
-- Name: phase6_test; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA phase6_test;


ALTER SCHEMA phase6_test OWNER TO postgres;

--
-- Name: phase8_test; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA phase8_test;


ALTER SCHEMA phase8_test OWNER TO postgres;

--
-- Name: realtime; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA realtime;


ALTER SCHEMA realtime OWNER TO supabase_admin;

--
-- Name: storage; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA storage;


ALTER SCHEMA storage OWNER TO supabase_admin;

--
-- Name: supabase_functions; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA supabase_functions;


ALTER SCHEMA supabase_functions OWNER TO supabase_admin;

--
-- Name: supabase_migrations; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA supabase_migrations;


ALTER SCHEMA supabase_migrations OWNER TO postgres;

--
-- Name: vault; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA vault;


ALTER SCHEMA vault OWNER TO supabase_admin;

--
-- Name: dblink; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS dblink WITH SCHEMA extensions;


--
-- Name: EXTENSION dblink; Type: COMMENT; Schema: -; Owner:
--

COMMENT ON EXTENSION dblink IS 'connect to other PostgreSQL databases from within a database';


--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA extensions;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner:
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner:
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: supabase_vault; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS supabase_vault WITH SCHEMA vault;


--
-- Name: EXTENSION supabase_vault; Type: COMMENT; Schema: -; Owner:
--

COMMENT ON EXTENSION supabase_vault IS 'Supabase Vault Extension';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA extensions;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner:
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: aal_level; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.aal_level AS ENUM (
    'aal1',
    'aal2',
    'aal3'
);


ALTER TYPE auth.aal_level OWNER TO supabase_auth_admin;

--
-- Name: code_challenge_method; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.code_challenge_method AS ENUM (
    's256',
    'plain'
);


ALTER TYPE auth.code_challenge_method OWNER TO supabase_auth_admin;

--
-- Name: factor_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_status AS ENUM (
    'unverified',
    'verified'
);


ALTER TYPE auth.factor_status OWNER TO supabase_auth_admin;

--
-- Name: factor_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_type AS ENUM (
    'totp',
    'webauthn',
    'phone'
);


ALTER TYPE auth.factor_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_authorization_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_authorization_status AS ENUM (
    'pending',
    'approved',
    'denied',
    'expired'
);


ALTER TYPE auth.oauth_authorization_status OWNER TO supabase_auth_admin;

--
-- Name: oauth_client_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_client_type AS ENUM (
    'public',
    'confidential'
);


ALTER TYPE auth.oauth_client_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_registration_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_registration_type AS ENUM (
    'dynamic',
    'manual'
);


ALTER TYPE auth.oauth_registration_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_response_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_response_type AS ENUM (
    'code'
);


ALTER TYPE auth.oauth_response_type OWNER TO supabase_auth_admin;

--
-- Name: one_time_token_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.one_time_token_type AS ENUM (
    'confirmation_token',
    'reauthentication_token',
    'recovery_token',
    'email_change_token_new',
    'email_change_token_current',
    'phone_change_token'
);


ALTER TYPE auth.one_time_token_type OWNER TO supabase_auth_admin;

--
-- Name: app_role; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.app_role AS ENUM (
    'user',
    'admin',
    'medical_staff',
    'organization_team',
    'scholar'
);


ALTER TYPE public.app_role OWNER TO postgres;

--
-- Name: TYPE app_role; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TYPE public.app_role IS 'Application role: regular user, medical staff, organization team member, or protected administrator.';


--
-- Name: bus_boarding_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.bus_boarding_status AS ENUM (
    'read',
    'on_way',
    'boarded',
    'problem'
);


ALTER TYPE public.bus_boarding_status OWNER TO postgres;

--
-- Name: member_type; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.member_type AS ENUM (
    'brother',
    'sister'
);


ALTER TYPE public.member_type OWNER TO postgres;

--
-- Name: trip_group_location_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.trip_group_location_status AS ENUM (
    'pending',
    'shared',
    'declined'
);


ALTER TYPE public.trip_group_location_status OWNER TO postgres;

--
-- Name: trip_guidance_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.trip_guidance_status AS ENUM (
    'on_way',
    'almost_there',
    'at_meeting_point',
    'problem',
    'lost',
    'medical_help'
);


ALTER TYPE public.trip_guidance_status OWNER TO postgres;

--
-- Name: action; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE',
    'TRUNCATE',
    'ERROR'
);


ALTER TYPE realtime.action OWNER TO supabase_realtime_admin;

--
-- Name: equality_op; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.equality_op AS ENUM (
    'eq',
    'neq',
    'lt',
    'lte',
    'gt',
    'gte',
    'in',
    'like',
    'ilike',
    'is',
    'match',
    'imatch',
    'isdistinct'
);


ALTER TYPE realtime.equality_op OWNER TO supabase_realtime_admin;

--
-- Name: user_defined_filter; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.user_defined_filter AS (
	column_name text,
	op realtime.equality_op,
	value text,
	negate boolean
);


ALTER TYPE realtime.user_defined_filter OWNER TO supabase_realtime_admin;

--
-- Name: wal_column; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.wal_column AS (
	name text,
	type_name text,
	type_oid oid,
	value jsonb,
	is_pkey boolean,
	is_selectable boolean
);


ALTER TYPE realtime.wal_column OWNER TO supabase_realtime_admin;

--
-- Name: wal_rls; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.wal_rls AS (
	wal jsonb,
	is_rls_enabled boolean,
	subscription_ids uuid[],
	errors text[]
);


ALTER TYPE realtime.wal_rls OWNER TO supabase_realtime_admin;

--
-- Name: buckettype; Type: TYPE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TYPE storage.buckettype AS ENUM (
    'STANDARD',
    'ANALYTICS',
    'VECTOR'
);


ALTER TYPE storage.buckettype OWNER TO supabase_storage_admin;

--
-- Name: email(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.email() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select
  coalesce(
    nullif(current_setting('request.jwt.claim.email', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'email')
  )::text
$$;


ALTER FUNCTION auth.email() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION email(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.email() IS 'Deprecated. Use auth.jwt() -> ''email'' instead.';


--
-- Name: jwt(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.jwt() RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select
    coalesce(
        nullif(current_setting('request.jwt.claim', true), ''),
        nullif(current_setting('request.jwt.claims', true), '')
    )::jsonb
$$;


ALTER FUNCTION auth.jwt() OWNER TO supabase_auth_admin;

--
-- Name: role(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.role() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select
  coalesce(
    nullif(current_setting('request.jwt.claim.role', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'role')
  )::text
$$;


ALTER FUNCTION auth.role() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION role(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.role() IS 'Deprecated. Use auth.jwt() -> ''role'' instead.';


--
-- Name: uid(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.uid() RETURNS uuid
    LANGUAGE sql STABLE
    AS $$
  select
  coalesce(
    nullif(current_setting('request.jwt.claim.sub', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'sub')
  )::uuid
$$;


ALTER FUNCTION auth.uid() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION uid(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.uid() IS 'Deprecated. Use auth.jwt() -> ''sub'' instead.';


--
-- Name: grant_pg_cron_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_cron_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF EXISTS (
    SELECT
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_cron'
  )
  THEN
    grant usage on schema cron to postgres with grant option;

    alter default privileges in schema cron grant all on tables to postgres with grant option;
    alter default privileges in schema cron grant all on functions to postgres with grant option;
    alter default privileges in schema cron grant all on sequences to postgres with grant option;

    alter default privileges for user supabase_admin in schema cron grant all
        on sequences to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on tables to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on functions to postgres with grant option;

    grant all privileges on all tables in schema cron to postgres with grant option;
    revoke all on table cron.job from postgres;
    grant select on table cron.job to postgres with grant option;
  END IF;
END;
$$;


ALTER FUNCTION extensions.grant_pg_cron_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_cron_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_cron_access() IS 'Grants access to pg_cron';


--
-- Name: grant_pg_graphql_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_graphql_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $_$
begin
    if not exists (
        select 1
        from pg_event_trigger_ddl_commands() ev
        join pg_catalog.pg_extension e on ev.objid = e.oid
        where e.extname = 'pg_graphql'
    ) then
        return;
    end if;

    drop function if exists graphql_public.graphql;
    create or replace function graphql_public.graphql(
        "operationName" text default null,
        query text default null,
        variables jsonb default null,
        extensions jsonb default null
    )
        returns jsonb
        language sql
    as $$
        select graphql.resolve(
            query := query,
            variables := coalesce(variables, '{}'),
            "operationName" := "operationName",
            extensions := extensions
        );
    $$;

    -- Attach the wrapper to the extension so DROP EXTENSION cascades to it,
    -- which in turn triggers set_graphql_placeholder to reinstall the "not enabled" stub.
    alter extension pg_graphql add function graphql_public.graphql(text, text, jsonb, jsonb);

    grant usage on schema graphql to postgres, anon, authenticated, service_role;
    grant execute on function graphql.resolve to postgres, anon, authenticated, service_role;
    grant usage on schema graphql to postgres with grant option;
    grant usage on schema graphql_public to postgres with grant option;
end;
$_$;


ALTER FUNCTION extensions.grant_pg_graphql_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_graphql_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_graphql_access() IS 'Grants access to pg_graphql';


--
-- Name: grant_pg_net_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_net_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_net'
  )
  THEN
    GRANT USAGE ON SCHEMA net TO supabase_functions_admin, postgres, anon, authenticated, service_role;

    ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;
    ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;

    ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;
    ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;

    REVOKE ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;
    REVOKE ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;

    GRANT EXECUTE ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
    GRANT EXECUTE ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
  END IF;
END;
$$;


ALTER FUNCTION extensions.grant_pg_net_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_net_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_net_access() IS 'Grants access to pg_net';


--
-- Name: pgrst_ddl_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_ddl_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  cmd record;
BEGIN
  FOR cmd IN SELECT * FROM pg_event_trigger_ddl_commands()
  LOOP
    IF cmd.command_tag IN (
      'CREATE SCHEMA', 'ALTER SCHEMA'
    , 'CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO', 'ALTER TABLE'
    , 'CREATE FOREIGN TABLE', 'ALTER FOREIGN TABLE'
    , 'CREATE VIEW', 'ALTER VIEW'
    , 'CREATE MATERIALIZED VIEW', 'ALTER MATERIALIZED VIEW'
    , 'CREATE FUNCTION', 'ALTER FUNCTION'
    , 'CREATE TRIGGER'
    , 'CREATE TYPE', 'ALTER TYPE'
    , 'CREATE RULE'
    , 'COMMENT'
    )
    -- don't notify in case of CREATE TEMP table or other objects created on pg_temp
    AND cmd.schema_name is distinct from 'pg_temp'
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_ddl_watch() OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_drop_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  obj record;
BEGIN
  FOR obj IN SELECT * FROM pg_event_trigger_dropped_objects()
  LOOP
    IF obj.object_type IN (
      'schema'
    , 'table'
    , 'foreign table'
    , 'view'
    , 'materialized view'
    , 'function'
    , 'trigger'
    , 'type'
    , 'rule'
    )
    AND obj.is_temporary IS false -- no pg_temp objects
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_drop_watch() OWNER TO supabase_admin;

--
-- Name: set_graphql_placeholder(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.set_graphql_placeholder() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $_$
    DECLARE
    graphql_is_dropped bool;
    BEGIN
    graphql_is_dropped = (
        SELECT ev.schema_name = 'graphql_public'
        FROM pg_event_trigger_dropped_objects() AS ev
        WHERE ev.schema_name = 'graphql_public'
    );

    IF graphql_is_dropped
    THEN
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language plpgsql
        as $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;
    END IF;

    END;
$_$;


ALTER FUNCTION extensions.set_graphql_placeholder() OWNER TO supabase_admin;

--
-- Name: FUNCTION set_graphql_placeholder(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.set_graphql_placeholder() IS 'Reintroduces placeholder function for graphql_public.graphql';


--
-- Name: graphql(text, text, jsonb, jsonb); Type: FUNCTION; Schema: graphql_public; Owner: supabase_admin
--

CREATE FUNCTION graphql_public.graphql("operationName" text DEFAULT NULL::text, query text DEFAULT NULL::text, variables jsonb DEFAULT NULL::jsonb, extensions jsonb DEFAULT NULL::jsonb) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;


ALTER FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) OWNER TO supabase_admin;

--
-- Name: get_auth(text); Type: FUNCTION; Schema: pgbouncer; Owner: supabase_admin
--

CREATE FUNCTION pgbouncer.get_auth(p_usename text) RETURNS TABLE(username text, password text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $_$
begin
    raise debug 'PgBouncer auth request: %', p_usename;

    return query
    select
        rolname::text,
        case when rolvaliduntil < now()
            then null
            else rolpassword::text
        end
    from pg_authid
    where rolname=$1 and rolcanlogin;
end;
$_$;


ALTER FUNCTION pgbouncer.get_auth(p_usename text) OWNER TO supabase_admin;

--
-- Name: close_group_check_as(uuid, bigint, double precision); Type: FUNCTION; Schema: phase5_test; Owner: postgres
--

CREATE FUNCTION phase5_test.close_group_check_as(p_user_id uuid, p_check_id bigint, p_hold_seconds double precision) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  perform set_config('request.jwt.claim.sub', p_user_id::text, true);
  perform public.close_group_check(p_check_id);
  perform pg_catalog.pg_sleep(p_hold_seconds);
  return 'ok';
exception
  when others then
    return sqlstate;
end;
$$;


ALTER FUNCTION phase5_test.close_group_check_as(p_user_id uuid, p_check_id bigint, p_hold_seconds double precision) OWNER TO postgres;

--
-- Name: demote_as(uuid, uuid, double precision); Type: FUNCTION; Schema: phase5_test; Owner: postgres
--

CREATE FUNCTION phase5_test.demote_as(p_caller_user_id uuid, p_target_user_id uuid, p_hold_seconds double precision) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  perform set_config('request.jwt.claim.sub', p_caller_user_id::text, true);
  perform public.admin_set_user_role(p_target_user_id, 'user'::public.app_role);
  perform pg_catalog.pg_sleep(p_hold_seconds);
  return 'ok';
exception
  when others then
    return sqlstate;
end;
$$;


ALTER FUNCTION phase5_test.demote_as(p_caller_user_id uuid, p_target_user_id uuid, p_hold_seconds double precision) OWNER TO postgres;

--
-- Name: respond_as(uuid, bigint, double precision); Type: FUNCTION; Schema: phase5_test; Owner: postgres
--

CREATE FUNCTION phase5_test.respond_as(p_user_id uuid, p_check_id bigint, p_hold_seconds double precision) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  perform set_config('request.jwt.claim.sub', p_user_id::text, true);
  perform public.respond_to_group_check(p_check_id, true);
  perform pg_catalog.pg_sleep(p_hold_seconds);
  return 'ok';
exception
  when others then
    return sqlstate;
end;
$$;


ALTER FUNCTION phase5_test.respond_as(p_user_id uuid, p_check_id bigint, p_hold_seconds double precision) OWNER TO postgres;

--
-- Name: submit_question_as(uuid, bigint, text, double precision); Type: FUNCTION; Schema: phase5_test; Owner: postgres
--

CREATE FUNCTION phase5_test.submit_question_as(p_user_id uuid, p_round_id bigint, p_question text, p_delay_seconds double precision) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  perform set_config('request.jwt.claim.sub', p_user_id::text, true);
  perform pg_catalog.pg_sleep(p_delay_seconds);
  perform public.submit_anonymous_question(p_round_id, p_question);
  return 'ok';
exception
  when others then
    return sqlstate;
end;
$$;


ALTER FUNCTION phase5_test.submit_question_as(p_user_id uuid, p_round_id bigint, p_question text, p_delay_seconds double precision) OWNER TO postgres;

--
-- Name: delete_auth_user(uuid, double precision); Type: FUNCTION; Schema: phase6_test; Owner: postgres
--

CREATE FUNCTION phase6_test.delete_auth_user(p_user_id uuid, p_hold_seconds double precision) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  delete from auth.users where id = p_user_id;
  perform pg_catalog.pg_sleep(p_hold_seconds);
  return 'ok';
exception
  when others then
    return sqlstate;
end;
$$;


ALTER FUNCTION phase6_test.delete_auth_user(p_user_id uuid, p_hold_seconds double precision) OWNER TO postgres;

--
-- Name: close_as(uuid, bigint, double precision); Type: FUNCTION; Schema: phase8_test; Owner: postgres
--

CREATE FUNCTION phase8_test.close_as(p_admin_user_id uuid, p_boarding_id bigint, p_hold_seconds double precision) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  perform set_config('request.jwt.claim.sub', p_admin_user_id::text, true);
  perform public.admin_close_bus_boarding(p_boarding_id);
  perform pg_catalog.pg_sleep(p_hold_seconds);
  return 'ok';
exception
  when others then
    return sqlstate;
end;
$$;


ALTER FUNCTION phase8_test.close_as(p_admin_user_id uuid, p_boarding_id bigint, p_hold_seconds double precision) OWNER TO postgres;

--
-- Name: respond_as(uuid, bigint, bigint, double precision); Type: FUNCTION; Schema: phase8_test; Owner: postgres
--

CREATE FUNCTION phase8_test.respond_as(p_user_id uuid, p_boarding_id bigint, p_participant_id bigint, p_hold_seconds double precision) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  perform set_config('request.jwt.claim.sub', p_user_id::text, true);
  perform public.respond_to_bus_boarding(p_boarding_id, p_participant_id, 'read');
  perform public.respond_to_bus_boarding(p_boarding_id, p_participant_id, 'on_way');
  perform public.respond_to_bus_boarding(p_boarding_id, p_participant_id, 'boarded');
  perform pg_catalog.pg_sleep(p_hold_seconds);
  return 'ok';
exception
  when others then
    return sqlstate;
end;
$$;


ALTER FUNCTION phase8_test.respond_as(p_user_id uuid, p_boarding_id bigint, p_participant_id bigint, p_hold_seconds double precision) OWNER TO postgres;

--
-- Name: acknowledge_wake_up_call(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.acknowledge_wake_up_call(p_call_id bigint) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  perform 1 from public.wake_up_calls where id = p_call_id and closed_at is null
    and activated_at is not null and scheduled_for <= now() for update;
  if not found then raise exception 'Active wake-up call not found.' using errcode = 'P0002'; end if;
  update public.wake_up_call_recipients set acknowledged_at = coalesce(acknowledged_at, now())
    where call_id = p_call_id and user_id = (select auth.uid());
  if not found then raise exception 'Recipient not found.' using errcode = '42501'; end if;
end;
$$;


ALTER FUNCTION public.acknowledge_wake_up_call(p_call_id bigint) OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: trip_guidance_responses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trip_guidance_responses (
    id bigint NOT NULL,
    trip_id bigint NOT NULL,
    guidance_id bigint NOT NULL,
    participant_id bigint NOT NULL,
    status public.trip_guidance_status NOT NULL,
    acknowledged_by_profile_id bigint,
    acknowledged_by_display_name text,
    acknowledged_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT only_problem_status_can_be_acknowledged CHECK (((acknowledged_at IS NULL) OR (status = 'problem'::public.trip_guidance_status))),
    CONSTRAINT trip_guidance_acknowledgement_complete CHECK ((((acknowledged_by_display_name IS NULL) AND (acknowledged_at IS NULL)) OR ((acknowledged_by_display_name IS NOT NULL) AND (acknowledged_at IS NOT NULL)))),
    CONSTRAINT trip_guidance_responses_acknowledged_by_display_name_check CHECK (((acknowledged_by_display_name IS NULL) OR ((char_length(btrim(acknowledged_by_display_name)) >= 2) AND (char_length(btrim(acknowledged_by_display_name)) <= 80))))
);


ALTER TABLE public.trip_guidance_responses OWNER TO postgres;

--
-- Name: TABLE trip_guidance_responses; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.trip_guidance_responses IS 'Latest meeting-point status for one physical participant at one itinerary point.';


--
-- Name: COLUMN trip_guidance_responses.acknowledged_by_display_name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.trip_guidance_responses.acknowledged_by_display_name IS 'Leader name captured when a problem is explicitly acknowledged, so the reporting participant can see who took the case.';


--
-- Name: admin_acknowledge_trip_guidance_problem(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_acknowledge_trip_guidance_problem(p_response_id bigint) RETURNS public.trip_guidance_responses
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  actor_display_name text;
  saved_response public.trip_guidance_responses;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  select profiles.id, profiles.display_name
  into actor_profile_id, actor_display_name
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  perform 1
  from public.trip_guidance_responses as responses
  join public.trip_guidance_updates as guidance on guidance.id = responses.guidance_id
  where responses.id = p_response_id
    and responses.status = 'problem'
    and guidance.closed_at is null
  for update of responses;

  if not found then
    raise exception 'Active problem report not found.' using errcode = 'P0002';
  end if;

  update public.trip_guidance_responses
  set
    acknowledged_by_profile_id = actor_profile_id,
    acknowledged_by_display_name = actor_display_name,
    acknowledged_at = now()
  where id = p_response_id
  returning * into saved_response;

  return saved_response;
end;
$$;


ALTER FUNCTION public.admin_acknowledge_trip_guidance_problem(p_response_id bigint) OWNER TO postgres;

--
-- Name: trips; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trips (
    id bigint NOT NULL,
    name text NOT NULL,
    created_by_profile_id bigint,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    archived_at timestamp with time zone,
    bus_setup_deleted_at timestamp with time zone,
    bus_selection_started_at timestamp with time zone,
    CONSTRAINT trips_archived_after_creation CHECK (((archived_at IS NULL) OR (archived_at >= created_at))),
    CONSTRAINT trips_name_check CHECK (((char_length(btrim(name)) >= 3) AND (char_length(btrim(name)) <= 120)))
);


ALTER TABLE public.trips OWNER TO postgres;

--
-- Name: TABLE trips; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.trips IS 'Travel groups. At most one trip is active at a time.';


--
-- Name: COLUMN trips.bus_setup_deleted_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.trips.bus_setup_deleted_at IS 'When the archived bus setup was removed from reusable arrangements. Trip history remains available.';


--
-- Name: COLUMN trips.bus_selection_started_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.trips.bus_selection_started_at IS 'Null while buses are prepared; set once by an admin to release self-service selection and its notification.';


--
-- Name: admin_archive_trip(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_archive_trip(p_trip_id bigint) RETURNS public.trips
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  archived_trip public.trips;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  perform 1
  from public.trips as trips
  where trips.id = p_trip_id
    and trips.archived_at is null
  for update;

  if not found then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;

  if exists (
    select 1
    from public.bus_boardings as boardings
    where boardings.trip_id = p_trip_id
      and boardings.closed_at is null
  ) then
    raise exception 'Close the active boarding before archiving the trip.' using errcode = '55000';
  end if;

  update public.trips
  set archived_at = now()
  where id = p_trip_id
  returning * into archived_trip;

  return archived_trip;
end;
$$;


ALTER FUNCTION public.admin_archive_trip(p_trip_id bigint) OWNER TO postgres;

--
-- Name: trip_navigation_destinations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trip_navigation_destinations (
    id bigint NOT NULL,
    trip_id bigint,
    name text NOT NULL,
    details text,
    latitude double precision NOT NULL,
    longitude double precision NOT NULL,
    sort_order integer DEFAULT 0 NOT NULL,
    created_by_profile_id bigint,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    archived_at timestamp with time zone,
    CONSTRAINT trip_navigation_destinations_details_check CHECK (((details IS NULL) OR ((char_length(btrim(details)) >= 1) AND (char_length(btrim(details)) <= 500)))),
    CONSTRAINT trip_navigation_destinations_latitude_check CHECK (((latitude >= ('-90'::integer)::double precision) AND (latitude <= (90)::double precision))),
    CONSTRAINT trip_navigation_destinations_longitude_check CHECK (((longitude >= ('-180'::integer)::double precision) AND (longitude <= (180)::double precision))),
    CONSTRAINT trip_navigation_destinations_name_check CHECK (((char_length(btrim(name)) >= 2) AND (char_length(btrim(name)) <= 120))),
    CONSTRAINT trip_navigation_destinations_sort_order_check CHECK ((sort_order >= 0))
);


ALTER TABLE public.trip_navigation_destinations OWNER TO postgres;

--
-- Name: TABLE trip_navigation_destinations; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.trip_navigation_destinations IS 'Admin-managed journey-wide navigation markers, independent of intermediate trips.';


--
-- Name: COLUMN trip_navigation_destinations.trip_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.trip_navigation_destinations.trip_id IS 'Optional historical reference; does not restrict visibility or editing.';


--
-- Name: admin_archive_trip_navigation_destination(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_archive_trip_navigation_destination(p_destination_id bigint) RETURNS public.trip_navigation_destinations
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  saved_destination public.trip_navigation_destinations;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  update public.trip_navigation_destinations
  set archived_at = now()
  where id = p_destination_id and archived_at is null
  returning * into saved_destination;

  if not found then
    raise exception 'Active navigation destination not found.' using errcode = 'P0002';
  end if;

  return saved_destination;
end;
$$;


ALTER FUNCTION public.admin_archive_trip_navigation_destination(p_destination_id bigint) OWNER TO postgres;

--
-- Name: trip_participants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trip_participants (
    id bigint NOT NULL,
    trip_id bigint NOT NULL,
    bus_id bigint,
    profile_id bigint,
    participant_code text NOT NULL,
    display_name text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    assignment_family_id bigint,
    is_on_bus boolean,
    CONSTRAINT trip_participants_display_name_check CHECK (((char_length(btrim(display_name)) >= 2) AND (char_length(btrim(display_name)) <= 80))),
    CONSTRAINT trip_participants_participant_code_check CHECK ((participant_code ~ '^[A-Z0-9][A-Z0-9_-]{1,19}$'::text))
);


ALTER TABLE public.trip_participants OWNER TO postgres;

--
-- Name: TABLE trip_participants; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.trip_participants IS 'Physical participants identified independently from app accounts and optionally linked to one profile.';


--
-- Name: COLUMN trip_participants.participant_code; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.trip_participants.participant_code IS 'Legacy/internal stable key. It is generated by the current admin workflow and is not shown or entered in the UI.';


--
-- Name: COLUMN trip_participants.assignment_family_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.trip_participants.assignment_family_id IS 'Optional snapshot marker indicating that this account was assigned through an account family.';


--
-- Name: COLUMN trip_participants.is_on_bus; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.trip_participants.is_on_bus IS 'Own-account confirmation for the assigned bus: true aboard, false not aboard, null unanswered. Reset on bus changes.';


--
-- Name: admin_assign_trip_family(bigint, bigint, bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_assign_trip_family(p_trip_id bigint, p_bus_id bigint, p_family_id bigint) RETURNS SETOF public.trip_participants
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  family_profile record;
  saved_assignment public.trip_participants;
  saved_assignment_ids int8[] := '{}'::int8[];
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  perform pg_advisory_xact_lock(2026090600);

  if not exists (
    select 1
    from public.trips as trips
    where trips.id = p_trip_id
      and trips.archived_at is null
  ) then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;

  if not exists (
    select 1
    from public.trip_buses as buses
    where buses.id = p_bus_id
      and buses.trip_id = p_trip_id
  ) then
    raise exception 'Bus does not belong to the active trip.' using errcode = '23503';
  end if;

  if not exists (
    select 1
    from public.account_families as families
    where families.id = p_family_id
  ) then
    raise exception 'Account family not found.' using errcode = 'P0002';
  end if;

  if not exists (
    select 1
    from public.profiles as profiles
    where profiles.family_id = p_family_id
  ) then
    raise exception 'The selected family has no accounts.' using errcode = '22023';
  end if;

  if exists (
    select 1
    from public.bus_boardings as boardings
    where boardings.trip_id = p_trip_id
      and boardings.closed_at is null
  ) then
    raise exception 'Close the active boarding before changing bus assignments.'
      using errcode = '55000';
  end if;

  if exists (
    select 1
    from public.trip_buses as buses
    join public.trip_participants as leaders
      on leaders.id = buses.leader_participant_id
    join public.profiles as profiles
      on profiles.id = leaders.profile_id
    where buses.trip_id = p_trip_id
      and buses.id <> p_bus_id
      and profiles.family_id = p_family_id
  ) then
    raise exception 'A family member leads another bus.' using errcode = '55000';
  end if;

  for family_profile in
    select profiles.id
    from public.profiles as profiles
    where profiles.family_id = p_family_id
    order by profiles.id
    for update
  loop
    select *
    into saved_assignment
    from public.ensure_trip_profile_bus_assignment(
      p_trip_id,
      p_bus_id,
      family_profile.id,
      p_family_id
    );
    saved_assignment_ids := array_append(saved_assignment_ids, saved_assignment.id);
  end loop;

  return query
  select participants.*
  from public.trip_participants as participants
  where participants.id = any(saved_assignment_ids)
  order by participants.display_name, participants.id;
end;
$$;


ALTER FUNCTION public.admin_assign_trip_family(p_trip_id bigint, p_bus_id bigint, p_family_id bigint) OWNER TO postgres;

--
-- Name: admin_assign_trip_group(bigint, bigint, bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_assign_trip_group(p_trip_id bigint, p_bus_id bigint, p_group_id bigint) RETURNS SETOF public.trip_participants
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select * from public.admin_assign_trip_group(p_trip_id, p_bus_id, p_group_id, null::uuid);
$$;


ALTER FUNCTION public.admin_assign_trip_group(p_trip_id bigint, p_bus_id bigint, p_group_id bigint) OWNER TO postgres;

--
-- Name: admin_assign_trip_group(bigint, bigint, bigint, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_assign_trip_group(p_trip_id bigint, p_bus_id bigint, p_group_id bigint, p_leader_user_id uuid) RETURNS SETOF public.trip_participants
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  group_profile record;
  group_leader_profile_ids bigint[];
  selected_leader_profile_id bigint;
  selected_leader_participant_id bigint;
  member_profile_ids bigint[];
  saved_assignment public.trip_participants;
  saved_assignment_ids bigint[] := '{}';
begin
  if (select auth.uid()) is null or not coalesce((select public.is_admin()), false) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  -- Match existing bus mutations and independent group edits/deletions.
  perform pg_advisory_xact_lock(2026090600);
  perform pg_advisory_xact_lock(20261008, 1);

  -- Boarding creation and trip archival also lock this row. Neither can cross
  -- the membership snapshot and assignment writes below.
  perform 1 from public.trips
  where id = p_trip_id and archived_at is null
  for update;
  if not found then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;

  if not exists (
    select 1 from public.trip_buses where id = p_bus_id and trip_id = p_trip_id
  ) then
    raise exception 'Bus does not belong to the active trip.' using errcode = '23503';
  end if;

  if exists (
    select 1 from public.bus_boardings where trip_id = p_trip_id and closed_at is null
  ) then
    raise exception 'Close the active boarding before changing bus assignments.' using errcode = '55000';
  end if;

  if not exists (select 1 from public.organization_groups where id = p_group_id) then
    raise exception 'Group not found.' using errcode = 'P0002';
  end if;

  -- Lock registered profiles so a concurrent account deletion cannot produce
  -- a partially resolved group. Leadership is already included in membership.
  perform profiles.id
  from public.profiles as profiles
  join public.organization_group_members as members on members.user_id = profiles.user_id
  where members.group_id = p_group_id
  order by profiles.id
  for update of profiles;

  select array_agg(profiles.id order by profiles.id)
  into member_profile_ids
  from public.profiles as profiles
  join public.organization_group_members as members on members.user_id = profiles.user_id
  where members.group_id = p_group_id;

  if coalesce(cardinality(member_profile_ids), 0) = 0 then
    raise exception 'The selected group has no accounts.' using errcode = '22023';
  end if;

  select array_agg(profiles.id order by profiles.id)
  into group_leader_profile_ids
  from public.profiles as profiles
  join public.organization_group_members as members on members.user_id = profiles.user_id
  where members.group_id = p_group_id and members.is_leader;

  if coalesce(cardinality(group_leader_profile_ids), 0) = 0 then
    raise exception 'The selected group has no leader.' using errcode = '22023';
  end if;

  if p_leader_user_id is null then
    if cardinality(group_leader_profile_ids) <> 1 then
      raise exception 'Select a group leader to lead the bus.' using errcode = '22023';
    end if;
    selected_leader_profile_id := group_leader_profile_ids[1];
  else
    select profiles.id into selected_leader_profile_id
    from public.profiles as profiles
    where profiles.user_id = p_leader_user_id and profiles.id = any(group_leader_profile_ids);
    if selected_leader_profile_id is null then
      raise exception 'Selected group leader not found.' using errcode = '22023';
    end if;
  end if;

  if exists (
    select 1 from public.trip_buses as buses
    join public.trip_participants as leaders on leaders.id = buses.leader_participant_id
    where buses.trip_id = p_trip_id and buses.id <> p_bus_id
      and leaders.profile_id = any(member_profile_ids)
  ) then
    raise exception 'A group member leads another bus.' using errcode = '55000';
  end if;

  -- Keep existing family assignment units together. Group membership can have
  -- changed independently since a family was assigned to this trip.
  if exists (
    select 1 from public.trip_participants as outside_member
    where outside_member.trip_id = p_trip_id
      and outside_member.bus_id is distinct from p_bus_id
      and (outside_member.profile_id is null or not (outside_member.profile_id = any(member_profile_ids)))
      and outside_member.assignment_family_id in (
        select member.assignment_family_id from public.trip_participants as member
        where member.trip_id = p_trip_id and member.profile_id = any(member_profile_ids)
      )
  ) then
    raise exception 'The group would split an existing family bus assignment.' using errcode = '55000';
  end if;

  for group_profile in
    select profiles.id,
      (select participants.assignment_family_id from public.trip_participants as participants
       where participants.trip_id = p_trip_id and participants.profile_id = profiles.id
       order by participants.updated_at desc, participants.id desc limit 1) as family_id
    from public.profiles as profiles
    where profiles.id = any(member_profile_ids)
    order by profiles.id
  loop
    select * into saved_assignment
    from public.ensure_trip_profile_bus_assignment(p_trip_id, p_bus_id, group_profile.id, group_profile.family_id);
    saved_assignment_ids := array_append(saved_assignment_ids, saved_assignment.id);
    if group_profile.id = selected_leader_profile_id then
      selected_leader_participant_id := saved_assignment.id;
    end if;
  end loop;

  -- Replacing the target bus leader leaves the former leader's assignment intact.
  update public.trip_buses set leader_participant_id = selected_leader_participant_id
  where id = p_bus_id and trip_id = p_trip_id;

  return query select participants.* from public.trip_participants as participants
  where participants.id = any(saved_assignment_ids)
  order by participants.display_name, participants.id;
end;
$$;


ALTER FUNCTION public.admin_assign_trip_group(p_trip_id bigint, p_bus_id bigint, p_group_id bigint, p_leader_user_id uuid) OWNER TO postgres;

--
-- Name: admin_assign_trip_person(bigint, bigint, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_assign_trip_person(p_trip_id bigint, p_bus_id bigint, p_user_id uuid) RETURNS public.trip_participants
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  linked_profile_id int8;
  saved_assignment public.trip_participants;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  perform pg_advisory_xact_lock(2026090600);

  if not exists (
    select 1
    from public.trips as trips
    where trips.id = p_trip_id
      and trips.archived_at is null
  ) then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;

  if not exists (
    select 1
    from public.trip_buses as buses
    where buses.id = p_bus_id
      and buses.trip_id = p_trip_id
  ) then
    raise exception 'Bus does not belong to the active trip.' using errcode = '23503';
  end if;

  if exists (
    select 1
    from public.bus_boardings as boardings
    where boardings.trip_id = p_trip_id
      and boardings.closed_at is null
  ) then
    raise exception 'Close the active boarding before changing bus assignments.'
      using errcode = '55000';
  end if;

  select profiles.id
  into linked_profile_id
  from public.profiles as profiles
  where profiles.user_id = p_user_id;

  if linked_profile_id is null then
    raise exception 'Profile not found.' using errcode = 'P0002';
  end if;

  if exists (
    select 1
    from public.trip_participants as participants
    where participants.trip_id = p_trip_id
      and participants.profile_id = linked_profile_id
      and participants.assignment_family_id is not null
  ) then
    raise exception 'This person is already assigned through a family.'
      using errcode = '55000';
  end if;

  select *
  into saved_assignment
  from public.ensure_trip_profile_bus_assignment(
    p_trip_id,
    p_bus_id,
    linked_profile_id,
    null
  );

  return saved_assignment;
end;
$$;


ALTER FUNCTION public.admin_assign_trip_person(p_trip_id bigint, p_bus_id bigint, p_user_id uuid) OWNER TO postgres;

--
-- Name: bus_boardings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bus_boardings (
    id bigint NOT NULL,
    trip_id bigint NOT NULL,
    title text NOT NULL,
    departure_at timestamp with time zone NOT NULL,
    created_by_profile_id bigint,
    opened_at timestamp with time zone DEFAULT now() NOT NULL,
    closed_at timestamp with time zone,
    reminder_interval_minutes smallint DEFAULT 5 NOT NULL,
    urgent_before_minutes smallint DEFAULT 5 NOT NULL,
    CONSTRAINT bus_boardings_closed_after_opening CHECK (((closed_at IS NULL) OR (closed_at >= opened_at))),
    CONSTRAINT bus_boardings_reminder_interval_minutes_check CHECK (((reminder_interval_minutes >= 1) AND (reminder_interval_minutes <= 60))),
    CONSTRAINT bus_boardings_title_check CHECK (((char_length(btrim(title)) >= 3) AND (char_length(btrim(title)) <= 120))),
    CONSTRAINT bus_boardings_urgent_before_minutes_check CHECK (((urgent_before_minutes >= 1) AND (urgent_before_minutes <= 60)))
);


ALTER TABLE public.bus_boardings OWNER TO postgres;

--
-- Name: TABLE bus_boardings; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.bus_boardings IS 'Time-bounded boarding rounds shared by every bus in one trip.';


--
-- Name: COLUMN bus_boardings.reminder_interval_minutes; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.bus_boardings.reminder_interval_minutes IS 'Interval for the next missing general-alarm status. Delivery remains subject to platform notification settings.';


--
-- Name: COLUMN bus_boardings.urgent_before_minutes; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.bus_boardings.urgent_before_minutes IS 'Time before departure at which clients present the alarm as urgent.';


--
-- Name: admin_close_bus_boarding(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_close_bus_boarding(p_boarding_id bigint) RETURNS public.bus_boardings
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  closed_boarding public.bus_boardings;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  perform 1
  from public.bus_boardings as boardings
  where boardings.id = p_boarding_id
    and boardings.closed_at is null
  for update;

  if not found then
    raise exception 'Active boarding not found.' using errcode = 'P0002';
  end if;

  update public.bus_boardings
  set closed_at = now()
  where id = p_boarding_id
  returning * into closed_boarding;

  return closed_boarding;
end;
$$;


ALTER FUNCTION public.admin_close_bus_boarding(p_boarding_id bigint) OWNER TO postgres;

--
-- Name: admin_close_wake_up_call(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_close_wake_up_call(p_call_id bigint) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if not coalesce((select public.is_admin()), false) then raise exception 'Admin access required.' using errcode = '42501'; end if;
  update public.wake_up_calls set closed_at = now() where id = p_call_id and closed_at is null;
  if not found then raise exception 'Active wake-up call not found.' using errcode = 'P0002'; end if;
end;
$$;


ALTER FUNCTION public.admin_close_wake_up_call(p_call_id bigint) OWNER TO postgres;

--
-- Name: admin_copy_trip_bus_setup(bigint, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_copy_trip_bus_setup(p_source_trip_id bigint, p_name text) RETURNS public.trips
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  copied_family_id int8;
  created_trip public.trips;
  leader_assignment public.trip_participants;
  leader_profile_id int8;
  saved_assignment public.trip_participants;
  source_assignment record;
  source_bus record;
  source_bus_ids int8[] := '{}'::int8[];
  target_bus_id int8;
  target_bus_ids int8[] := '{}'::int8[];
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  perform pg_advisory_xact_lock(2026090600);

  if not exists (
    select 1
    from public.trips as trips
    where trips.id = p_source_trip_id
      and trips.archived_at is not null
      and trips.bus_setup_deleted_at is null
  ) then
    raise exception 'Closed source trip not found.' using errcode = 'P0002';
  end if;

  select profiles.id
  into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  insert into public.trips (name, created_by_profile_id)
  values (btrim(p_name), actor_profile_id)
  returning * into created_trip;

  for source_bus in
    select buses.*
    from public.trip_buses as buses
    where buses.trip_id = p_source_trip_id
    order by buses.sort_order, buses.id
  loop
    insert into public.trip_buses (trip_id, name, sort_order)
    values (created_trip.id, source_bus.name, source_bus.sort_order)
    returning id into target_bus_id;

    source_bus_ids := array_append(source_bus_ids, source_bus.id);
    target_bus_ids := array_append(target_bus_ids, target_bus_id);
  end loop;

  for source_assignment in
    select distinct on (participants.profile_id)
      participants.assignment_family_id,
      participants.bus_id,
      participants.profile_id
    from public.trip_participants as participants
    where participants.trip_id = p_source_trip_id
      and participants.profile_id is not null
      and participants.bus_id is not null
    order by
      participants.profile_id,
      participants.updated_at desc,
      participants.id desc
  loop
    target_bus_id := target_bus_ids[array_position(source_bus_ids, source_assignment.bus_id)];
    if target_bus_id is null then
      continue;
    end if;

    select case
      when profiles.family_id = source_assignment.assignment_family_id
        then source_assignment.assignment_family_id
      else null
    end
    into copied_family_id
    from public.profiles as profiles
    where profiles.id = source_assignment.profile_id;

    select *
    into saved_assignment
    from public.ensure_trip_profile_bus_assignment(
      created_trip.id,
      target_bus_id,
      source_assignment.profile_id,
      copied_family_id
    );
  end loop;

  for source_bus in
    select buses.*
    from public.trip_buses as buses
    where buses.trip_id = p_source_trip_id
      and buses.leader_participant_id is not null
    order by buses.sort_order, buses.id
  loop
    select participants.profile_id
    into leader_profile_id
    from public.trip_participants as participants
    where participants.id = source_bus.leader_participant_id;

    if leader_profile_id is null then
      continue;
    end if;

    target_bus_id := target_bus_ids[array_position(source_bus_ids, source_bus.id)];

    select participants.assignment_family_id
    into copied_family_id
    from public.trip_participants as participants
    where participants.trip_id = created_trip.id
      and participants.profile_id = leader_profile_id
    order by participants.updated_at desc, participants.id desc
    limit 1;

    select *
    into leader_assignment
    from public.ensure_trip_profile_bus_assignment(
      created_trip.id,
      target_bus_id,
      leader_profile_id,
      copied_family_id
    );

    update public.trip_buses as buses
    set leader_participant_id = leader_assignment.id
    where buses.id = target_bus_id;
  end loop;

  return created_trip;
exception
  when unique_violation then
    raise exception 'An active trip already exists or the trip name is invalid.'
      using errcode = '23505';
end;
$$;


ALTER FUNCTION public.admin_copy_trip_bus_setup(p_source_trip_id bigint, p_name text) OWNER TO postgres;

--
-- Name: shrine_places; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shrine_places (
    id text NOT NULL,
    slug text GENERATED ALWAYS AS (('schrein-'::text || id)) STORED,
    name text NOT NULL,
    city text NOT NULL,
    province text DEFAULT ''::text NOT NULL,
    description text DEFAULT ''::text NOT NULL,
    latitude double precision NOT NULL,
    longitude double precision NOT NULL,
    source_url text DEFAULT ''::text NOT NULL,
    image_url text DEFAULT ''::text NOT NULL,
    verification_status text DEFAULT 'needs_review'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT shrine_image_source CHECK (((image_url = ''::text) OR (source_url <> ''::text))),
    CONSTRAINT shrine_places_city_check CHECK (((char_length(btrim(city)) >= 2) AND (char_length(btrim(city)) <= 100))),
    CONSTRAINT shrine_places_description_check CHECK ((char_length(description) <= 10000)),
    CONSTRAINT shrine_places_id_check CHECK ((id ~ '^custom-[a-z0-9-]{8,100}$'::text)),
    CONSTRAINT shrine_places_image_url_check CHECK (((image_url = ''::text) OR ((char_length(image_url) <= 2000) AND (image_url ~ '^https?://[^[:space:]]+$'::text)))),
    CONSTRAINT shrine_places_latitude_check CHECK (((latitude >= ('-90'::integer)::double precision) AND (latitude <= (90)::double precision))),
    CONSTRAINT shrine_places_longitude_check CHECK (((longitude >= ('-180'::integer)::double precision) AND (longitude <= (180)::double precision))),
    CONSTRAINT shrine_places_name_check CHECK (((char_length(btrim(name)) >= 2) AND (char_length(btrim(name)) <= 200))),
    CONSTRAINT shrine_places_province_check CHECK ((char_length(province) <= 100)),
    CONSTRAINT shrine_places_source_url_check CHECK (((source_url = ''::text) OR ((char_length(source_url) <= 2000) AND (source_url ~ '^https?://[^[:space:]]+$'::text)))),
    CONSTRAINT shrine_places_verification_status_check CHECK ((verification_status = 'needs_review'::text))
);


ALTER TABLE public.shrine_places OWNER TO postgres;

--
-- Name: admin_create_shrine(jsonb); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_create_shrine(p_entry jsonb) RETURNS public.shrine_places
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  saved public.shrine_places;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  if jsonb_typeof(p_entry) is distinct from 'object' then
    raise exception 'Invalid shrine.' using errcode = '22023';
  end if;

  insert into public.shrine_places (id, name, city, province, description, latitude, longitude, source_url, image_url)
  values (p_entry ->> 'id', btrim(p_entry ->> 'name'), btrim(p_entry ->> 'city'),
    btrim(coalesce(p_entry ->> 'province', '')), btrim(coalesce(p_entry ->> 'description', '')),
    (p_entry ->> 'latitude')::double precision, (p_entry ->> 'longitude')::double precision,
    btrim(coalesce(p_entry ->> 'source_url', '')), btrim(coalesce(p_entry ->> 'image_url', '')))
  on conflict (id) do nothing;

  -- Retrying a request whose response was lost must not create a duplicate or change an entry.
  select * into strict saved from public.shrine_places where id = p_entry ->> 'id';
  if saved.name is distinct from btrim(p_entry ->> 'name')
    or saved.city is distinct from btrim(p_entry ->> 'city')
    or saved.province is distinct from btrim(coalesce(p_entry ->> 'province', ''))
    or saved.description is distinct from btrim(coalesce(p_entry ->> 'description', ''))
    or saved.latitude is distinct from (p_entry ->> 'latitude')::double precision
    or saved.longitude is distinct from (p_entry ->> 'longitude')::double precision
    or saved.source_url is distinct from btrim(coalesce(p_entry ->> 'source_url', ''))
    or saved.image_url is distinct from btrim(coalesce(p_entry ->> 'image_url', '')) then
    raise exception 'This shrine request was already saved with different values. Reload before creating another shrine.' using errcode = '23505';
  end if;
  return saved;
end;
$$;


ALTER FUNCTION public.admin_create_shrine(p_entry jsonb) OWNER TO postgres;

--
-- Name: admin_create_trip(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_create_trip(p_name text) RETURNS public.trips
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  created_trip public.trips;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  insert into public.trips (name, created_by_profile_id)
  values (btrim(p_name), actor_profile_id)
  returning * into created_trip;

  return created_trip;
exception
  when unique_violation then
    raise exception 'An active trip already exists.' using errcode = '23505';
end;
$$;


ALTER FUNCTION public.admin_create_trip(p_name text) OWNER TO postgres;

--
-- Name: trip_buses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trip_buses (
    id bigint NOT NULL,
    trip_id bigint NOT NULL,
    name text NOT NULL,
    sort_order integer DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    leader_participant_id bigint,
    CONSTRAINT trip_buses_name_check CHECK (((char_length(btrim(name)) >= 2) AND (char_length(btrim(name)) <= 60))),
    CONSTRAINT trip_buses_sort_order_check CHECK (((sort_order >= 0) AND (sort_order <= 999)))
);


ALTER TABLE public.trip_buses OWNER TO postgres;

--
-- Name: TABLE trip_buses; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.trip_buses IS 'Named buses belonging to one trip.';


--
-- Name: COLUMN trip_buses.leader_participant_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.trip_buses.leader_participant_id IS 'Registered person designated as leader of this bus.';


--
-- Name: admin_create_trip_bus(bigint, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_create_trip_bus(p_trip_id bigint, p_name text) RETURNS public.trip_buses
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  created_bus public.trip_buses;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  perform pg_advisory_xact_lock(2026090600);
  perform 1 from public.trips
  where id = p_trip_id and archived_at is null for update;
  if not found then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;
  insert into public.trip_buses (trip_id, name, sort_order)
  values (p_trip_id, btrim(p_name), coalesce((
    select max(sort_order) + 1 from public.trip_buses where trip_id = p_trip_id
  ), 0)) returning * into created_bus;
  return created_bus;
end;
$$;


ALTER FUNCTION public.admin_create_trip_bus(p_trip_id bigint, p_name text) OWNER TO postgres;

--
-- Name: admin_create_trip_bus_with_leader(bigint, text, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_create_trip_bus_with_leader(p_trip_id bigint, p_name text, p_leader_user_id uuid) RETURNS public.trip_buses
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  created_bus public.trip_buses;
  existing_family_id int8;
  leader_assignment public.trip_participants;
  leader_profile_id int8;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  perform pg_advisory_xact_lock(2026090600);

  if not exists (
    select 1
    from public.trips as trips
    where trips.id = p_trip_id
      and trips.archived_at is null
  ) then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;

  if exists (
    select 1
    from public.bus_boardings as boardings
    where boardings.trip_id = p_trip_id
      and boardings.closed_at is null
  ) then
    raise exception 'Close the active boarding before adding a bus.'
      using errcode = '55000';
  end if;

  select profiles.id
  into leader_profile_id
  from public.profiles as profiles
  where profiles.user_id = p_leader_user_id;

  if leader_profile_id is null then
    raise exception 'Profile not found.' using errcode = 'P0002';
  end if;

  if exists (
    select 1
    from public.trip_buses as buses
    join public.trip_participants as participants
      on participants.id = buses.leader_participant_id
    where buses.trip_id = p_trip_id
      and participants.profile_id = leader_profile_id
  ) then
    raise exception 'This person already leads another bus.' using errcode = '23505';
  end if;

  select participants.assignment_family_id
  into existing_family_id
  from public.trip_participants as participants
  where participants.trip_id = p_trip_id
    and participants.profile_id = leader_profile_id
  order by participants.updated_at desc, participants.id desc
  limit 1;

  if existing_family_id is not null then
    raise exception 'A person assigned through a family cannot be moved to a new bus alone.'
      using errcode = '55000';
  end if;

  insert into public.trip_buses (trip_id, name, sort_order)
  values (
    p_trip_id,
    btrim(p_name),
    coalesce(
      (select max(buses.sort_order) + 1 from public.trip_buses as buses where buses.trip_id = p_trip_id),
      0
    )
  )
  returning * into created_bus;

  select *
  into leader_assignment
  from public.ensure_trip_profile_bus_assignment(
    p_trip_id,
    created_bus.id,
    leader_profile_id,
    null
  );

  update public.trip_buses as buses
  set leader_participant_id = leader_assignment.id
  where buses.id = created_bus.id
  returning buses.* into created_bus;

  return created_bus;
end;
$$;


ALTER FUNCTION public.admin_create_trip_bus_with_leader(p_trip_id bigint, p_name text, p_leader_user_id uuid) OWNER TO postgres;

--
-- Name: account_families; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.account_families (
    id bigint NOT NULL,
    name text NOT NULL,
    created_by_profile_id bigint,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT account_families_name_check CHECK (((char_length(btrim(name)) >= 2) AND (char_length(btrim(name)) <= 80)))
);


ALTER TABLE public.account_families OWNER TO postgres;

--
-- Name: TABLE account_families; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.account_families IS 'Admin-managed families that group app accounts independently from physical trip groups and represented-person counts.';


--
-- Name: admin_delete_account_family(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_delete_account_family(p_family_id bigint) RETURNS public.account_families
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  deleted_family public.account_families;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  perform pg_advisory_xact_lock(2026083001);

  delete from public.account_families as families
  where families.id = p_family_id
  returning families.* into deleted_family;

  if deleted_family.id is null then
    raise exception 'Account family not found.' using errcode = 'P0002';
  end if;

  return deleted_family;
end;
$$;


ALTER FUNCTION public.admin_delete_account_family(p_family_id bigint) OWNER TO postgres;

--
-- Name: FUNCTION admin_delete_account_family(p_family_id bigint); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.admin_delete_account_family(p_family_id bigint) IS 'Deletes one account family. Member profiles remain and are unassigned through the foreign key.';


--
-- Name: admin_delete_emergency_request(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_delete_emergency_request(p_request_id bigint) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  -- Existing foreign keys also remove receipts and private push attempts.
  delete from public.emergency_requests where id = p_request_id;
  if not found then
    raise exception 'Emergency request not found.' using errcode = 'P0002';
  end if;
end;
$$;


ALTER FUNCTION public.admin_delete_emergency_request(p_request_id bigint) OWNER TO postgres;

--
-- Name: admin_delete_organization_group(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_delete_organization_group(p_group_id bigint) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if not coalesce((select public.is_admin()), false) then raise exception 'Admin access required.' using errcode = '42501'; end if;
  perform pg_advisory_xact_lock(20261008, 1);
  delete from public.organization_groups where id = p_group_id;
  if not found then raise exception 'Group not found.' using errcode = 'P0002'; end if;
end;
$$;


ALTER FUNCTION public.admin_delete_organization_group(p_group_id bigint) OWNER TO postgres;

--
-- Name: admin_delete_trip_bus_setup(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_delete_trip_bus_setup(p_trip_id bigint) RETURNS public.trips
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  saved_trip public.trips;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  -- Share the copy/assignment lock: copying and removing a setup are ordered.
  perform pg_advisory_xact_lock(2026090600);
  select * into saved_trip from public.trips where id = p_trip_id for update;
  if saved_trip.id is null or saved_trip.archived_at is null then
    raise exception 'Saved bus setup not found.' using errcode = 'P0002';
  end if;
  update public.trips set bus_setup_deleted_at = coalesce(bus_setup_deleted_at, now())
  where id = p_trip_id returning * into saved_trip;
  return saved_trip;
end;
$$;


ALTER FUNCTION public.admin_delete_trip_bus_setup(p_trip_id bigint) OWNER TO postgres;

--
-- Name: trip_groups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trip_groups (
    id bigint NOT NULL,
    trip_id bigint NOT NULL,
    name text NOT NULL,
    leader_participant_id bigint NOT NULL,
    created_by_profile_id bigint,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT trip_groups_name_check CHECK (((char_length(btrim(name)) >= 2) AND (char_length(btrim(name)) <= 80)))
);


ALTER TABLE public.trip_groups OWNER TO postgres;

--
-- Name: TABLE trip_groups; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.trip_groups IS 'Admin-created subgroups of physical participants for one active trip.';


--
-- Name: admin_delete_trip_group(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_delete_trip_group(p_group_id bigint) RETURNS public.trip_groups
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  deleted_group public.trip_groups;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  delete from public.trip_groups as groups
  using public.trips as trips
  where groups.id = p_group_id
    and groups.trip_id = trips.id
    and trips.archived_at is null
  returning groups.* into deleted_group;

  if deleted_group is null then
    raise exception 'Trip group not found.' using errcode = 'P0002';
  end if;

  return deleted_group;
end;
$$;


ALTER FUNCTION public.admin_delete_trip_group(p_group_id bigint) OWNER TO postgres;

--
-- Name: admin_delete_user(uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_delete_user(p_user_id uuid) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  deleted_user_id uuid;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  if p_user_id is null then
    raise exception 'A user ID is required.' using errcode = '22023';
  end if;

  if p_user_id = (select auth.uid()) then
    raise exception 'Administrators cannot delete their own account here.'
      using errcode = '22023';
  end if;

  -- Use the same lock as role changes and the existing auth.users deletion
  -- trigger. Recheck the caller after waiting so a demoted/deleted admin
  -- cannot finish a deletion with an obsolete JWT role or profile snapshot.
  perform pg_catalog.pg_advisory_xact_lock(
    pg_catalog.hashtextextended('public.admin_set_user_role', 0)
  );

  if not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  -- Hard deletion removes identities, sessions and refresh tokens through
  -- Auth's foreign keys. App data follows its existing cascade/set-null
  -- rules; protect_auth_user_account_deletion still guards the final admin
  -- and anonymizes the retained role audit in this same transaction.
  delete from auth.users as users
  where users.id = p_user_id
  returning users.id into deleted_user_id;

  if deleted_user_id is null then
    raise exception 'User account not found.' using errcode = 'P0002';
  end if;

  return deleted_user_id;
end;
$$;


ALTER FUNCTION public.admin_delete_user(p_user_id uuid) OWNER TO postgres;

--
-- Name: FUNCTION admin_delete_user(p_user_id uuid); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.admin_delete_user(p_user_id uuid) IS 'Allows a current administrator to permanently delete another Auth account, revoking its sessions and preserving existing deletion protections.';


--
-- Name: bus_boarding_escalations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bus_boarding_escalations (
    id bigint NOT NULL,
    trip_id bigint NOT NULL,
    boarding_id bigint NOT NULL,
    participant_id bigint NOT NULL,
    escalated_by_profile_id bigint,
    escalated_by_display_name text NOT NULL,
    escalated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT bus_boarding_escalations_escalated_by_display_name_check CHECK (((char_length(btrim(escalated_by_display_name)) >= 2) AND (char_length(btrim(escalated_by_display_name)) <= 80)))
);


ALTER TABLE public.bus_boarding_escalations OWNER TO postgres;

--
-- Name: TABLE bus_boarding_escalations; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.bus_boarding_escalations IS 'Latest explicit manual escalation for one physical participant in a boarding round.';


--
-- Name: admin_escalate_bus_boarding_participant(bigint, bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_escalate_bus_boarding_participant(p_boarding_id bigint, p_participant_id bigint) RETURNS public.bus_boarding_escalations
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_display_name text;
  actor_profile_id int8;
  boarding_trip_id int8;
  saved_escalation public.bus_boarding_escalations;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  select profiles.id, profiles.display_name
  into actor_profile_id, actor_display_name
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  select boardings.trip_id into boarding_trip_id
  from public.bus_boardings as boardings
  where boardings.id = p_boarding_id
    and boardings.closed_at is null
  for share;

  if boarding_trip_id is null then
    raise exception 'Active boarding not found.' using errcode = 'P0002';
  end if;

  if not exists (
    select 1
    from public.trip_participants as participants
    where participants.id = p_participant_id
      and participants.trip_id = boarding_trip_id
  ) then
    raise exception 'Participant does not belong to the boarding trip.' using errcode = '23503';
  end if;

  if exists (
    select 1
    from public.bus_boarding_responses as responses
    where responses.boarding_id = p_boarding_id
      and responses.participant_id = p_participant_id
      and responses.status = 'boarded'::public.bus_boarding_status
  ) then
    raise exception 'Participant is already boarded.' using errcode = '55000';
  end if;

  insert into public.bus_boarding_escalations (
    trip_id,
    boarding_id,
    participant_id,
    escalated_by_profile_id,
    escalated_by_display_name
  )
  values (
    boarding_trip_id,
    p_boarding_id,
    p_participant_id,
    actor_profile_id,
    actor_display_name
  )
  on conflict (boarding_id, participant_id)
  do update set
    escalated_by_profile_id = excluded.escalated_by_profile_id,
    escalated_by_display_name = excluded.escalated_by_display_name,
    escalated_at = now()
  returning * into saved_escalation;

  return saved_escalation;
end;
$$;


ALTER FUNCTION public.admin_escalate_bus_boarding_participant(p_boarding_id bigint, p_participant_id bigint) OWNER TO postgres;

--
-- Name: admin_get_emergency_send_restriction(uuid, bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_get_emergency_send_restriction(p_user_id uuid DEFAULT NULL::uuid, p_request_id bigint DEFAULT NULL::bigint) RETURNS TABLE(id bigint, restricted_until timestamp with time zone, reason text, created_at timestamp with time zone, created_by_display_name text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare target_id bigint;
begin
  target_id := public.resolve_emergency_restriction_profile(p_user_id, p_request_id);
  return query select r.id, r.restricted_until, r.reason, r.created_at, r.created_by_display_name
    from public.emergency_send_restrictions r
    where r.profile_id = target_id and r.revoked_at is null and r.restricted_until > clock_timestamp();
end;
$$;


ALTER FUNCTION public.admin_get_emergency_send_restriction(p_user_id uuid, p_request_id bigint) OWNER TO postgres;

--
-- Name: admin_group_check_results(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_group_check_results(p_check_id bigint) RETURNS TABLE(display_name text, party_size bigint, answer boolean, is_sick boolean, is_battery_empty boolean)
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  if not exists (
    select 1
    from public.group_checks as checks
    where checks.id = p_check_id
  ) then
    raise exception 'Group check not found.' using errcode = 'P0002';
  end if;

  return query
  select
    profiles.display_name,
    profiles.party_size,
    responses.answer,
    profiles.is_sick,
    profiles.is_battery_empty
  from public.profiles as profiles
  left join public.group_check_responses as responses
    on responses.profile_id = profiles.id
   and responses.check_id = p_check_id
  order by profiles.display_name, profiles.id;
end;
$$;


ALTER FUNCTION public.admin_group_check_results(p_check_id bigint) OWNER TO postgres;

--
-- Name: FUNCTION admin_group_check_results(p_check_id bigint); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.admin_group_check_results(p_check_id bigint) IS 'Returns every current profile with party size and its nullable response for one group check.';


--
-- Name: admin_list_account_families(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_list_account_families() RETURNS SETOF public.account_families
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  return query
  select families.*
  from public.account_families as families
  order by families.name, families.id;
end;
$$;


ALTER FUNCTION public.admin_list_account_families() OWNER TO postgres;

--
-- Name: FUNCTION admin_list_account_families(); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.admin_list_account_families() IS 'Lists account families for authenticated administrators without exposing unrelated profile data.';


--
-- Name: admin_list_push_messages(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_list_push_messages() RETURNS TABLE(id bigint, title text, body text, created_at timestamp with time zone, started_at timestamp with time zone, total bigint, accepted bigint, failed bigint, pending bigint)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
begin
  if auth.uid() is null or not public.is_admin() then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  return query
    select m.id, m.title, m.body, m.created_at, m.started_at,
      count(a.id), count(a.id) filter(where a.accepted = true),
      count(a.id) filter(where a.accepted = false), count(a.id) filter(where a.accepted is null)
    from (select * from public.admin_push_messages order by id desc limit 10) m
    left join public.admin_push_notification_attempts a on a.message_id = m.id
    group by m.id, m.title, m.body, m.created_at, m.started_at order by m.id desc;
end;
$$;


ALTER FUNCTION public.admin_list_push_messages() OWNER TO postgres;

--
-- Name: admin_list_users(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_list_users() RETURNS TABLE(user_id uuid, display_name text, member_type public.member_type, party_size bigint, luggage_count bigint, sim_card_count bigint, role public.app_role, family_id bigint, family_name text, emergency_on_duty boolean, age integer, is_sick boolean, is_battery_empty boolean)
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  return query
  select
    profiles.user_id,
    profiles.display_name,
    profiles.member_type,
    profiles.party_size,
    profiles.luggage_count,
    profiles.sim_card_count,
    profiles.role,
    families.id,
    families.name,
    duties.profile_id is not null,
    extract(year from age(current_date, profiles.birth_date))::integer,
    profiles.is_sick,
    profiles.is_battery_empty
  from public.profiles as profiles
  left join public.account_families as families on families.id = profiles.family_id
  left join public.emergency_team_duties as duties on duties.profile_id = profiles.id
  order by families.name nulls last, profiles.display_name, profiles.user_id;
end;
$$;


ALTER FUNCTION public.admin_list_users() OWNER TO postgres;

--
-- Name: FUNCTION admin_list_users(); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.admin_list_users() IS 'Returns account administration data and current completed age derived from birth date. Accounts without a birth date have no derived age; birth dates are not exposed.';


--
-- Name: admin_move_trip_person(bigint, bigint, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_move_trip_person(p_trip_id bigint, p_bus_id bigint, p_user_id uuid) RETURNS public.trip_participants
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  target_profile_id bigint;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  select id into target_profile_id from public.profiles where user_id = p_user_id;
  if target_profile_id is null then
    raise exception 'Profile not found.' using errcode = 'P0002';
  end if;
  return public.move_trip_profile_to_bus(p_trip_id, p_bus_id, target_profile_id);
end;
$$;


ALTER FUNCTION public.admin_move_trip_person(p_trip_id bigint, p_bus_id bigint, p_user_id uuid) OWNER TO postgres;

--
-- Name: admin_prepare_push_message(text, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_prepare_push_message(p_title text, p_body text) RETURNS bigint
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
begin
  return public.admin_prepare_push_message(p_title, p_body, 'all');
end;
$$;


ALTER FUNCTION public.admin_prepare_push_message(p_title text, p_body text) OWNER TO postgres;

--
-- Name: admin_prepare_push_message(text, text, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_prepare_push_message(p_title text, p_body text, p_audience text) RETURNS bigint
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
declare message_id bigint;
begin
  if auth.uid() is null or not public.is_admin() then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  if p_audience is null or p_audience not in ('all', 'brother', 'sister') then
    raise exception 'Choose all, brothers or sisters.' using errcode = '22023';
  end if;
  insert into public.admin_push_messages(title, body, audience, created_by_profile_id)
  values (btrim(p_title), btrim(p_body), p_audience,
    (select id from public.profiles where user_id = auth.uid()))
  returning id into message_id;
  return message_id;
end;
$$;


ALTER FUNCTION public.admin_prepare_push_message(p_title text, p_body text, p_audience text) OWNER TO postgres;

--
-- Name: trip_guidance_updates; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trip_guidance_updates (
    id bigint NOT NULL,
    trip_id bigint NOT NULL,
    current_place_name text NOT NULL,
    current_place_slug text,
    current_latitude double precision,
    current_longitude double precision,
    next_program_name text NOT NULL,
    departure_at timestamp with time zone NOT NULL,
    meeting_point text NOT NULL,
    meeting_latitude double precision,
    meeting_longitude double precision,
    relevant_gate text,
    distance_hint text,
    description text,
    acts text,
    published_by_profile_id bigint,
    published_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    closed_at timestamp with time zone,
    CONSTRAINT trip_guidance_closed_after_publication CHECK (((closed_at IS NULL) OR (closed_at >= published_at))),
    CONSTRAINT trip_guidance_current_coordinates_complete CHECK (((current_latitude IS NULL) = (current_longitude IS NULL))),
    CONSTRAINT trip_guidance_meeting_coordinates_complete CHECK (((meeting_latitude IS NULL) = (meeting_longitude IS NULL))),
    CONSTRAINT trip_guidance_updates_acts_check CHECK (((acts IS NULL) OR ((char_length(btrim(acts)) >= 1) AND (char_length(btrim(acts)) <= 1000)))),
    CONSTRAINT trip_guidance_updates_current_latitude_check CHECK (((current_latitude IS NULL) OR ((current_latitude >= ('-90'::integer)::double precision) AND (current_latitude <= (90)::double precision)))),
    CONSTRAINT trip_guidance_updates_current_longitude_check CHECK (((current_longitude IS NULL) OR ((current_longitude >= ('-180'::integer)::double precision) AND (current_longitude <= (180)::double precision)))),
    CONSTRAINT trip_guidance_updates_current_place_name_check CHECK (((char_length(btrim(current_place_name)) >= 2) AND (char_length(btrim(current_place_name)) <= 120))),
    CONSTRAINT trip_guidance_updates_current_place_slug_check CHECK (((current_place_slug IS NULL) OR (current_place_slug ~ '^[a-z0-9][a-z0-9-]{1,99}$'::text))),
    CONSTRAINT trip_guidance_updates_description_check CHECK (((description IS NULL) OR ((char_length(btrim(description)) >= 1) AND (char_length(btrim(description)) <= 1000)))),
    CONSTRAINT trip_guidance_updates_distance_hint_check CHECK (((distance_hint IS NULL) OR ((char_length(btrim(distance_hint)) >= 1) AND (char_length(btrim(distance_hint)) <= 80)))),
    CONSTRAINT trip_guidance_updates_meeting_latitude_check CHECK (((meeting_latitude IS NULL) OR ((meeting_latitude >= ('-90'::integer)::double precision) AND (meeting_latitude <= (90)::double precision)))),
    CONSTRAINT trip_guidance_updates_meeting_longitude_check CHECK (((meeting_longitude IS NULL) OR ((meeting_longitude >= ('-180'::integer)::double precision) AND (meeting_longitude <= (180)::double precision)))),
    CONSTRAINT trip_guidance_updates_meeting_point_check CHECK (((char_length(btrim(meeting_point)) >= 2) AND (char_length(btrim(meeting_point)) <= 160))),
    CONSTRAINT trip_guidance_updates_next_program_name_check CHECK (((char_length(btrim(next_program_name)) >= 2) AND (char_length(btrim(next_program_name)) <= 120))),
    CONSTRAINT trip_guidance_updates_relevant_gate_check CHECK (((relevant_gate IS NULL) OR ((char_length(btrim(relevant_gate)) >= 1) AND (char_length(btrim(relevant_gate)) <= 80))))
);


ALTER TABLE public.trip_guidance_updates OWNER TO postgres;

--
-- Name: TABLE trip_guidance_updates; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.trip_guidance_updates IS 'The currently published itinerary point for a trip and its retained history.';


--
-- Name: admin_publish_trip_guidance(bigint, text, text, double precision, double precision, text, timestamp with time zone, text, double precision, double precision, text, text, text, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_publish_trip_guidance(p_trip_id bigint, p_current_place_name text, p_current_place_slug text, p_current_latitude double precision, p_current_longitude double precision, p_next_program_name text, p_departure_at timestamp with time zone, p_meeting_point text, p_meeting_latitude double precision, p_meeting_longitude double precision, p_relevant_gate text, p_distance_hint text, p_description text, p_acts text) RETURNS public.trip_guidance_updates
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  created_guidance public.trip_guidance_updates;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  perform 1
  from public.trips as trips
  where trips.id = p_trip_id
    and trips.archived_at is null
  for update;

  if not found then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  update public.trip_guidance_updates
  set closed_at = now()
  where trip_id = p_trip_id
    and closed_at is null;

  insert into public.trip_guidance_updates (
    trip_id,
    current_place_name,
    current_place_slug,
    current_latitude,
    current_longitude,
    next_program_name,
    departure_at,
    meeting_point,
    meeting_latitude,
    meeting_longitude,
    relevant_gate,
    distance_hint,
    description,
    acts,
    published_by_profile_id
  )
  values (
    p_trip_id,
    btrim(p_current_place_name),
    nullif(btrim(p_current_place_slug), ''),
    p_current_latitude,
    p_current_longitude,
    btrim(p_next_program_name),
    p_departure_at,
    btrim(p_meeting_point),
    p_meeting_latitude,
    p_meeting_longitude,
    nullif(btrim(p_relevant_gate), ''),
    nullif(btrim(p_distance_hint), ''),
    nullif(btrim(p_description), ''),
    nullif(btrim(p_acts), ''),
    actor_profile_id
  )
  returning * into created_guidance;

  return created_guidance;
end;
$$;


ALTER FUNCTION public.admin_publish_trip_guidance(p_trip_id bigint, p_current_place_name text, p_current_place_slug text, p_current_latitude double precision, p_current_longitude double precision, p_next_program_name text, p_departure_at timestamp with time zone, p_meeting_point text, p_meeting_latitude double precision, p_meeting_longitude double precision, p_relevant_gate text, p_distance_hint text, p_description text, p_acts text) OWNER TO postgres;

--
-- Name: admin_remove_trip_bus_leader(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_remove_trip_bus_leader(p_bus_id bigint) RETURNS public.trip_buses
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  saved_bus public.trip_buses;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  -- Serialize with leader changes and person/family/group moves. Lock the trip
  -- as well so leadership cannot be removed after concurrent archival.
  perform pg_advisory_xact_lock(2026090600);

  select buses.* into saved_bus
  from public.trip_buses as buses
  join public.trips as trips on trips.id = buses.trip_id
  where buses.id = p_bus_id and trips.archived_at is null
  for update of trips, buses;

  if saved_bus.id is null then
    raise exception 'Bus in active trip not found.' using errcode = 'P0002';
  end if;

  if exists (
    select 1 from public.bus_boardings
    where trip_id = saved_bus.trip_id and closed_at is null
  ) then
    raise exception 'Close the active boarding before changing the bus leader.'
      using errcode = '55000';
  end if;

  update public.trip_buses as buses
  set leader_participant_id = null
  where buses.id = saved_bus.id
  returning buses.* into saved_bus;

  return saved_bus;
end;
$$;


ALTER FUNCTION public.admin_remove_trip_bus_leader(p_bus_id bigint) OWNER TO postgres;

--
-- Name: organization_group_location_requests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.organization_group_location_requests (
    id bigint NOT NULL,
    group_id bigint NOT NULL,
    leader_user_id uuid NOT NULL,
    requested_at timestamp with time zone DEFAULT now() NOT NULL,
    responded_at timestamp with time zone,
    status public.trip_group_location_status DEFAULT 'pending'::public.trip_group_location_status NOT NULL,
    latitude double precision,
    longitude double precision,
    accuracy_meters double precision,
    location_expires_at timestamp with time zone,
    CONSTRAINT organization_group_location_requests_accuracy_meters_check CHECK (((accuracy_meters >= (0)::double precision) AND (accuracy_meters <= (100000)::double precision))),
    CONSTRAINT organization_group_location_requests_check CHECK ((((status = 'pending'::public.trip_group_location_status) AND (responded_at IS NULL) AND (latitude IS NULL) AND (longitude IS NULL) AND (accuracy_meters IS NULL) AND (location_expires_at IS NULL)) OR ((status = 'shared'::public.trip_group_location_status) AND (responded_at IS NOT NULL) AND (latitude IS NOT NULL) AND (longitude IS NOT NULL) AND (location_expires_at IS NOT NULL)) OR ((status = 'declined'::public.trip_group_location_status) AND (responded_at IS NOT NULL) AND (latitude IS NULL) AND (longitude IS NULL) AND (accuracy_meters IS NULL) AND (location_expires_at IS NOT NULL)))),
    CONSTRAINT organization_group_location_requests_latitude_check CHECK (((latitude >= ('-90'::integer)::double precision) AND (latitude <= (90)::double precision))),
    CONSTRAINT organization_group_location_requests_longitude_check CHECK (((longitude >= ('-180'::integer)::double precision) AND (longitude <= (180)::double precision)))
);


ALTER TABLE public.organization_group_location_requests OWNER TO postgres;

--
-- Name: admin_request_organization_group_location(bigint, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_request_organization_group_location(p_group_id bigint, p_leader_user_id uuid) RETURNS public.organization_group_location_requests
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare saved public.organization_group_location_requests;
begin
  if not coalesce((select public.is_admin()), false) then raise exception 'Admin access required.' using errcode = '42501'; end if;
  perform pg_advisory_xact_lock(20261008, 1);
  if not exists(select 1 from public.organization_group_members where group_id = p_group_id and user_id = p_leader_user_id and is_leader) then
    raise exception 'Group leader not found.' using errcode = 'P0002';
  end if;
  -- A fresh ID prevents a delayed response from answering a replacement request.
  delete from public.organization_group_location_requests where group_id = p_group_id and leader_user_id = p_leader_user_id;
  insert into public.organization_group_location_requests(group_id, leader_user_id) values(p_group_id, p_leader_user_id) returning * into saved;
  return saved;
end;
$$;


ALTER FUNCTION public.admin_request_organization_group_location(p_group_id bigint, p_leader_user_id uuid) OWNER TO postgres;

--
-- Name: trip_group_location_requests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trip_group_location_requests (
    id bigint NOT NULL,
    group_id bigint NOT NULL,
    trip_id bigint NOT NULL,
    status public.trip_group_location_status DEFAULT 'pending'::public.trip_group_location_status NOT NULL,
    requested_by_profile_id bigint,
    requested_at timestamp with time zone DEFAULT now() NOT NULL,
    responded_at timestamp with time zone,
    latitude double precision,
    longitude double precision,
    accuracy_meters double precision,
    location_expires_at timestamp with time zone,
    CONSTRAINT trip_group_location_request_state_valid CHECK ((((status = 'pending'::public.trip_group_location_status) AND (responded_at IS NULL) AND (latitude IS NULL) AND (longitude IS NULL) AND (accuracy_meters IS NULL) AND (location_expires_at IS NULL)) OR ((status = 'shared'::public.trip_group_location_status) AND (responded_at IS NOT NULL) AND (latitude IS NOT NULL) AND (longitude IS NOT NULL) AND (location_expires_at IS NOT NULL)) OR ((status = 'declined'::public.trip_group_location_status) AND (responded_at IS NOT NULL) AND (latitude IS NULL) AND (longitude IS NULL) AND (accuracy_meters IS NULL) AND (location_expires_at IS NOT NULL)))),
    CONSTRAINT trip_group_location_requests_accuracy_meters_check CHECK (((accuracy_meters IS NULL) OR ((accuracy_meters >= (0)::double precision) AND (accuracy_meters <= (100000)::double precision)))),
    CONSTRAINT trip_group_location_requests_latitude_check CHECK (((latitude >= ('-90'::integer)::double precision) AND (latitude <= (90)::double precision))),
    CONSTRAINT trip_group_location_requests_longitude_check CHECK (((longitude >= ('-180'::integer)::double precision) AND (longitude <= (180)::double precision)))
);


ALTER TABLE public.trip_group_location_requests OWNER TO postgres;

--
-- Name: TABLE trip_group_location_requests; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.trip_group_location_requests IS 'One current, consent-based, one-shot leader location request per subgroup. Shared coordinates are client-readable only for a short period.';


--
-- Name: admin_request_trip_group_location(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_request_trip_group_location(p_group_id bigint) RETURNS public.trip_group_location_requests
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  group_trip_id int8;
  saved_request public.trip_group_location_requests;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  select groups.trip_id into group_trip_id
  from public.trip_groups as groups
  join public.trips as trips on trips.id = groups.trip_id
  join public.trip_participants as leaders
    on leaders.id = groups.leader_participant_id
  where groups.id = p_group_id
    and trips.archived_at is null
    and leaders.profile_id is not null
  for update of groups;

  if group_trip_id is null then
    raise exception 'Trip group with a linked leader not found.' using errcode = 'P0002';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  insert into public.trip_group_location_requests as requests (
    group_id,
    trip_id,
    status,
    requested_by_profile_id,
    requested_at
  )
  values (
    p_group_id,
    group_trip_id,
    'pending',
    actor_profile_id,
    now()
  )
  on conflict (group_id)
  do update set
    status = 'pending',
    requested_by_profile_id = excluded.requested_by_profile_id,
    requested_at = excluded.requested_at,
    responded_at = null,
    latitude = null,
    longitude = null,
    accuracy_meters = null,
    location_expires_at = null
  returning requests.* into saved_request;

  return saved_request;
end;
$$;


ALTER FUNCTION public.admin_request_trip_group_location(p_group_id bigint) OWNER TO postgres;

--
-- Name: admin_restrict_emergency_sender(integer, text, uuid, bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_restrict_emergency_sender(p_duration_hours integer, p_reason text, p_user_id uuid DEFAULT NULL::uuid, p_request_id bigint DEFAULT NULL::bigint) RETURNS TABLE(id bigint, restricted_until timestamp with time zone, reason text, created_at timestamp with time zone, created_by_display_name text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare target_id bigint; actor_id bigint; actor_name text; changed_at timestamptz;
begin
  target_id := public.resolve_emergency_restriction_profile(p_user_id, p_request_id);
  if p_duration_hours is not null and p_duration_hours not in (1, 24) then
    raise exception 'Choose 1 hour, 24 hours or manual release.' using errcode = '22023';
  end if;
  if char_length(btrim(coalesce(p_reason, ''))) not between 5 and 500 then
    raise exception 'A restriction reason of 5 to 500 characters is required.' using errcode = '22023';
  end if;
  perform 1 from public.profiles where profiles.id = target_id for update;
  if not found then
    raise exception 'Emergency restriction target not found.' using errcode = 'P0002';
  end if;
  select profiles.id, profiles.display_name into actor_id, actor_name
    from public.profiles where user_id = (select auth.uid()) and role = 'admin';
  if actor_id is null then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  changed_at := clock_timestamp();
  if exists(select 1 from public.emergency_send_restrictions r
    where r.profile_id = target_id and r.revoked_at is null and r.restricted_until > changed_at) then
    raise exception 'An active emergency send restriction already exists.' using errcode = '55000';
  end if;
  update public.emergency_send_restrictions r set revoked_at = changed_at,
    revoked_by_profile_id = actor_id, revoked_by_display_name = actor_name
    where r.profile_id = target_id and r.revoked_at is null;
  return query insert into public.emergency_send_restrictions as r
    (profile_id, restricted_until, reason, created_at, created_by_profile_id, created_by_display_name)
    values(target_id, case when p_duration_hours is null then 'infinity'::timestamptz
      else changed_at + make_interval(hours => p_duration_hours) end,
      btrim(p_reason), changed_at, actor_id, actor_name)
    returning r.id, r.restricted_until, r.reason, r.created_at, r.created_by_display_name;
end;
$$;


ALTER FUNCTION public.admin_restrict_emergency_sender(p_duration_hours integer, p_reason text, p_user_id uuid, p_request_id bigint) OWNER TO postgres;

--
-- Name: FUNCTION admin_restrict_emergency_sender(p_duration_hours integer, p_reason text, p_user_id uuid, p_request_id bigint); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.admin_restrict_emergency_sender(p_duration_hours integer, p_reason text, p_user_id uuid, p_request_id bigint) IS 'Admin-only emergency send restriction: 1/24 hours, or NULL duration until explicit manual revocation. A private reason is required.';


--
-- Name: admin_revoke_emergency_send_restriction(bigint, uuid, bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_revoke_emergency_send_restriction(p_restriction_id bigint, p_user_id uuid DEFAULT NULL::uuid, p_request_id bigint DEFAULT NULL::bigint) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare target_id bigint; actor_id bigint; actor_name text;
begin
  target_id := public.resolve_emergency_restriction_profile(p_user_id, p_request_id);
  perform 1 from public.profiles where id = target_id for update;
  select id, display_name into actor_id, actor_name from public.profiles where user_id = (select auth.uid()) and role = 'admin';
  if actor_id is null then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  -- An outdated admin screen must never revoke a newer restriction.
  update public.emergency_send_restrictions r
    set revoked_at = clock_timestamp(), revoked_by_profile_id = actor_id, revoked_by_display_name = actor_name
    where r.id = p_restriction_id and r.profile_id = target_id and r.revoked_at is null;
  if not found then
    raise exception 'Emergency send restriction has changed. Refresh and try again.' using errcode = '40001';
  end if;
end;
$$;


ALTER FUNCTION public.admin_revoke_emergency_send_restriction(p_restriction_id bigint, p_user_id uuid, p_request_id bigint) OWNER TO postgres;

--
-- Name: organization_groups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.organization_groups (
    id bigint NOT NULL,
    name text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT organization_groups_name_check CHECK (((btrim(name) <> ''::text) AND (char_length(btrim(name)) <= 80)))
);


ALTER TABLE public.organization_groups OWNER TO postgres;

--
-- Name: admin_save_organization_group(text, uuid[], uuid[], bigint[], bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_save_organization_group(p_name text, p_leader_user_ids uuid[], p_member_user_ids uuid[], p_family_ids bigint[] DEFAULT '{}'::bigint[], p_group_id bigint DEFAULT NULL::bigint) RETURNS public.organization_groups
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare members uuid[]; saved public.organization_groups;
begin
  if not coalesce((select public.is_admin()), false) then raise exception 'Admin access required.' using errcode = '42501'; end if;
  perform pg_advisory_xact_lock(20261008, 1);
  if p_name is null or btrim(p_name) = '' or char_length(btrim(p_name)) > 80 then
    raise exception 'Group name is required and must not exceed 80 characters.' using errcode = '22023';
  end if;
  if cardinality(p_leader_user_ids) is null or cardinality(p_leader_user_ids) < 1 or array_position(p_leader_user_ids, null) is not null then
    raise exception 'At least one registered group leader is required.' using errcode = '22023';
  end if;
  if exists(select 1 from unnest(p_family_ids) f(id) where not exists(select 1 from public.account_families a where a.id = f.id)) then
    raise exception 'Family not found.' using errcode = 'P0002';
  end if;
  select array_agg(distinct id) into members from (
    select unnest(p_member_user_ids) id union select unnest(p_leader_user_ids)
    union select user_id from public.profiles where family_id = any(p_family_ids)
  ) all_members;
  if cardinality(members) > 1000 or array_position(members, null) is not null or
    (select count(*) from public.profiles where user_id = any(members)) <> cardinality(members) then
    raise exception 'Valid registered group members are required (maximum 1000 accounts).' using errcode = '22023';
  end if;
  if exists(select 1 from public.organization_group_members where user_id = any(members) and (p_group_id is null or group_id <> p_group_id)) then
    raise exception 'Eine Person oder ein Familienmitglied gehört bereits zu einer anderen Gruppe.' using errcode = '23505';
  end if;
  if p_group_id is null then
    insert into public.organization_groups(name) values(btrim(p_name)) returning * into saved;
  else
    update public.organization_groups set name = btrim(p_name) where id = p_group_id returning * into saved;
    if not found then raise exception 'Group not found.' using errcode = 'P0002'; end if;
    -- Membership and leadership changes invalidate every outstanding location request.
    delete from public.organization_group_members where group_id = p_group_id;
  end if;
  insert into public.organization_group_members(group_id, user_id, is_leader)
    select saved.id, id, id = any(p_leader_user_ids) from unnest(members) m(id);
  return saved;
end;
$$;


ALTER FUNCTION public.admin_save_organization_group(p_name text, p_leader_user_ids uuid[], p_member_user_ids uuid[], p_family_ids bigint[], p_group_id bigint) OWNER TO postgres;

--
-- Name: religious_contents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.religious_contents (
    id text NOT NULL,
    slug text NOT NULL,
    title text NOT NULL,
    content_type text NOT NULL,
    language text DEFAULT 'Arabisch'::text NOT NULL,
    notes text DEFAULT ''::text NOT NULL,
    source_references text[] NOT NULL,
    verification_status text DEFAULT 'draft'::text NOT NULL,
    content_policy text DEFAULT 'pending_rights_review'::text NOT NULL,
    reviewed_by text,
    reviewed_at timestamp with time zone,
    version text NOT NULL,
    is_published boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    place_ids text[] DEFAULT '{}'::text[] NOT NULL,
    source_title text DEFAULT ''::text NOT NULL,
    source_url text DEFAULT ''::text NOT NULL,
    is_imported boolean DEFAULT false NOT NULL,
    body text DEFAULT ''::text NOT NULL,
    translation_language text DEFAULT 'en'::text NOT NULL,
    reader_blocks jsonb,
    CONSTRAINT religious_contents_check CHECK (((NOT is_published) OR ((verification_status = 'verified'::text) AND (content_policy = 'approved_for_offline'::text) AND (reviewed_by IS NOT NULL) AND (reviewed_at IS NOT NULL)) OR (is_imported AND (verification_status = 'needs_review'::text) AND (content_policy = 'pending_rights_review'::text) AND (reviewed_by IS NULL) AND (reviewed_at IS NULL)))),
    CONSTRAINT religious_contents_content_policy_check CHECK ((content_policy = ANY (ARRAY['linked_not_copied'::text, 'pending_rights_review'::text, 'approved_for_offline'::text]))),
    CONSTRAINT religious_contents_content_type_check CHECK ((content_type = ANY (ARRAY['dua'::text, 'ziyarah'::text, 'salawat'::text, 'surah'::text, 'instruction'::text]))),
    CONSTRAINT religious_contents_id_check CHECK (((char_length(btrim(id)) >= 2) AND (char_length(btrim(id)) <= 120))),
    CONSTRAINT religious_contents_language_check CHECK (((char_length(btrim(language)) >= 2) AND (char_length(btrim(language)) <= 80))),
    CONSTRAINT religious_contents_reader_blocks_check CHECK (
CASE
    WHEN (reader_blocks IS NULL) THEN true
    WHEN (jsonb_typeof(reader_blocks) <> 'array'::text) THEN false
    ELSE (((jsonb_array_length(reader_blocks) >= 1) AND (jsonb_array_length(reader_blocks) <= 5000)) AND (octet_length((reader_blocks)::text) <= 8000000))
END),
    CONSTRAINT religious_contents_slug_check CHECK (((slug = lower(slug)) AND (slug ~ '^[a-z0-9]+(?:-[a-z0-9]+)*$'::text))),
    CONSTRAINT religious_contents_source_references_check CHECK ((cardinality(source_references) > 0)),
    CONSTRAINT religious_contents_title_check CHECK (((char_length(btrim(title)) >= 2) AND (char_length(btrim(title)) <= 200))),
    CONSTRAINT religious_contents_translation_language_check CHECK ((translation_language = ANY (ARRAY['de'::text, 'en'::text]))),
    CONSTRAINT religious_contents_verification_status_check CHECK ((verification_status = ANY (ARRAY['draft'::text, 'needs_review'::text, 'verified'::text, 'rejected'::text]))),
    CONSTRAINT religious_contents_version_check CHECK (((char_length(btrim(version)) >= 1) AND (char_length(btrim(version)) <= 40)))
);


ALTER TABLE public.religious_contents OWNER TO postgres;

--
-- Name: TABLE religious_contents; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.religious_contents IS 'One complete reader document per row: metadata, full text and optional editor layout.';


--
-- Name: COLUMN religious_contents.body; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.religious_contents.body IS 'Complete reader text: Arabic, transliteration and EN/DE translation on successive lines; blank lines separate sections.';


--
-- Name: COLUMN religious_contents.translation_language; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.religious_contents.translation_language IS 'Language of the translation in a plain pasted body: en or de.';


--
-- Name: COLUMN religious_contents.reader_blocks; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.religious_contents.reader_blocks IS 'Optional ordered editor layout within this document; null for plain pasted text. Cleared when body or its translation language changes.';


--
-- Name: admin_save_reader_content(jsonb, jsonb, text, text, timestamp with time zone); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_save_reader_content(p_content jsonb, p_paragraphs jsonb, p_raw_text text, p_raw_german text, p_expected_updated_at timestamp with time zone DEFAULT NULL::timestamp with time zone) RETURNS public.religious_contents
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $_$
declare
  saved public.religious_contents;
  previous public.religious_contents;
  entry_id text := p_content ->> 'id';
  publish boolean := coalesce((p_content ->> 'publish')::boolean, false);
  places text[];
  unresolved integer[];
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  if jsonb_typeof(p_content) is distinct from 'object'
    or entry_id is null or entry_id !~ '^[a-z0-9][a-z0-9-]{1,119}$'
    or coalesce(char_length(btrim(p_content ->> 'title')), 0) not between 2 and 200
    or char_length(coalesce(p_content ->> 'source_title', '')) > 2000
    or coalesce(p_content ->> 'slug', '') !~ '^[a-z0-9]+(-[a-z0-9]+)*$'
    or char_length(p_content ->> 'slug') > 120
    or char_length(coalesce(p_content ->> 'notes', '')) > 10000
    or char_length(coalesce(p_content ->> 'source_url', '')) > 2000
    or (coalesce(p_content ->> 'source_url', '') <> '' and (p_content ->> 'source_url') !~ '^https?://[^[:space:]]+$')
    or jsonb_typeof(p_content -> 'place_ids') is distinct from 'array'
    or coalesce(p_content ->> 'translation_language', 'en') not in ('de', 'en')
    or jsonb_typeof(p_paragraphs) is distinct from 'array'
    or char_length(coalesce(p_raw_text, '')) > 2000000
    or char_length(coalesce(p_raw_german, '')) > 2000000
    or octet_length(p_paragraphs::text) > 8000000 then
    raise exception 'Invalid reader content.' using errcode = '22023';
  end if;
  select array_agg(value) into places from jsonb_array_elements_text(p_content -> 'place_ids');
  select coalesce(array_agg(value::integer), '{}') into unresolved
    from jsonb_array_elements_text(coalesce(p_content -> 'unresolved_blocks', '[]'));
  if coalesce(cardinality(places), 0) not between 1 and 50
    or exists (select 1 from unnest(places) as id where id !~ '^[a-z0-9][a-z0-9-]{1,119}$')
    or jsonb_array_length(p_paragraphs) not between 1 and 5000 then
    raise exception 'Choose a place and provide text.' using errcode = '22023';
  end if;
  if exists (
    select 1 from jsonb_array_elements(p_paragraphs) as block where
      jsonb_typeof(block) <> 'object'
      or coalesce(block ->> 'kind', 'text') not in ('text', 'introduction', 'heading', 'note')
      or char_length(btrim(coalesce(block ->> 'arabic', '') || coalesce(block ->> 'transliteration', '')
        || coalesce(block ->> 'translation_de', '') || coalesce(block ->> 'translation_en', ''))) = 0
      or exists (
        select 1 from jsonb_each(block) as field where field.key in ('arabic', 'transliteration', 'translation_de', 'translation_en')
          and (jsonb_typeof(field.value) <> 'string' or char_length(field.value #>> '{}') > 50000)
      )
  ) then
    raise exception 'Invalid or empty reader block.' using errcode = '22023';
  end if;
  if publish and cardinality(unresolved) > 0 then
    raise exception 'Resolve section assignments before publishing.' using errcode = '22023';
  end if;

  perform pg_advisory_xact_lock(hashtextextended('reader-content:' || entry_id, 0));
  -- Serialize against admin role removal as well as another editor of this text.
  perform 1 from public.profiles where user_id = (select auth.uid()) and role = 'admin' for share;
  if not found then raise exception 'Admin access required.' using errcode = '42501'; end if;
  select * into previous from public.religious_contents where id = entry_id for update;
  if previous.id is not null and (p_expected_updated_at is null or previous.updated_at <> p_expected_updated_at) then
    raise exception 'This text has changed. Reload it before saving.' using errcode = '40001';
  end if;
  if previous.id is null and p_expected_updated_at is not null then
    raise exception 'Reader content no longer exists.' using errcode = '40001';
  end if;
  -- Preserve bundled entries: the editor manages only imported content.
  if previous.id is not null and not previous.is_imported then
    raise exception 'Bundled content is managed in the source repository.' using errcode = '22023';
  end if;
  if previous.id is not null and previous.slug <> p_content ->> 'slug' then
    raise exception 'The link name cannot change after the first save.' using errcode = '22023';
  end if;

  insert into public.religious_contents (
    id, slug, title, content_type, language, notes, source_references, verification_status,
    content_policy, reviewed_by, reviewed_at, version, is_published, place_ids, source_title, source_url, is_imported
  ) values (
    entry_id, p_content ->> 'slug', btrim(p_content ->> 'title'), coalesce(p_content ->> 'content_type', 'ziyarah'),
    'Arabisch / Deutsch / English', coalesce(p_content ->> 'notes', ''),
    case when btrim(coalesce(p_content ->> 'source_title', '') || coalesce(p_content ->> 'source_url', '')) = ''
      then array['editorial-review-required'] else array['import-' || entry_id] end,
    'needs_review', 'pending_rights_review', null, null,
    '1.0.0', publish, places,
    coalesce(nullif(btrim(p_content ->> 'source_title'), ''), p_content ->> 'source_url', ''),
    coalesce(p_content ->> 'source_url', ''), true
  ) on conflict (id) do update set
    slug = excluded.slug, title = excluded.title, content_type = excluded.content_type,
    notes = excluded.notes, source_references = excluded.source_references,
    verification_status = excluded.verification_status, content_policy = excluded.content_policy,
    reviewed_by = excluded.reviewed_by, reviewed_at = excluded.reviewed_at,
    is_published = excluded.is_published, place_ids = excluded.place_ids,
    source_title = excluded.source_title, source_url = excluded.source_url, is_imported = true
  returning * into saved;

  -- Body is readable full text. The optional in-row layout preserves exact edits,
  -- block kinds, Markdown and both translations without paragraph records.
  -- Updating body clears old layout; install the new layout afterward.
  update public.religious_contents set
    body = public.reader_body_from_blocks(p_paragraphs),
    translation_language = coalesce(p_content ->> 'translation_language', 'en')
  where id = entry_id;
  update public.religious_contents set reader_blocks = p_paragraphs
  where id = entry_id returning * into saved;

  insert into public.religious_content_imports values (entry_id, coalesce(p_raw_text, ''), coalesce(p_raw_german, ''), unresolved)
    on conflict (content_id) do update set raw_text = excluded.raw_text, raw_german = excluded.raw_german,
      unresolved_blocks = excluded.unresolved_blocks;
  return saved;
end;
$_$;


ALTER FUNCTION public.admin_save_reader_content(p_content jsonb, p_paragraphs jsonb, p_raw_text text, p_raw_german text, p_expected_updated_at timestamp with time zone) OWNER TO postgres;

--
-- Name: daily_program_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.daily_program_items (
    id bigint NOT NULL,
    program_id bigint NOT NULL,
    "position" integer NOT NULL,
    details text NOT NULL,
    push_scheduled_at timestamp with time zone,
    push_started_at timestamp with time zone,
    CONSTRAINT daily_program_items_details_check CHECK (((char_length(btrim(details)) >= 1) AND (char_length(btrim(details)) <= 4000))),
    CONSTRAINT daily_program_items_position_check CHECK (("position" >= 0))
);


ALTER TABLE public.daily_program_items OWNER TO postgres;

--
-- Name: admin_schedule_daily_program_item_push(bigint, timestamp with time zone, boolean); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_schedule_daily_program_item_push(p_item_id bigint, p_scheduled_at timestamp with time zone, p_send_now boolean DEFAULT false) RETURNS public.daily_program_items
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  parent_id bigint;
  saved public.daily_program_items;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  select program_id into parent_id from public.daily_program_items where id = p_item_id;
  -- Preserve the program -> item -> job lock order used by edits and dispatch.
  perform 1 from public.daily_programs where id = parent_id for update;
  update public.daily_program_items
    set push_scheduled_at = case when p_send_now then now() else p_scheduled_at end
    where id = p_item_id returning * into saved;
  if not found then
    raise exception 'Daily program item not found.' using errcode = 'P0002';
  end if;

  update public.daily_programs set updated_at = now() where id = parent_id;
  return saved;
end;
$$;


ALTER FUNCTION public.admin_schedule_daily_program_item_push(p_item_id bigint, p_scheduled_at timestamp with time zone, p_send_now boolean) OWNER TO postgres;

--
-- Name: daily_programs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.daily_programs (
    id bigint NOT NULL,
    program_date date NOT NULL,
    title text,
    details text NOT NULL,
    published_by_profile_id bigint,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    push_scheduled_at timestamp with time zone,
    push_started_at timestamp with time zone,
    CONSTRAINT trip_daily_programs_details_check CHECK (((char_length(btrim(details)) >= 2) AND (char_length(btrim(details)) <= 4000))),
    CONSTRAINT trip_daily_programs_title_check CHECK (((title IS NULL) OR ((char_length(btrim(title)) >= 2) AND (char_length(btrim(title)) <= 120))))
);


ALTER TABLE public.daily_programs OWNER TO postgres;

--
-- Name: TABLE daily_programs; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.daily_programs IS 'One published daily program per calendar date for the complete pilgrimage, independent of intermediate trips.';


--
-- Name: admin_schedule_daily_program_push(bigint, timestamp with time zone); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_schedule_daily_program_push(p_program_id bigint, p_scheduled_at timestamp with time zone) RETURNS public.daily_programs
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare saved public.daily_programs;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  update public.daily_programs set push_scheduled_at = p_scheduled_at
    where id = p_program_id returning * into saved;
  if not found then
    raise exception 'Daily program not found.' using errcode = 'P0002';
  end if;
  return saved;
end;
$$;


ALTER FUNCTION public.admin_schedule_daily_program_push(p_program_id bigint, p_scheduled_at timestamp with time zone) OWNER TO postgres;

--
-- Name: wake_up_calls; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wake_up_calls (
    id bigint NOT NULL,
    message text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    closed_at timestamp with time zone,
    created_by_user_id uuid,
    scheduled_for timestamp with time zone DEFAULT now() NOT NULL,
    activated_at timestamp with time zone,
    CONSTRAINT wake_up_calls_message_check CHECK (((char_length(btrim(message)) >= 1) AND (char_length(btrim(message)) <= 500)))
);


ALTER TABLE public.wake_up_calls OWNER TO postgres;

--
-- Name: admin_schedule_wake_up_call(text, timestamp with time zone, bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_schedule_wake_up_call(p_message text, p_scheduled_for timestamp with time zone, p_call_id bigint DEFAULT NULL::bigint) RETURNS public.wake_up_calls
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare saved public.wake_up_calls;
begin
  if not coalesce((select public.is_admin()), false) then raise exception 'Admin access required.' using errcode = '42501'; end if;
  if p_scheduled_for is null or p_scheduled_for <= now() or p_scheduled_for > now() + interval '1 year' then
    raise exception 'Choose a future time within the next year.' using errcode = '22023';
  end if;
  if p_call_id is null then
    insert into public.wake_up_calls(message, created_by_user_id, scheduled_for)
      values(btrim(p_message), auth.uid(), p_scheduled_for) returning * into saved;
  else
    update public.wake_up_calls set message = btrim(p_message), scheduled_for = p_scheduled_for
      where id = p_call_id and activated_at is null and closed_at is null and scheduled_for > now()
      returning * into saved;
    if not found then raise exception 'Editable scheduled wake-up call not found.' using errcode = 'P0002'; end if;
  end if;
  -- Recipients are materialized at activation, including people who register meanwhile.
  return saved;
end;
$$;


ALTER FUNCTION public.admin_schedule_wake_up_call(p_message text, p_scheduled_for timestamp with time zone, p_call_id bigint) OWNER TO postgres;

--
-- Name: bus_boarding_responses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bus_boarding_responses (
    id bigint NOT NULL,
    trip_id bigint NOT NULL,
    boarding_id bigint NOT NULL,
    participant_id bigint NOT NULL,
    status public.bus_boarding_status NOT NULL,
    updated_by_profile_id bigint,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.bus_boarding_responses OWNER TO postgres;

--
-- Name: TABLE bus_boarding_responses; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.bus_boarding_responses IS 'Latest status for one physical participant in one boarding round.';


--
-- Name: admin_set_bus_boarding_status(bigint, bigint, public.bus_boarding_status); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_set_bus_boarding_status(p_boarding_id bigint, p_participant_id bigint, p_status public.bus_boarding_status) RETURNS public.bus_boarding_responses
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  boarding_trip_id int8;
  saved_response public.bus_boarding_responses;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  select boardings.trip_id into boarding_trip_id
  from public.bus_boardings as boardings
  where boardings.id = p_boarding_id
    and boardings.closed_at is null
  for share;

  if boarding_trip_id is null then
    raise exception 'Active boarding not found.' using errcode = 'P0002';
  end if;

  if not exists (
    select 1
    from public.trip_participants as participants
    where participants.id = p_participant_id
      and participants.trip_id = boarding_trip_id
  ) then
    raise exception 'Participant does not belong to the boarding trip.' using errcode = '23503';
  end if;

  insert into public.bus_boarding_responses (
    trip_id,
    boarding_id,
    participant_id,
    status,
    updated_by_profile_id
  )
  values (
    boarding_trip_id,
    p_boarding_id,
    p_participant_id,
    p_status,
    actor_profile_id
  )
  on conflict (boarding_id, participant_id)
  do update set
    status = excluded.status,
    updated_by_profile_id = excluded.updated_by_profile_id
  returning * into saved_response;

  return saved_response;
end;
$$;


ALTER FUNCTION public.admin_set_bus_boarding_status(p_boarding_id bigint, p_participant_id bigint, p_status public.bus_boarding_status) OWNER TO postgres;

--
-- Name: admin_set_registration_enabled(boolean); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_set_registration_enabled(p_enabled boolean) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if (select auth.uid()) is null or not coalesce((select public.is_admin()), false) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  if p_enabled is null then
    raise exception 'Registration setting must be a boolean.' using errcode = '23514';
  end if;

  insert into public.registration_settings (id, enabled) values (1, p_enabled)
  on conflict (id) do update set enabled = excluded.enabled;
  return p_enabled;
end;
$$;


ALTER FUNCTION public.admin_set_registration_enabled(p_enabled boolean) OWNER TO postgres;

--
-- Name: admin_set_screen_capture_allowed(boolean); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_set_screen_capture_allowed(p_allowed boolean) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if (select auth.uid()) is null or not coalesce((select public.is_admin()), false) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  if p_allowed is null then
    raise exception 'Screen capture setting must be a boolean.' using errcode = '23514';
  end if;

  insert into public.screen_capture_settings (id, allowed) values (1, p_allowed)
  on conflict (id) do update set allowed = excluded.allowed;
  return p_allowed;
end;
$$;


ALTER FUNCTION public.admin_set_screen_capture_allowed(p_allowed boolean) OWNER TO postgres;

--
-- Name: admin_set_trip_bus_leader(bigint, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_set_trip_bus_leader(p_bus_id bigint, p_leader_user_id uuid) RETURNS public.trip_buses
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  current_family_id int8;
  leader_assignment public.trip_participants;
  leader_profile_id int8;
  saved_bus public.trip_buses;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  perform pg_advisory_xact_lock(2026090600);

  select buses.*
  into saved_bus
  from public.trip_buses as buses
  join public.trips as trips on trips.id = buses.trip_id
  where buses.id = p_bus_id
    and trips.archived_at is null
  for update of buses;

  if saved_bus.id is null then
    raise exception 'Bus in active trip not found.' using errcode = 'P0002';
  end if;

  if exists (
    select 1
    from public.bus_boardings as boardings
    where boardings.trip_id = saved_bus.trip_id
      and boardings.closed_at is null
  ) then
    raise exception 'Close the active boarding before changing the bus leader.'
      using errcode = '55000';
  end if;

  select profiles.id
  into leader_profile_id
  from public.profiles as profiles
  where profiles.user_id = p_leader_user_id;

  if leader_profile_id is null then
    raise exception 'Profile not found.' using errcode = 'P0002';
  end if;

  if exists (
    select 1
    from public.trip_buses as buses
    join public.trip_participants as participants
      on participants.id = buses.leader_participant_id
    where buses.trip_id = saved_bus.trip_id
      and buses.id <> saved_bus.id
      and participants.profile_id = leader_profile_id
  ) then
    raise exception 'This person already leads another bus.' using errcode = '23505';
  end if;

  select participants.assignment_family_id
  into current_family_id
  from public.trip_participants as participants
  where participants.trip_id = saved_bus.trip_id
    and participants.profile_id = leader_profile_id
  order by participants.updated_at desc, participants.id desc
  limit 1;

  if current_family_id is not null and exists (
    select 1
    from public.trip_participants as participants
    where participants.trip_id = saved_bus.trip_id
      and participants.profile_id = leader_profile_id
      and participants.assignment_family_id = current_family_id
      and participants.bus_id <> saved_bus.id
  ) then
    raise exception 'A person assigned through a family cannot lead another bus.'
      using errcode = '55000';
  end if;

  select *
  into leader_assignment
  from public.ensure_trip_profile_bus_assignment(
    saved_bus.trip_id,
    saved_bus.id,
    leader_profile_id,
    current_family_id
  );

  update public.trip_buses as buses
  set leader_participant_id = leader_assignment.id
  where buses.id = saved_bus.id
  returning buses.* into saved_bus;

  return saved_bus;
end;
$$;


ALTER FUNCTION public.admin_set_trip_bus_leader(p_bus_id bigint, p_leader_user_id uuid) OWNER TO postgres;

--
-- Name: admin_set_user_battery_empty(uuid, boolean); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_set_user_battery_empty(p_user_id uuid, p_is_battery_empty boolean) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare saved_status boolean;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  if p_user_id is null or p_is_battery_empty is null then
    raise exception 'A user ID and battery status are required.' using errcode = '22023';
  end if;

  -- Serialize against role changes and account deletion; recheck after waiting.
  perform pg_catalog.pg_advisory_xact_lock(
    pg_catalog.hashtextextended('public.admin_set_user_role', 0)
  );
  if not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  update public.profiles set is_battery_empty = p_is_battery_empty,
    is_sick = case when p_is_battery_empty then false else is_sick end
  where user_id = p_user_id returning is_battery_empty into saved_status;
  if not found then
    raise exception 'User profile not found.' using errcode = 'P0002';
  end if;
  return saved_status;
end;
$$;


ALTER FUNCTION public.admin_set_user_battery_empty(p_user_id uuid, p_is_battery_empty boolean) OWNER TO postgres;

--
-- Name: profiles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.profiles (
    id bigint NOT NULL,
    user_id uuid NOT NULL,
    display_name text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    role public.app_role DEFAULT 'user'::public.app_role NOT NULL,
    party_size bigint DEFAULT 1 NOT NULL,
    member_type public.member_type,
    luggage_count bigint DEFAULT 0 NOT NULL,
    family_id bigint,
    sim_card_count bigint DEFAULT 0 NOT NULL,
    name text NOT NULL,
    surname text,
    age smallint,
    family_members jsonb DEFAULT '[]'::jsonb NOT NULL,
    birth_date date,
    is_sick boolean DEFAULT false NOT NULL,
    is_battery_empty boolean DEFAULT false NOT NULL,
    CONSTRAINT profiles_display_name_check CHECK (((char_length(btrim(display_name)) >= 1) AND (char_length(display_name) <= 80))),
    CONSTRAINT profiles_family_members_check CHECK (((jsonb_typeof(family_members) = 'array'::text) AND (jsonb_array_length(family_members) <= 49))),
    CONSTRAINT profiles_first_name_check CHECK (((char_length(btrim(name)) >= 1) AND (char_length(name) <= 80))),
    CONSTRAINT profiles_luggage_count_check CHECK (((luggage_count >= 0) AND (luggage_count <= 50))),
    CONSTRAINT profiles_one_status_exemption CHECK ((NOT (is_sick AND is_battery_empty))),
    CONSTRAINT profiles_party_size_check CHECK (((party_size >= 1) AND (party_size <= 50))),
    CONSTRAINT profiles_sim_card_count_check CHECK (((sim_card_count >= 0) AND (sim_card_count <= 50)))
);


ALTER TABLE public.profiles OWNER TO postgres;

--
-- Name: TABLE profiles; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.profiles IS 'Public account profiles linked one-to-one to Supabase Auth users.';


--
-- Name: COLUMN profiles.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.id IS 'App-facing int8 primary key.';


--
-- Name: COLUMN profiles.user_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.user_id IS 'Internal UUID owned by Supabase Auth.';


--
-- Name: COLUMN profiles.display_name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.display_name IS 'Compatibility display label composed from name and surname, limited to 80 characters.';


--
-- Name: COLUMN profiles.role; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.role IS 'Application role. Only trusted database administrators may change this value.';


--
-- Name: COLUMN profiles.party_size; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.party_size IS 'Number of people represented by this account, including the account owner.';


--
-- Name: COLUMN profiles.member_type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.member_type IS 'Brother/sister selection made during app registration. Null is retained for accounts created before this field existed.';


--
-- Name: COLUMN profiles.luggage_count; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.luggage_count IS 'Total number of suitcases registered for all people represented by this account.';


--
-- Name: COLUMN profiles.family_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.family_id IS 'Optional admin-managed account family. This is independent from party_size and physical trip groups.';


--
-- Name: COLUMN profiles.sim_card_count; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.sim_card_count IS 'Total number of SIM cards needed for all people represented by this account.';


--
-- Name: COLUMN profiles.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.name IS 'First name for new registrations; legacy unsplit names are preserved.';


--
-- Name: COLUMN profiles.surname; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.surname IS 'Last name; nullable for legacy accounts.';


--
-- Name: COLUMN profiles.age; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.age IS 'Age in completed years at registration; null when not supplied by a legacy client.';


--
-- Name: COLUMN profiles.family_members; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.family_members IS 'Registration snapshot of additional travellers: [{name, surname, birth_date?, age?}]. Dates use YYYY-MM-DD; age is completed years at registration. Older clients/snapshots may omit dates/ages.';


--
-- Name: COLUMN profiles.birth_date; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.birth_date IS 'Account owner birth date supplied at registration. Null for older clients/accounts; no inference from age.';


--
-- Name: COLUMN profiles.is_sick; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.is_sick IS 'Admin-managed sickness marker. Sick accounts form a separate status-check category until an admin clears the marker.';


--
-- Name: COLUMN profiles.is_battery_empty; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.profiles.is_battery_empty IS 'Admin-managed empty-battery status. Exclusive with sickness and retained until an admin clears or replaces it.';


--
-- Name: admin_set_user_role(uuid, public.app_role); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_set_user_role(p_user_id uuid, p_role public.app_role) RETURNS public.profiles
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  admin_count int8;
  admin_profile_id int8;
  current_target_role public.app_role;
  updated_profile public.profiles;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  if p_role is null then
    raise exception 'A role is required.' using errcode = '22023';
  end if;

  -- Serialize every role change so two administrators cannot demote the last
  -- two administrator accounts concurrently.
  perform pg_catalog.pg_advisory_xact_lock(
    pg_catalog.hashtextextended('public.admin_set_user_role', 0)
  );

  -- Recheck after waiting for the lock in case this caller was demoted by a
  -- role change that completed while this transaction was waiting.
  if not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  select profiles.id
  into admin_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid())
    and profiles.role = 'admin';

  select profiles.role
  into current_target_role
  from public.profiles as profiles
  where profiles.user_id = p_user_id
  for update;

  if not found then
    raise exception 'User profile not found.' using errcode = 'P0002';
  end if;

  if current_target_role = p_role then
    select profiles.*
    into updated_profile
    from public.profiles as profiles
    where profiles.user_id = p_user_id;

    return updated_profile;
  end if;

  if current_target_role = 'admin' and p_role <> 'admin' then
    select count(*)
    into admin_count
    from public.profiles as profiles
    where profiles.role = 'admin';

    if admin_count <= 1 then
      raise exception 'At least one administrator must remain.' using errcode = 'P0001';
    end if;
  end if;

  update public.profiles
  set role = p_role
  where user_id = p_user_id
  returning * into updated_profile;

  insert into public.role_assignment_audit (
    changed_by_profile_id,
    target_user_id,
    previous_role,
    new_role
  )
  values (admin_profile_id, p_user_id, current_target_role, p_role);

  return updated_profile;
end;
$$;


ALTER FUNCTION public.admin_set_user_role(p_user_id uuid, p_role public.app_role) OWNER TO postgres;

--
-- Name: FUNCTION admin_set_user_role(p_user_id uuid, p_role public.app_role); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.admin_set_user_role(p_user_id uuid, p_role public.app_role) IS 'Allows administrators to assign every application role, audits changes, serializes concurrent assignments, and prevents demotion of the last administrator.';


--
-- Name: admin_set_user_sick(uuid, boolean); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_set_user_sick(p_user_id uuid, p_is_sick boolean) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare saved_status boolean;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  if p_user_id is null or p_is_sick is null then
    raise exception 'A user ID and sickness status are required.' using errcode = '22023';
  end if;

  -- Serialize against role changes and account deletion; recheck after waiting.
  perform pg_catalog.pg_advisory_xact_lock(
    pg_catalog.hashtextextended('public.admin_set_user_role', 0)
  );
  if not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  update public.profiles set is_sick = p_is_sick,
    is_battery_empty = case when p_is_sick then false else is_battery_empty end
  where user_id = p_user_id returning is_sick into saved_status;
  if not found then
    raise exception 'User profile not found.' using errcode = 'P0002';
  end if;
  return saved_status;
end;
$$;


ALTER FUNCTION public.admin_set_user_sick(p_user_id uuid, p_is_sick boolean) OWNER TO postgres;

--
-- Name: admin_start_bus_boarding(bigint, text, timestamp with time zone); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_start_bus_boarding(p_trip_id bigint, p_title text, p_departure_at timestamp with time zone) RETURNS public.bus_boardings
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  created_boarding public.bus_boardings;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  perform 1
  from public.trips as trips
  where trips.id = p_trip_id
    and trips.archived_at is null
  for share;

  if not found then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;

  if p_departure_at < now() - interval '5 minutes' then
    raise exception 'Departure time is in the past.' using errcode = '22007';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  insert into public.bus_boardings (
    trip_id,
    title,
    departure_at,
    created_by_profile_id
  )
  values (p_trip_id, btrim(p_title), p_departure_at, actor_profile_id)
  returning * into created_boarding;

  return created_boarding;
exception
  when unique_violation then
    raise exception 'An active boarding already exists.' using errcode = '23505';
end;
$$;


ALTER FUNCTION public.admin_start_bus_boarding(p_trip_id bigint, p_title text, p_departure_at timestamp with time zone) OWNER TO postgres;

--
-- Name: admin_start_trip_bus_selection(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_start_trip_bus_selection(p_trip_id bigint) RETURNS public.trips
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare target public.trips;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  -- Match bus creation, copying, assignments and archival lock order.
  perform pg_advisory_xact_lock(2026090600);
  select * into target from public.trips
  where id = p_trip_id and archived_at is null for update;
  if not found then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;
  if not exists (select 1 from public.trip_buses where trip_id = target.id) then
    raise exception 'Create at least one bus before starting selection.' using errcode = '55000';
  end if;
  if target.bus_selection_started_at is null then
    update public.trips set bus_selection_started_at = now()
    where id = target.id returning * into target;
  end if;
  return target;
end;
$$;


ALTER FUNCTION public.admin_start_trip_bus_selection(p_trip_id bigint) OWNER TO postgres;

--
-- Name: admin_start_wake_up_call(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_start_wake_up_call(p_message text) RETURNS public.wake_up_calls
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare saved public.wake_up_calls;
begin
  if not coalesce((select public.is_admin()), false) then raise exception 'Admin access required.' using errcode = '42501'; end if;
  insert into public.wake_up_calls(message, created_by_user_id, scheduled_for, activated_at)
    values(btrim(p_message), auth.uid(), now(), now()) returning * into saved;
  insert into public.wake_up_call_recipients(call_id, user_id) select saved.id, user_id from public.profiles;
  return saved;
end;
$$;


ALTER FUNCTION public.admin_start_wake_up_call(p_message text) OWNER TO postgres;

--
-- Name: admin_trip_bus_roster(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_trip_bus_roster(p_trip_id bigint) RETURNS TABLE(user_id uuid, display_name text, bus_id bigint, participant_id bigint, is_on_bus boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  if not exists (select 1 from public.trips where id = p_trip_id and archived_at is null) then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;
  return query
  select profiles.user_id, profiles.display_name, assignment.bus_id, assignment.id, assignment.is_on_bus
  from public.profiles as profiles
  left join lateral (
    select participants.id, participants.bus_id, participants.is_on_bus
    from public.trip_participants as participants
    where participants.trip_id = p_trip_id and participants.profile_id = profiles.id
    order by participants.updated_at desc, participants.id desc limit 1
  ) as assignment on true
  order by profiles.display_name, profiles.id;
end;
$$;


ALTER FUNCTION public.admin_trip_bus_roster(p_trip_id bigint) OWNER TO postgres;

--
-- Name: admin_update_trip_guidance(bigint, text, text, double precision, double precision, text, timestamp with time zone, text, double precision, double precision, text, text, text, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_update_trip_guidance(p_guidance_id bigint, p_current_place_name text, p_current_place_slug text, p_current_latitude double precision, p_current_longitude double precision, p_next_program_name text, p_departure_at timestamp with time zone, p_meeting_point text, p_meeting_latitude double precision, p_meeting_longitude double precision, p_relevant_gate text, p_distance_hint text, p_description text, p_acts text) RETURNS public.trip_guidance_updates
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  saved_guidance public.trip_guidance_updates;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  perform 1
  from public.trip_guidance_updates as guidance
  join public.trips as trips on trips.id = guidance.trip_id
  where guidance.id = p_guidance_id
    and guidance.closed_at is null
    and trips.archived_at is null
  for update of guidance;

  if not found then
    raise exception 'Active guidance not found.' using errcode = 'P0002';
  end if;

  update public.trip_guidance_updates
  set
    current_place_name = btrim(p_current_place_name),
    current_place_slug = nullif(btrim(p_current_place_slug), ''),
    current_latitude = p_current_latitude,
    current_longitude = p_current_longitude,
    next_program_name = btrim(p_next_program_name),
    departure_at = p_departure_at,
    meeting_point = btrim(p_meeting_point),
    meeting_latitude = p_meeting_latitude,
    meeting_longitude = p_meeting_longitude,
    relevant_gate = nullif(btrim(p_relevant_gate), ''),
    distance_hint = nullif(btrim(p_distance_hint), ''),
    description = nullif(btrim(p_description), ''),
    acts = nullif(btrim(p_acts), '')
  where id = p_guidance_id
  returning * into saved_guidance;

  return saved_guidance;
end;
$$;


ALTER FUNCTION public.admin_update_trip_guidance(p_guidance_id bigint, p_current_place_name text, p_current_place_slug text, p_current_latitude double precision, p_current_longitude double precision, p_next_program_name text, p_departure_at timestamp with time zone, p_meeting_point text, p_meeting_latitude double precision, p_meeting_longitude double precision, p_relevant_gate text, p_distance_hint text, p_description text, p_acts text) OWNER TO postgres;

--
-- Name: admin_upsert_account_family(text, uuid[], bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_upsert_account_family(p_name text, p_member_user_ids uuid[], p_family_id bigint DEFAULT NULL::bigint) RETURNS public.account_families
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  normalized_member_user_ids uuid[];
  saved_family public.account_families;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  if char_length(btrim(coalesce(p_name, ''))) not between 2 and 80 then
    raise exception 'Family name must contain between 2 and 80 characters.'
      using errcode = '22023';
  end if;

  select array_agg(member_user_id order by member_user_id)
  into normalized_member_user_ids
  from (
    select distinct member_user_id
    from unnest(coalesce(p_member_user_ids, '{}'::uuid[])) as member_user_id
    where member_user_id is not null
  ) as normalized_members;

  if coalesce(cardinality(normalized_member_user_ids), 0) = 0 then
    raise exception 'At least one family member is required.' using errcode = '22023';
  end if;

  if cardinality(normalized_member_user_ids) > 200 then
    raise exception 'A family cannot contain more than 200 accounts.' using errcode = '22023';
  end if;

  perform pg_advisory_xact_lock(2026083001);

  if (
    select count(*)
    from public.profiles as selected_profiles
    where selected_profiles.user_id = any(normalized_member_user_ids)
  ) <> cardinality(normalized_member_user_ids) then
    raise exception 'One or more user profiles were not found.' using errcode = 'P0002';
  end if;

  perform selected_profiles.id
  from public.profiles as selected_profiles
  where selected_profiles.user_id = any(normalized_member_user_ids)
  order by selected_profiles.user_id
  for update;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  if p_family_id is null then
    insert into public.account_families (name, created_by_profile_id)
    values (btrim(p_name), actor_profile_id)
    returning * into saved_family;
  else
    update public.account_families as families
    set name = btrim(p_name)
    where families.id = p_family_id
    returning families.* into saved_family;

    if saved_family.id is null then
      raise exception 'Account family not found.' using errcode = 'P0002';
    end if;

    update public.profiles
    set family_id = null
    where family_id = saved_family.id;
  end if;

  update public.profiles
  set family_id = saved_family.id
  where user_id = any(normalized_member_user_ids);

  return saved_family;
end;
$$;


ALTER FUNCTION public.admin_upsert_account_family(p_name text, p_member_user_ids uuid[], p_family_id bigint) OWNER TO postgres;

--
-- Name: FUNCTION admin_upsert_account_family(p_name text, p_member_user_ids uuid[], p_family_id bigint); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.admin_upsert_account_family(p_name text, p_member_user_ids uuid[], p_family_id bigint) IS 'Creates or updates one account family and atomically assigns the selected app accounts. Selecting an account moves it from its previous family.';


--
-- Name: admin_upsert_daily_programs(jsonb); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_upsert_daily_programs(p_programs jsonb) RETURNS SETOF public.daily_programs
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  program_count int;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  if p_programs is null or jsonb_typeof(p_programs) <> 'array' then
    raise exception 'Daily programs must be a JSON array.' using errcode = '22023';
  end if;

  program_count := jsonb_array_length(p_programs);
  if program_count < 1 then
    raise exception 'At least one daily program is required.'
      using errcode = '22023';
  end if;

  if exists (
    select 1
    from jsonb_to_recordset(p_programs) as programs(program_date date, title text, details text)
    group by programs.program_date
    having count(*) > 1
  ) then
    raise exception 'Each program date may occur only once.' using errcode = '22023';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  return query
  insert into public.daily_programs as daily_programs (
    program_date,
    title,
    details,
    published_by_profile_id
  )
  select
    programs.program_date,
    nullif(btrim(programs.title), ''),
    btrim(programs.details),
    actor_profile_id
  from jsonb_to_recordset(p_programs) as programs(program_date date, title text, details text)
  on conflict (program_date)
  do update set
    title = excluded.title,
    details = excluded.details,
    published_by_profile_id = excluded.published_by_profile_id
  returning daily_programs.*;
end;
$$;


ALTER FUNCTION public.admin_upsert_daily_programs(p_programs jsonb) OWNER TO postgres;

--
-- Name: admin_upsert_trip_group(bigint, text, bigint, bigint[], bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_upsert_trip_group(p_trip_id bigint, p_name text, p_leader_participant_id bigint, p_member_participant_ids bigint[], p_group_id bigint DEFAULT NULL::bigint) RETURNS public.trip_groups
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  member_count int;
  saved_group public.trip_groups;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  perform 1
  from public.trips as trips
  where trips.id = p_trip_id
    and trips.archived_at is null
  for update;

  if not found then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;

  member_count := cardinality(p_member_participant_ids);
  if p_member_participant_ids is null or member_count < 1 or member_count > 100 then
    raise exception 'Between one and one hundred group members are required.'
      using errcode = '22023';
  end if;

  if exists (
    select 1
    from unnest(p_member_participant_ids) as member_ids(participant_id)
    where member_ids.participant_id is null
  ) or (
    select count(distinct member_ids.participant_id)
    from unnest(p_member_participant_ids) as member_ids(participant_id)
  ) <> member_count then
    raise exception 'Group member IDs must be unique and non-null.' using errcode = '22023';
  end if;

  if not (p_leader_participant_id = any(p_member_participant_ids)) then
    raise exception 'The group leader must also be a group member.' using errcode = '22023';
  end if;

  if (
    select count(*)
    from public.trip_participants as participants
    where participants.trip_id = p_trip_id
      and participants.id = any(p_member_participant_ids)
  ) <> member_count then
    raise exception 'Every group member must belong to the active trip.' using errcode = '23503';
  end if;

  if not exists (
    select 1
    from public.trip_participants as participants
    where participants.id = p_leader_participant_id
      and participants.trip_id = p_trip_id
      and participants.profile_id is not null
  ) then
    raise exception 'The group leader must have a linked app account.' using errcode = '23503';
  end if;

  if exists (
    select 1
    from public.trip_group_members as members
    where members.participant_id = any(p_member_participant_ids)
      and (p_group_id is null or members.group_id <> p_group_id)
  ) then
    raise exception 'A participant can belong to only one trip group.' using errcode = '23505';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  if p_group_id is null then
    insert into public.trip_groups (
      trip_id,
      name,
      leader_participant_id,
      created_by_profile_id
    )
    values (
      p_trip_id,
      btrim(p_name),
      p_leader_participant_id,
      actor_profile_id
    )
    returning * into saved_group;
  else
    perform 1
    from public.trip_groups as groups
    where groups.id = p_group_id
      and groups.trip_id = p_trip_id
    for update;

    if not found then
      raise exception 'Trip group not found.' using errcode = 'P0002';
    end if;

    delete from public.trip_group_location_requests
    where group_id = p_group_id;

    delete from public.trip_group_members
    where group_id = p_group_id;

    update public.trip_groups
    set
      name = btrim(p_name),
      leader_participant_id = p_leader_participant_id
    where id = p_group_id
    returning * into saved_group;
  end if;

  insert into public.trip_group_members (group_id, trip_id, participant_id)
  select saved_group.id, p_trip_id, member_ids.participant_id
  from unnest(p_member_participant_ids) as member_ids(participant_id);

  return saved_group;
exception
  when unique_violation then
    raise exception 'Group names and participant assignments must be unique.'
      using errcode = '23505';
end;
$$;


ALTER FUNCTION public.admin_upsert_trip_group(p_trip_id bigint, p_name text, p_leader_participant_id bigint, p_member_participant_ids bigint[], p_group_id bigint) OWNER TO postgres;

--
-- Name: admin_upsert_trip_navigation_destination(bigint, text, double precision, double precision, text, bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_upsert_trip_navigation_destination(p_trip_id bigint, p_name text, p_latitude double precision, p_longitude double precision, p_details text, p_destination_id bigint DEFAULT NULL::bigint) RETURNS public.trip_navigation_destinations
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  next_sort_order int;
  saved_destination public.trip_navigation_destinations;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  if p_destination_id is null then
    -- Serialize sort-order allocation without needing an active trip row.
    perform pg_catalog.pg_advisory_xact_lock(
      pg_catalog.hashtextextended('public.trip_navigation_destinations', 0)
    );
    select coalesce(max(destinations.sort_order), -1) + 1
    into next_sort_order
    from public.trip_navigation_destinations as destinations
    where destinations.archived_at is null;

    insert into public.trip_navigation_destinations (
      name, details, latitude, longitude, sort_order, created_by_profile_id
    ) values (
      btrim(p_name), nullif(btrim(p_details), ''), p_latitude, p_longitude,
      next_sort_order, actor_profile_id
    ) returning * into saved_destination;
  else
    update public.trip_navigation_destinations
    set name = btrim(p_name),
        details = nullif(btrim(p_details), ''),
        latitude = p_latitude,
        longitude = p_longitude
    where id = p_destination_id and archived_at is null
    returning * into saved_destination;

    if not found then
      raise exception 'Active navigation destination not found.' using errcode = 'P0002';
    end if;
  end if;

  return saved_destination;
end;
$$;


ALTER FUNCTION public.admin_upsert_trip_navigation_destination(p_trip_id bigint, p_name text, p_latitude double precision, p_longitude double precision, p_details text, p_destination_id bigint) OWNER TO postgres;

--
-- Name: admin_upsert_trip_participant(bigint, text, text, uuid, bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.admin_upsert_trip_participant(p_trip_id bigint, p_participant_code text, p_display_name text, p_user_id uuid, p_bus_id bigint) RETURNS public.trip_participants
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  linked_profile_id int8;
  normalized_code text;
  saved_participant public.trip_participants;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  if not exists (
    select 1 from public.trips
    where id = p_trip_id and archived_at is null
  ) then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;

  if p_bus_id is not null and not exists (
    select 1 from public.trip_buses
    where id = p_bus_id and trip_id = p_trip_id
  ) then
    raise exception 'Bus does not belong to the active trip.' using errcode = '23503';
  end if;

  if p_user_id is not null then
    select profiles.id into linked_profile_id
    from public.profiles as profiles
    where profiles.user_id = p_user_id;

    if linked_profile_id is null then
      raise exception 'Profile not found.' using errcode = 'P0002';
    end if;
  end if;

  normalized_code := upper(regexp_replace(btrim(p_participant_code), '\s+', '', 'g'));

  insert into public.trip_participants (
    trip_id,
    bus_id,
    profile_id,
    participant_code,
    display_name
  )
  values (
    p_trip_id,
    p_bus_id,
    linked_profile_id,
    normalized_code,
    btrim(p_display_name)
  )
  on conflict (trip_id, participant_code)
  do update set
    bus_id = excluded.bus_id,
    profile_id = excluded.profile_id,
    display_name = excluded.display_name
  returning * into saved_participant;

  return saved_participant;
end;
$$;


ALTER FUNCTION public.admin_upsert_trip_participant(p_trip_id bigint, p_participant_code text, p_display_name text, p_user_id uuid, p_bus_id bigint) OWNER TO postgres;

--
-- Name: bump_reader_catalog_version(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.bump_reader_catalog_version() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  update public.reader_catalog_version set version = version + 1 where id = 1;
  return null;
end;
$$;


ALTER FUNCTION public.bump_reader_catalog_version() OWNER TO postgres;

--
-- Name: bump_trip_navigation_revision(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.bump_trip_navigation_revision() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  update public.trip_navigation_state set revision = revision + 1 where id = 1;
  return null;
end;
$$;


ALTER FUNCTION public.bump_trip_navigation_revision() OWNER TO postgres;

--
-- Name: can_delete_account(uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.can_delete_account(p_user_id uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select not exists (
    select 1
    from public.profiles as target_profile
    where target_profile.user_id = p_user_id
      and target_profile.role = 'admin'
      and (
        select count(*)
        from public.profiles as admin_profiles
        where admin_profiles.role = 'admin'
      ) <= 1
  );
$$;


ALTER FUNCTION public.can_delete_account(p_user_id uuid) OWNER TO postgres;

--
-- Name: FUNCTION can_delete_account(p_user_id uuid); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.can_delete_account(p_user_id uuid) IS 'Service-only preflight for account deletion. The auth.users trigger remains the transactional authority for final-admin protection.';


--
-- Name: can_dispatch_general_alarm(uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.can_dispatch_general_alarm(p_user_id uuid) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select exists (
    select 1
    from public.profiles as profiles
    where profiles.user_id = p_user_id
      and profiles.role = 'admin'::public.app_role
  );
$$;


ALTER FUNCTION public.can_dispatch_general_alarm(p_user_id uuid) OWNER TO postgres;

--
-- Name: can_manage_question_rounds(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.can_manage_question_rounds() RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select (select auth.uid()) is not null and exists (
    select 1
    from public.profiles
    where user_id = (select auth.uid())
      and role in ('admin', 'scholar')
  );
$$;


ALTER FUNCTION public.can_manage_question_rounds() OWNER TO postgres;

--
-- Name: FUNCTION can_manage_question_rounds(); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.can_manage_question_rounds() IS 'Checks the current profile for narrowly scoped admin or scholar question-round access. Does not grant other administrative rights.';


--
-- Name: capture_registration_birth_date(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.capture_registration_birth_date() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  supplied_date jsonb;
  expected_age int;
begin
  select users.raw_user_meta_data -> 'birth_date' into supplied_date
  from auth.users as users where users.id = new.user_id;
  if supplied_date is null then
    return new;
  end if;
  new.birth_date := public.parse_registration_birth_date(supplied_date);
  expected_age := extract(year from age(current_date, new.birth_date))::int;
  if expected_age not between 0 and 120
    or (new.age is not null and new.age::text::int <> expected_age) then
    raise exception 'Age must match the birth date and be between 0 and 120.' using errcode = '23514';
  end if;
  -- Assignment supports both the fresh numeric and historical text age column.
  new.age := expected_age;
  return new;
end;
$$;


ALTER FUNCTION public.capture_registration_birth_date() OWNER TO postgres;

--
-- Name: capture_registration_family_members(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.capture_registration_family_members() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $_$
declare
  supplied_members jsonb;
  member jsonb;
  member_name text;
  member_surname text;
  normalized_member jsonb;
  member_birth_date date;
  member_age int;
  normalized_members jsonb := '[]'::jsonb;
begin
  select users.raw_user_meta_data -> 'family_members' into supplied_members
  from auth.users as users where users.id = new.user_id;
  if supplied_members is null then
    return new;
  end if;
  if jsonb_typeof(supplied_members) is distinct from 'array' then
    raise exception 'Family members must be a list.' using errcode = '23514';
  end if;
  if jsonb_array_length(supplied_members) > 49 then
    raise exception 'An account cannot represent more than 50 people.' using errcode = '23514';
  end if;

  for member in select value from jsonb_array_elements(supplied_members)
  loop
    if jsonb_typeof(member) is distinct from 'object'
      or jsonb_typeof(member -> 'name') is distinct from 'string'
      or jsonb_typeof(member -> 'surname') is distinct from 'string' then
      raise exception 'Each family member needs a first and last name.' using errcode = '23514';
    end if;
    member_name := btrim(member ->> 'name');
    member_surname := btrim(member ->> 'surname');
    if char_length(member_name) not between 1 and 80
      or char_length(member_surname) not between 1 and 80 then
      raise exception 'Family member names must contain 1 to 80 characters.' using errcode = '23514';
    end if;
    normalized_member := jsonb_build_object('name', member_name, 'surname', member_surname);
    member_birth_date := null;
    if member ? 'birth_date' then
      member_birth_date := public.parse_registration_birth_date(member -> 'birth_date');
      normalized_member := normalized_member || jsonb_build_object('birth_date', member ->> 'birth_date');
    end if;
    -- Older clients without ages or birthdays remain supported. When supplied,
    -- age must be a whole JSON number and agree with any supplied birth date.
    if member ? 'age' then
      if jsonb_typeof(member -> 'age') is distinct from 'number'
        or (member ->> 'age') !~ '^[0-9]{1,3}$' then
        raise exception 'Family member age must be a whole number between 0 and 120.' using errcode = '23514';
      end if;
      member_age := (member ->> 'age')::int;
      if member_age > 120 or (member_birth_date is not null
        and member_age <> extract(year from age(current_date, member_birth_date))::int) then
        raise exception 'Age must match the birth date and be between 0 and 120.' using errcode = '23514';
      end if;
      normalized_member := normalized_member || jsonb_build_object('age', member_age);
    end if;
    normalized_members := normalized_members || jsonb_build_array(normalized_member);
  end loop;
  new.family_members := normalized_members;
  new.party_size := 1 + jsonb_array_length(normalized_members);
  return new;
end;
$_$;


ALTER FUNCTION public.capture_registration_family_members() OWNER TO postgres;

--
-- Name: claim_admin_push_notifications(bigint, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.claim_admin_push_notifications(p_message_id bigint, p_requester_user_id uuid) RETURNS TABLE(attempt_id bigint, expo_push_token text, title text, body text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
declare target public.admin_push_messages;
begin
  if not exists(select 1 from public.profiles where user_id = p_requester_user_id and role = 'admin') then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  select * into target from public.admin_push_messages where id = p_message_id for update;
  if not found then raise exception 'Message not found.' using errcode = 'P0002'; end if;
  if target.started_at is null then
    insert into public.admin_push_notification_attempts(message_id, device_id, recipient_profile_id)
      select target.id, d.id, d.profile_id from public.push_notification_devices d
      join public.profiles p on p.id = d.profile_id
      where target.audience = 'all' or p.member_type::text = target.audience;
    update public.admin_push_messages set started_at = now() where id = target.id;
  end if;

  -- Respect devices removed or reassigned since the recipient snapshot. Preserve
  -- totals even after unregistering a device or deleting an account.
  update public.admin_push_notification_attempts a
    set claimed_at = now(), completed_at = now(), accepted = false, error_code = 'device_unregistered'
    where a.message_id = target.id and a.claimed_at is null and not exists (
      select 1 from public.push_notification_devices d
      where d.id = a.device_id and d.profile_id = a.recipient_profile_id
    );
  -- Exclude accounts whose assignment changed before their batch was claimed.
  update public.admin_push_notification_attempts a
    set claimed_at = now(), completed_at = now(), accepted = false, error_code = 'audience_changed'
    where a.message_id = target.id and a.claimed_at is null and target.audience <> 'all'
      and not exists (
        select 1 from public.profiles p where p.id = a.recipient_profile_id
          and p.member_type::text = target.audience
      );
  return query
    with batch as (
      select a.id from public.admin_push_notification_attempts a
      where a.message_id = target.id and a.claimed_at is null order by a.id limit 100
    ), claimed as (
      update public.admin_push_notification_attempts a set claimed_at = now()
      from batch where a.id = batch.id returning a.id, a.device_id
    )
    select c.id, d.expo_push_token, target.title, target.body
    from claimed c join public.push_notification_devices d on d.id = c.device_id order by c.id;
end;
$$;


ALTER FUNCTION public.claim_admin_push_notifications(p_message_id bigint, p_requester_user_id uuid) OWNER TO postgres;

--
-- Name: claim_bus_selection_notifications(bigint, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.claim_bus_selection_notifications(p_trip_id bigint, p_requester_user_id uuid) RETURNS TABLE(attempt_id bigint, expo_push_token text, title text, body text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare target public.trips;
begin
  if not exists (
    select 1 from public.profiles where user_id = p_requester_user_id and role = 'admin'
  ) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  -- Archive and claim cannot race past each other.
  select * into target from public.trips where id = p_trip_id for share;
  if not found then
    raise exception 'Trip not found.' using errcode = 'P0002';
  end if;
  if target.archived_at is not null or target.bus_selection_started_at is null or not exists (
    select 1 from public.trip_buses where trip_id = target.id
  ) then return; end if;

  update public.bus_selection_push_attempts a
    set claimed_at = now(), completed_at = now(), accepted = false, error_code = 'device_unregistered'
    where a.trip_id = target.id and a.claimed_at is null and not exists (
      select 1 from public.push_notification_devices d
      where d.id = a.device_id and d.profile_id = a.recipient_profile_id
    );

  return query
    with batch as (
      select a.id from public.bus_selection_push_attempts a
      where a.trip_id = target.id and a.claimed_at is null
      order by a.id limit 100 for update skip locked
    ), claimed as (
      update public.bus_selection_push_attempts a set claimed_at = now()
      from batch where a.id = batch.id returning a.id, a.device_id
    )
    select c.id, d.expo_push_token,
      case d.locale
        when 'en' then 'Who is on which bus?'
        when 'ar' then 'من في أي حافلة؟'
        else 'Wer ist in welchem Bus?'
      end,
      case d.locale
        when 'en' then 'Bus selection is now available. Please choose your bus and confirm whether you are on board.'
        when 'ar' then 'اختيار الحافلة متاح الآن. يرجى اختيار حافلتك وتأكيد ما إذا كنت على متنها.'
        else 'Die Buswahl ist jetzt freigeschaltet. Bitte wähle deinen Bus und bestätige, ob du schon im Bus bist.'
      end
    from claimed c join public.push_notification_devices d on d.id = c.device_id order by c.id;
end;
$$;


ALTER FUNCTION public.claim_bus_selection_notifications(p_trip_id bigint, p_requester_user_id uuid) OWNER TO postgres;

--
-- Name: claim_due_daily_program_notifications(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.claim_due_daily_program_notifications() RETURNS TABLE(attempt_id bigint, program_id bigint, item_id bigint, expo_push_token text, title text, body text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  program public.daily_programs;
  item public.daily_program_items;
  job public.daily_program_push_jobs;
begin
  for program in
    select p.* from public.daily_programs p where exists (
      select 1 from public.daily_program_push_jobs j
      where j.program_id = p.id and j.item_id is not null and j.cancelled_at is null and j.scheduled_at <= now()
        and (j.started_at is null or exists (
          select 1 from public.daily_program_push_attempts a where a.job_id = j.id and a.claimed_at is null
        ))
    ) order by p.id for update of p skip locked
  loop
    for job in
      select j.* from public.daily_program_push_jobs j
      where j.program_id = program.id and j.item_id is not null and j.cancelled_at is null and j.scheduled_at <= now()
        and (j.started_at is null or exists (
          select 1 from public.daily_program_push_attempts a where a.job_id = j.id and a.claimed_at is null
        )) order by j.id for update
    loop
      select * into item from public.daily_program_items i where i.id = job.item_id;
      if not found then continue; end if;
      if job.started_at is null then
        update public.daily_program_push_jobs j
          set started_at = now(), title = program.title, body = item.details
          where j.id = job.id returning * into job;
        update public.daily_program_items set push_started_at = now() where id = item.id;
        update public.daily_programs set updated_at = now() where id = program.id;
        insert into public.daily_program_push_attempts(job_id, device_id, recipient_profile_id)
          select job.id, d.id, d.profile_id from public.push_notification_devices d;
      end if;
      update public.daily_program_push_attempts a
        set claimed_at = now(), completed_at = now(), accepted = false, error_code = 'device_unregistered'
        where a.job_id = job.id and a.claimed_at is null and not exists (
          select 1 from public.push_notification_devices d where d.id = a.device_id and d.profile_id = a.recipient_profile_id
        );
      return query
        with batch as (
          select a.id from public.daily_program_push_attempts a
            where a.job_id = job.id and a.claimed_at is null order by a.id limit 100
        ), claimed as (
          update public.daily_program_push_attempts a set claimed_at = now()
            from batch where a.id = batch.id returning a.id, a.device_id
        )
        select c.id, program.id, item.id, d.expo_push_token,
          (case d.locale when 'ar' then 'البرنامج اليومي' when 'en' then 'Daily program' else 'Tagesprogramm' end)
            || ' · ' || program.program_date::text,
          left(coalesce(job.title || E'\n', '') || job.body, 500)
        from claimed c join public.push_notification_devices d on d.id = c.device_id order by c.id;
      if found then return; end if;
    end loop;
  end loop;
end;
$$;


ALTER FUNCTION public.claim_due_daily_program_notifications() OWNER TO postgres;

--
-- Name: claim_due_general_alarm_notifications(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.claim_due_general_alarm_notifications() RETURNS TABLE(attempt_id bigint, expo_push_token text, locale text, platform text, boarding_id bigint, participant_id bigint, participant_code text, expected_status public.bus_boarding_status, is_urgent boolean, title text, departure_at timestamp with time zone)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO ''
    AS $$
  with due as (
    select
      boardings.id as boarding_id,
      participants.id as participant_id,
      participants.display_name as participant_code,
      devices.id as push_device_id,
      devices.expo_push_token,
      devices.locale,
      devices.platform,
      case
        when responses.id is null then 'read'::public.bus_boarding_status
        when responses.status = 'read'::public.bus_boarding_status
          then 'on_way'::public.bus_boarding_status
        else 'boarded'::public.bus_boarding_status
      end as expected_status,
      floor(
        extract(
          epoch from (
            now() - coalesce(responses.updated_at, boardings.opened_at)
          )
        ) / (boardings.reminder_interval_minutes * 60)
      )::int4 as reminder_slot,
      boardings.departure_at <= now()
        + make_interval(mins => boardings.urgent_before_minutes) as is_urgent,
      boardings.title,
      boardings.departure_at
    from public.bus_boardings as boardings
    join public.trip_participants as participants
      on participants.trip_id = boardings.trip_id
    join public.push_notification_devices as devices
      on devices.profile_id = participants.profile_id
    left join public.bus_boarding_responses as responses
      on responses.boarding_id = boardings.id
      and responses.participant_id = participants.id
    where boardings.closed_at is null
      and (
        responses.id is null
        or responses.status in (
          'read'::public.bus_boarding_status,
          'on_way'::public.bus_boarding_status
        )
      )
      and (
        responses.id is null
        or responses.updated_at
          + make_interval(mins => boardings.reminder_interval_minutes) <= now()
      )
  ),
  claimed as (
    insert into public.general_alarm_notification_attempts (
      boarding_id,
      participant_id,
      push_device_id,
      expected_status,
      reminder_slot
    )
    select
      due.boarding_id,
      due.participant_id,
      due.push_device_id,
      due.expected_status,
      due.reminder_slot
    from due
    where due.reminder_slot >= 0
    on conflict do nothing
    returning
      id,
      general_alarm_notification_attempts.boarding_id,
      general_alarm_notification_attempts.participant_id,
      general_alarm_notification_attempts.push_device_id,
      general_alarm_notification_attempts.expected_status,
      general_alarm_notification_attempts.reminder_slot
  )
  select
    claimed.id,
    due.expo_push_token,
    due.locale,
    due.platform,
    due.boarding_id,
    due.participant_id,
    due.participant_code,
    due.expected_status,
    due.is_urgent,
    due.title,
    due.departure_at
  from claimed
  join due
    on due.boarding_id = claimed.boarding_id
    and due.participant_id = claimed.participant_id
    and due.push_device_id = claimed.push_device_id
    and due.expected_status = claimed.expected_status
    and due.reminder_slot = claimed.reminder_slot;
$$;


ALTER FUNCTION public.claim_due_general_alarm_notifications() OWNER TO postgres;

--
-- Name: FUNCTION claim_due_general_alarm_notifications(); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.claim_due_general_alarm_notifications() IS 'Claims due notifications and returns participant display names in the legacy participant_code response field.';


--
-- Name: claim_due_wake_up_notifications(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.claim_due_wake_up_notifications(p_call_id bigint DEFAULT NULL::bigint) RETURNS TABLE(attempt_id bigint, call_id bigint, expo_push_token text, locale text, message text, wake_up_channel_id text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare due_id bigint;
begin
  for due_id in
    select c.id from public.wake_up_calls c
    where c.closed_at is null and c.activated_at is null and c.scheduled_for <= now()
      and (p_call_id is null or c.id = p_call_id)
    order by c.scheduled_for, c.id for update skip locked
  loop
    update public.wake_up_calls set activated_at = now() where id = due_id;
    insert into public.wake_up_call_recipients(call_id, user_id)
      select due_id, p.user_id from public.profiles p;
  end loop;

  return query with claimed as (
    insert into public.wake_up_notification_attempts(call_id, device_id)
    select c.id, d.id from public.wake_up_calls c
    join public.wake_up_call_recipients r on r.call_id = c.id
    join public.profiles p on p.user_id = r.user_id
    join public.push_notification_devices d on d.profile_id = p.id
    where c.closed_at is null and c.activated_at is not null and c.scheduled_for <= now()
      and c.activated_at > now() - interval '15 minutes' and r.acknowledged_at is null
      and (p_call_id is null or c.id = p_call_id)
    on conflict do nothing returning id, wake_up_notification_attempts.call_id, device_id
  ) select a.id, a.call_id, d.expo_push_token, d.locale, c.message, d.wake_up_channel_id
    from claimed a
    join public.push_notification_devices d on d.id = a.device_id
    join public.wake_up_calls c on c.id = a.call_id;
end;
$$;


ALTER FUNCTION public.claim_due_wake_up_notifications(p_call_id bigint) OWNER TO postgres;

--
-- Name: claim_emergency_duty_notification_attempts(bigint, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.claim_emergency_duty_notification_attempts(p_notification_id bigint, p_assigner_user_id uuid) RETURNS TABLE(attempt_id bigint, expo_push_token text, locale text, notification_id bigint, team text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO ''
    AS $$
  with due as (
    select
      notifications.id as notification_id,
      notifications.team,
      devices.id as push_device_id,
      devices.expo_push_token,
      devices.locale
    from public.emergency_duty_notifications as notifications
    join public.profiles as assigner
      on assigner.id = notifications.assigned_by_profile_id
      and assigner.user_id = p_assigner_user_id
      and assigner.role = 'admin'::public.app_role
    join public.push_notification_devices as devices
      on devices.profile_id = notifications.recipient_profile_id
    where notifications.id = p_notification_id
  ),
  claimed as (
    insert into public.emergency_duty_notification_attempts (
      notification_id,
      push_device_id
    )
    select due.notification_id, due.push_device_id
    from due
    on conflict do nothing
    returning
      id,
      emergency_duty_notification_attempts.notification_id,
      emergency_duty_notification_attempts.push_device_id
  )
  select
    claimed.id,
    due.expo_push_token,
    due.locale,
    due.notification_id,
    due.team
  from claimed
  join due
    on due.notification_id = claimed.notification_id
    and due.push_device_id = claimed.push_device_id;
$$;


ALTER FUNCTION public.claim_emergency_duty_notification_attempts(p_notification_id bigint, p_assigner_user_id uuid) OWNER TO postgres;

--
-- Name: claim_emergency_notification_attempts(bigint, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.claim_emergency_notification_attempts(p_request_id bigint, p_requester_user_id uuid) RETURNS TABLE(attempt_id bigint, expo_push_token text, locale text, request_id bigint, target_team text)
    LANGUAGE sql SECURITY DEFINER
    SET search_path TO ''
    AS $$
  with due as (
    select
      requests.id as request_id,
      requests.target_team,
      recipients.recipient_profile_id,
      devices.id as push_device_id,
      devices.expo_push_token,
      devices.locale
    from public.emergency_requests as requests
    join public.profiles as requester
      on requester.id = requests.requester_profile_id
      and requester.user_id = p_requester_user_id
    join public.emergency_request_recipients as recipients
      on recipients.request_id = requests.id
    join public.push_notification_devices as devices
      on devices.profile_id = recipients.recipient_profile_id
    where requests.id = p_request_id
  ),
  claimed as (
    insert into public.emergency_notification_attempts (
      request_id,
      recipient_profile_id,
      push_device_id
    )
    select due.request_id, due.recipient_profile_id, due.push_device_id
    from due
    on conflict do nothing
    returning
      id,
      emergency_notification_attempts.request_id,
      emergency_notification_attempts.push_device_id
  )
  select
    claimed.id,
    due.expo_push_token,
    due.locale,
    due.request_id,
    due.target_team
  from claimed
  join due
    on due.request_id = claimed.request_id
    and due.push_device_id = claimed.push_device_id;
$$;


ALTER FUNCTION public.claim_emergency_notification_attempts(p_request_id bigint, p_requester_user_id uuid) OWNER TO postgres;

--
-- Name: claim_group_check_notifications(bigint, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.claim_group_check_notifications(p_check_id bigint, p_requester_user_id uuid) RETURNS TABLE(attempt_id bigint, expo_push_token text, title text, body text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare target public.group_checks;
begin
  if not exists (
    select 1 from public.profiles where user_id = p_requester_user_id and role = 'admin'
  ) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  -- Serialize each claim against closing this check, using its existing row lock.
  select * into target from public.group_checks where id = p_check_id for share;
  if not found then
    raise exception 'Group check not found.' using errcode = 'P0002';
  end if;
  if target.closed_at is not null then return; end if;

  update public.group_check_push_attempts a
    set claimed_at = now(), completed_at = now(), accepted = false, error_code = 'device_unregistered'
    where a.check_id = target.id and a.claimed_at is null and not exists (
      select 1 from public.push_notification_devices d
      where d.id = a.device_id and d.profile_id = a.recipient_profile_id
    );
  update public.group_check_push_attempts a
    set claimed_at = now(), completed_at = now(), accepted = false, error_code = 'already_answered'
    where a.check_id = target.id and a.claimed_at is null and exists (
      select 1 from public.group_check_responses r
      where r.check_id = target.id and r.profile_id = a.recipient_profile_id
    );

  -- A sick account is excused from the check, including marks made after activation.
  update public.group_check_push_attempts a
    set claimed_at = now(), completed_at = now(), accepted = false, error_code = 'recipient_sick'
    where a.check_id = target.id and a.claimed_at is null and exists (
      select 1 from public.profiles p
      where p.id = a.recipient_profile_id and p.is_sick
    );

  -- Battery-empty accounts are excused, including marks made after activation.
  update public.group_check_push_attempts a
    set claimed_at = now(), completed_at = now(), accepted = false, error_code = 'recipient_battery_empty'
    where a.check_id = target.id and a.claimed_at is null and exists (
      select 1 from public.profiles p
      where p.id = a.recipient_profile_id and p.is_battery_empty
    );

  return query
    with batch as (
      select a.id from public.group_check_push_attempts a
      where a.check_id = target.id and a.claimed_at is null
      order by a.id limit 100 for update skip locked
    ), claimed as (
      update public.group_check_push_attempts a set claimed_at = now()
      from batch where a.id = batch.id returning a.id, a.device_id
    )
    select c.id, d.expo_push_token,
      case d.locale
        when 'en' then 'New status check'
        when 'ar' then 'استطلاع حالة جديد'
        else 'Neue Statusabfrage'
      end,
      case d.locale
        when 'en' then 'The travel team has started a status check. Please open the app and answer.'
        when 'ar' then 'بدأ فريق الرحلة استطلاعًا للحالة. يرجى فتح التطبيق والإجابة.'
        else 'Die Reiseleitung hat eine Statusabfrage gestartet. Bitte öffne die App und antworte.'
      end
    from claimed c join public.push_notification_devices d on d.id = c.device_id order by c.id;
end;
$$;


ALTER FUNCTION public.claim_group_check_notifications(p_check_id bigint, p_requester_user_id uuid) OWNER TO postgres;

--
-- Name: claim_group_location_notifications(bigint, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.claim_group_location_notifications(p_request_id bigint, p_requester_user_id uuid) RETURNS TABLE(attempt_id bigint, expo_push_token text, title text, body text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare target public.organization_group_location_requests;
begin
  if not exists (
    select 1 from public.profiles where user_id = p_requester_user_id and role = 'admin'
  ) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  -- Use the same lock as request replacement, response and membership changes.
  perform pg_advisory_xact_lock(20261008, 1);
  select * into target from public.organization_group_location_requests where id = p_request_id;
  -- A replaced/deleted request is a successful no-op, never a new notification.
  if not found or target.status <> 'pending' or not exists (
    select 1 from public.organization_group_members m
    where m.group_id = target.group_id and m.user_id = target.leader_user_id and m.is_leader
  ) then return; end if;

  update public.group_location_push_attempts a
    set claimed_at = now(), completed_at = now(), accepted = false, error_code = 'device_unregistered'
    where a.request_id = target.id and a.claimed_at is null and not exists (
      select 1 from public.push_notification_devices d
      join public.profiles p on p.id = d.profile_id
      where d.id = a.device_id and d.profile_id = a.recipient_profile_id
        and p.user_id = target.leader_user_id
    );

  return query
    with batch as (
      select a.id from public.group_location_push_attempts a
      where a.request_id = target.id and a.claimed_at is null
      order by a.id limit 100 for update skip locked
    ), claimed as (
      update public.group_location_push_attempts a set claimed_at = now()
      from batch where a.id = batch.id returning a.id, a.device_id
    )
    select c.id, d.expo_push_token,
      case d.locale
        when 'en' then 'Location requested'
        when 'ar' then 'طلب مشاركة الموقع'
        else 'Standort angefragt'
      end,
      case d.locale
        when 'en' then 'The travel team asks you to share your location once. Open your group to accept or decline.'
        when 'ar' then 'يطلب منك فريق الرحلة مشاركة موقعك مرة واحدة. افتح مجموعتك للموافقة أو الرفض.'
        else 'Das Reiseteam bittet dich, deinen Standort einmalig zu teilen. Öffne deine Gruppe, um zuzustimmen oder abzulehnen.'
      end
    from claimed c join public.push_notification_devices d on d.id = c.device_id order by c.id;
end;
$$;


ALTER FUNCTION public.claim_group_location_notifications(p_request_id bigint, p_requester_user_id uuid) OWNER TO postgres;

--
-- Name: claim_question_round_notifications(bigint, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.claim_question_round_notifications(p_round_id bigint, p_requester_user_id uuid) RETURNS TABLE(attempt_id bigint, expo_push_token text, title text, body text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare target public.question_rounds;
begin
  if not exists (
    select 1 from public.profiles
    where user_id = p_requester_user_id and role in ('admin', 'scholar')
  ) then
    raise exception 'Admin or scholar access required.' using errcode = '42501';
  end if;

  -- Keep closure serialized against claiming each batch.
  select * into target from public.question_rounds where id = p_round_id for share;
  if not found then
    raise exception 'Question round not found.' using errcode = 'P0002';
  end if;
  if target.closed_at is not null or target.target_member_type is null then
    return;
  end if;

  update public.question_round_push_attempts a
    set claimed_at = now(), completed_at = now(), accepted = false, error_code = 'device_unregistered'
    where a.round_id = target.id and a.claimed_at is null and not exists (
      select 1 from public.push_notification_devices d
      where d.id = a.device_id and d.profile_id = a.recipient_profile_id
    );
  update public.question_round_push_attempts a
    set claimed_at = now(), completed_at = now(), accepted = false, error_code = 'audience_changed'
    where a.round_id = target.id and a.claimed_at is null and target.target_member_type <> 'all'
      and not exists (
        select 1 from public.profiles p where p.id = a.recipient_profile_id
          and p.member_type::text = target.target_member_type
      );

  return query
    with batch as (
      select a.id from public.question_round_push_attempts a
      where a.round_id = target.id and a.claimed_at is null
      order by a.id limit 100 for update skip locked
    ), claimed as (
      update public.question_round_push_attempts a set claimed_at = now()
      from batch where a.id = batch.id returning a.id, a.device_id
    )
    select c.id, d.expo_push_token,
      case d.locale
        when 'en' then 'Anonymous question round'
        when 'ar' then 'جولة أسئلة مجهولة'
        else 'Anonyme Fragerunde'
      end,
      case d.locale
        when 'en' then 'The anonymous question round is open. You can now submit your questions.'
        when 'ar' then 'جولة الأسئلة المجهولة مفتوحة. يمكنك الآن إرسال أسئلتك.'
        else 'Die anonyme Fragerunde ist geöffnet. Du kannst jetzt deine Fragen stellen.'
      end
    from claimed c join public.push_notification_devices d on d.id = c.device_id order by c.id;
end;
$$;


ALTER FUNCTION public.claim_question_round_notifications(p_round_id bigint, p_requester_user_id uuid) OWNER TO postgres;

--
-- Name: claim_wake_up_notifications(bigint, uuid); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.claim_wake_up_notifications(p_call_id bigint, p_requester_user_id uuid) RETURNS TABLE(attempt_id bigint, expo_push_token text, locale text, message text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if not exists(select 1 from public.profiles where user_id = p_requester_user_id and role = 'admin') then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  return query select c.attempt_id, c.expo_push_token, c.locale, c.message
    from public.claim_due_wake_up_notifications(p_call_id) c;
end;
$$;


ALTER FUNCTION public.claim_wake_up_notifications(p_call_id bigint, p_requester_user_id uuid) OWNER TO postgres;

--
-- Name: clear_emergency_duty_after_role_change(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.clear_emergency_duty_after_role_change() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if old.role is distinct from new.role then
    delete from public.emergency_team_duties where profile_id = new.id;
  end if;
  return new;
end;
$$;


ALTER FUNCTION public.clear_emergency_duty_after_role_change() OWNER TO postgres;

--
-- Name: clear_reader_layout_on_body_change(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.clear_reader_layout_on_body_change() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  if new.body is distinct from old.body or new.translation_language is distinct from old.translation_language then
    new.reader_blocks := null;
  end if;
  return new;
end;
$$;


ALTER FUNCTION public.clear_reader_layout_on_body_change() OWNER TO postgres;

--
-- Name: group_checks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.group_checks (
    id bigint NOT NULL,
    created_by_profile_id bigint,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    closed_at timestamp with time zone,
    question text NOT NULL,
    CONSTRAINT group_checks_closed_after_creation CHECK (((closed_at IS NULL) OR (closed_at >= created_at))),
    CONSTRAINT group_checks_question_length CHECK (((char_length(btrim(question)) >= 3) AND (char_length(btrim(question)) <= 240)))
);


ALTER TABLE public.group_checks OWNER TO postgres;

--
-- Name: TABLE group_checks; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.group_checks IS 'Admin-created blocking status questions shown to every signed-in profile. Non-admin profiles are blocked until the check closes; admins can participate without losing app access.';


--
-- Name: COLUMN group_checks.question; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.group_checks.question IS 'Admin-authored question shown on the blocking response screen.';


--
-- Name: close_group_check(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.close_group_check(p_check_id bigint) RETURNS public.group_checks
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  locked_check public.group_checks;
  closed_check public.group_checks;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  -- This exclusive row lock pairs with the shared lock in
  -- respond_to_group_check. A response either commits before this close or,
  -- after waiting, observes the closed check and fails.
  select checks.*
  into locked_check
  from public.group_checks as checks
  where checks.id = p_check_id
    and checks.closed_at is null
  for update;

  if locked_check.id is null then
    raise exception 'Active group check not found.' using errcode = 'P0002';
  end if;

  update public.group_checks
  set closed_at = now()
  where id = locked_check.id
  returning * into closed_check;

  return closed_check;
end;
$$;


ALTER FUNCTION public.close_group_check(p_check_id bigint) OWNER TO postgres;

--
-- Name: FUNCTION close_group_check(p_check_id bigint); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.close_group_check(p_check_id bigint) IS 'Closes one active group check while serializing against concurrent responses.';


--
-- Name: question_rounds; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.question_rounds (
    id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    closed_at timestamp with time zone,
    target_member_type text,
    CONSTRAINT question_rounds_closed_after_creation CHECK (((closed_at IS NULL) OR (closed_at >= created_at))),
    CONSTRAINT question_rounds_valid_audience CHECK ((target_member_type = ANY (ARRAY['all'::text, 'brother'::text, 'sister'::text])))
);


ALTER TABLE public.question_rounds OWNER TO postgres;

--
-- Name: TABLE question_rounds; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.question_rounds IS 'Admin- and scholar-controlled anonymous question rounds for all profiles or the selected brother/sister audience.';


--
-- Name: COLUMN question_rounds.target_member_type; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.question_rounds.target_member_type IS 'Explicit all/brother/sister audience. Null preserves legacy rounds without guessing an audience.';


--
-- Name: close_question_round(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.close_question_round(p_round_id bigint) RETURNS public.question_rounds
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  closed_round public.question_rounds;
begin
  if not (select public.can_manage_question_rounds()) then
    raise exception 'Admin or scholar access required.' using errcode = '42501';
  end if;

  -- Retain the row lock against concurrent submissions and counter cleanup.
  update public.question_rounds
  set closed_at = now()
  where id = p_round_id
    and closed_at is null
  returning * into closed_round;

  if closed_round.id is null then
    raise exception 'Open question round not found.' using errcode = 'P0002';
  end if;

  delete from public.question_submission_limits
  where round_id = p_round_id;

  return closed_round;
end;
$$;


ALTER FUNCTION public.close_question_round(p_round_id bigint) OWNER TO postgres;

--
-- Name: complete_emergency_duty_notification_attempt(bigint, boolean, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.complete_emergency_duty_notification_attempt(p_attempt_id bigint, p_accepted boolean, p_error_code text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  update public.emergency_duty_notification_attempts
  set
    accepted_at = case when p_accepted then now() else null end,
    error_code = case
      when p_accepted then null
      else left(coalesce(nullif(btrim(p_error_code), ''), 'unknown'), 120)
    end
  where id = p_attempt_id;
end;
$$;


ALTER FUNCTION public.complete_emergency_duty_notification_attempt(p_attempt_id bigint, p_accepted boolean, p_error_code text) OWNER TO postgres;

--
-- Name: complete_emergency_notification_attempt(bigint, boolean, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.complete_emergency_notification_attempt(p_attempt_id bigint, p_accepted boolean, p_error_code text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  update public.emergency_notification_attempts
  set
    accepted_at = case when p_accepted then now() else null end,
    error_code = case
      when p_accepted then null
      else left(coalesce(nullif(btrim(p_error_code), ''), 'unknown'), 120)
    end
  where id = p_attempt_id;
end;
$$;


ALTER FUNCTION public.complete_emergency_notification_attempt(p_attempt_id bigint, p_accepted boolean, p_error_code text) OWNER TO postgres;

--
-- Name: complete_emergency_request(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.complete_emergency_request(p_request_id bigint) RETURNS timestamp with time zone
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  actor_role public.app_role;
  request_team text;
  saved_completed_at timestamptz;
begin
  select profiles.id, profiles.role into actor_profile_id, actor_role
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  if actor_role is null or actor_role not in ('admin', 'medical_staff', 'organization_team') then
    raise exception 'Emergency team access required.' using errcode = '42501';
  end if;

  select requests.target_team, requests.completed_at
  into request_team, saved_completed_at
  from public.emergency_requests as requests
  where requests.id = p_request_id
  for update;

  if not found then
    raise exception 'Emergency request not found.' using errcode = 'P0002';
  end if;

  if actor_role <> 'admin'
    and not (actor_role = 'medical_staff' and request_team = 'medical')
    and not (actor_role = 'organization_team' and request_team = 'travel') then
    raise exception 'Emergency team access required.' using errcode = '42501';
  end if;

  -- Repeated or concurrent completion preserves the original actor and timestamp.
  if saved_completed_at is null then
    saved_completed_at := now();
    update public.emergency_requests
    set completed_at = saved_completed_at, completed_by_profile_id = actor_profile_id
    where id = p_request_id;
  end if;

  return saved_completed_at;
end;
$$;


ALTER FUNCTION public.complete_emergency_request(p_request_id bigint) OWNER TO postgres;

--
-- Name: complete_general_alarm_notification_attempts(bigint[], boolean, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.complete_general_alarm_notification_attempts(p_attempt_ids bigint[], p_accepted boolean, p_error_code text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  update public.general_alarm_notification_attempts
  set
    accepted_at = case when p_accepted then now() else null end,
    error_code = case
      when p_accepted then null
      else left(coalesce(nullif(btrim(p_error_code), ''), 'unknown'), 120)
    end
  where id = any(p_attempt_ids);
end;
$$;


ALTER FUNCTION public.complete_general_alarm_notification_attempts(p_attempt_ids bigint[], p_accepted boolean, p_error_code text) OWNER TO postgres;

--
-- Name: enforce_emergency_send_restriction(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.enforce_emergency_send_restriction() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare blocked_until timestamptz;
begin
  perform 1 from public.profiles where id = new.requester_profile_id for update;
  select restricted_until into blocked_until from public.emergency_send_restrictions
    where profile_id = new.requester_profile_id and revoked_at is null and restricted_until > clock_timestamp();
  if blocked_until is not null then
    raise exception 'EMERGENCY_SEND_RESTRICTED' using errcode = 'P0001',
      detail = json_build_object('restricted_until', blocked_until)::text;
  end if;
  return new;
end;
$$;


ALTER FUNCTION public.enforce_emergency_send_restriction() OWNER TO postgres;

--
-- Name: enforce_registration_enabled(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.enforce_registration_enabled() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  registration_enabled boolean;
begin
  -- Serialize account creation with closing registration: once closing has
  -- committed, no later creation can use a previously read, enabled setting.
  select enabled into registration_enabled
  from public.registration_settings where id = 1 for share;

  if registration_enabled is distinct from true then
    raise exception 'Registration is currently disabled.' using errcode = '42501';
  end if;
  return new;
end;
$$;


ALTER FUNCTION public.enforce_registration_enabled() OWNER TO postgres;

--
-- Name: ensure_trip_profile_bus_assignment(bigint, bigint, bigint, bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.ensure_trip_profile_bus_assignment(p_trip_id bigint, p_bus_id bigint, p_profile_id bigint, p_assignment_family_id bigint) RETURNS public.trip_participants
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
declare
  generated_code text;
  profile_name text;
  saved_assignment public.trip_participants;
begin
  select profiles.display_name
  into profile_name
  from public.profiles as profiles
  where profiles.id = p_profile_id;

  if profile_name is null then
    raise exception 'Profile not found.' using errcode = 'P0002';
  end if;

  select participants.*
  into saved_assignment
  from public.trip_participants as participants
  where participants.trip_id = p_trip_id
    and participants.profile_id = p_profile_id
  order by participants.updated_at desc, participants.id desc
  limit 1
  for update;

  if saved_assignment.id is null then
    generated_code := upper(
      'U' || left(md5(p_trip_id::text || ':' || p_profile_id::text), 19)
    );

    insert into public.trip_participants (
      trip_id,
      bus_id,
      profile_id,
      assignment_family_id,
      participant_code,
      display_name
    )
    values (
      p_trip_id,
      p_bus_id,
      p_profile_id,
      p_assignment_family_id,
      generated_code,
      profile_name
    )
    returning * into saved_assignment;
  else
    update public.trip_participants as participants
    set
      assignment_family_id = p_assignment_family_id,
      bus_id = p_bus_id,
      display_name = profile_name
    where participants.id = saved_assignment.id
    returning participants.* into saved_assignment;
  end if;

  return saved_assignment;
end;
$$;


ALTER FUNCTION public.ensure_trip_profile_bus_assignment(p_trip_id bigint, p_bus_id bigint, p_profile_id bigint, p_assignment_family_id bigint) OWNER TO postgres;

--
-- Name: get_my_emergency_send_restriction(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_my_emergency_send_restriction() RETURNS timestamp with time zone
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if (select auth.uid()) is null then
    raise exception 'Authentication required.' using errcode = '42501';
  end if;
  -- Never expose moderation reasons, other accounts, or admin identities to senders.
  return (select r.restricted_until from public.emergency_send_restrictions r
    join public.profiles p on p.id = r.profile_id
    where p.user_id = (select auth.uid()) and r.revoked_at is null and r.restricted_until > clock_timestamp());
end;
$$;


ALTER FUNCTION public.get_my_emergency_send_restriction() OWNER TO postgres;

--
-- Name: get_organization_group_members(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_organization_group_members() RETURNS TABLE(group_id bigint, user_id uuid, display_name text, party_size integer, family_name text, is_leader boolean)
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select m.group_id, m.user_id, p.display_name, p.party_size::integer, f.name, m.is_leader
  from public.organization_group_members m join public.profiles p on p.user_id = m.user_id
  left join public.account_families f on f.id = p.family_id
  where (select auth.uid()) is not null and ((select public.is_admin()) or public.is_organization_group_member(m.group_id))
  order by m.group_id, p.display_name;
$$;


ALTER FUNCTION public.get_organization_group_members() OWNER TO postgres;

--
-- Name: get_registration_enabled(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_registration_enabled() RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select coalesce((select enabled from public.registration_settings where id = 1), false);
$$;


ALTER FUNCTION public.get_registration_enabled() OWNER TO postgres;

--
-- Name: get_trip_group_member_summaries(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_trip_group_member_summaries() RETURNS TABLE(group_id bigint, trip_id bigint, participant_id bigint, participant_code text, display_name text, is_leader boolean)
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select
    groups.id,
    groups.trip_id,
    participants.id,
    participants.participant_code,
    participants.display_name,
    participants.id = groups.leader_participant_id
  from public.trip_groups as groups
  join public.trips as trips on trips.id = groups.trip_id
  join public.trip_group_members as members on members.group_id = groups.id
  join public.trip_participants as participants on participants.id = members.participant_id
  where (select auth.uid()) is not null
    and trips.archived_at is null
    and (
      (select public.is_admin())
      or (select public.is_trip_group_member(groups.id))
    )
  order by groups.id, participants.participant_code;
$$;


ALTER FUNCTION public.get_trip_group_member_summaries() OWNER TO postgres;

--
-- Name: handle_new_auth_user(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.handle_new_auth_user() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $_$
declare
  requested_age int2 := null;
  age_text text := btrim(new.raw_user_meta_data ->> 'age');
  requested_name text;
  requested_luggage_count int8 := 0;
  requested_member_type public.member_type := null;
  requested_party_size int8 := 1;
  requested_sim_card_count int8 := 0;
begin
  -- Older clients and existing accounts may have no age. Validate supplied ages
  -- before casting so malformed metadata cannot overflow the smallint column.
  if age_text is not null then
    if age_text !~ '^[0-9]{1,3}$' then
      raise exception 'Age must be a whole number between 0 and 120.' using errcode = '23514';
    end if;
    requested_age := age_text::int2;
    if requested_age > 120 then
      raise exception 'Age must be a whole number between 0 and 120.' using errcode = '23514';
    end if;
  end if;

  requested_name := coalesce(
    nullif(btrim(new.raw_user_meta_data ->> 'name'), ''),
    nullif(btrim(new.raw_user_meta_data ->> 'display_name'), ''),
    nullif(split_part(coalesce(new.email, ''), '@', 1), ''),
    'Benutzer'
  );
  if char_length(requested_name) < 1 then
    requested_name := 'Benutzer';
  end if;

  if coalesce(new.raw_user_meta_data ->> 'member_type', '') in ('brother', 'sister') then
    requested_member_type := (new.raw_user_meta_data ->> 'member_type')::public.member_type;
  end if;

  if coalesce(new.raw_user_meta_data ->> 'party_size', '') ~ '^[0-9]{1,2}$' then
    requested_party_size := least(greatest((new.raw_user_meta_data ->> 'party_size')::int8, 1), 50);
  end if;

  if coalesce(new.raw_user_meta_data ->> 'luggage_count', '') ~ '^[0-9]{1,2}$' then
    requested_luggage_count := least(greatest((new.raw_user_meta_data ->> 'luggage_count')::int8, 0), 50);
  end if;

  if coalesce(new.raw_user_meta_data ->> 'sim_card_count', '') ~ '^[0-9]{1,2}$' then
    requested_sim_card_count := least(greatest((new.raw_user_meta_data ->> 'sim_card_count')::int8, 0), 50);
  end if;

  insert into public.profiles (
    user_id, name, surname, age, member_type, party_size, luggage_count, sim_card_count
  ) values (
    new.id,
    left(requested_name, 80),
    nullif(btrim(new.raw_user_meta_data ->> 'surname'), ''),
    requested_age,
    requested_member_type,
    requested_party_size,
    requested_luggage_count,
    requested_sim_card_count
  );

  return new;
end;
$_$;


ALTER FUNCTION public.handle_new_auth_user() OWNER TO postgres;

--
-- Name: is_admin(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.is_admin() RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select exists (
    select 1
    from public.profiles
    where user_id = (select auth.uid())
      and role = 'admin'
  );
$$;


ALTER FUNCTION public.is_admin() OWNER TO postgres;

--
-- Name: is_organization_group_member(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.is_organization_group_member(p_group_id bigint) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select exists(select 1 from public.organization_group_members where group_id = p_group_id and user_id = (select auth.uid()));
$$;


ALTER FUNCTION public.is_organization_group_member(p_group_id bigint) OWNER TO postgres;

--
-- Name: is_trip_group_leader(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.is_trip_group_leader(p_group_id bigint) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select exists (
    select 1
    from public.trip_groups as groups
    join public.trips as trips on trips.id = groups.trip_id
    join public.trip_participants as participants
      on participants.id = groups.leader_participant_id
    join public.profiles as profiles on profiles.id = participants.profile_id
    where groups.id = p_group_id
      and trips.archived_at is null
      and profiles.user_id = (select auth.uid())
  );
$$;


ALTER FUNCTION public.is_trip_group_leader(p_group_id bigint) OWNER TO postgres;

--
-- Name: is_trip_group_member(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.is_trip_group_member(p_group_id bigint) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select exists (
    select 1
    from public.trip_groups as groups
    join public.trips as trips on trips.id = groups.trip_id
    join public.trip_group_members as members on members.group_id = groups.id
    join public.trip_participants as participants on participants.id = members.participant_id
    join public.profiles as profiles on profiles.id = participants.profile_id
    where groups.id = p_group_id
      and trips.archived_at is null
      and profiles.user_id = (select auth.uid())
  );
$$;


ALTER FUNCTION public.is_trip_group_member(p_group_id bigint) OWNER TO postgres;

--
-- Name: is_trip_member(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.is_trip_member(p_trip_id bigint) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select exists (
    select 1
    from public.trip_participants as participants
    join public.profiles as profiles on profiles.id = participants.profile_id
    where participants.trip_id = p_trip_id
      and profiles.user_id = (select auth.uid())
  );
$$;


ALTER FUNCTION public.is_trip_member(p_trip_id bigint) OWNER TO postgres;

--
-- Name: list_emergency_dashboard(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.list_emergency_dashboard() RETURNS TABLE(request_id bigint, requester_display_name text, target_team text, message text, location_label text, latitude double precision, longitude double precision, accuracy_meters double precision, created_at timestamp with time zone, completed_at timestamp with time zone)
    LANGUAGE plpgsql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_role public.app_role;
begin
  select profiles.role into actor_role
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  if actor_role is null or actor_role not in ('admin', 'medical_staff', 'organization_team') then
    raise exception 'Emergency dashboard access required.' using errcode = '42501';
  end if;

  return query
  select
    requests.id, requests.requester_display_name, requests.target_team,
    requests.message, requests.location_label, requests.latitude, requests.longitude,
    requests.accuracy_meters, requests.created_at, requests.completed_at
  from public.emergency_requests as requests
  where actor_role = 'admin'
    or (actor_role = 'medical_staff' and requests.target_team = 'medical')
    or (actor_role = 'organization_team' and requests.target_team = 'travel')
  order by requests.completed_at is not null, requests.created_at desc, requests.id desc
  limit 200;
end;
$$;


ALTER FUNCTION public.list_emergency_dashboard() OWNER TO postgres;

--
-- Name: list_my_emergency_duty_notifications(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.list_my_emergency_duty_notifications() RETURNS TABLE(notification_id bigint, team text, assigned_by_display_name text, created_at timestamp with time zone, read_at timestamp with time zone, is_on_duty boolean)
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select
    notifications.id,
    notifications.team,
    notifications.assigned_by_display_name,
    notifications.created_at,
    notifications.read_at,
    exists (
      select 1
      from public.emergency_team_duties as duties
      where duties.profile_id = recipient.id
    )
  from public.profiles as recipient
  join public.emergency_duty_notifications as notifications
    on notifications.recipient_profile_id = recipient.id
  where recipient.user_id = (select auth.uid())
  order by notifications.created_at desc
  limit 50;
$$;


ALTER FUNCTION public.list_my_emergency_duty_notifications() OWNER TO postgres;

--
-- Name: list_my_emergency_messages(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.list_my_emergency_messages() RETURNS TABLE(request_id bigint, requester_display_name text, target_team text, message text, location_label text, latitude double precision, longitude double precision, accuracy_meters double precision, created_at timestamp with time zone, read_at timestamp with time zone, completed_at timestamp with time zone)
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO ''
    AS $$
  select
    requests.id, requests.requester_display_name, requests.target_team,
    requests.message, requests.location_label, requests.latitude, requests.longitude,
    requests.accuracy_meters, requests.created_at, recipients.read_at, requests.completed_at
  from public.emergency_request_recipients as recipients
  join public.emergency_requests as requests on requests.id = recipients.request_id
  join public.profiles as profiles on profiles.id = recipients.recipient_profile_id
  where profiles.user_id = (select auth.uid())
  order by requests.completed_at is not null, requests.created_at desc, requests.id desc
  limit 100;
$$;


ALTER FUNCTION public.list_my_emergency_messages() OWNER TO postgres;

--
-- Name: mark_emergency_duty_notification_read(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.mark_emergency_duty_notification_read(p_notification_id bigint) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
begin
  if (select auth.uid()) is null then
    raise exception 'Authentication required.' using errcode = '42501';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  update public.emergency_duty_notifications
  set read_at = coalesce(read_at, now())
  where id = p_notification_id
    and recipient_profile_id = actor_profile_id;

  if not found then
    raise exception 'Duty notification not found.' using errcode = 'P0002';
  end if;
end;
$$;


ALTER FUNCTION public.mark_emergency_duty_notification_read(p_notification_id bigint) OWNER TO postgres;

--
-- Name: mark_emergency_request_read(bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.mark_emergency_request_read(p_request_id bigint) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
begin
  if (select auth.uid()) is null then
    raise exception 'Authentication required.' using errcode = '42501';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  update public.emergency_request_recipients
  set read_at = coalesce(read_at, now())
  where request_id = p_request_id
    and recipient_profile_id = actor_profile_id;

  if not found then
    raise exception 'Emergency message not found.' using errcode = 'P0002';
  end if;
end;
$$;


ALTER FUNCTION public.mark_emergency_request_read(p_request_id bigint) OWNER TO postgres;

--
-- Name: move_trip_profile_to_bus(bigint, bigint, bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.move_trip_profile_to_bus(p_trip_id bigint, p_bus_id bigint, p_profile_id bigint) RETURNS public.trip_participants
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
declare
  saved_assignment public.trip_participants;
begin
  perform pg_advisory_xact_lock(2026090600);
  perform 1 from public.trips
  where id = p_trip_id and archived_at is null for update;
  if not found then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;
  if not exists (
    select 1 from public.trip_buses where id = p_bus_id and trip_id = p_trip_id
  ) then
    raise exception 'Bus does not belong to the active trip.' using errcode = '23503';
  end if;
  if exists (
    select 1 from public.bus_boardings where trip_id = p_trip_id and closed_at is null
  ) then
    raise exception 'Close the active boarding before changing bus assignments.' using errcode = '55000';
  end if;

  -- A personal move affects only this account, including former family imports.
  -- A leader leaving a bus vacates that position; they never lead a remote bus.
  update public.trip_buses as buses set leader_participant_id = null
  from public.trip_participants as participants
  where buses.trip_id = p_trip_id and buses.id <> p_bus_id
    and participants.id = buses.leader_participant_id
    and participants.profile_id = p_profile_id;

  select * into saved_assignment from public.ensure_trip_profile_bus_assignment(
    p_trip_id, p_bus_id, p_profile_id, null
  );
  return saved_assignment;
end;
$$;


ALTER FUNCTION public.move_trip_profile_to_bus(p_trip_id bigint, p_bus_id bigint, p_profile_id bigint) OWNER TO postgres;

--
-- Name: open_question_round(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.open_question_round() RETURNS public.question_rounds
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if not (select public.can_manage_question_rounds()) then
    raise exception 'Admin or scholar access required.' using errcode = '42501';
  end if;
  raise exception 'Bitte wähle alle, Brüder oder Schwestern für die Fragerunde aus.' using errcode = '22023';
end;
$$;


ALTER FUNCTION public.open_question_round() OWNER TO postgres;

--
-- Name: open_question_round(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.open_question_round(p_audience text) RETURNS public.question_rounds
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare opened_round public.question_rounds;
begin
  if not (select public.can_manage_question_rounds()) then
    raise exception 'Admin or scholar access required.' using errcode = '42501';
  end if;
  if p_audience is null or p_audience not in ('all', 'brother', 'sister') then
    raise exception 'Bitte wähle alle, Brüder oder Schwestern für die Fragerunde aus.' using errcode = '22023';
  end if;

  insert into public.question_rounds(target_member_type)
  values (p_audience) returning * into opened_round;

  -- Snapshot recipients in the same transaction as activation. An empty target
  -- stays empty; newly registered devices never receive an old round's push.
  insert into public.question_round_push_attempts(round_id, device_id, recipient_profile_id)
    select opened_round.id, d.id, d.profile_id
    from public.push_notification_devices d
    join public.profiles p on p.id = d.profile_id
    where p_audience = 'all' or p.member_type::text = p_audience;
  return opened_round;
exception
  when unique_violation then
    raise exception 'A question round is already open.' using errcode = '23505';
end;
$$;


ALTER FUNCTION public.open_question_round(p_audience text) OWNER TO postgres;

--
-- Name: open_question_round(public.member_type); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.open_question_round(p_target_member_type public.member_type) RETURNS public.question_rounds
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  return public.open_question_round(p_audience => p_target_member_type::text);
end;
$$;


ALTER FUNCTION public.open_question_round(p_target_member_type public.member_type) OWNER TO postgres;

--
-- Name: parse_registration_birth_date(jsonb); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.parse_registration_birth_date(p_value jsonb) RETURNS date
    LANGUAGE plpgsql STABLE
    SET search_path TO ''
    AS $_$
declare
  supplied_text text;
  parsed_date date;
begin
  if jsonb_typeof(p_value) is distinct from 'string' then
    raise exception 'Birth dates must use YYYY-MM-DD.' using errcode = '23514';
  end if;
  supplied_text := p_value #>> '{}';
  if supplied_text !~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}$' then
    raise exception 'Birth dates must use YYYY-MM-DD.' using errcode = '23514';
  end if;
  begin
    parsed_date := supplied_text::date;
  exception when invalid_datetime_format or datetime_field_overflow then
    raise exception 'Birth dates must be valid calendar dates.' using errcode = '23514';
  end;
  if parsed_date > current_date then
    raise exception 'Birth dates cannot be in the future.' using errcode = '23514';
  end if;
  return parsed_date;
end;
$_$;


ALTER FUNCTION public.parse_registration_birth_date(p_value jsonb) OWNER TO postgres;

--
-- Name: prepare_bus_selection_notification(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.prepare_bus_selection_notification() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if new.archived_at is not null or new.bus_selection_started_at is null
    or old.bus_selection_started_at is not null then return new; end if;

  insert into public.bus_selection_notifications(trip_id) values (new.id)
    on conflict (trip_id) do nothing;
  if not found then return new; end if;

  -- Preserve an empty audience; later devices are never backfilled.
  insert into public.bus_selection_push_attempts(trip_id, device_id, recipient_profile_id)
    select new.id, d.id, d.profile_id from public.push_notification_devices d;
  return new;
end;
$$;


ALTER FUNCTION public.prepare_bus_selection_notification() OWNER TO postgres;

--
-- Name: prepare_group_check_notification(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.prepare_group_check_notification() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  -- Snapshot once, in the activation transaction, including admin participants.
  -- Existing checks and devices registered later are deliberately not backfilled.
  insert into public.group_check_push_attempts(check_id, device_id, recipient_profile_id)
    select new.id, d.id, d.profile_id from public.push_notification_devices d;
  return new;
end;
$$;


ALTER FUNCTION public.prepare_group_check_notification() OWNER TO postgres;

--
-- Name: prepare_group_location_notification(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.prepare_group_location_notification() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if new.status = 'pending' then
    insert into public.group_location_push_attempts(request_id, device_id, recipient_profile_id)
      select new.id, d.id, d.profile_id
      from public.push_notification_devices d
      join public.profiles p on p.id = d.profile_id
      where p.user_id = new.leader_user_id;
  end if;
  return new;
end;
$$;


ALTER FUNCTION public.prepare_group_location_notification() OWNER TO postgres;

--
-- Name: protect_account_deletion(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.protect_account_deletion() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  deleting_profile_role public.app_role;
  remaining_admin_count int8;
begin
  -- Account deletion and role assignment use the same transaction-wide lock.
  -- This prevents two concurrent deletions or a deletion and demotion from
  -- independently concluding that another administrator will remain.
  perform pg_catalog.pg_advisory_xact_lock(
    pg_catalog.hashtextextended('public.admin_set_user_role', 0)
  );

  select profiles.role
  into deleting_profile_role
  from public.profiles as profiles
  where profiles.user_id = old.id
  for update;

  if deleting_profile_role = 'admin' then
    select count(*)
    into remaining_admin_count
    from public.profiles as profiles
    where profiles.role = 'admin';

    if remaining_admin_count <= 1 then
      raise exception 'The last administrator cannot delete their account.'
        using errcode = 'P0001';
    end if;
  end if;

  -- Keep the non-identifying role-change history while removing the deleted
  -- account UUID. changed_by_profile_id is anonymized separately by its
  -- existing ON DELETE SET NULL foreign key when the profile cascades away.
  update public.role_assignment_audit
  set target_user_id = null
  where target_user_id = old.id;

  return old;
end;
$$;


ALTER FUNCTION public.protect_account_deletion() OWNER TO postgres;

--
-- Name: FUNCTION protect_account_deletion(); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.protect_account_deletion() IS 'Protects the final administrator and anonymizes retained role-audit rows before an Auth user is deleted.';


--
-- Name: queue_daily_program_item_push(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.queue_daily_program_item_push() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if tg_op = 'DELETE' then
    update public.daily_program_push_jobs set cancelled_at = coalesce(cancelled_at, now())
      where item_id = old.id and cancelled_at is null;
    return old;
  end if;
  if tg_op = 'UPDATE' and new.push_scheduled_at is not distinct from old.push_scheduled_at then
    return new;
  end if;
  if new.push_scheduled_at is not null and
    (not isfinite(new.push_scheduled_at) or new.push_scheduled_at < now()) then
    raise exception 'Choose a future push time.' using errcode = '22023';
  end if;
  update public.daily_program_push_jobs set cancelled_at = now()
    where item_id = new.id and cancelled_at is null;
  if new.push_scheduled_at is not null then
    insert into public.daily_program_push_jobs(program_id, item_id, scheduled_at)
      values(new.program_id, new.id, new.push_scheduled_at);
  end if;
  return new;
end;
$$;


ALTER FUNCTION public.queue_daily_program_item_push() OWNER TO postgres;

--
-- Name: reader_body_from_blocks(jsonb); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.reader_body_from_blocks(blocks jsonb) RETURNS text
    LANGUAGE sql IMMUTABLE
    SET search_path TO ''
    AS $$
  select coalesce(string_agg(concat_ws(E'\n',
    nullif(block ->> 'arabic', ''), nullif(block ->> 'transliteration', ''),
    nullif(block ->> 'translation_de', ''), nullif(block ->> 'translation_en', '')
  ), E'\n\n' order by ordinality), '')
  from jsonb_array_elements(blocks) with ordinality as entries(block, ordinality);
$$;


ALTER FUNCTION public.reader_body_from_blocks(blocks jsonb) OWNER TO postgres;

--
-- Name: register_push_notification_device(text, text, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.register_push_notification_device(p_expo_push_token text, p_platform text, p_locale text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare actor_profile_id int8;
begin
  if (select auth.uid()) is null then
    raise exception 'Authentication required.' using errcode = '42501';
  end if;
  select p.id into actor_profile_id from public.profiles p
    where p.user_id = (select auth.uid());
  if actor_profile_id is null then
    raise exception 'A user profile is required.' using errcode = '42501';
  end if;

  insert into public.push_notification_devices (
    profile_id, expo_push_token, platform, locale, wake_up_channel_id
  ) values (
    actor_profile_id, btrim(p_expo_push_token), lower(btrim(p_platform)),
    lower(btrim(p_locale)), 'wake-up-calls-v1'
  )
  on conflict (expo_push_token) do update set
    profile_id = excluded.profile_id,
    platform = excluded.platform,
    locale = excluded.locale,
    wake_up_channel_id = excluded.wake_up_channel_id;
end;
$$;


ALTER FUNCTION public.register_push_notification_device(p_expo_push_token text, p_platform text, p_locale text) OWNER TO postgres;

--
-- Name: register_push_notification_device(text, text, text, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.register_push_notification_device(p_expo_push_token text, p_platform text, p_locale text, p_wake_up_channel_id text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if p_wake_up_channel_id is null
    or p_wake_up_channel_id not in ('wake-up-calls-v1', 'wake-up-calls-v2')
    or (p_wake_up_channel_id = 'wake-up-calls-v2'
      and lower(btrim(p_platform)) is distinct from 'android') then
    raise exception 'Invalid wake-up notification channel.' using errcode = '22023';
  end if;
  perform public.register_push_notification_device(p_expo_push_token, p_platform, p_locale);
  update public.push_notification_devices d
    set wake_up_channel_id = p_wake_up_channel_id
    where d.expo_push_token = btrim(p_expo_push_token)
      and d.profile_id = (
        select p.id from public.profiles p where p.user_id = (select auth.uid())
      );
end;
$$;


ALTER FUNCTION public.register_push_notification_device(p_expo_push_token text, p_platform text, p_locale text, p_wake_up_channel_id text) OWNER TO postgres;

--
-- Name: remove_profile_active_emergencies(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.remove_profile_active_emergencies() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  -- Keep completed history. Existing cascades remove recipients and private
  -- push attempts for each open request deleted here.
  delete from public.emergency_requests
  where requester_profile_id = old.id
    and completed_at is null;

  return old;
end;
$$;


ALTER FUNCTION public.remove_profile_active_emergencies() OWNER TO postgres;

--
-- Name: FUNCTION remove_profile_active_emergencies(); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.remove_profile_active_emergencies() IS 'Removes a deleted profile''s open emergency requests atomically with account deletion; completed history is retained.';


--
-- Name: require_emergency_location_label(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.require_emergency_location_label() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  new.location_label := nullif(btrim(coalesce(new.location_label, '')), '');

  if new.location_label is null then
    raise exception 'A location description is required for an emergency request.'
      using errcode = '22023';
  end if;

  return new;
end;
$$;


ALTER FUNCTION public.require_emergency_location_label() OWNER TO postgres;

--
-- Name: FUNCTION require_emergency_location_label(); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.require_emergency_location_label() IS 'Requires a human-readable location for every new emergency request. Precise device coordinates remain optional.';


--
-- Name: reset_presence_on_bus_change(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.reset_presence_on_bus_change() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  if new.bus_id is distinct from old.bus_id then
    new.is_on_bus := null;
  end if;
  return new;
end;
$$;


ALTER FUNCTION public.reset_presence_on_bus_change() OWNER TO postgres;

--
-- Name: resolve_emergency_restriction_profile(uuid, bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.resolve_emergency_restriction_profile(p_user_id uuid, p_request_id bigint) RETURNS bigint
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare target_id bigint;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  if (p_user_id is null) = (p_request_id is null) then
    raise exception 'Exactly one emergency restriction target is required.' using errcode = '22023';
  end if;
  if p_user_id is not null then
    select id into target_id from public.profiles where user_id = p_user_id;
  else
    select requester_profile_id into target_id from public.emergency_requests where id = p_request_id;
  end if;
  if target_id is null then
    raise exception 'Emergency restriction target not found.' using errcode = 'P0002';
  end if;
  return target_id;
end;
$$;


ALTER FUNCTION public.resolve_emergency_restriction_profile(p_user_id uuid, p_request_id bigint) OWNER TO postgres;

--
-- Name: respond_to_bus_boarding(bigint, bigint, public.bus_boarding_status); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.respond_to_bus_boarding(p_boarding_id bigint, p_participant_id bigint, p_status public.bus_boarding_status) RETURNS public.bus_boarding_responses
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  boarding_trip_id int8;
  linked_participant_id int8;
  saved_response public.bus_boarding_responses;
begin
  if (select auth.uid()) is null then
    raise exception 'Authentication required.' using errcode = '42501';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  if actor_profile_id is null then
    raise exception 'A user profile is required.' using errcode = '42501';
  end if;

  select boardings.trip_id into boarding_trip_id
  from public.bus_boardings as boardings
  where boardings.id = p_boarding_id
    and boardings.closed_at is null
  for share;

  if boarding_trip_id is null then
    raise exception 'Active boarding not found.' using errcode = 'P0002';
  end if;

  select participants.id into linked_participant_id
  from public.trip_participants as participants
  where participants.id = p_participant_id
    and participants.trip_id = boarding_trip_id
    and participants.profile_id = actor_profile_id
  for update;

  if linked_participant_id is null then
    raise exception 'Participant is not linked to the current user.' using errcode = '42501';
  end if;

  select responses.* into saved_response
  from public.bus_boarding_responses as responses
  where responses.boarding_id = p_boarding_id
    and responses.participant_id = p_participant_id;

  if saved_response.id is not null and saved_response.status = p_status then
    return saved_response;
  end if;

  if
    (saved_response.id is null and p_status not in (
      'read'::public.bus_boarding_status,
      'problem'::public.bus_boarding_status
    ))
    or (saved_response.status = 'read'::public.bus_boarding_status and p_status not in (
      'on_way'::public.bus_boarding_status,
      'problem'::public.bus_boarding_status
    ))
    or (saved_response.status = 'on_way'::public.bus_boarding_status and p_status not in (
      'boarded'::public.bus_boarding_status,
      'problem'::public.bus_boarding_status
    ))
    or saved_response.status in (
      'boarded'::public.bus_boarding_status,
      'problem'::public.bus_boarding_status
    )
  then
    raise exception 'Invalid participant boarding status transition.' using errcode = '22023';
  end if;

  insert into public.bus_boarding_responses (
    trip_id,
    boarding_id,
    participant_id,
    status,
    updated_by_profile_id
  )
  values (
    boarding_trip_id,
    p_boarding_id,
    p_participant_id,
    p_status,
    actor_profile_id
  )
  on conflict (boarding_id, participant_id)
  do update set
    status = excluded.status,
    updated_by_profile_id = excluded.updated_by_profile_id
  returning * into saved_response;

  return saved_response;
end;
$$;


ALTER FUNCTION public.respond_to_bus_boarding(p_boarding_id bigint, p_participant_id bigint, p_status public.bus_boarding_status) OWNER TO postgres;

--
-- Name: group_check_responses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.group_check_responses (
    id bigint NOT NULL,
    check_id bigint NOT NULL,
    profile_id bigint NOT NULL,
    answer boolean NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.group_check_responses OWNER TO postgres;

--
-- Name: TABLE group_check_responses; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.group_check_responses IS 'One yes/no response per signed-in profile and group check.';


--
-- Name: respond_to_group_check(bigint, boolean); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.respond_to_group_check(p_check_id bigint, p_answer boolean) RETURNS public.group_check_responses
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  responder_profile_id int8;
  saved_response public.group_check_responses;
begin
  if (select auth.uid()) is null then
    raise exception 'Authentication required.' using errcode = '42501';
  end if;

  select profiles.id
  into responder_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  if responder_profile_id is null then
    raise exception 'A user profile is required to respond.' using errcode = '42501';
  end if;

  -- Concurrent responses may share this lock. Closing the same check requires
  -- the exclusive lock above and therefore cannot race past this validation.
  perform 1
  from public.group_checks
  where id = p_check_id
    and closed_at is null
  for share;

  if not found then
    raise exception 'Active group check not found.' using errcode = 'P0002';
  end if;

  insert into public.group_check_responses (check_id, profile_id, answer)
  values (p_check_id, responder_profile_id, p_answer)
  on conflict (check_id, profile_id)
  do update set answer = excluded.answer
  returning * into saved_response;

  return saved_response;
end;
$$;


ALTER FUNCTION public.respond_to_group_check(p_check_id bigint, p_answer boolean) OWNER TO postgres;

--
-- Name: FUNCTION respond_to_group_check(p_check_id bigint, p_answer boolean); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.respond_to_group_check(p_check_id bigint, p_answer boolean) IS 'Stores one changeable response for any signed-in profile while serializing against check closure.';


--
-- Name: respond_to_organization_group_location(bigint, boolean, double precision, double precision, double precision); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.respond_to_organization_group_location(p_request_id bigint, p_share boolean, p_latitude double precision DEFAULT NULL::double precision, p_longitude double precision DEFAULT NULL::double precision, p_accuracy_meters double precision DEFAULT NULL::double precision) RETURNS public.organization_group_location_requests
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare saved public.organization_group_location_requests;
begin
  if (select auth.uid()) is null then raise exception 'Authentication required.' using errcode = '42501'; end if;
  perform pg_advisory_xact_lock(20261008, 1);
  if p_share is null or (p_share and (p_latitude is null or p_longitude is null)) then raise exception 'Valid coordinates and explicit consent required.' using errcode = '22023'; end if;
  update public.organization_group_location_requests r set
    status = case when p_share then 'shared'::public.trip_group_location_status else 'declined'::public.trip_group_location_status end,
    responded_at = now(), latitude = case when p_share then p_latitude end,
    longitude = case when p_share then p_longitude end, accuracy_meters = case when p_share then p_accuracy_meters end,
    location_expires_at = now() + interval '15 minutes'
  where r.id = p_request_id and r.status = 'pending' and r.leader_user_id = (select auth.uid())
    and exists(select 1 from public.organization_group_members m where m.group_id = r.group_id and m.user_id = r.leader_user_id and m.is_leader)
  returning r.* into saved;
  if not found then raise exception 'Pending location request not found.' using errcode = 'P0002'; end if;
  return saved;
end;
$$;


ALTER FUNCTION public.respond_to_organization_group_location(p_request_id bigint, p_share boolean, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision) OWNER TO postgres;

--
-- Name: respond_to_trip_group_location(bigint, boolean, double precision, double precision, double precision); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.respond_to_trip_group_location(p_request_id bigint, p_share boolean, p_latitude double precision DEFAULT NULL::double precision, p_longitude double precision DEFAULT NULL::double precision, p_accuracy_meters double precision DEFAULT NULL::double precision) RETURNS public.trip_group_location_requests
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  saved_request public.trip_group_location_requests;
begin
  if (select auth.uid()) is null then
    raise exception 'Authentication required.' using errcode = '42501';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  if actor_profile_id is null then
    raise exception 'A user profile is required.' using errcode = '42501';
  end if;

  perform 1
  from public.trip_group_location_requests as requests
  join public.trip_groups as groups on groups.id = requests.group_id
  join public.trips as trips on trips.id = requests.trip_id
  join public.trip_participants as leaders
    on leaders.id = groups.leader_participant_id
  where requests.id = p_request_id
    and requests.status = 'pending'
    and trips.archived_at is null
    and leaders.profile_id = actor_profile_id
  for update of requests;

  if not found then
    raise exception 'Pending location request for the current group leader not found.'
      using errcode = 'P0002';
  end if;

  if p_share and (
    p_latitude is null
    or p_longitude is null
    or p_latitude not between -90 and 90
    or p_longitude not between -180 and 180
    or (p_accuracy_meters is not null and p_accuracy_meters not between 0 and 100000)
  ) then
    raise exception 'Valid coordinates are required to share a location.' using errcode = '22023';
  end if;

  update public.trip_group_location_requests
  set
    status = case
      when p_share then 'shared'::public.trip_group_location_status
      else 'declined'::public.trip_group_location_status
    end,
    responded_at = now(),
    latitude = case when p_share then p_latitude else null end,
    longitude = case when p_share then p_longitude else null end,
    accuracy_meters = case when p_share then p_accuracy_meters else null end,
    location_expires_at = now() + interval '15 minutes'
  where id = p_request_id
  returning * into saved_request;

  return saved_request;
end;
$$;


ALTER FUNCTION public.respond_to_trip_group_location(p_request_id bigint, p_share boolean, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision) OWNER TO postgres;

--
-- Name: respond_to_trip_guidance(bigint, bigint, public.trip_guidance_status); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.respond_to_trip_guidance(p_guidance_id bigint, p_participant_id bigint, p_status public.trip_guidance_status) RETURNS public.trip_guidance_responses
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
  guidance_trip_id int8;
  saved_response public.trip_guidance_responses;
begin
  if (select auth.uid()) is null then
    raise exception 'Authentication required.' using errcode = '42501';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  if actor_profile_id is null then
    raise exception 'A user profile is required.' using errcode = '42501';
  end if;

  select guidance.trip_id into guidance_trip_id
  from public.trip_guidance_updates as guidance
  where guidance.id = p_guidance_id
    and guidance.closed_at is null
  for share;

  if guidance_trip_id is null then
    raise exception 'Active guidance not found.' using errcode = 'P0002';
  end if;

  if not exists (
    select 1
    from public.trip_participants as participants
    where participants.id = p_participant_id
      and participants.trip_id = guidance_trip_id
      and participants.profile_id = actor_profile_id
  ) then
    raise exception 'Participant is not linked to the current user.' using errcode = '42501';
  end if;

  insert into public.trip_guidance_responses (
    trip_id,
    guidance_id,
    participant_id,
    status
  )
  values (
    guidance_trip_id,
    p_guidance_id,
    p_participant_id,
    p_status
  )
  on conflict (guidance_id, participant_id)
  do update set
    status = excluded.status,
    acknowledged_by_profile_id = null,
    acknowledged_by_display_name = null,
    acknowledged_at = null
  returning * into saved_response;

  return saved_response;
end;
$$;


ALTER FUNCTION public.respond_to_trip_guidance(p_guidance_id bigint, p_participant_id bigint, p_status public.trip_guidance_status) OWNER TO postgres;

--
-- Name: select_trip_bus(bigint, bigint); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.select_trip_bus(p_trip_id bigint, p_bus_id bigint) RETURNS public.trip_participants
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  own_profile_id bigint;
begin
  if (select auth.uid()) is null then
    raise exception 'Authentication required.' using errcode = '42501';
  end if;
  select id into own_profile_id from public.profiles where user_id = (select auth.uid());
  if own_profile_id is null then
    raise exception 'User profile is required.' using errcode = '42501';
  end if;
  perform pg_advisory_xact_lock(2026090600);
  perform 1 from public.trips
  where id = p_trip_id and archived_at is null for update;
  if not found then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;
  if not exists (
    select 1 from public.trips where id = p_trip_id and bus_selection_started_at is not null
  ) then
    raise exception 'Bus selection has not started.' using errcode = '55000';
  end if;
  return public.move_trip_profile_to_bus(p_trip_id, p_bus_id, own_profile_id);
end;
$$;


ALTER FUNCTION public.select_trip_bus(p_trip_id bigint, p_bus_id bigint) OWNER TO postgres;

--
-- Name: anonymous_questions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.anonymous_questions (
    id bigint NOT NULL,
    round_id bigint NOT NULL,
    question text NOT NULL,
    is_checked boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    checked_at timestamp with time zone,
    CONSTRAINT anonymous_questions_checked_state CHECK (((is_checked AND (checked_at IS NOT NULL)) OR ((NOT is_checked) AND (checked_at IS NULL)))),
    CONSTRAINT anonymous_questions_question_check CHECK (((char_length(btrim(question)) >= 3) AND (char_length(btrim(question)) <= 500)))
);


ALTER TABLE public.anonymous_questions OWNER TO postgres;

--
-- Name: TABLE anonymous_questions; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.anonymous_questions IS 'Anonymous question text without a user ID, profile ID, email address, or display name.';


--
-- Name: set_anonymous_question_checked(bigint, boolean); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.set_anonymous_question_checked(p_question_id bigint, p_is_checked boolean) RETURNS public.anonymous_questions
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  updated_question public.anonymous_questions;
begin
  if not (select public.can_manage_question_rounds()) then
    raise exception 'Admin or scholar access required.' using errcode = '42501';
  end if;

  update public.anonymous_questions
  set
    is_checked = p_is_checked,
    checked_at = case when p_is_checked then now() else null end
  where id = p_question_id
  returning * into updated_question;

  if updated_question.id is null then
    raise exception 'Anonymous question not found.' using errcode = 'P0002';
  end if;

  return updated_question;
end;
$$;


ALTER FUNCTION public.set_anonymous_question_checked(p_question_id bigint, p_is_checked boolean) OWNER TO postgres;

--
-- Name: set_bus_management_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.set_bus_management_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  new.updated_at = now();
  return new;
end;
$$;


ALTER FUNCTION public.set_bus_management_updated_at() OWNER TO postgres;

--
-- Name: set_group_check_response_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.set_group_check_response_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  new.updated_at = now();
  return new;
end;
$$;


ALTER FUNCTION public.set_group_check_response_updated_at() OWNER TO postgres;

--
-- Name: set_profile_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.set_profile_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  new.updated_at = now();
  return new;
end;
$$;


ALTER FUNCTION public.set_profile_updated_at() OWNER TO postgres;

--
-- Name: set_trip_bus_presence(bigint, bigint, boolean); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.set_trip_bus_presence(p_trip_id bigint, p_bus_id bigint, p_is_on_bus boolean) RETURNS public.trip_participants
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  own_profile_id bigint;
  saved_assignment public.trip_participants;
begin
  if (select auth.uid()) is null then
    raise exception 'Authentication required.' using errcode = '42501';
  end if;
  if p_is_on_bus is null then
    raise exception 'Choose whether you are on the bus.' using errcode = '22023';
  end if;
  select id into own_profile_id from public.profiles where user_id = (select auth.uid());
  if own_profile_id is null then
    raise exception 'User profile is required.' using errcode = '42501';
  end if;

  -- Serialize with every assignment API and with trip archival. The expected bus
  -- prevents a delayed confirmation from applying to a different assignment.
  perform pg_advisory_xact_lock(2026090600);
  perform 1 from public.trips
  where id = p_trip_id and archived_at is null for update;
  if not found then
    raise exception 'Active trip not found.' using errcode = 'P0002';
  end if;
  if not exists (
    select 1 from public.trips where id = p_trip_id and bus_selection_started_at is not null
  ) then
    raise exception 'Bus selection has not started.' using errcode = '55000';
  end if;
  select * into saved_assignment from public.trip_participants
  where trip_id = p_trip_id and profile_id = own_profile_id
  order by updated_at desc, id desc limit 1 for update;
  if saved_assignment.id is null or saved_assignment.bus_id is null then
    raise exception 'Choose a bus before confirming your presence.' using errcode = '55000';
  end if;
  if p_bus_id is distinct from saved_assignment.bus_id then
    raise exception 'Your bus assignment has changed.' using errcode = '55000';
  end if;
  update public.trip_participants set is_on_bus = p_is_on_bus
  where id = saved_assignment.id returning * into saved_assignment;
  return saved_assignment;
end;
$$;


ALTER FUNCTION public.set_trip_bus_presence(p_trip_id bigint, p_bus_id bigint, p_is_on_bus boolean) OWNER TO postgres;

--
-- Name: set_trip_guidance_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.set_trip_guidance_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  new.updated_at = now();
  return new;
end;
$$;


ALTER FUNCTION public.set_trip_guidance_updated_at() OWNER TO postgres;

--
-- Name: start_group_check(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.start_group_check(p_question text) RETURNS public.group_checks
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  admin_profile_id int8;
  started_check public.group_checks;
  normalized_question text := btrim(p_question);
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  if normalized_question is null or char_length(normalized_question) not between 3 and 240 then
    raise exception 'Question must contain between 3 and 240 characters.' using errcode = '22023';
  end if;

  select profiles.id
  into admin_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid())
    and profiles.role = 'admin';

  insert into public.group_checks (question, created_by_profile_id)
  values (normalized_question, admin_profile_id)
  returning * into started_check;

  return started_check;
exception
  when unique_violation then
    raise exception 'A group check is already active.' using errcode = '23505';
end;
$$;


ALTER FUNCTION public.start_group_check(p_question text) OWNER TO postgres;

--
-- Name: submit_anonymous_question(bigint, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.submit_anonymous_question(p_round_id bigint, p_question text) RETURNS public.anonymous_questions
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  normalized_question text := btrim(p_question);
  submitter_profile_id int8;
  submitter_member_type public.member_type;
  round_audience text;
  updated_submission_count int4;
  saved_question public.anonymous_questions;
begin
  if (select auth.uid()) is null then
    raise exception 'Authentication required.' using errcode = '42501';
  end if;
  select p.id, p.member_type into submitter_profile_id, submitter_member_type
  from public.profiles p where p.user_id = (select auth.uid());
  if submitter_profile_id is null then
    raise exception 'A user profile is required to submit questions.' using errcode = '42501';
  end if;
  if normalized_question is null or char_length(normalized_question) not between 3 and 500 then
    raise exception 'Question must contain between 3 and 500 characters.' using errcode = '22023';
  end if;
  select target_member_type into round_audience
  from public.question_rounds where id = p_round_id and closed_at is null for share;
  if not found then
    raise exception 'Open question round not found.' using errcode = 'P0002';
  end if;
  if round_audience is null then
    raise exception 'Für diese Fragerunde muss zuerst eine Zielgruppe festgelegt werden.' using errcode = '42501';
  end if;
  if round_audience <> 'all' then
    if submitter_member_type is null then
      raise exception 'Für dein Konto ist keine Zuordnung als Bruder oder Schwester hinterlegt.' using errcode = '42501';
    end if;
    if submitter_member_type::text is distinct from round_audience then
      if round_audience = 'brother' then
        raise exception 'An dieser Fragerunde können nur Brüder Fragen stellen.' using errcode = '42501';
      else
        raise exception 'An dieser Fragerunde können nur Schwestern Fragen stellen.' using errcode = '42501';
      end if;
    end if;
  end if;

  insert into public.question_submission_limits(round_id, profile_id, submission_count)
  values (p_round_id, submitter_profile_id, 1)
  on conflict (round_id, profile_id) do update
    set submission_count = public.question_submission_limits.submission_count + 1
    where public.question_submission_limits.submission_count < 5
  returning submission_count into updated_submission_count;
  if updated_submission_count is null then
    raise exception 'Question submission limit reached.' using errcode = 'P0001';
  end if;
  insert into public.anonymous_questions(round_id, question)
  values (p_round_id, normalized_question) returning * into saved_question;
  return saved_question;
end;
$$;


ALTER FUNCTION public.submit_anonymous_question(p_round_id bigint, p_question text) OWNER TO postgres;

--
-- Name: FUNCTION submit_anonymous_question(p_round_id bigint, p_question text); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.submit_anonymous_question(p_round_id bigint, p_question text) IS 'Stores up to five anonymous questions only for profiles matching the round audience. Question rows never persist a sender identity; counters are removed on closure.';


--
-- Name: submit_emergency_request(text, text, text, double precision, double precision, double precision); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.submit_emergency_request(p_target_team text, p_message text, p_location_label text DEFAULT NULL::text, p_latitude double precision DEFAULT NULL::double precision, p_longitude double precision DEFAULT NULL::double precision, p_accuracy_meters double precision DEFAULT NULL::double precision) RETURNS TABLE(request_id bigint, recipient_count integer)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_display_name text;
  actor_profile_id int8;
  clean_location_label text;
  clean_message text;
  created_request_id int8;
  target_role public.app_role;
  target_team text;
begin
  if (select auth.uid()) is null then
    raise exception 'Authentication required.' using errcode = '42501';
  end if;

  select profiles.id, profiles.display_name
  into actor_profile_id, actor_display_name
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  if actor_profile_id is null then
    raise exception 'A user profile is required.' using errcode = '42501';
  end if;

  clean_message := btrim(coalesce(p_message, ''));
  clean_location_label := nullif(btrim(coalesce(p_location_label, '')), '');

  if char_length(clean_message) not between 5 and 1200 then
    raise exception 'The emergency message must contain between 5 and 1200 characters.'
      using errcode = '22023';
  end if;

  if clean_location_label is null then
    raise exception 'A location description is required for an emergency request.'
      using errcode = '22023';
  end if;

  if char_length(clean_location_label) > 300 then
    raise exception 'The location description must not exceed 300 characters.'
      using errcode = '22023';
  end if;

  if (p_latitude is null) <> (p_longitude is null) then
    raise exception 'Latitude and longitude must be provided together.' using errcode = '22023';
  end if;

  if p_latitude is null and p_accuracy_meters is not null then
    raise exception 'Location accuracy requires coordinates.' using errcode = '22023';
  end if;

  if p_latitude is not null and not (
    p_latitude between -90 and 90
    and p_longitude between -180 and 180
    and (p_accuracy_meters is null or p_accuracy_meters between 0 and 100000)
  ) then
    raise exception 'The provided coordinates are invalid.' using errcode = '22023';
  end if;

  target_team := case lower(btrim(coalesce(p_target_team, '')))
    when 'medical' then 'medical'
    when 'travel' then 'travel'
    else null
  end;
  target_role := case target_team
    when 'medical' then 'medical_staff'::public.app_role
    when 'travel' then 'organization_team'::public.app_role
    else null
  end;

  if target_role is null then
    raise exception 'A valid emergency team is required.' using errcode = '22023';
  end if;

  insert into public.emergency_requests (
    requester_profile_id,
    requester_display_name,
    target_team,
    message,
    location_label,
    latitude,
    longitude,
    accuracy_meters
  )
  values (
    actor_profile_id,
    actor_display_name,
    target_team,
    clean_message,
    clean_location_label,
    p_latitude,
    p_longitude,
    p_accuracy_meters
  )
  returning id into created_request_id;

  insert into public.emergency_request_recipients (request_id, recipient_profile_id)
  select created_request_id, profiles.id
  from public.profiles as profiles
  where profiles.role in (target_role, 'admin'::public.app_role);

  return query
  select created_request_id, count(*)::int4
  from public.emergency_request_recipients as recipients
  where recipients.request_id = created_request_id;
end;
$$;


ALTER FUNCTION public.submit_emergency_request(p_target_team text, p_message text, p_location_label text, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision) OWNER TO postgres;

--
-- Name: FUNCTION submit_emergency_request(p_target_team text, p_message text, p_location_label text, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision); Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON FUNCTION public.submit_emergency_request(p_target_team text, p_message text, p_location_label text, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision) IS 'Stores an emergency request and materializes every current member of the selected team plus every administrator as recipients.';


--
-- Name: sync_daily_program_items(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.sync_daily_program_items() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  line record;
  kept bigint[] := '{}';
  item_id bigint;
  next_position integer := 0;
begin
  if tg_op = 'UPDATE' and new.details is not distinct from old.details then return new; end if;
  for line in select btrim(value, E' \t\r\n') as details
    from regexp_split_to_table(new.details, E'\r?\n') with ordinality lines(value, ordinality)
    where btrim(value, E' \t\r\n') <> '' order by ordinality
  loop
    -- Match unchanged lines in occurrence order. Edited/removed text loses its
    -- old identity and schedule; inserting/reordering other lines preserves it.
    select i.id into item_id from public.daily_program_items i
      where i.program_id = new.id and i.details = line.details and not (i.id = any(kept))
      order by i.position, i.id limit 1;
    if found then
      update public.daily_program_items set position = next_position
        where id = item_id and position is distinct from next_position;
    else
      insert into public.daily_program_items(program_id, position, details)
        values(new.id, next_position, line.details) returning id into item_id;
    end if;
    kept := array_append(kept, item_id);
    next_position := next_position + 1;
  end loop;
  delete from public.daily_program_items where program_id = new.id and not (id = any(kept));
  return new;
end;
$$;


ALTER FUNCTION public.sync_daily_program_items() OWNER TO postgres;

--
-- Name: sync_profile_names(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.sync_profile_names() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
begin
  if tg_op = 'INSERT' then
    new.name := coalesce(new.name, new.display_name);
  elsif new.display_name is distinct from old.display_name
    and new.name is not distinct from old.name
    and new.surname is not distinct from old.surname then
    -- Preserve legacy display-name writes without inventing a name split.
    new.name := new.display_name;
    new.surname := null;
  end if;

  new.display_name := left(concat_ws(' ', new.name, nullif(btrim(new.surname), '')), 80);
  return new;
end;
$$;


ALTER FUNCTION public.sync_profile_names() OWNER TO postgres;

--
-- Name: unregister_push_notification_device(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.unregister_push_notification_device(p_expo_push_token text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
declare
  actor_profile_id int8;
begin
  if (select auth.uid()) is null then
    raise exception 'Authentication required.' using errcode = '42501';
  end if;

  select profiles.id into actor_profile_id
  from public.profiles as profiles
  where profiles.user_id = (select auth.uid());

  delete from public.push_notification_devices
  where profile_id = actor_profile_id
    and expo_push_token = btrim(p_expo_push_token);
end;
$$;


ALTER FUNCTION public.unregister_push_notification_device(p_expo_push_token text) OWNER TO postgres;

--
-- Name: validate_daily_program_item_push_schedule(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.validate_daily_program_item_push_schedule() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $$
begin
  if tg_op = 'INSERT' or new.push_scheduled_at is distinct from old.push_scheduled_at then
    new.push_started_at := null;
  end if;
  return new;
end;
$$;


ALTER FUNCTION public.validate_daily_program_item_push_schedule() OWNER TO postgres;

--
-- Name: apply_rls(jsonb, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer DEFAULT (1024 * 1024)) RETURNS SETOF realtime.wal_rls
    LANGUAGE plpgsql
    AS $$
declare
    -- Regclass of the table e.g. public.notes
    entity_ regclass = (quote_ident(wal ->> 'schema') || '.' || quote_ident(wal ->> 'table'))::regclass;

    -- I, U, D, T: insert, update ...
    action realtime.action = (
        case wal ->> 'action'
            when 'I' then 'INSERT'
            when 'U' then 'UPDATE'
            when 'D' then 'DELETE'
            else 'ERROR'
        end
    );

    -- Is row level security enabled for the table
    is_rls_enabled bool = relrowsecurity from pg_class where oid = entity_;

    subscriptions realtime.subscription[] = array_agg(subs)
        from
            realtime.subscription subs
        where
            subs.entity = entity_
            -- Filter by action early - only get subscriptions interested in this action
            -- action_filter column can be: '*' (all), 'INSERT', 'UPDATE', or 'DELETE'
            and (subs.action_filter = '*' or subs.action_filter = action::text);

    -- Subscription vars
    working_role regrole;
    working_selected_columns text[];
    claimed_role regrole;
    claims jsonb;

    subscription_id uuid;
    subscription_has_access bool;
    visible_to_subscription_ids uuid[] = '{}';

    -- structured info for wal's columns
    columns realtime.wal_column[];
    -- previous identity values for update/delete
    old_columns realtime.wal_column[];

    error_record_exceeds_max_size boolean = octet_length(wal::text) > max_record_bytes;

    -- Primary jsonb output for record
    output jsonb;

    -- Loop record for iterating unique roles (outer loop)
    role_record record;
    -- Loop record for iterating unique selected_columns within a role (inner loop)
    cols_record record;
    -- Subscription ids visible at the role level (before fanning out by selected_columns)
    visible_role_sub_ids uuid[] = '{}';

begin
    perform set_config('role', null, true);

    columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'columns') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    old_columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'identity') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    for role_record in
        select claims_role
        from (select distinct claims_role from unnest(subscriptions)) t
        order by claims_role::text
    loop
        working_role := role_record.claims_role;

        -- Update `is_selectable` for columns and old_columns (once per role)
        columns =
            array_agg(
                (
                    c.name,
                    c.type_name,
                    c.type_oid,
                    c.value,
                    c.is_pkey,
                    pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                )::realtime.wal_column
            )
            from
                unnest(columns) c;

        old_columns =
                array_agg(
                    (
                        c.name,
                        c.type_name,
                        c.type_oid,
                        c.value,
                        c.is_pkey,
                        pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                    )::realtime.wal_column
                )
                from
                    unnest(old_columns) c;

        if action <> 'DELETE' and count(1) = 0 from unnest(columns) c where c.is_pkey then
            -- Fan out 400 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 400: Bad Request, no primary key']
                )::realtime.wal_rls;
            end loop;

        -- The claims role does not have SELECT permission to the primary key of entity
        elsif action <> 'DELETE' and sum(c.is_selectable::int) <> count(1) from unnest(columns) c where c.is_pkey then
            -- Fan out 401 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 401: Unauthorized']
                )::realtime.wal_rls;
            end loop;

        else
            -- Create the prepared statement (once per role)
            if is_rls_enabled and action <> 'DELETE' then
                if (select 1 from pg_prepared_statements where name = 'walrus_rls_stmt' limit 1) > 0 then
                    deallocate walrus_rls_stmt;
                end if;
                execute realtime.build_prepared_statement_sql('walrus_rls_stmt', entity_, columns);
            end if;

            -- Collect all visible subscription IDs for this role (filter check + RLS check)
            visible_role_sub_ids = '{}';

            for subscription_id, claims in (
                    select
                        subs.subscription_id,
                        subs.claims
                    from
                        unnest(subscriptions) subs
                    where
                        subs.entity = entity_
                        and subs.claims_role = working_role
                        and (
                            realtime.is_visible_through_filters(columns, subs.filters)
                            or (
                              action = 'DELETE'
                              and realtime.is_visible_through_filters(old_columns, subs.filters)
                            )
                        )
            ) loop

                if not is_rls_enabled or action = 'DELETE' then
                    visible_role_sub_ids = visible_role_sub_ids || subscription_id;
                else
                    -- Check if RLS allows the role to see the record
                    perform
                        -- Trim leading and trailing quotes from working_role because set_config
                        -- doesn't recognize the role as valid if they are included
                        set_config('role', trim(both '"' from working_role::text), true),
                        set_config('request.jwt.claims', claims::text, true);

                    execute 'execute walrus_rls_stmt' into subscription_has_access;

                    -- Reset the role on every FOR..LOOP batch execution.
                    -- The first batch of 10 rows is pre-fetched using the current connection role (PG internal behaviour)
                    -- then we have to reset it again otherwise it would use the role defined in the `set_config` above
                    -- to fetch the remaining rows when rows>10, which could be a user-defined role that lacks execution grants.
                    -- The flow is:
                    --   1. run batch with conn role
                    --   2. set_config working_role
                    --   3. execute walrus
                    --   4. reset role (revert)
                    --   5. repeat
                    perform set_config('role', null, true);

                    if subscription_has_access then
                        visible_role_sub_ids = visible_role_sub_ids || subscription_id;
                    end if;
                end if;
            end loop;

            perform set_config('role', null, true);

            -- Inner loop: per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;

                output = jsonb_build_object(
                    'schema', wal ->> 'schema',
                    'table', wal ->> 'table',
                    'type', action,
                    'commit_timestamp', to_char(
                        ((wal ->> 'timestamp')::timestamptz at time zone 'utc'),
                        'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'
                    ),
                    'columns', (
                        select
                            jsonb_agg(
                                jsonb_build_object(
                                    'name', pa.attname,
                                    'type', pt.typname
                                )
                                order by pa.attnum asc
                            )
                        from
                            pg_attribute pa
                            join pg_type pt
                                on pa.atttypid = pt.oid
                            left join (
                                select unnest(conkey) as pkey_attnum
                                from pg_constraint
                                where conrelid = entity_ and contype = 'p'
                            ) pk on pk.pkey_attnum = pa.attnum
                        where
                            attrelid = entity_
                            and attnum > 0
                            and pg_catalog.has_column_privilege(working_role, entity_, pa.attname, 'SELECT')
                            and (working_selected_columns is null or pa.attname = any(working_selected_columns) or pk.pkey_attnum is not null)
                    )
                )
                -- Add "record" key for insert and update
                || case
                    when action in ('INSERT', 'UPDATE') then
                        jsonb_build_object(
                            'record',
                            (
                                select
                                    jsonb_object_agg(
                                        -- if unchanged toast, get column name and value from old record
                                        coalesce((c).name, (oc).name),
                                        case
                                            when (c).name is null then (oc).value
                                            else (c).value
                                        end
                                    )
                                from
                                    unnest(columns) c
                                    full outer join unnest(old_columns) oc
                                        on (c).name = (oc).name
                                where
                                    coalesce((c).is_selectable, (oc).is_selectable)
                                    and (working_selected_columns is null or coalesce((c).name, (oc).name) = any(working_selected_columns) or coalesce((c).is_pkey, (oc).is_pkey))
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                            )
                        )
                    else '{}'::jsonb
                end
                -- Add "old_record" key for update and delete
                || case
                    when action = 'UPDATE' then
                        jsonb_build_object(
                                'old_record',
                                (
                                    select jsonb_object_agg((c).name, (c).value)
                                    from unnest(old_columns) c
                                    where
                                        (c).is_selectable
                                        and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                        and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                )
                            )
                    when action = 'DELETE' then
                        jsonb_build_object(
                            'old_record',
                            (
                                select jsonb_object_agg((c).name, (c).value)
                                from unnest(old_columns) c
                                where
                                    (c).is_selectable
                                    and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                    and ( not is_rls_enabled or (c).is_pkey ) -- if RLS enabled, we can't secure deletes so filter to pkey
                            )
                        )
                    else '{}'::jsonb
                end;

                -- Filter visible_role_sub_ids to those matching the current selected_columns group
                visible_to_subscription_ids = coalesce(
                    (
                        select array_agg(s.subscription_id)
                        from unnest(subscriptions) s
                        where s.claims_role = working_role
                          and (s.selected_columns is not distinct from working_selected_columns)
                          and s.subscription_id = any(visible_role_sub_ids)
                    ),
                    '{}'::uuid[]
                );

                return next (
                    output,
                    is_rls_enabled,
                    visible_to_subscription_ids,
                    case
                        when error_record_exceeds_max_size then array['Error 413: Payload Too Large']
                        else '{}'
                    end
                )::realtime.wal_rls;
            end loop;

        end if;
    end loop;

    perform set_config('role', null, true);
end;
$$;


ALTER FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) OWNER TO supabase_realtime_admin;

--
-- Name: broadcast_changes(text, text, text, text, text, record, record, text); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text DEFAULT 'ROW'::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    -- Declare a variable to hold the JSONB representation of the row
    row_data jsonb := '{}'::jsonb;
BEGIN
    IF level = 'STATEMENT' THEN
        RAISE EXCEPTION 'function can only be triggered for each row, not for each statement';
    END IF;
    -- Check the operation type and handle accordingly
    IF operation = 'INSERT' OR operation = 'UPDATE' OR operation = 'DELETE' THEN
        row_data := jsonb_build_object('old_record', OLD, 'record', NEW, 'operation', operation, 'table', table_name, 'schema', table_schema);
        PERFORM realtime.send (row_data, event_name, topic_name);
    ELSE
        RAISE EXCEPTION 'Unexpected operation type: %', operation;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Failed to process the row: %', SQLERRM;
END;

$$;


ALTER FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) OWNER TO supabase_realtime_admin;

--
-- Name: build_prepared_statement_sql(text, regclass, realtime.wal_column[]); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) RETURNS text
    LANGUAGE sql
    AS $$
      /*
      Builds a sql string that, if executed, creates a prepared statement to
      tests retrive a row from *entity* by its primary key columns.
      Example
          select realtime.build_prepared_statement_sql('public.notes', '{"id"}'::text[], '{"bigint"}'::text[])
      */
          select
      'prepare ' || prepared_statement_name || ' as
          select
              exists(
                  select
                      1
                  from
                      ' || entity || '
                  where
                      ' || string_agg(quote_ident(pkc.name) || '=' || quote_nullable(pkc.value #>> '{}') , ' and ') || '
              )'
          from
              unnest(columns) pkc
          where
              pkc.is_pkey
          group by
              entity
      $$;


ALTER FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) OWNER TO supabase_realtime_admin;

--
-- Name: cast(text, regtype); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime."cast"(val text, type_ regtype) RETURNS jsonb
    LANGUAGE plpgsql IMMUTABLE
    AS $$
declare
  res jsonb;
begin
  if type_::text = 'bytea' then
    return to_jsonb(val);
  end if;
  execute format('select to_jsonb(%L::'|| type_::text || ')', val) into res;
  return res;
end
$$;


ALTER FUNCTION realtime."cast"(val text, type_ regtype) OWNER TO supabase_realtime_admin;

--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) RETURNS boolean
    LANGUAGE plpgsql IMMUTABLE
    AS $$
/*
Casts *val_1* and *val_2* as type *type_* and check the *op* condition for truthiness
*/
declare
    op_symbol text = (
        case
            when op = 'eq' then '='
            when op = 'neq' then '!='
            when op = 'lt' then '<'
            when op = 'lte' then '<='
            when op = 'gt' then '>'
            when op = 'gte' then '>='
            when op = 'in' then '= any'
            else 'UNKNOWN OP'
        end
    );
    res boolean;
begin
    execute format(
        'select %L::'|| type_::text || ' ' || op_symbol
        || ' ( %L::'
        || (
            case
                when op = 'in' then type_::text || '[]'
                else type_::text end
        )
        || ')', val_1, val_2) into res;
    return res;
end;
$$;


ALTER FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) OWNER TO supabase_realtime_admin;

--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) RETURNS boolean
    LANGUAGE plpgsql STABLE
    AS $$
declare
    op_symbol text;
    res boolean;
begin
    -- IS DISTINCT FROM / IS NOT DISTINCT FROM: infix, both sides typed literals
    if op = 'isdistinct' then
        execute format(
            'select %L::%s %s %L::%s',
            val_1,
            type_::text,
            case when negate then 'IS NOT DISTINCT FROM' else 'IS DISTINCT FROM' end,
            val_2,
            type_::text
        ) into res;
        return res;
    end if;

    -- IS requires a keyword RHS (NULL, TRUE, FALSE, UNKNOWN), not a typed literal
    if op = 'is' then
        if val_2 not in ('null', 'true', 'false', 'unknown') then
            raise exception 'invalid value for is filter: must be null, true, false, or unknown';
        end if;
        execute format(
            'select %L::%s %s %s',
            val_1,
            type_::text,
            case when negate then 'IS NOT' else 'IS' end,
            upper(val_2)
        ) into res;
        return res;
    end if;

    op_symbol = case
        when op = 'eq'    then '='
        when op = 'neq'   then '!='
        when op = 'lt'    then '<'
        when op = 'lte'   then '<='
        when op = 'gt'    then '>'
        when op = 'gte'   then '>='
        when op = 'in'    then '= any'
        when op = 'like'   then 'LIKE'
        when op = 'ilike'  then 'ILIKE'
        when op = 'match'  then '~'
        when op = 'imatch' then '~*'
        else null
    end;

    if op_symbol is null then
        raise exception 'unsupported equality operator: %', op::text;
    end if;

    execute format(
        'select %L::%s %s (%L::%s)',
        val_1,
        type_::text,
        op_symbol,
        val_2,
        case when op = 'in' then type_::text || '[]' else type_::text end
    ) into res;

    return case when negate then not res else res end;
end;
$$;


ALTER FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) OWNER TO supabase_realtime_admin;

--
-- Name: is_visible_through_filters(realtime.wal_column[], realtime.user_defined_filter[]); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
    select
        filters is null
        or array_length(filters, 1) is null
        or coalesce(
            count(col.name) = count(1)
            and sum(
                realtime.check_equality_op(
                    op:=f.op,
                    type_:=coalesce(col.type_oid::regtype, col.type_name::regtype),
                    val_1:=col.value #>> '{}',
                    val_2:=f.value,
                    negate:=coalesce(f.negate, false)
                )::int
            ) filter (where col.name is not null) = count(col.name),
            false
        )
    from
        unnest(filters) f
        left join unnest(columns) col
            on f.column_name = col.name;
$$;


ALTER FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) OWNER TO supabase_realtime_admin;

--
-- Name: list_changes(name, name, integer, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) RETURNS TABLE(wal jsonb, is_rls_enabled boolean, subscription_ids uuid[], errors text[], slot_changes_count bigint)
    LANGUAGE sql
    SET log_min_messages TO 'fatal'
    AS $$
  WITH pub AS (
    SELECT
      concat_ws(
        ',',
        CASE WHEN bool_or(pubinsert) THEN 'insert' ELSE NULL END,
        CASE WHEN bool_or(pubupdate) THEN 'update' ELSE NULL END,
        CASE WHEN bool_or(pubdelete) THEN 'delete' ELSE NULL END
      ) AS w2j_actions,
      coalesce(
        string_agg(
          realtime.quote_wal2json(format('%I.%I', schemaname, tablename)::regclass),
          ','
        ) filter (WHERE ppt.tablename IS NOT NULL),
        ''
      ) AS w2j_add_tables
    FROM pg_publication pp
    LEFT JOIN pg_publication_tables ppt ON pp.pubname = ppt.pubname
    WHERE pp.pubname = publication
    GROUP BY pp.pubname
    LIMIT 1
  ),
  -- MATERIALIZED ensures pg_logical_slot_get_changes is called exactly once
  w2j AS MATERIALIZED (
    SELECT x.*, pub.w2j_add_tables
    FROM pub,
         pg_logical_slot_get_changes(
           slot_name, null, max_changes,
           'include-pk', 'true',
           'include-transaction', 'false',
           'include-timestamp', 'true',
           'include-type-oids', 'true',
           'format-version', '2',
           'actions', pub.w2j_actions,
           'add-tables', pub.w2j_add_tables
         ) x
  ),
  slot_count AS (
    SELECT count(*)::bigint AS cnt
    FROM w2j
    WHERE w2j.w2j_add_tables <> ''
  ),
  rls_filtered AS (
    SELECT xyz.wal, xyz.is_rls_enabled, xyz.subscription_ids, xyz.errors
    FROM w2j,
         realtime.apply_rls(
           wal := w2j.data::jsonb,
           max_record_bytes := max_record_bytes
         ) xyz(wal, is_rls_enabled, subscription_ids, errors)
    WHERE w2j.w2j_add_tables <> ''
      AND xyz.subscription_ids[1] IS NOT NULL
  )
  SELECT rf.wal, rf.is_rls_enabled, rf.subscription_ids, rf.errors, sc.cnt
  FROM rls_filtered rf, slot_count sc

  UNION ALL

  SELECT null, null, null, null, sc.cnt
  FROM slot_count sc
  WHERE NOT EXISTS (SELECT 1 FROM rls_filtered)
$$;


ALTER FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) OWNER TO supabase_realtime_admin;

--
-- Name: quote_wal2json(regclass); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.quote_wal2json(entity regclass) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  SELECT
    realtime.wal2json_escape_identifier(nsp.nspname::text)
    || '.'
    || realtime.wal2json_escape_identifier(pc.relname::text)
  FROM pg_class pc
  JOIN pg_namespace nsp ON pc.relnamespace = nsp.oid
  WHERE pc.oid = entity
$$;


ALTER FUNCTION realtime.quote_wal2json(entity regclass) OWNER TO supabase_realtime_admin;

--
-- Name: send(jsonb, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
  final_payload jsonb;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    -- Check if payload has an 'id' key, if not, add the generated UUID
    IF payload ? 'id' THEN
      final_payload := payload;
    ELSE
      final_payload := jsonb_set(payload, '{id}', to_jsonb(generated_id));
    END IF;

    -- Set the topic configuration
    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, payload, event, topic, private, extension)
    VALUES (generated_id, final_payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


ALTER FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) OWNER TO supabase_realtime_admin;

--
-- Name: send_binary(bytea, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, binary_payload, event, topic, private, extension)
    VALUES (generated_id, payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


ALTER FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) OWNER TO supabase_realtime_admin;

--
-- Name: subscription_check_filters(); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.subscription_check_filters() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
declare
    col_names text[] = coalesce(
            array_agg(a.attname order by a.attnum),
            '{}'::text[]
        )
        from
            pg_catalog.pg_attribute a
        where
            a.attrelid = new.entity
            and a.attnum > 0
            and not a.attisdropped
            and pg_catalog.has_column_privilege(
                (new.claims ->> 'role'),
                a.attrelid,
                a.attnum,
                'SELECT'
            );
    filter realtime.user_defined_filter;
    col_type regtype;
    in_val jsonb;
    selected_col text;
begin
    for filter in select * from unnest(new.filters) loop
        if not filter.column_name = any(col_names) then
            raise exception 'invalid column for filter %', filter.column_name;
        end if;

        col_type = (
            select atttypid::regtype
            from pg_catalog.pg_attribute
            where attrelid = new.entity
                  and attname = filter.column_name
        );
        if col_type is null then
            raise exception 'failed to lookup type for column %', filter.column_name;
        end if;

        if filter.op = 'in'::realtime.equality_op then
            in_val = realtime.cast(filter.value, (col_type::text || '[]')::regtype);
            if coalesce(jsonb_array_length(in_val), 0) > 100 then
                raise exception 'too many values for `in` filter. Maximum 100';
            end if;
        elsif filter.op = 'is'::realtime.equality_op then
            -- `is` requires a keyword RHS rather than a typed literal
            if filter.value not in ('null', 'true', 'false', 'unknown') then
                raise exception 'invalid value for is filter: must be null, true, false, or unknown';
            end if;
            -- IS NULL works for any type, but IS TRUE/FALSE/UNKNOWN require a boolean
            -- operand. Reject the non-null keywords on non-boolean columns here so they
            -- don't abort apply_rls at WAL time.
            if filter.value <> 'null' and col_type <> 'boolean'::regtype then
                raise exception 'is % filter requires a boolean column, got %', filter.value, col_type::text;
            end if;
        elsif filter.op in ('like'::realtime.equality_op, 'ilike'::realtime.equality_op) then
            -- like/ilike apply the text pattern operator (~~); reject column types that
            -- have no such operator instead of failing at WAL time
            if not exists (
                select 1 from pg_catalog.pg_operator
                where oprname = '~~' and oprleft = col_type
            ) then
                raise exception 'operator % requires a text-compatible column type, got %', filter.op::text, col_type::text;
            end if;
        elsif filter.op in ('match'::realtime.equality_op, 'imatch'::realtime.equality_op) then
            -- match/imatch apply the regex operators ~ / ~*; reject column types that have
            -- no such operator (e.g. integer) instead of failing at WAL time, mirroring the
            -- like/ilike guard above.
            if not exists (
                select 1 from pg_catalog.pg_operator
                where oprname = case when filter.op = 'imatch'::realtime.equality_op then '~*' else '~' end
                  and oprleft = col_type
                  and oprright = col_type
                  and oprresult = 'boolean'::regtype
            ) then
                raise exception 'operator % requires a text-compatible column type, got %', filter.op::text, col_type::text;
            end if;
            -- validate the regex eagerly so a bad pattern is rejected here, not inside
            -- apply_rls where it would abort the WAL stream for the entity
            begin
                perform '' ~ filter.value;
            exception when others then
                raise exception 'invalid regular expression for % filter: %', filter.op::text, sqlerrm;
            end;
        else
            -- eq/neq/lt/lte/gt/gte: value must be coercable to the type
            perform realtime.cast(filter.value, col_type);
        end if;
    end loop;

    if new.selected_columns is not null then
        for selected_col in select * from unnest(new.selected_columns) loop
            if not selected_col = any(col_names) then
                raise exception 'invalid column for select %', selected_col;
            end if;
        end loop;
    end if;

    -- Apply consistent order to filters so the unique constraint can't be tricked by a
    -- different filter order. negate is part of the sort key.
    new.filters = coalesce(
        array_agg(f order by f.column_name, f.op, f.value, f.negate),
        '{}'
    ) from unnest(new.filters) f;

    new.selected_columns = (
        select array_agg(c order by c)
        from unnest(new.selected_columns) c
    );

    return new;
end;
$$;


ALTER FUNCTION realtime.subscription_check_filters() OWNER TO supabase_realtime_admin;

--
-- Name: to_regrole(text); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.to_regrole(role_name text) RETURNS regrole
    LANGUAGE sql IMMUTABLE
    AS $$ select role_name::regrole $$;


ALTER FUNCTION realtime.to_regrole(role_name text) OWNER TO supabase_realtime_admin;

--
-- Name: topic(); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.topic() RETURNS text
    LANGUAGE sql STABLE
    AS $$
select nullif(current_setting('realtime.topic', true), '')::text;
$$;


ALTER FUNCTION realtime.topic() OWNER TO supabase_realtime_admin;

--
-- Name: wal2json_escape_identifier(text); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.wal2json_escape_identifier(name text) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  -- Prefix `\`, `,`, `.`, and any whitespace with `\`
  SELECT regexp_replace(name, '([\\,.[:space:]])', '\\\1', 'g')
$$;


ALTER FUNCTION realtime.wal2json_escape_identifier(name text) OWNER TO supabase_realtime_admin;

--
-- Name: allow_any_operation(text[]); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.allow_any_operation(expected_operations text[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT CASE
      WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
      ELSE raw_operation
    END AS current_operation
    FROM current_operation
  )
  SELECT EXISTS (
    SELECT 1
    FROM normalized n
    CROSS JOIN LATERAL unnest(expected_operations) AS expected_operation
    WHERE expected_operation IS NOT NULL
      AND expected_operation <> ''
      AND n.current_operation = CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END
  );
$$;


ALTER FUNCTION storage.allow_any_operation(expected_operations text[]) OWNER TO supabase_storage_admin;

--
-- Name: allow_only_operation(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.allow_only_operation(expected_operation text) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT
      CASE
        WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
        ELSE raw_operation
      END AS current_operation,
      CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END AS requested_operation
    FROM current_operation
  )
  SELECT CASE
    WHEN requested_operation IS NULL OR requested_operation = '' THEN FALSE
    ELSE COALESCE(current_operation = requested_operation, FALSE)
  END
  FROM normalized;
$$;


ALTER FUNCTION storage.allow_only_operation(expected_operation text) OWNER TO supabase_storage_admin;

--
-- Name: can_insert_object(text, text, uuid, jsonb); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  INSERT INTO "storage"."objects" ("bucket_id", "name", "owner", "metadata") VALUES (bucketid, name, owner, metadata);
  -- hack to rollback the successful insert
  RAISE sqlstate 'PT200' using
  message = 'ROLLBACK',
  detail = 'rollback successful insert';
END
$$;


ALTER FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) OWNER TO supabase_storage_admin;

--
-- Name: enforce_bucket_name_length(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.enforce_bucket_name_length() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
    if length(new.name) > 100 then
        raise exception 'bucket name "%" is too long (% characters). Max is 100.', new.name, length(new.name);
    end if;
    return new;
end;
$$;


ALTER FUNCTION storage.enforce_bucket_name_length() OWNER TO supabase_storage_admin;

--
-- Name: extension(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.extension(name text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
    _filename text;
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Get the last path segment (the actual filename)
    SELECT _parts[array_length(_parts, 1)] INTO _filename;
    -- Extract extension: reverse, split on '.', then reverse again
    RETURN reverse(split_part(reverse(_filename), '.', 1));
END
$$;


ALTER FUNCTION storage.extension(name text) OWNER TO supabase_storage_admin;

--
-- Name: filename(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.filename(name text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
BEGIN
    SELECT string_to_array(name, '/') INTO _parts;
    RETURN _parts[array_length(_parts, 1)];
END
$$;


ALTER FUNCTION storage.filename(name text) OWNER TO supabase_storage_admin;

--
-- Name: foldername(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.foldername(name text) RETURNS text[]
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Return everything except the last segment
    RETURN _parts[1 : array_length(_parts,1) - 1];
END
$$;


ALTER FUNCTION storage.foldername(name text) OWNER TO supabase_storage_admin;

--
-- Name: get_common_prefix(text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) RETURNS text
    LANGUAGE sql IMMUTABLE
    AS $$
SELECT CASE
    WHEN position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)) > 0
    THEN left(p_key, length(p_prefix) + position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)))
    ELSE NULL
END;
$$;


ALTER FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) OWNER TO supabase_storage_admin;

--
-- Name: get_size_by_bucket(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_size_by_bucket() RETURNS TABLE(size bigint, bucket_id text)
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    return query
        select sum((metadata->>'size')::bigint)::bigint as size, obj.bucket_id
        from "storage".objects as obj
        group by obj.bucket_id;
END
$$;


ALTER FUNCTION storage.get_size_by_bucket() OWNER TO supabase_storage_admin;

--
-- Name: list_multipart_uploads_with_delimiter(text, text, text, integer, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, next_key_token text DEFAULT ''::text, next_upload_token text DEFAULT ''::text) RETURNS TABLE(key text, id text, created_at timestamp with time zone)
    LANGUAGE plpgsql
    AS $_$
BEGIN
    RETURN QUERY EXECUTE
        'SELECT DISTINCT ON(key COLLATE "C") * from (
            SELECT
                CASE
                    WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                        substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1)))
                    ELSE
                        key
                END AS key, id, created_at
            FROM
                storage.s3_multipart_uploads
            WHERE
                bucket_id = $5 AND
                key ILIKE $1 || ''%'' AND
                CASE
                    WHEN $4 != '''' AND $6 = '''' THEN
                        CASE
                            WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                                substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1))) COLLATE "C" > $4
                            ELSE
                                key COLLATE "C" > $4
                            END
                    ELSE
                        true
                END AND
                CASE
                    WHEN $6 != '''' THEN
                        id COLLATE "C" > $6
                    ELSE
                        true
                    END
            ORDER BY
                key COLLATE "C" ASC, created_at ASC) as e order by key COLLATE "C" LIMIT $3'
        USING prefix_param, delimiter_param, max_keys, next_key_token, bucket_id, next_upload_token;
END;
$_$;


ALTER FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer, next_key_token text, next_upload_token text) OWNER TO supabase_storage_admin;

--
-- Name: list_objects_with_delimiter(text, text, text, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, start_after text DEFAULT ''::text, next_token text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, metadata jsonb, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;

    -- Configuration
    v_is_asc BOOLEAN;
    v_prefix TEXT;
    v_start TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;

    -- Seek state
    v_next_seek TEXT;
    v_count INT := 0;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;

BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_is_asc := lower(coalesce(sort_order, 'asc')) = 'asc';
    v_prefix := coalesce(prefix_param, '');
    v_start := CASE WHEN coalesce(next_token, '') <> '' THEN next_token ELSE coalesce(start_after, '') END;
    v_file_batch_size := LEAST(GREATEST(max_keys * 2, 100), 1000);

    -- Calculate upper bound for prefix filtering (bytewise, using COLLATE "C")
    IF v_prefix = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix, 1) = delimiter_param THEN
        v_upper_bound := left(v_prefix, -1) || chr(ascii(delimiter_param) + 1);
    ELSE
        v_upper_bound := left(v_prefix, -1) || chr(ascii(right(v_prefix, 1)) + 1);
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" >= $2 ' ||
                'AND o.name COLLATE "C" < $3 ORDER BY o.name COLLATE "C" ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" >= $2 ' ||
                'ORDER BY o.name COLLATE "C" ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" < $2 ' ||
                'AND o.name COLLATE "C" >= $3 ORDER BY o.name COLLATE "C" DESC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" < $2 ' ||
                'ORDER BY o.name COLLATE "C" DESC LIMIT $4';
        END IF;
    END IF;

    -- ========================================================================
    -- SEEK INITIALIZATION: Determine starting position
    -- ========================================================================
    IF v_start = '' THEN
        IF v_is_asc THEN
            v_next_seek := v_prefix;
        ELSE
            -- DESC without cursor: find the last item in range
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_prefix AND o.name COLLATE "C" < v_upper_bound
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix <> '' THEN
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            END IF;

            IF v_next_seek IS NOT NULL THEN
                v_next_seek := v_next_seek || delimiter_param;
            ELSE
                RETURN;
            END IF;
        END IF;
    ELSE
        -- Cursor provided: determine if it refers to a folder or leaf
        IF EXISTS (
            SELECT 1 FROM storage.objects o
            WHERE o.bucket_id = _bucket_id
              AND o.name COLLATE "C" LIKE v_start || delimiter_param || '%'
            LIMIT 1
        ) THEN
            -- Cursor refers to a folder
            IF v_is_asc THEN
                v_next_seek := v_start || chr(ascii(delimiter_param) + 1);
            ELSE
                v_next_seek := v_start || delimiter_param;
            END IF;
        ELSE
            -- Cursor refers to a leaf object
            IF v_is_asc THEN
                v_next_seek := v_start || delimiter_param;
            ELSE
                v_next_seek := v_start;
            END IF;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= max_keys;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        IF v_is_asc THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_next_seek AND o.name COLLATE "C" < v_upper_bound
                ORDER BY o.name COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_next_seek
                ORDER BY o.name COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSE
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix <> '' THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(v_peek_name, v_prefix, delimiter_param);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Emit and skip to next folder (no heap access needed)
            name := rtrim(v_common_prefix, delimiter_param);
            id := NULL;
            updated_at := NULL;
            created_at := NULL;
            last_accessed_at := NULL;
            metadata := NULL;
            RETURN NEXT;
            v_count := v_count + 1;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := left(v_common_prefix, -1) || chr(ascii(delimiter_param) + 1);
            ELSE
                v_next_seek := v_common_prefix;
            END IF;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query USING _bucket_id, v_next_seek,
                CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix) ELSE v_prefix END, v_file_batch_size
            LOOP
                v_common_prefix := storage.get_common_prefix(v_current.name, v_prefix, delimiter_param);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it
                    v_next_seek := v_current.name;
                    EXIT;
                END IF;

                -- Emit file
                name := v_current.name;
                id := v_current.id;
                updated_at := v_current.updated_at;
                created_at := v_current.created_at;
                last_accessed_at := v_current.last_accessed_at;
                metadata := v_current.metadata;
                RETURN NEXT;
                v_count := v_count + 1;

                -- Advance seek past this file
                IF v_is_asc THEN
                    v_next_seek := v_current.name || delimiter_param;
                ELSE
                    v_next_seek := v_current.name;
                END IF;

                EXIT WHEN v_count >= max_keys;
            END LOOP;
        END IF;
    END LOOP;
END;
$_$;


ALTER FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer, start_after text, next_token text, sort_order text) OWNER TO supabase_storage_admin;

--
-- Name: operation(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.operation() RETURNS text
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    RETURN current_setting('storage.operation', true);
END;
$$;


ALTER FUNCTION storage.operation() OWNER TO supabase_storage_admin;

--
-- Name: protect_delete(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.protect_delete() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Check if storage.allow_delete_query is set to 'true'
    IF COALESCE(current_setting('storage.allow_delete_query', true), 'false') != 'true' THEN
        RAISE EXCEPTION 'Direct deletion from storage tables is not allowed. Use the Storage API instead.'
            USING HINT = 'This prevents accidental data loss from orphaned objects.',
                  ERRCODE = '42501';
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION storage.protect_delete() OWNER TO supabase_storage_admin;

--
-- Name: search(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;
    v_delimiter CONSTANT TEXT := '/';

    -- Configuration
    v_limit INT;
    v_prefix TEXT;
    v_prefix_lower TEXT;
    v_is_asc BOOLEAN;
    v_order_by TEXT;
    v_sort_order TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;

    -- Seek state
    v_next_seek TEXT;
    v_count INT := 0;
    v_skipped INT := 0;
BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_limit := LEAST(coalesce(limits, 100), 1500);
    v_prefix := coalesce(prefix, '') || coalesce(search, '');
    v_prefix_lower := lower(v_prefix);
    v_is_asc := lower(coalesce(sortorder, 'asc')) = 'asc';
    v_file_batch_size := LEAST(GREATEST(v_limit * 2, 100), 1000);

    -- Validate sort column
    CASE lower(coalesce(sortcolumn, 'name'))
        WHEN 'name' THEN v_order_by := 'name';
        WHEN 'updated_at' THEN v_order_by := 'updated_at';
        WHEN 'created_at' THEN v_order_by := 'created_at';
        WHEN 'last_accessed_at' THEN v_order_by := 'last_accessed_at';
        ELSE v_order_by := 'name';
    END CASE;

    v_sort_order := CASE WHEN v_is_asc THEN 'asc' ELSE 'desc' END;

    -- ========================================================================
    -- NON-NAME SORTING: Use path_tokens approach (unchanged)
    -- ========================================================================
    IF v_order_by != 'name' THEN
        RETURN QUERY EXECUTE format(
            $sql$
            WITH folders AS (
                SELECT path_tokens[$1] AS folder
                FROM storage.objects
                WHERE objects.name ILIKE $2 || '%%'
                  AND bucket_id = $3
                  AND array_length(objects.path_tokens, 1) <> $1
                GROUP BY folder
                ORDER BY folder %s
            )
            (SELECT folder AS "name",
                   NULL::uuid AS id,
                   NULL::timestamptz AS updated_at,
                   NULL::timestamptz AS created_at,
                   NULL::timestamptz AS last_accessed_at,
                   NULL::jsonb AS metadata FROM folders)
            UNION ALL
            (SELECT path_tokens[$1] AS "name",
                   id, updated_at, created_at, last_accessed_at, metadata
             FROM storage.objects
             WHERE objects.name ILIKE $2 || '%%'
               AND bucket_id = $3
               AND array_length(objects.path_tokens, 1) = $1
             ORDER BY %I %s)
            LIMIT $4 OFFSET $5
            $sql$, v_sort_order, v_order_by, v_sort_order
        ) USING levels, v_prefix, bucketname, v_limit, offsets;
        RETURN;
    END IF;

    -- ========================================================================
    -- NAME SORTING: Hybrid skip-scan with batch optimization
    -- ========================================================================

    -- Calculate upper bound for prefix filtering
    IF v_prefix_lower = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix_lower, 1) = v_delimiter THEN
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(v_delimiter) + 1);
    ELSE
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(right(v_prefix_lower, 1)) + 1);
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" >= $2 ' ||
                'AND lower(o.name) COLLATE "C" < $3 ORDER BY lower(o.name) COLLATE "C" ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" >= $2 ' ||
                'ORDER BY lower(o.name) COLLATE "C" ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 ' ||
                'AND lower(o.name) COLLATE "C" >= $3 ORDER BY lower(o.name) COLLATE "C" DESC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 ' ||
                'ORDER BY lower(o.name) COLLATE "C" DESC LIMIT $4';
        END IF;
    END IF;

    -- Initialize seek position
    IF v_is_asc THEN
        v_next_seek := v_prefix_lower;
    ELSE
        -- DESC: find the last item in range first (static SQL)
        IF v_upper_bound IS NOT NULL THEN
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_prefix_lower AND lower(o.name) COLLATE "C" < v_upper_bound
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        ELSIF v_prefix_lower <> '' THEN
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_prefix_lower
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        ELSE
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        END IF;

        IF v_peek_name IS NOT NULL THEN
            v_next_seek := lower(v_peek_name) || v_delimiter;
        ELSE
            RETURN;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= v_limit;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        IF v_is_asc THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSE
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix_lower <> '' THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(lower(v_peek_name), v_prefix_lower, v_delimiter);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Handle offset, emit if needed, skip to next folder
            IF v_skipped < offsets THEN
                v_skipped := v_skipped + 1;
            ELSE
                name := split_part(rtrim(storage.get_common_prefix(v_peek_name, v_prefix, v_delimiter), v_delimiter), v_delimiter, levels);
                id := NULL;
                updated_at := NULL;
                created_at := NULL;
                last_accessed_at := NULL;
                metadata := NULL;
                RETURN NEXT;
                v_count := v_count + 1;
            END IF;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := lower(left(v_common_prefix, -1)) || chr(ascii(v_delimiter) + 1);
            ELSE
                v_next_seek := lower(v_common_prefix);
            END IF;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix_lower is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query
                USING bucketname, v_next_seek,
                    CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix_lower) ELSE v_prefix_lower END, v_file_batch_size
            LOOP
                v_common_prefix := storage.get_common_prefix(lower(v_current.name), v_prefix_lower, v_delimiter);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it
                    v_next_seek := lower(v_current.name);
                    EXIT;
                END IF;

                -- Handle offset skipping
                IF v_skipped < offsets THEN
                    v_skipped := v_skipped + 1;
                ELSE
                    -- Emit file
                    name := split_part(v_current.name, v_delimiter, levels);
                    id := v_current.id;
                    updated_at := v_current.updated_at;
                    created_at := v_current.created_at;
                    last_accessed_at := v_current.last_accessed_at;
                    metadata := v_current.metadata;
                    RETURN NEXT;
                    v_count := v_count + 1;
                END IF;

                -- Advance seek past this file
                IF v_is_asc THEN
                    v_next_seek := lower(v_current.name) || v_delimiter;
                ELSE
                    v_next_seek := lower(v_current.name);
                END IF;

                EXIT WHEN v_count >= v_limit;
            END LOOP;
        END IF;
    END LOOP;
END;
$_$;


ALTER FUNCTION storage.search(prefix text, bucketname text, limits integer, levels integer, offsets integer, search text, sortcolumn text, sortorder text) OWNER TO supabase_storage_admin;

--
-- Name: search_by_timestamp(text, text, integer, integer, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_cursor_op text;
    v_query text;
    v_prefix text;
BEGIN
    v_prefix := coalesce(p_prefix, '');

    IF p_sort_order = 'asc' THEN
        v_cursor_op := '>';
    ELSE
        v_cursor_op := '<';
    END IF;

    v_query := format($sql$
        WITH raw_objects AS (
            SELECT
                o.name AS obj_name,
                o.id AS obj_id,
                o.updated_at AS obj_updated_at,
                o.created_at AS obj_created_at,
                o.last_accessed_at AS obj_last_accessed_at,
                o.metadata AS obj_metadata,
                storage.get_common_prefix(o.name, $1, '/') AS common_prefix
            FROM storage.objects o
            WHERE o.bucket_id = $2
              AND o.name COLLATE "C" LIKE $1 || '%%'
        ),
        -- Aggregate common prefixes (folders)
        -- Both created_at and updated_at use MIN(obj_created_at) to match the old prefixes table behavior
        aggregated_prefixes AS (
            SELECT
                rtrim(common_prefix, '/') AS name,
                NULL::uuid AS id,
                MIN(obj_created_at) AS updated_at,
                MIN(obj_created_at) AS created_at,
                NULL::timestamptz AS last_accessed_at,
                NULL::jsonb AS metadata,
                TRUE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NOT NULL
            GROUP BY common_prefix
        ),
        leaf_objects AS (
            SELECT
                obj_name AS name,
                obj_id AS id,
                obj_updated_at AS updated_at,
                obj_created_at AS created_at,
                obj_last_accessed_at AS last_accessed_at,
                obj_metadata AS metadata,
                FALSE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NULL
        ),
        combined AS (
            SELECT * FROM aggregated_prefixes
            UNION ALL
            SELECT * FROM leaf_objects
        ),
        filtered AS (
            SELECT *
            FROM combined
            WHERE (
                $5 = ''
                OR ROW(
                    date_trunc('milliseconds', %I),
                    name COLLATE "C"
                ) %s ROW(
                    COALESCE(NULLIF($6, '')::timestamptz, 'epoch'::timestamptz),
                    $5
                )
            )
        )
        SELECT
            split_part(name, '/', $3) AS key,
            name,
            id,
            updated_at,
            created_at,
            last_accessed_at,
            metadata
        FROM filtered
        ORDER BY
            COALESCE(date_trunc('milliseconds', %I), 'epoch'::timestamptz) %s,
            name COLLATE "C" %s
        LIMIT $4
    $sql$,
        p_sort_column,
        v_cursor_op,
        p_sort_column,
        p_sort_order,
        p_sort_order
    );

    RETURN QUERY EXECUTE v_query
    USING v_prefix, p_bucket_id, p_level, p_limit, p_start_after, p_sort_column_after;
END;
$_$;


ALTER FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text) OWNER TO supabase_storage_admin;

--
-- Name: search_v2(text, text, integer, integer, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer DEFAULT 100, levels integer DEFAULT 1, start_after text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text, sort_column text DEFAULT 'name'::text, sort_column_after text DEFAULT ''::text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $$
DECLARE
    v_sort_col text;
    v_sort_ord text;
    v_limit int;
BEGIN
    -- Cap limit to maximum of 1500 records
    v_limit := LEAST(coalesce(limits, 100), 1500);

    -- Validate and normalize sort_order
    v_sort_ord := lower(coalesce(sort_order, 'asc'));
    IF v_sort_ord NOT IN ('asc', 'desc') THEN
        v_sort_ord := 'asc';
    END IF;

    -- Validate and normalize sort_column
    v_sort_col := lower(coalesce(sort_column, 'name'));
    IF v_sort_col NOT IN ('name', 'updated_at', 'created_at') THEN
        v_sort_col := 'name';
    END IF;

    -- Route to appropriate implementation
    IF v_sort_col = 'name' THEN
        -- Use list_objects_with_delimiter for name sorting (most efficient: O(k * log n))
        RETURN QUERY
        SELECT
            split_part(l.name, '/', levels) AS key,
            l.name AS name,
            l.id,
            l.updated_at,
            l.created_at,
            l.last_accessed_at,
            l.metadata
        FROM storage.list_objects_with_delimiter(
            bucket_name,
            coalesce(prefix, ''),
            '/',
            v_limit,
            start_after,
            '',
            v_sort_ord
        ) l;
    ELSE
        -- Use aggregation approach for timestamp sorting
        -- Not efficient for large datasets but supports correct pagination
        RETURN QUERY SELECT * FROM storage.search_by_timestamp(
            prefix, bucket_name, v_limit, levels, start_after,
            v_sort_ord, v_sort_col, sort_column_after
        );
    END IF;
END;
$$;


ALTER FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer, levels integer, start_after text, sort_order text, sort_column text, sort_column_after text) OWNER TO supabase_storage_admin;

--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW;
END;
$$;


ALTER FUNCTION storage.update_updated_at_column() OWNER TO supabase_storage_admin;

--
-- Name: http_request(); Type: FUNCTION; Schema: supabase_functions; Owner: supabase_functions_admin
--

CREATE FUNCTION supabase_functions.http_request() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'supabase_functions'
    AS $$
  DECLARE
    request_id bigint;
    payload jsonb;
    url text := TG_ARGV[0]::text;
    method text := TG_ARGV[1]::text;
    headers jsonb DEFAULT '{}'::jsonb;
    params jsonb DEFAULT '{}'::jsonb;
    timeout_ms integer DEFAULT 1000;
  BEGIN
    IF url IS NULL OR url = 'null' THEN
      RAISE EXCEPTION 'url argument is missing';
    END IF;

    IF method IS NULL OR method = 'null' THEN
      RAISE EXCEPTION 'method argument is missing';
    END IF;

    IF TG_ARGV[2] IS NULL OR TG_ARGV[2] = 'null' THEN
      headers = '{"Content-Type": "application/json"}'::jsonb;
    ELSE
      headers = TG_ARGV[2]::jsonb;
    END IF;

    IF TG_ARGV[3] IS NULL OR TG_ARGV[3] = 'null' THEN
      params = '{}'::jsonb;
    ELSE
      params = TG_ARGV[3]::jsonb;
    END IF;

    IF TG_ARGV[4] IS NULL OR TG_ARGV[4] = 'null' THEN
      timeout_ms = 1000;
    ELSE
      timeout_ms = TG_ARGV[4]::integer;
    END IF;

    CASE
      WHEN method = 'GET' THEN
        SELECT http_get INTO request_id FROM net.http_get(
          url,
          params,
          headers,
          timeout_ms
        );
      WHEN method = 'POST' THEN
        payload = jsonb_build_object(
          'old_record', OLD,
          'record', NEW,
          'type', TG_OP,
          'table', TG_TABLE_NAME,
          'schema', TG_TABLE_SCHEMA
        );

        SELECT http_post INTO request_id FROM net.http_post(
          url,
          payload,
          params,
          headers,
          timeout_ms
        );
      ELSE
        RAISE EXCEPTION 'method argument % is invalid', method;
    END CASE;

    INSERT INTO supabase_functions.hooks
      (hook_table_id, hook_name, request_id)
    VALUES
      (TG_RELID, TG_NAME, request_id);

    RETURN NEW;
  END
$$;


ALTER FUNCTION supabase_functions.http_request() OWNER TO supabase_functions_admin;

--
-- Name: extensions; Type: TABLE; Schema: _realtime; Owner: supabase_admin
--

CREATE TABLE _realtime.extensions (
    id uuid NOT NULL,
    type text,
    settings jsonb,
    tenant_external_id text,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);


ALTER TABLE _realtime.extensions OWNER TO supabase_admin;

--
-- Name: feature_flags; Type: TABLE; Schema: _realtime; Owner: supabase_admin
--

CREATE TABLE _realtime.feature_flags (
    id uuid NOT NULL,
    name character varying(255) NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL,
    rollout_percentage integer DEFAULT 100 NOT NULL,
    bucket_key character varying(255),
    CONSTRAINT rollout_percentage_must_be_between_0_and_100 CHECK (((rollout_percentage >= 0) AND (rollout_percentage <= 100)))
);


ALTER TABLE _realtime.feature_flags OWNER TO supabase_admin;

--
-- Name: schema_migrations; Type: TABLE; Schema: _realtime; Owner: supabase_admin
--

CREATE TABLE _realtime.schema_migrations (
    version bigint NOT NULL,
    inserted_at timestamp(0) without time zone
);


ALTER TABLE _realtime.schema_migrations OWNER TO supabase_admin;

--
-- Name: tenants; Type: TABLE; Schema: _realtime; Owner: supabase_admin
--

CREATE TABLE _realtime.tenants (
    id uuid NOT NULL,
    name text,
    external_id text,
    jwt_secret text,
    max_concurrent_users integer DEFAULT 200 NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL,
    max_events_per_second integer DEFAULT 100 NOT NULL,
    postgres_cdc_default text DEFAULT 'postgres_cdc_rls'::text,
    max_bytes_per_second integer DEFAULT 100000 NOT NULL,
    max_channels_per_client integer DEFAULT 100 NOT NULL,
    max_joins_per_second integer DEFAULT 500 NOT NULL,
    suspend boolean DEFAULT false,
    jwt_jwks jsonb,
    notify_private_alpha boolean DEFAULT false,
    private_only boolean DEFAULT false NOT NULL,
    migrations_ran integer DEFAULT 0,
    broadcast_adapter character varying(255) DEFAULT 'gen_rpc'::character varying,
    max_presence_events_per_second integer DEFAULT 1000,
    max_payload_size_in_kb integer DEFAULT 3000,
    max_client_presence_events_per_window integer,
    client_presence_window_ms integer,
    presence_enabled boolean DEFAULT false NOT NULL,
    feature_flags jsonb DEFAULT '{}'::jsonb NOT NULL,
    CONSTRAINT jwt_secret_or_jwt_jwks_required CHECK (((jwt_secret IS NOT NULL) OR (jwt_jwks IS NOT NULL)))
);


ALTER TABLE _realtime.tenants OWNER TO supabase_admin;

--
-- Name: audit_log_entries; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.audit_log_entries (
    instance_id uuid,
    id uuid NOT NULL,
    payload json,
    created_at timestamp with time zone,
    ip_address character varying(64) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE auth.audit_log_entries OWNER TO supabase_auth_admin;

--
-- Name: TABLE audit_log_entries; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.audit_log_entries IS 'Auth: Audit trail for user actions.';


--
-- Name: custom_oauth_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.custom_oauth_providers (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    provider_type text NOT NULL,
    identifier text NOT NULL,
    name text NOT NULL,
    client_id text NOT NULL,
    client_secret text NOT NULL,
    acceptable_client_ids text[] DEFAULT '{}'::text[] NOT NULL,
    scopes text[] DEFAULT '{}'::text[] NOT NULL,
    pkce_enabled boolean DEFAULT true NOT NULL,
    attribute_mapping jsonb DEFAULT '{}'::jsonb NOT NULL,
    authorization_params jsonb DEFAULT '{}'::jsonb NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    email_optional boolean DEFAULT false NOT NULL,
    issuer text,
    discovery_url text,
    skip_nonce_check boolean DEFAULT false NOT NULL,
    cached_discovery jsonb,
    discovery_cached_at timestamp with time zone,
    authorization_url text,
    token_url text,
    userinfo_url text,
    jwks_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    custom_claims_allowlist text[] DEFAULT '{}'::text[] NOT NULL,
    CONSTRAINT custom_oauth_providers_authorization_url_https CHECK (((authorization_url IS NULL) OR (authorization_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_authorization_url_length CHECK (((authorization_url IS NULL) OR (char_length(authorization_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_client_id_length CHECK (((char_length(client_id) >= 1) AND (char_length(client_id) <= 512))),
    CONSTRAINT custom_oauth_providers_discovery_url_length CHECK (((discovery_url IS NULL) OR (char_length(discovery_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_identifier_format CHECK ((identifier ~ '^[a-z0-9][a-z0-9:-]{0,48}[a-z0-9]$'::text)),
    CONSTRAINT custom_oauth_providers_issuer_length CHECK (((issuer IS NULL) OR ((char_length(issuer) >= 1) AND (char_length(issuer) <= 2048)))),
    CONSTRAINT custom_oauth_providers_jwks_uri_https CHECK (((jwks_uri IS NULL) OR (jwks_uri ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_jwks_uri_length CHECK (((jwks_uri IS NULL) OR (char_length(jwks_uri) <= 2048))),
    CONSTRAINT custom_oauth_providers_name_length CHECK (((char_length(name) >= 1) AND (char_length(name) <= 100))),
    CONSTRAINT custom_oauth_providers_oauth2_requires_endpoints CHECK (((provider_type <> 'oauth2'::text) OR ((authorization_url IS NOT NULL) AND (token_url IS NOT NULL) AND (userinfo_url IS NOT NULL)))),
    CONSTRAINT custom_oauth_providers_oidc_discovery_url_https CHECK (((provider_type <> 'oidc'::text) OR (discovery_url IS NULL) OR (discovery_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_issuer_https CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NULL) OR (issuer ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_requires_issuer CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NOT NULL))),
    CONSTRAINT custom_oauth_providers_provider_type_check CHECK ((provider_type = ANY (ARRAY['oauth2'::text, 'oidc'::text]))),
    CONSTRAINT custom_oauth_providers_token_url_https CHECK (((token_url IS NULL) OR (token_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_token_url_length CHECK (((token_url IS NULL) OR (char_length(token_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_userinfo_url_https CHECK (((userinfo_url IS NULL) OR (userinfo_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_userinfo_url_length CHECK (((userinfo_url IS NULL) OR (char_length(userinfo_url) <= 2048)))
);


ALTER TABLE auth.custom_oauth_providers OWNER TO supabase_auth_admin;

--
-- Name: flow_state; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.flow_state (
    id uuid NOT NULL,
    user_id uuid,
    auth_code text,
    code_challenge_method auth.code_challenge_method,
    code_challenge text,
    provider_type text NOT NULL,
    provider_access_token text,
    provider_refresh_token text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    authentication_method text NOT NULL,
    auth_code_issued_at timestamp with time zone,
    invite_token text,
    referrer text,
    oauth_client_state_id uuid,
    linking_target_id uuid,
    email_optional boolean DEFAULT false NOT NULL
);


ALTER TABLE auth.flow_state OWNER TO supabase_auth_admin;

--
-- Name: TABLE flow_state; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.flow_state IS 'Stores metadata for all OAuth/SSO login flows';


--
-- Name: identities; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.identities (
    provider_id text NOT NULL,
    user_id uuid NOT NULL,
    identity_data jsonb NOT NULL,
    provider text NOT NULL,
    last_sign_in_at timestamp with time zone,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    email text GENERATED ALWAYS AS (lower((identity_data ->> 'email'::text))) STORED,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE auth.identities OWNER TO supabase_auth_admin;

--
-- Name: TABLE identities; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.identities IS 'Auth: Stores identities associated to a user.';


--
-- Name: COLUMN identities.email; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.identities.email IS 'Auth: Email is a generated column that references the optional email property in the identity_data';


--
-- Name: instances; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.instances (
    id uuid NOT NULL,
    uuid uuid,
    raw_base_config text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


ALTER TABLE auth.instances OWNER TO supabase_auth_admin;

--
-- Name: TABLE instances; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.instances IS 'Auth: Manages users across multiple sites.';


--
-- Name: mfa_amr_claims; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_amr_claims (
    session_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    authentication_method text NOT NULL,
    id uuid NOT NULL
);


ALTER TABLE auth.mfa_amr_claims OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_amr_claims; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_amr_claims IS 'auth: stores authenticator method reference claims for multi factor authentication';


--
-- Name: mfa_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_challenges (
    id uuid NOT NULL,
    factor_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    verified_at timestamp with time zone,
    ip_address inet NOT NULL,
    otp_code text,
    web_authn_session_data jsonb
);


ALTER TABLE auth.mfa_challenges OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_challenges; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_challenges IS 'auth: stores metadata about challenge requests made';


--
-- Name: mfa_factors; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_factors (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    friendly_name text,
    factor_type auth.factor_type NOT NULL,
    status auth.factor_status NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    secret text,
    phone text,
    last_challenged_at timestamp with time zone,
    web_authn_credential jsonb,
    web_authn_aaguid uuid,
    last_webauthn_challenge_data jsonb
);


ALTER TABLE auth.mfa_factors OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_factors; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_factors IS 'auth: stores metadata about factors';


--
-- Name: COLUMN mfa_factors.last_webauthn_challenge_data; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.mfa_factors.last_webauthn_challenge_data IS 'Stores the latest WebAuthn challenge data including attestation/assertion for customer verification';


--
-- Name: oauth_authorizations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_authorizations (
    id uuid NOT NULL,
    authorization_id text NOT NULL,
    client_id uuid NOT NULL,
    user_id uuid,
    redirect_uri text NOT NULL,
    scope text NOT NULL,
    state text,
    resource text,
    code_challenge text,
    code_challenge_method auth.code_challenge_method,
    response_type auth.oauth_response_type DEFAULT 'code'::auth.oauth_response_type NOT NULL,
    status auth.oauth_authorization_status DEFAULT 'pending'::auth.oauth_authorization_status NOT NULL,
    authorization_code text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone DEFAULT (now() + '00:03:00'::interval) NOT NULL,
    approved_at timestamp with time zone,
    nonce text,
    CONSTRAINT oauth_authorizations_authorization_code_length CHECK ((char_length(authorization_code) <= 255)),
    CONSTRAINT oauth_authorizations_code_challenge_length CHECK ((char_length(code_challenge) <= 128)),
    CONSTRAINT oauth_authorizations_expires_at_future CHECK ((expires_at > created_at)),
    CONSTRAINT oauth_authorizations_nonce_length CHECK ((char_length(nonce) <= 255)),
    CONSTRAINT oauth_authorizations_redirect_uri_length CHECK ((char_length(redirect_uri) <= 2048)),
    CONSTRAINT oauth_authorizations_resource_length CHECK ((char_length(resource) <= 2048)),
    CONSTRAINT oauth_authorizations_scope_length CHECK ((char_length(scope) <= 4096)),
    CONSTRAINT oauth_authorizations_state_length CHECK ((char_length(state) <= 4096))
);


ALTER TABLE auth.oauth_authorizations OWNER TO supabase_auth_admin;

--
-- Name: oauth_client_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_client_states (
    id uuid NOT NULL,
    provider_type text NOT NULL,
    code_verifier text,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE auth.oauth_client_states OWNER TO supabase_auth_admin;

--
-- Name: TABLE oauth_client_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.oauth_client_states IS 'Stores OAuth states for third-party provider authentication flows where Supabase acts as the OAuth client.';


--
-- Name: oauth_clients; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_clients (
    id uuid NOT NULL,
    client_secret_hash text,
    registration_type auth.oauth_registration_type NOT NULL,
    redirect_uris text NOT NULL,
    grant_types text NOT NULL,
    client_name text,
    client_uri text,
    logo_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone,
    client_type auth.oauth_client_type DEFAULT 'confidential'::auth.oauth_client_type NOT NULL,
    token_endpoint_auth_method text NOT NULL,
    CONSTRAINT oauth_clients_client_name_length CHECK ((char_length(client_name) <= 1024)),
    CONSTRAINT oauth_clients_client_uri_length CHECK ((char_length(client_uri) <= 2048)),
    CONSTRAINT oauth_clients_logo_uri_length CHECK ((char_length(logo_uri) <= 2048)),
    CONSTRAINT oauth_clients_token_endpoint_auth_method_check CHECK ((token_endpoint_auth_method = ANY (ARRAY['client_secret_basic'::text, 'client_secret_post'::text, 'none'::text])))
);


ALTER TABLE auth.oauth_clients OWNER TO supabase_auth_admin;

--
-- Name: oauth_consents; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_consents (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    client_id uuid NOT NULL,
    scopes text NOT NULL,
    granted_at timestamp with time zone DEFAULT now() NOT NULL,
    revoked_at timestamp with time zone,
    CONSTRAINT oauth_consents_revoked_after_granted CHECK (((revoked_at IS NULL) OR (revoked_at >= granted_at))),
    CONSTRAINT oauth_consents_scopes_length CHECK ((char_length(scopes) <= 2048)),
    CONSTRAINT oauth_consents_scopes_not_empty CHECK ((char_length(TRIM(BOTH FROM scopes)) > 0))
);


ALTER TABLE auth.oauth_consents OWNER TO supabase_auth_admin;

--
-- Name: one_time_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.one_time_tokens (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    token_type auth.one_time_token_type NOT NULL,
    token_hash text NOT NULL,
    relates_to text NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    CONSTRAINT one_time_tokens_token_hash_check CHECK ((char_length(token_hash) > 0))
);


ALTER TABLE auth.one_time_tokens OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.refresh_tokens (
    instance_id uuid,
    id bigint NOT NULL,
    token character varying(255),
    user_id character varying(255),
    revoked boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    parent character varying(255),
    session_id uuid
);


ALTER TABLE auth.refresh_tokens OWNER TO supabase_auth_admin;

--
-- Name: TABLE refresh_tokens; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.refresh_tokens IS 'Auth: Store of tokens used to refresh JWT tokens once they expire.';


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: auth; Owner: supabase_auth_admin
--

CREATE SEQUENCE auth.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE auth.refresh_tokens_id_seq OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: auth; Owner: supabase_auth_admin
--

ALTER SEQUENCE auth.refresh_tokens_id_seq OWNED BY auth.refresh_tokens.id;


--
-- Name: saml_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_providers (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    entity_id text NOT NULL,
    metadata_xml text NOT NULL,
    metadata_url text,
    attribute_mapping jsonb,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    name_id_format text,
    CONSTRAINT "entity_id not empty" CHECK ((char_length(entity_id) > 0)),
    CONSTRAINT "metadata_url not empty" CHECK (((metadata_url = NULL::text) OR (char_length(metadata_url) > 0))),
    CONSTRAINT "metadata_xml not empty" CHECK ((char_length(metadata_xml) > 0))
);


ALTER TABLE auth.saml_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_providers IS 'Auth: Manages SAML Identity Provider connections.';


--
-- Name: saml_relay_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_relay_states (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    request_id text NOT NULL,
    for_email text,
    redirect_to text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    flow_state_id uuid,
    CONSTRAINT "request_id not empty" CHECK ((char_length(request_id) > 0))
);


ALTER TABLE auth.saml_relay_states OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_relay_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_relay_states IS 'Auth: Contains SAML Relay State information for each Service Provider initiated login.';


--
-- Name: schema_migrations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.schema_migrations (
    version character varying(255) NOT NULL
);


ALTER TABLE auth.schema_migrations OWNER TO supabase_auth_admin;

--
-- Name: TABLE schema_migrations; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.schema_migrations IS 'Auth: Manages updates to the auth system.';


--
-- Name: sessions; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sessions (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    factor_id uuid,
    aal auth.aal_level,
    not_after timestamp with time zone,
    refreshed_at timestamp without time zone,
    user_agent text,
    ip inet,
    tag text,
    oauth_client_id uuid,
    refresh_token_hmac_key text,
    refresh_token_counter bigint,
    scopes text,
    CONSTRAINT sessions_scopes_length CHECK ((char_length(scopes) <= 4096))
);


ALTER TABLE auth.sessions OWNER TO supabase_auth_admin;

--
-- Name: TABLE sessions; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sessions IS 'Auth: Stores session data associated to a user.';


--
-- Name: COLUMN sessions.not_after; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.not_after IS 'Auth: Not after is a nullable column that contains a timestamp after which the session should be regarded as expired.';


--
-- Name: COLUMN sessions.refresh_token_hmac_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_hmac_key IS 'Holds a HMAC-SHA256 key used to sign refresh tokens for this session.';


--
-- Name: COLUMN sessions.refresh_token_counter; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_counter IS 'Holds the ID (counter) of the last issued refresh token.';


--
-- Name: sso_domains; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_domains (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    domain text NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    CONSTRAINT "domain not empty" CHECK ((char_length(domain) > 0))
);


ALTER TABLE auth.sso_domains OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_domains; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_domains IS 'Auth: Manages SSO email address domain mapping to an SSO Identity Provider.';


--
-- Name: sso_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_providers (
    id uuid NOT NULL,
    resource_id text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    disabled boolean,
    CONSTRAINT "resource_id not empty" CHECK (((resource_id = NULL::text) OR (char_length(resource_id) > 0)))
);


ALTER TABLE auth.sso_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_providers IS 'Auth: Manages SSO identity provider information; see saml_providers for SAML.';


--
-- Name: COLUMN sso_providers.resource_id; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sso_providers.resource_id IS 'Auth: Uniquely identifies a SSO provider according to a user-chosen resource ID (case insensitive), useful in infrastructure as code.';


--
-- Name: users; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.users (
    instance_id uuid,
    id uuid NOT NULL,
    aud character varying(255),
    role character varying(255),
    email character varying(255),
    encrypted_password character varying(255),
    email_confirmed_at timestamp with time zone,
    invited_at timestamp with time zone,
    confirmation_token character varying(255),
    confirmation_sent_at timestamp with time zone,
    recovery_token character varying(255),
    recovery_sent_at timestamp with time zone,
    email_change_token_new character varying(255),
    email_change character varying(255),
    email_change_sent_at timestamp with time zone,
    last_sign_in_at timestamp with time zone,
    raw_app_meta_data jsonb,
    raw_user_meta_data jsonb,
    is_super_admin boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    phone text DEFAULT NULL::character varying,
    phone_confirmed_at timestamp with time zone,
    phone_change text DEFAULT ''::character varying,
    phone_change_token character varying(255) DEFAULT ''::character varying,
    phone_change_sent_at timestamp with time zone,
    confirmed_at timestamp with time zone GENERATED ALWAYS AS (LEAST(email_confirmed_at, phone_confirmed_at)) STORED,
    email_change_token_current character varying(255) DEFAULT ''::character varying,
    email_change_confirm_status smallint DEFAULT 0,
    banned_until timestamp with time zone,
    reauthentication_token character varying(255) DEFAULT ''::character varying,
    reauthentication_sent_at timestamp with time zone,
    is_sso_user boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    is_anonymous boolean DEFAULT false NOT NULL,
    CONSTRAINT users_email_change_confirm_status_check CHECK (((email_change_confirm_status >= 0) AND (email_change_confirm_status <= 2)))
);


ALTER TABLE auth.users OWNER TO supabase_auth_admin;

--
-- Name: TABLE users; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.users IS 'Auth: Stores user login data within a secure schema.';


--
-- Name: COLUMN users.is_sso_user; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.users.is_sso_user IS 'Auth: Set this column to true when the account comes from SSO. These accounts can have duplicate emails.';


--
-- Name: webauthn_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.webauthn_challenges (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    challenge_type text NOT NULL,
    session_data jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    CONSTRAINT webauthn_challenges_challenge_type_check CHECK ((challenge_type = ANY (ARRAY['signup'::text, 'registration'::text, 'authentication'::text])))
);


ALTER TABLE auth.webauthn_challenges OWNER TO supabase_auth_admin;

--
-- Name: webauthn_credentials; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.webauthn_credentials (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    credential_id bytea NOT NULL,
    public_key bytea NOT NULL,
    attestation_type text DEFAULT ''::text NOT NULL,
    aaguid uuid,
    sign_count bigint DEFAULT 0 NOT NULL,
    transports jsonb DEFAULT '[]'::jsonb NOT NULL,
    backup_eligible boolean DEFAULT false NOT NULL,
    backed_up boolean DEFAULT false NOT NULL,
    friendly_name text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    last_used_at timestamp with time zone
);


ALTER TABLE auth.webauthn_credentials OWNER TO supabase_auth_admin;

--
-- Name: account_families_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.account_families ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.account_families_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: admin_push_messages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.admin_push_messages (
    id bigint NOT NULL,
    title text NOT NULL,
    body text NOT NULL,
    created_by_profile_id bigint,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    started_at timestamp with time zone,
    audience text DEFAULT 'all'::text NOT NULL,
    CONSTRAINT admin_push_messages_audience_check CHECK ((audience = ANY (ARRAY['all'::text, 'brother'::text, 'sister'::text]))),
    CONSTRAINT admin_push_messages_body_check CHECK (((char_length(btrim(body)) >= 1) AND (char_length(btrim(body)) <= 500))),
    CONSTRAINT admin_push_messages_title_check CHECK (((char_length(btrim(title)) >= 1) AND (char_length(btrim(title)) <= 100)))
);


ALTER TABLE public.admin_push_messages OWNER TO postgres;

--
-- Name: admin_push_messages_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.admin_push_messages ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.admin_push_messages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: admin_push_notification_attempts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.admin_push_notification_attempts (
    id bigint NOT NULL,
    message_id bigint NOT NULL,
    device_id bigint,
    recipient_profile_id bigint,
    claimed_at timestamp with time zone,
    completed_at timestamp with time zone,
    accepted boolean,
    error_code text,
    expo_http_status integer,
    expo_ticket_id uuid,
    CONSTRAINT admin_push_notification_attempts_error_code_check CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text))),
    CONSTRAINT admin_push_notification_attempts_expo_http_status_check CHECK (((expo_http_status >= 100) AND (expo_http_status <= 599)))
);


ALTER TABLE public.admin_push_notification_attempts OWNER TO postgres;

--
-- Name: admin_push_notification_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.admin_push_notification_attempts ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.admin_push_notification_attempts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: anonymous_questions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.anonymous_questions ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.anonymous_questions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: bus_boarding_escalations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.bus_boarding_escalations ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.bus_boarding_escalations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: bus_boarding_responses_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.bus_boarding_responses ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.bus_boarding_responses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: bus_boardings_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.bus_boardings ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.bus_boardings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: bus_selection_notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bus_selection_notifications (
    trip_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.bus_selection_notifications OWNER TO postgres;

--
-- Name: TABLE bus_selection_notifications; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.bus_selection_notifications IS 'One-time admin release events for bus selection; no historical backfill.';


--
-- Name: bus_selection_push_attempts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bus_selection_push_attempts (
    id bigint NOT NULL,
    trip_id bigint NOT NULL,
    device_id bigint,
    recipient_profile_id bigint,
    claimed_at timestamp with time zone,
    completed_at timestamp with time zone,
    accepted boolean,
    error_code text,
    expo_http_status integer,
    expo_ticket_id uuid,
    CONSTRAINT bus_selection_push_attempts_error_code_check CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text))),
    CONSTRAINT bus_selection_push_attempts_expo_http_status_check CHECK (((expo_http_status >= 100) AND (expo_http_status <= 599)))
);


ALTER TABLE public.bus_selection_push_attempts OWNER TO postgres;

--
-- Name: TABLE bus_selection_push_attempts; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.bus_selection_push_attempts IS 'Private registered-device snapshot and one-time claims for bus selection activation.';


--
-- Name: bus_selection_push_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.bus_selection_push_attempts ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.bus_selection_push_attempts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: daily_program_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.daily_program_items ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.daily_program_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: daily_program_push_attempts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.daily_program_push_attempts (
    id bigint NOT NULL,
    job_id bigint NOT NULL,
    device_id bigint,
    recipient_profile_id bigint,
    claimed_at timestamp with time zone,
    completed_at timestamp with time zone,
    accepted boolean,
    error_code text,
    expo_http_status integer,
    expo_ticket_id uuid,
    CONSTRAINT daily_program_push_attempts_error_code_check CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text))),
    CONSTRAINT daily_program_push_attempts_expo_http_status_check CHECK (((expo_http_status >= 100) AND (expo_http_status <= 599)))
);


ALTER TABLE public.daily_program_push_attempts OWNER TO postgres;

--
-- Name: daily_program_push_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.daily_program_push_attempts ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.daily_program_push_attempts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: daily_program_push_jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.daily_program_push_jobs (
    id bigint NOT NULL,
    program_id bigint NOT NULL,
    scheduled_at timestamp with time zone NOT NULL,
    started_at timestamp with time zone,
    cancelled_at timestamp with time zone,
    title text,
    body text,
    item_id bigint,
    CONSTRAINT daily_program_push_jobs_scheduled_at_check CHECK (isfinite(scheduled_at))
);


ALTER TABLE public.daily_program_push_jobs OWNER TO postgres;

--
-- Name: daily_program_push_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.daily_program_push_jobs ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.daily_program_push_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: emergency_duty_notification_attempts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.emergency_duty_notification_attempts (
    id bigint NOT NULL,
    notification_id bigint NOT NULL,
    push_device_id bigint NOT NULL,
    claimed_at timestamp with time zone DEFAULT now() NOT NULL,
    accepted_at timestamp with time zone,
    error_code text,
    CONSTRAINT emergency_duty_notification_attempts_error_code_check CHECK (((error_code IS NULL) OR (char_length(error_code) <= 120)))
);


ALTER TABLE public.emergency_duty_notification_attempts OWNER TO postgres;

--
-- Name: TABLE emergency_duty_notification_attempts; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.emergency_duty_notification_attempts IS 'Private idempotency and Expo-service acceptance log for emergency-duty push notifications.';


--
-- Name: emergency_duty_notification_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.emergency_duty_notification_attempts ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.emergency_duty_notification_attempts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: emergency_duty_notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.emergency_duty_notifications (
    id bigint NOT NULL,
    recipient_profile_id bigint NOT NULL,
    team text NOT NULL,
    assigned_by_profile_id bigint,
    assigned_by_display_name text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    read_at timestamp with time zone,
    CONSTRAINT emergency_duty_notifications_assigned_by_display_name_check CHECK (((char_length(btrim(assigned_by_display_name)) >= 2) AND (char_length(btrim(assigned_by_display_name)) <= 80))),
    CONSTRAINT emergency_duty_notifications_team_check CHECK ((team = ANY (ARRAY['medical'::text, 'travel'::text])))
);


ALTER TABLE public.emergency_duty_notifications OWNER TO postgres;

--
-- Name: TABLE emergency_duty_notifications; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.emergency_duty_notifications IS 'Durable inbox notifications created when an administrator assigns emergency duty.';


--
-- Name: emergency_duty_notifications_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.emergency_duty_notifications ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.emergency_duty_notifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: emergency_notification_attempts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.emergency_notification_attempts (
    id bigint NOT NULL,
    request_id bigint NOT NULL,
    recipient_profile_id bigint NOT NULL,
    push_device_id bigint NOT NULL,
    claimed_at timestamp with time zone DEFAULT now() NOT NULL,
    accepted_at timestamp with time zone,
    error_code text,
    CONSTRAINT emergency_notification_attempts_error_code_check CHECK (((error_code IS NULL) OR (char_length(error_code) <= 120)))
);


ALTER TABLE public.emergency_notification_attempts OWNER TO postgres;

--
-- Name: TABLE emergency_notification_attempts; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.emergency_notification_attempts IS 'Private idempotency and Expo-service acceptance log for emergency push notifications.';


--
-- Name: emergency_notification_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.emergency_notification_attempts ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.emergency_notification_attempts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: emergency_request_recipients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.emergency_request_recipients (
    request_id bigint NOT NULL,
    recipient_profile_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    read_at timestamp with time zone
);


ALTER TABLE public.emergency_request_recipients OWNER TO postgres;

--
-- Name: TABLE emergency_request_recipients; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.emergency_request_recipients IS 'Materialized recipients who had the selected team role when an emergency message was created.';


--
-- Name: emergency_requests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.emergency_requests (
    id bigint NOT NULL,
    requester_profile_id bigint,
    requester_display_name text NOT NULL,
    target_team text NOT NULL,
    message text NOT NULL,
    location_label text,
    latitude double precision,
    longitude double precision,
    accuracy_meters double precision,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    completed_at timestamp with time zone,
    completed_by_profile_id bigint,
    CONSTRAINT emergency_requests_accuracy_meters_check CHECK (((accuracy_meters IS NULL) OR ((accuracy_meters >= (0)::double precision) AND (accuracy_meters <= (100000)::double precision)))),
    CONSTRAINT emergency_requests_complete_coordinates CHECK ((((latitude IS NULL) AND (longitude IS NULL) AND (accuracy_meters IS NULL)) OR ((latitude IS NOT NULL) AND (longitude IS NOT NULL)))),
    CONSTRAINT emergency_requests_latitude_check CHECK (((latitude IS NULL) OR ((latitude >= ('-90'::integer)::double precision) AND (latitude <= (90)::double precision)))),
    CONSTRAINT emergency_requests_location_label_check CHECK (((location_label IS NULL) OR ((char_length(btrim(location_label)) >= 1) AND (char_length(btrim(location_label)) <= 300)))),
    CONSTRAINT emergency_requests_longitude_check CHECK (((longitude IS NULL) OR ((longitude >= ('-180'::integer)::double precision) AND (longitude <= (180)::double precision)))),
    CONSTRAINT emergency_requests_message_check CHECK (((char_length(btrim(message)) >= 5) AND (char_length(btrim(message)) <= 1200))),
    CONSTRAINT emergency_requests_requester_display_name_check CHECK (((char_length(btrim(requester_display_name)) >= 2) AND (char_length(btrim(requester_display_name)) <= 80))),
    CONSTRAINT emergency_requests_target_team_check CHECK ((target_team = ANY (ARRAY['medical'::text, 'travel'::text])))
);


ALTER TABLE public.emergency_requests OWNER TO postgres;

--
-- Name: TABLE emergency_requests; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.emergency_requests IS 'Durable user emergency messages for the medical or travel team. Precise coordinates are optional and shared only by explicit action.';


--
-- Name: COLUMN emergency_requests.completed_at; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.emergency_requests.completed_at IS 'Shared completion state, independent of each recipient''s read receipt. Null means open.';


--
-- Name: emergency_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.emergency_requests ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.emergency_requests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: emergency_send_restrictions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.emergency_send_restrictions (
    id bigint NOT NULL,
    profile_id bigint NOT NULL,
    restricted_until timestamp with time zone NOT NULL,
    reason text NOT NULL,
    created_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    created_by_profile_id bigint,
    created_by_display_name text NOT NULL,
    revoked_at timestamp with time zone,
    revoked_by_profile_id bigint,
    revoked_by_display_name text,
    CONSTRAINT emergency_send_restrictions_check CHECK ((restricted_until > created_at)),
    CONSTRAINT emergency_send_restrictions_reason_check CHECK (((char_length(btrim(reason)) >= 5) AND (char_length(btrim(reason)) <= 500)))
);


ALTER TABLE public.emergency_send_restrictions OWNER TO postgres;

--
-- Name: TABLE emergency_send_restrictions; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.emergency_send_restrictions IS 'Private emergency send restriction history with admin reasons and actors. An infinity expiry requires manual revocation.';


--
-- Name: emergency_send_restrictions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.emergency_send_restrictions ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.emergency_send_restrictions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: emergency_team_duties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.emergency_team_duties (
    profile_id bigint NOT NULL,
    team text NOT NULL,
    assigned_by_profile_id bigint,
    assigned_by_display_name text NOT NULL,
    assigned_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT emergency_team_duties_assigned_by_display_name_check CHECK (((char_length(btrim(assigned_by_display_name)) >= 2) AND (char_length(btrim(assigned_by_display_name)) <= 80))),
    CONSTRAINT emergency_team_duties_team_check CHECK ((team = ANY (ARRAY['medical'::text, 'travel'::text])))
);


ALTER TABLE public.emergency_team_duties OWNER TO postgres;

--
-- Name: TABLE emergency_team_duties; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.emergency_team_duties IS 'Admin-managed current emergency duty assignments for medical and organization team members.';


--
-- Name: general_alarm_notification_attempts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.general_alarm_notification_attempts (
    id bigint NOT NULL,
    boarding_id bigint NOT NULL,
    participant_id bigint NOT NULL,
    push_device_id bigint NOT NULL,
    expected_status public.bus_boarding_status NOT NULL,
    reminder_slot integer NOT NULL,
    claimed_at timestamp with time zone DEFAULT now() NOT NULL,
    accepted_at timestamp with time zone,
    error_code text,
    CONSTRAINT general_alarm_notification_attempts_error_code_check CHECK (((error_code IS NULL) OR (char_length(error_code) <= 120))),
    CONSTRAINT general_alarm_notification_attempts_reminder_slot_check CHECK ((reminder_slot >= 0))
);


ALTER TABLE public.general_alarm_notification_attempts OWNER TO postgres;

--
-- Name: TABLE general_alarm_notification_attempts; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.general_alarm_notification_attempts IS 'Private idempotency and Expo-service acceptance log for five-minute general-alarm delivery windows.';


--
-- Name: general_alarm_notification_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.general_alarm_notification_attempts ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.general_alarm_notification_attempts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: group_check_push_attempts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.group_check_push_attempts (
    id bigint NOT NULL,
    check_id bigint NOT NULL,
    device_id bigint,
    recipient_profile_id bigint,
    claimed_at timestamp with time zone,
    completed_at timestamp with time zone,
    accepted boolean,
    error_code text,
    expo_http_status integer,
    expo_ticket_id uuid,
    CONSTRAINT group_check_push_attempts_error_code_check CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text))),
    CONSTRAINT group_check_push_attempts_expo_http_status_check CHECK (((expo_http_status >= 100) AND (expo_http_status <= 599)))
);


ALTER TABLE public.group_check_push_attempts OWNER TO postgres;

--
-- Name: TABLE group_check_push_attempts; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.group_check_push_attempts IS 'Private activation recipient snapshot and one-time claims. Expo acceptance does not confirm device delivery.';


--
-- Name: group_check_push_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.group_check_push_attempts ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.group_check_push_attempts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: group_check_responses_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.group_check_responses ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.group_check_responses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: group_checks_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.group_checks ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.group_checks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: group_location_push_attempts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.group_location_push_attempts (
    id bigint NOT NULL,
    request_id bigint NOT NULL,
    device_id bigint,
    recipient_profile_id bigint,
    claimed_at timestamp with time zone,
    completed_at timestamp with time zone,
    accepted boolean,
    error_code text,
    expo_http_status integer,
    expo_ticket_id uuid,
    CONSTRAINT group_location_push_attempts_error_code_check CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text))),
    CONSTRAINT group_location_push_attempts_expo_http_status_check CHECK (((expo_http_status >= 100) AND (expo_http_status <= 599)))
);


ALTER TABLE public.group_location_push_attempts OWNER TO postgres;

--
-- Name: TABLE group_location_push_attempts; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.group_location_push_attempts IS 'Private addressed-leader device snapshot and one-time claims for consent-based location requests. No coordinates or tokens stored.';


--
-- Name: group_location_push_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.group_location_push_attempts ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.group_location_push_attempts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: lock_app; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.lock_app (
    id bigint DEFAULT 1 NOT NULL,
    lock boolean DEFAULT false NOT NULL
);


ALTER TABLE public.lock_app OWNER TO postgres;

--
-- Name: organization_group_location_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.organization_group_location_requests ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.organization_group_location_requests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: organization_group_members; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.organization_group_members (
    group_id bigint NOT NULL,
    user_id uuid NOT NULL,
    is_leader boolean DEFAULT false NOT NULL
);


ALTER TABLE public.organization_group_members OWNER TO postgres;

--
-- Name: organization_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.organization_groups ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.organization_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: profiles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.profiles ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.profiles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: published_reader_documents; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.published_reader_documents WITH (security_invoker='true') AS
 SELECT id,
    slug,
    title,
    content_type,
    language,
    notes,
    source_references,
    verification_status,
    content_policy,
    reviewed_by,
    reviewed_at,
    version,
    is_published,
    created_at,
    updated_at,
    is_imported,
    place_ids,
    source_title,
    source_url,
    translation_language,
    reader_blocks,
        CASE
            WHEN (reader_blocks IS NULL) THEN body
            ELSE ''::text
        END AS body
   FROM public.religious_contents
  WHERE is_published;


ALTER VIEW public.published_reader_documents OWNER TO postgres;

--
-- Name: push_notification_devices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.push_notification_devices (
    id bigint NOT NULL,
    profile_id bigint NOT NULL,
    expo_push_token text NOT NULL,
    platform text NOT NULL,
    locale text DEFAULT 'de'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    wake_up_channel_id text DEFAULT 'wake-up-calls-v1'::text NOT NULL,
    CONSTRAINT push_notification_devices_expo_push_token_check CHECK ((((char_length(expo_push_token) >= 24) AND (char_length(expo_push_token) <= 200)) AND (expo_push_token ~ '^Expo(nent)?PushToken\[[^]]{8,180}\]$'::text))),
    CONSTRAINT push_notification_devices_locale_check CHECK ((locale = ANY (ARRAY['ar'::text, 'de'::text, 'en'::text]))),
    CONSTRAINT push_notification_devices_platform_check CHECK ((platform = ANY (ARRAY['android'::text, 'ios'::text]))),
    CONSTRAINT push_notification_devices_wake_up_channel_id_check CHECK ((wake_up_channel_id = ANY (ARRAY['wake-up-calls-v1'::text, 'wake-up-calls-v2'::text])))
);


ALTER TABLE public.push_notification_devices OWNER TO postgres;

--
-- Name: TABLE push_notification_devices; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.push_notification_devices IS 'Private Expo push tokens registered to one profile. Clients never receive token lists.';


--
-- Name: COLUMN push_notification_devices.wake_up_channel_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.push_notification_devices.wake_up_channel_id IS 'Installed wake-up notification channel advertised by this device; v1 for legacy clients and iOS.';


--
-- Name: push_notification_devices_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.push_notification_devices ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.push_notification_devices_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: question_round_push_attempts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.question_round_push_attempts (
    id bigint NOT NULL,
    round_id bigint NOT NULL,
    device_id bigint,
    recipient_profile_id bigint,
    claimed_at timestamp with time zone,
    completed_at timestamp with time zone,
    accepted boolean,
    error_code text,
    expo_http_status integer,
    expo_ticket_id uuid,
    CONSTRAINT question_round_push_attempts_error_code_check CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text))),
    CONSTRAINT question_round_push_attempts_expo_http_status_check CHECK (((expo_http_status >= 100) AND (expo_http_status <= 599)))
);


ALTER TABLE public.question_round_push_attempts OWNER TO postgres;

--
-- Name: TABLE question_round_push_attempts; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.question_round_push_attempts IS 'Private activation recipient snapshot and one-time device claims; contains no submitted question or sender linkage.';


--
-- Name: question_round_push_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.question_round_push_attempts ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.question_round_push_attempts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: question_rounds_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.question_rounds ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.question_rounds_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: question_submission_limits; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.question_submission_limits (
    round_id bigint NOT NULL,
    profile_id bigint NOT NULL,
    submission_count integer DEFAULT 1 NOT NULL,
    CONSTRAINT question_submission_limits_valid_count CHECK (((submission_count >= 1) AND (submission_count <= 5)))
);


ALTER TABLE public.question_submission_limits OWNER TO postgres;

--
-- Name: TABLE question_submission_limits; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.question_submission_limits IS 'Temporary per-round abuse-prevention counters. No question ID, text, or submission timestamp is stored; rows are removed when the round closes.';


--
-- Name: reader_catalog_version; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reader_catalog_version (
    id smallint DEFAULT 1 NOT NULL,
    version bigint DEFAULT 1 NOT NULL,
    CONSTRAINT reader_catalog_version_id_check CHECK ((id = 1)),
    CONSTRAINT reader_catalog_version_version_check CHECK ((version > 0))
);


ALTER TABLE public.reader_catalog_version OWNER TO postgres;

--
-- Name: registration_settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.registration_settings (
    id integer DEFAULT 1 NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    CONSTRAINT registration_settings_id_check CHECK ((id = 1))
);


ALTER TABLE public.registration_settings OWNER TO postgres;

--
-- Name: religious_content_imports; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.religious_content_imports (
    content_id text NOT NULL,
    raw_text text DEFAULT ''::text NOT NULL,
    raw_german text DEFAULT ''::text NOT NULL,
    unresolved_blocks integer[] DEFAULT '{}'::integer[] NOT NULL
);


ALTER TABLE public.religious_content_imports OWNER TO postgres;

--
-- Name: role_assignment_audit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role_assignment_audit (
    id bigint NOT NULL,
    changed_by_profile_id bigint,
    target_user_id uuid,
    previous_role public.app_role NOT NULL,
    new_role public.app_role NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT role_assignment_audit_changed_role CHECK ((previous_role <> new_role))
);


ALTER TABLE public.role_assignment_audit OWNER TO postgres;

--
-- Name: TABLE role_assignment_audit; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.role_assignment_audit IS 'Server-side audit trail for role changes made by administrators. It is not exposed through the client API.';


--
-- Name: COLUMN role_assignment_audit.target_user_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.role_assignment_audit.target_user_id IS 'Auth user ID affected by the role change. Set to null when that account is deleted so the audit event remains without a persistent account identifier.';


--
-- Name: role_assignment_audit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.role_assignment_audit ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.role_assignment_audit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: screen_capture_settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.screen_capture_settings (
    id integer DEFAULT 1 NOT NULL,
    allowed boolean DEFAULT false NOT NULL,
    CONSTRAINT screen_capture_settings_id_check CHECK ((id = 1))
);


ALTER TABLE public.screen_capture_settings OWNER TO postgres;

--
-- Name: trip_buses_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_buses ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.trip_buses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: trip_daily_programs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.daily_programs ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.trip_daily_programs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: trip_group_location_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_group_location_requests ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.trip_group_location_requests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: trip_group_members; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trip_group_members (
    group_id bigint NOT NULL,
    trip_id bigint NOT NULL,
    participant_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.trip_group_members OWNER TO postgres;

--
-- Name: TABLE trip_group_members; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.trip_group_members IS 'Physical participants assigned to exactly one trip subgroup.';


--
-- Name: trip_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_groups ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.trip_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: trip_guidance_responses_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_guidance_responses ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.trip_guidance_responses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: trip_guidance_updates_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_guidance_updates ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.trip_guidance_updates_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: trip_navigation_destinations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_navigation_destinations ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.trip_navigation_destinations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: trip_navigation_state; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trip_navigation_state (
    id smallint DEFAULT 1 NOT NULL,
    revision bigint DEFAULT 0 NOT NULL,
    CONSTRAINT trip_navigation_state_id_check CHECK ((id = 1)),
    CONSTRAINT trip_navigation_state_revision_check CHECK ((revision >= 0))
);


ALTER TABLE public.trip_navigation_state OWNER TO postgres;

--
-- Name: trip_participants_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_participants ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.trip_participants_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: trips_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.trips ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.trips_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: wake_up_call_recipients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wake_up_call_recipients (
    call_id bigint NOT NULL,
    user_id uuid NOT NULL,
    acknowledged_at timestamp with time zone
);


ALTER TABLE public.wake_up_call_recipients OWNER TO postgres;

--
-- Name: wake_up_calls_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.wake_up_calls ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.wake_up_calls_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: wake_up_notification_attempts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wake_up_notification_attempts (
    id bigint NOT NULL,
    call_id bigint NOT NULL,
    device_id bigint NOT NULL,
    accepted boolean,
    completed_at timestamp with time zone,
    error_code text,
    expo_http_status smallint,
    expo_ticket_id uuid,
    CONSTRAINT wake_up_notification_attempts_error_code_check CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text))),
    CONSTRAINT wake_up_notification_attempts_expo_http_status_check CHECK (((expo_http_status IS NULL) OR ((expo_http_status >= 100) AND (expo_http_status <= 599))))
);


ALTER TABLE public.wake_up_notification_attempts OWNER TO postgres;

--
-- Name: COLUMN wake_up_notification_attempts.error_code; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.wake_up_notification_attempts.error_code IS 'Structured Expo or transport error identifier only. Never store raw messages, tokens or payloads. Historical failures remain unknown.';


--
-- Name: COLUMN wake_up_notification_attempts.expo_http_status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.wake_up_notification_attempts.expo_http_status IS 'HTTP status from the Expo send request; null if no response was received.';


--
-- Name: COLUMN wake_up_notification_attempts.expo_ticket_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.wake_up_notification_attempts.expo_ticket_id IS 'Accepted Expo ticket ID for subsequent receipt diagnostics; not proof of device delivery.';


--
-- Name: wake_up_notification_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.wake_up_notification_attempts ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.wake_up_notification_attempts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: messages; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea
)
PARTITION BY RANGE (inserted_at);


ALTER TABLE realtime.messages OWNER TO supabase_realtime_admin;

--
-- Name: messages_2026_11_29; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages_2026_11_29 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL)))
);


ALTER TABLE realtime.messages_2026_11_29 OWNER TO supabase_realtime_admin;

--
-- Name: messages_2026_11_30; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages_2026_11_30 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL)))
);


ALTER TABLE realtime.messages_2026_11_30 OWNER TO supabase_realtime_admin;

--
-- Name: messages_2026_12_01; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages_2026_12_01 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL)))
);


ALTER TABLE realtime.messages_2026_12_01 OWNER TO supabase_realtime_admin;

--
-- Name: messages_2026_12_02; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages_2026_12_02 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL)))
);


ALTER TABLE realtime.messages_2026_12_02 OWNER TO supabase_realtime_admin;

--
-- Name: messages_2026_12_03; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages_2026_12_03 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL)))
);


ALTER TABLE realtime.messages_2026_12_03 OWNER TO supabase_realtime_admin;

--
-- Name: schema_migrations; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.schema_migrations (
    version bigint NOT NULL,
    inserted_at timestamp(0) without time zone DEFAULT now()
);


ALTER TABLE realtime.schema_migrations OWNER TO supabase_admin;

--
-- Name: subscription; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.subscription (
    id bigint NOT NULL,
    subscription_id uuid NOT NULL,
    entity regclass NOT NULL,
    filters realtime.user_defined_filter[] DEFAULT '{}'::realtime.user_defined_filter[] NOT NULL,
    claims jsonb NOT NULL,
    claims_role regrole GENERATED ALWAYS AS (realtime.to_regrole((claims ->> 'role'::text))) STORED NOT NULL,
    created_at timestamp without time zone DEFAULT timezone('utc'::text, now()) NOT NULL,
    action_filter text DEFAULT '*'::text,
    selected_columns text[],
    CONSTRAINT subscription_action_filter_check CHECK ((action_filter = ANY (ARRAY['*'::text, 'INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE realtime.subscription OWNER TO supabase_realtime_admin;

--
-- Name: subscription_id_seq; Type: SEQUENCE; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.subscription ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME realtime.subscription_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: buckets; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets (
    id text NOT NULL,
    name text NOT NULL,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    public boolean DEFAULT false,
    avif_autodetection boolean DEFAULT false,
    file_size_limit bigint,
    allowed_mime_types text[],
    owner_id text,
    type storage.buckettype DEFAULT 'STANDARD'::storage.buckettype NOT NULL
);


ALTER TABLE storage.buckets OWNER TO supabase_storage_admin;

--
-- Name: COLUMN buckets.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.buckets.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: buckets_analytics; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_analytics (
    name text NOT NULL,
    type storage.buckettype DEFAULT 'ANALYTICS'::storage.buckettype NOT NULL,
    format text DEFAULT 'ICEBERG'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    deleted_at timestamp with time zone
);


ALTER TABLE storage.buckets_analytics OWNER TO supabase_storage_admin;

--
-- Name: buckets_vectors; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_vectors (
    id text NOT NULL,
    type storage.buckettype DEFAULT 'VECTOR'::storage.buckettype NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.buckets_vectors OWNER TO supabase_storage_admin;

--
-- Name: iceberg_namespaces; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.iceberg_namespaces (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    bucket_name text NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    metadata jsonb DEFAULT '{}'::jsonb NOT NULL,
    catalog_id uuid NOT NULL
);


ALTER TABLE storage.iceberg_namespaces OWNER TO supabase_storage_admin;

--
-- Name: iceberg_tables; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.iceberg_tables (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    namespace_id uuid NOT NULL,
    bucket_name text NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    location text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    remote_table_id text,
    shard_key text,
    shard_id text,
    catalog_id uuid NOT NULL
);


ALTER TABLE storage.iceberg_tables OWNER TO supabase_storage_admin;

--
-- Name: migrations; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.migrations (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    hash character varying(40) NOT NULL,
    executed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE storage.migrations OWNER TO supabase_storage_admin;

--
-- Name: objects; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.objects (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    bucket_id text,
    name text,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    last_accessed_at timestamp with time zone DEFAULT now(),
    metadata jsonb,
    path_tokens text[] GENERATED ALWAYS AS (string_to_array(name, '/'::text)) STORED,
    version text,
    owner_id text,
    user_metadata jsonb
);


ALTER TABLE storage.objects OWNER TO supabase_storage_admin;

--
-- Name: COLUMN objects.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.objects.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: s3_multipart_uploads; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads (
    id text NOT NULL,
    in_progress_size bigint DEFAULT 0 NOT NULL,
    upload_signature text NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    version text NOT NULL,
    owner_id text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_metadata jsonb,
    metadata jsonb
);


ALTER TABLE storage.s3_multipart_uploads OWNER TO supabase_storage_admin;

--
-- Name: s3_multipart_uploads_parts; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads_parts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    upload_id text NOT NULL,
    size bigint DEFAULT 0 NOT NULL,
    part_number integer NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    etag text NOT NULL,
    owner_id text,
    version text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.s3_multipart_uploads_parts OWNER TO supabase_storage_admin;

--
-- Name: vector_indexes; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.vector_indexes (
    id text DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    bucket_id text NOT NULL,
    data_type text NOT NULL,
    dimension integer NOT NULL,
    distance_metric text NOT NULL,
    metadata_configuration jsonb,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.vector_indexes OWNER TO supabase_storage_admin;

--
-- Name: hooks; Type: TABLE; Schema: supabase_functions; Owner: supabase_functions_admin
--

CREATE TABLE supabase_functions.hooks (
    id bigint NOT NULL,
    hook_table_id integer NOT NULL,
    hook_name text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    request_id bigint
);


ALTER TABLE supabase_functions.hooks OWNER TO supabase_functions_admin;

--
-- Name: TABLE hooks; Type: COMMENT; Schema: supabase_functions; Owner: supabase_functions_admin
--

COMMENT ON TABLE supabase_functions.hooks IS 'Supabase Functions Hooks: Audit trail for triggered hooks.';


--
-- Name: hooks_id_seq; Type: SEQUENCE; Schema: supabase_functions; Owner: supabase_functions_admin
--

CREATE SEQUENCE supabase_functions.hooks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE supabase_functions.hooks_id_seq OWNER TO supabase_functions_admin;

--
-- Name: hooks_id_seq; Type: SEQUENCE OWNED BY; Schema: supabase_functions; Owner: supabase_functions_admin
--

ALTER SEQUENCE supabase_functions.hooks_id_seq OWNED BY supabase_functions.hooks.id;


--
-- Name: migrations; Type: TABLE; Schema: supabase_functions; Owner: supabase_functions_admin
--

CREATE TABLE supabase_functions.migrations (
    version text NOT NULL,
    inserted_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE supabase_functions.migrations OWNER TO supabase_functions_admin;

--
-- Name: schema_migrations; Type: TABLE; Schema: supabase_migrations; Owner: postgres
--

CREATE TABLE supabase_migrations.schema_migrations (
    version text NOT NULL,
    statements text[],
    name text
);


ALTER TABLE supabase_migrations.schema_migrations OWNER TO postgres;

--
-- Name: seed_files; Type: TABLE; Schema: supabase_migrations; Owner: postgres
--

CREATE TABLE supabase_migrations.seed_files (
    path text NOT NULL,
    hash text NOT NULL
);


ALTER TABLE supabase_migrations.seed_files OWNER TO postgres;

--
-- Name: messages_2026_11_29; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_11_29 FOR VALUES FROM ('2026-11-29 00:00:00') TO ('2026-11-30 00:00:00');


--
-- Name: messages_2026_11_30; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_11_30 FOR VALUES FROM ('2026-11-30 00:00:00') TO ('2026-12-01 00:00:00');


--
-- Name: messages_2026_12_01; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_12_01 FOR VALUES FROM ('2026-12-01 00:00:00') TO ('2026-12-02 00:00:00');


--
-- Name: messages_2026_12_02; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_12_02 FOR VALUES FROM ('2026-12-02 00:00:00') TO ('2026-12-03 00:00:00');


--
-- Name: messages_2026_12_03; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_12_03 FOR VALUES FROM ('2026-12-03 00:00:00') TO ('2026-12-04 00:00:00');


--
-- Name: refresh_tokens id; Type: DEFAULT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('auth.refresh_tokens_id_seq'::regclass);


--
-- Name: hooks id; Type: DEFAULT; Schema: supabase_functions; Owner: supabase_functions_admin
--

ALTER TABLE ONLY supabase_functions.hooks ALTER COLUMN id SET DEFAULT nextval('supabase_functions.hooks_id_seq'::regclass);


--
-- Name: extensions extensions_pkey; Type: CONSTRAINT; Schema: _realtime; Owner: supabase_admin
--

ALTER TABLE ONLY _realtime.extensions
    ADD CONSTRAINT extensions_pkey PRIMARY KEY (id);


--
-- Name: feature_flags feature_flags_pkey; Type: CONSTRAINT; Schema: _realtime; Owner: supabase_admin
--

ALTER TABLE ONLY _realtime.feature_flags
    ADD CONSTRAINT feature_flags_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: _realtime; Owner: supabase_admin
--

ALTER TABLE ONLY _realtime.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: tenants tenants_pkey; Type: CONSTRAINT; Schema: _realtime; Owner: supabase_admin
--

ALTER TABLE ONLY _realtime.tenants
    ADD CONSTRAINT tenants_pkey PRIMARY KEY (id);


--
-- Name: mfa_amr_claims amr_id_pk; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT amr_id_pk PRIMARY KEY (id);


--
-- Name: audit_log_entries audit_log_entries_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.audit_log_entries
    ADD CONSTRAINT audit_log_entries_pkey PRIMARY KEY (id);


--
-- Name: custom_oauth_providers custom_oauth_providers_identifier_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_identifier_key UNIQUE (identifier);


--
-- Name: custom_oauth_providers custom_oauth_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_pkey PRIMARY KEY (id);


--
-- Name: flow_state flow_state_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.flow_state
    ADD CONSTRAINT flow_state_pkey PRIMARY KEY (id);


--
-- Name: identities identities_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_pkey PRIMARY KEY (id);


--
-- Name: identities identities_provider_id_provider_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_provider_id_provider_unique UNIQUE (provider_id, provider);


--
-- Name: instances instances_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.instances
    ADD CONSTRAINT instances_pkey PRIMARY KEY (id);


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_authentication_method_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_authentication_method_pkey UNIQUE (session_id, authentication_method);


--
-- Name: mfa_challenges mfa_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_pkey PRIMARY KEY (id);


--
-- Name: mfa_factors mfa_factors_last_challenged_at_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_last_challenged_at_key UNIQUE (last_challenged_at);


--
-- Name: mfa_factors mfa_factors_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_pkey PRIMARY KEY (id);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_code_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_code_key UNIQUE (authorization_code);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_id_key UNIQUE (authorization_id);


--
-- Name: oauth_authorizations oauth_authorizations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_pkey PRIMARY KEY (id);


--
-- Name: oauth_client_states oauth_client_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_client_states
    ADD CONSTRAINT oauth_client_states_pkey PRIMARY KEY (id);


--
-- Name: oauth_clients oauth_clients_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_clients
    ADD CONSTRAINT oauth_clients_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_user_client_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_client_unique UNIQUE (user_id, client_id);


--
-- Name: one_time_tokens one_time_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_token_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_token_unique UNIQUE (token);


--
-- Name: saml_providers saml_providers_entity_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_entity_id_key UNIQUE (entity_id);


--
-- Name: saml_providers saml_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_pkey PRIMARY KEY (id);


--
-- Name: saml_relay_states saml_relay_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sso_domains sso_domains_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_pkey PRIMARY KEY (id);


--
-- Name: sso_providers sso_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_providers
    ADD CONSTRAINT sso_providers_pkey PRIMARY KEY (id);


--
-- Name: users users_phone_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_phone_key UNIQUE (phone);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: webauthn_challenges webauthn_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_pkey PRIMARY KEY (id);


--
-- Name: webauthn_credentials webauthn_credentials_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_pkey PRIMARY KEY (id);


--
-- Name: account_families account_families_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_families
    ADD CONSTRAINT account_families_pkey PRIMARY KEY (id);


--
-- Name: admin_push_messages admin_push_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin_push_messages
    ADD CONSTRAINT admin_push_messages_pkey PRIMARY KEY (id);


--
-- Name: admin_push_notification_attempts admin_push_notification_attempts_message_id_device_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin_push_notification_attempts
    ADD CONSTRAINT admin_push_notification_attempts_message_id_device_id_key UNIQUE (message_id, device_id);


--
-- Name: admin_push_notification_attempts admin_push_notification_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin_push_notification_attempts
    ADD CONSTRAINT admin_push_notification_attempts_pkey PRIMARY KEY (id);


--
-- Name: anonymous_questions anonymous_questions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.anonymous_questions
    ADD CONSTRAINT anonymous_questions_pkey PRIMARY KEY (id);


--
-- Name: bus_boarding_escalations bus_boarding_escalations_boarding_id_participant_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boarding_escalations
    ADD CONSTRAINT bus_boarding_escalations_boarding_id_participant_id_key UNIQUE (boarding_id, participant_id);


--
-- Name: bus_boarding_escalations bus_boarding_escalations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boarding_escalations
    ADD CONSTRAINT bus_boarding_escalations_pkey PRIMARY KEY (id);


--
-- Name: bus_boarding_responses bus_boarding_responses_boarding_id_participant_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boarding_responses
    ADD CONSTRAINT bus_boarding_responses_boarding_id_participant_id_key UNIQUE (boarding_id, participant_id);


--
-- Name: bus_boarding_responses bus_boarding_responses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boarding_responses
    ADD CONSTRAINT bus_boarding_responses_pkey PRIMARY KEY (id);


--
-- Name: bus_boardings bus_boardings_id_trip_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boardings
    ADD CONSTRAINT bus_boardings_id_trip_id_key UNIQUE (id, trip_id);


--
-- Name: bus_boardings bus_boardings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boardings
    ADD CONSTRAINT bus_boardings_pkey PRIMARY KEY (id);


--
-- Name: bus_selection_notifications bus_selection_notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_selection_notifications
    ADD CONSTRAINT bus_selection_notifications_pkey PRIMARY KEY (trip_id);


--
-- Name: bus_selection_push_attempts bus_selection_push_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_selection_push_attempts
    ADD CONSTRAINT bus_selection_push_attempts_pkey PRIMARY KEY (id);


--
-- Name: bus_selection_push_attempts bus_selection_push_attempts_trip_id_device_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_selection_push_attempts
    ADD CONSTRAINT bus_selection_push_attempts_trip_id_device_id_key UNIQUE (trip_id, device_id);


--
-- Name: daily_program_items daily_program_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_program_items
    ADD CONSTRAINT daily_program_items_pkey PRIMARY KEY (id);


--
-- Name: daily_program_items daily_program_items_program_id_position_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_program_items
    ADD CONSTRAINT daily_program_items_program_id_position_key UNIQUE (program_id, "position") DEFERRABLE INITIALLY DEFERRED;


--
-- Name: daily_program_push_attempts daily_program_push_attempts_job_id_device_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_program_push_attempts
    ADD CONSTRAINT daily_program_push_attempts_job_id_device_id_key UNIQUE (job_id, device_id);


--
-- Name: daily_program_push_attempts daily_program_push_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_program_push_attempts
    ADD CONSTRAINT daily_program_push_attempts_pkey PRIMARY KEY (id);


--
-- Name: daily_program_push_jobs daily_program_push_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_program_push_jobs
    ADD CONSTRAINT daily_program_push_jobs_pkey PRIMARY KEY (id);


--
-- Name: daily_programs daily_programs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_programs
    ADD CONSTRAINT daily_programs_pkey PRIMARY KEY (id);


--
-- Name: daily_programs daily_programs_program_date_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_programs
    ADD CONSTRAINT daily_programs_program_date_key UNIQUE (program_date);


--
-- Name: emergency_duty_notification_attempts emergency_duty_notification_a_notification_id_push_device_i_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_duty_notification_attempts
    ADD CONSTRAINT emergency_duty_notification_a_notification_id_push_device_i_key UNIQUE (notification_id, push_device_id);


--
-- Name: emergency_duty_notification_attempts emergency_duty_notification_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_duty_notification_attempts
    ADD CONSTRAINT emergency_duty_notification_attempts_pkey PRIMARY KEY (id);


--
-- Name: emergency_duty_notifications emergency_duty_notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_duty_notifications
    ADD CONSTRAINT emergency_duty_notifications_pkey PRIMARY KEY (id);


--
-- Name: emergency_notification_attempts emergency_notification_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_notification_attempts
    ADD CONSTRAINT emergency_notification_attempts_pkey PRIMARY KEY (id);


--
-- Name: emergency_notification_attempts emergency_notification_attempts_request_id_push_device_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_notification_attempts
    ADD CONSTRAINT emergency_notification_attempts_request_id_push_device_id_key UNIQUE (request_id, push_device_id);


--
-- Name: emergency_request_recipients emergency_request_recipients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_request_recipients
    ADD CONSTRAINT emergency_request_recipients_pkey PRIMARY KEY (request_id, recipient_profile_id);


--
-- Name: emergency_requests emergency_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_requests
    ADD CONSTRAINT emergency_requests_pkey PRIMARY KEY (id);


--
-- Name: emergency_send_restrictions emergency_send_restrictions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_send_restrictions
    ADD CONSTRAINT emergency_send_restrictions_pkey PRIMARY KEY (id);


--
-- Name: emergency_team_duties emergency_team_duties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_team_duties
    ADD CONSTRAINT emergency_team_duties_pkey PRIMARY KEY (profile_id);


--
-- Name: general_alarm_notification_attempts general_alarm_notification_at_boarding_id_participant_id_pu_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.general_alarm_notification_attempts
    ADD CONSTRAINT general_alarm_notification_at_boarding_id_participant_id_pu_key UNIQUE (boarding_id, participant_id, push_device_id, expected_status, reminder_slot);


--
-- Name: general_alarm_notification_attempts general_alarm_notification_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.general_alarm_notification_attempts
    ADD CONSTRAINT general_alarm_notification_attempts_pkey PRIMARY KEY (id);


--
-- Name: group_check_push_attempts group_check_push_attempts_check_id_device_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_check_push_attempts
    ADD CONSTRAINT group_check_push_attempts_check_id_device_id_key UNIQUE (check_id, device_id);


--
-- Name: group_check_push_attempts group_check_push_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_check_push_attempts
    ADD CONSTRAINT group_check_push_attempts_pkey PRIMARY KEY (id);


--
-- Name: group_check_responses group_check_responses_check_id_profile_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_check_responses
    ADD CONSTRAINT group_check_responses_check_id_profile_id_key UNIQUE (check_id, profile_id);


--
-- Name: group_check_responses group_check_responses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_check_responses
    ADD CONSTRAINT group_check_responses_pkey PRIMARY KEY (id);


--
-- Name: group_checks group_checks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_checks
    ADD CONSTRAINT group_checks_pkey PRIMARY KEY (id);


--
-- Name: group_location_push_attempts group_location_push_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_location_push_attempts
    ADD CONSTRAINT group_location_push_attempts_pkey PRIMARY KEY (id);


--
-- Name: group_location_push_attempts group_location_push_attempts_request_id_device_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_location_push_attempts
    ADD CONSTRAINT group_location_push_attempts_request_id_device_id_key UNIQUE (request_id, device_id);


--
-- Name: lock_app lock_app_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lock_app
    ADD CONSTRAINT lock_app_pkey PRIMARY KEY (id);


--
-- Name: organization_group_location_requests organization_group_location_request_group_id_leader_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organization_group_location_requests
    ADD CONSTRAINT organization_group_location_request_group_id_leader_user_id_key UNIQUE (group_id, leader_user_id);


--
-- Name: organization_group_location_requests organization_group_location_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organization_group_location_requests
    ADD CONSTRAINT organization_group_location_requests_pkey PRIMARY KEY (id);


--
-- Name: organization_group_members organization_group_members_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organization_group_members
    ADD CONSTRAINT organization_group_members_pkey PRIMARY KEY (group_id, user_id);


--
-- Name: organization_group_members organization_group_members_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organization_group_members
    ADD CONSTRAINT organization_group_members_user_id_key UNIQUE (user_id);


--
-- Name: organization_groups organization_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organization_groups
    ADD CONSTRAINT organization_groups_pkey PRIMARY KEY (id);


--
-- Name: profiles profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_pkey PRIMARY KEY (id);


--
-- Name: profiles profiles_registration_age_check; Type: CHECK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE public.profiles
    ADD CONSTRAINT profiles_registration_age_check CHECK (((age IS NULL) OR
CASE
    WHEN (btrim((age)::text) ~ '^[0-9]{1,3}$'::text) THEN (((btrim((age)::text))::integer >= 0) AND ((btrim((age)::text))::integer <= 120))
    ELSE false
END)) NOT VALID;


--
-- Name: profiles profiles_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_user_id_key UNIQUE (user_id);


--
-- Name: push_notification_devices push_notification_devices_expo_push_token_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.push_notification_devices
    ADD CONSTRAINT push_notification_devices_expo_push_token_key UNIQUE (expo_push_token);


--
-- Name: push_notification_devices push_notification_devices_id_profile_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.push_notification_devices
    ADD CONSTRAINT push_notification_devices_id_profile_id_key UNIQUE (id, profile_id);


--
-- Name: push_notification_devices push_notification_devices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.push_notification_devices
    ADD CONSTRAINT push_notification_devices_pkey PRIMARY KEY (id);


--
-- Name: question_round_push_attempts question_round_push_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.question_round_push_attempts
    ADD CONSTRAINT question_round_push_attempts_pkey PRIMARY KEY (id);


--
-- Name: question_round_push_attempts question_round_push_attempts_round_id_device_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.question_round_push_attempts
    ADD CONSTRAINT question_round_push_attempts_round_id_device_id_key UNIQUE (round_id, device_id);


--
-- Name: question_rounds question_rounds_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.question_rounds
    ADD CONSTRAINT question_rounds_pkey PRIMARY KEY (id);


--
-- Name: question_submission_limits question_submission_limits_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.question_submission_limits
    ADD CONSTRAINT question_submission_limits_pkey PRIMARY KEY (round_id, profile_id);


--
-- Name: reader_catalog_version reader_catalog_version_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reader_catalog_version
    ADD CONSTRAINT reader_catalog_version_pkey PRIMARY KEY (id);


--
-- Name: registration_settings registration_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.registration_settings
    ADD CONSTRAINT registration_settings_pkey PRIMARY KEY (id);


--
-- Name: religious_content_imports religious_content_imports_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.religious_content_imports
    ADD CONSTRAINT religious_content_imports_pkey PRIMARY KEY (content_id);


--
-- Name: religious_contents religious_contents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.religious_contents
    ADD CONSTRAINT religious_contents_pkey PRIMARY KEY (id);


--
-- Name: religious_contents religious_contents_slug_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.religious_contents
    ADD CONSTRAINT religious_contents_slug_key UNIQUE (slug);


--
-- Name: role_assignment_audit role_assignment_audit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_assignment_audit
    ADD CONSTRAINT role_assignment_audit_pkey PRIMARY KEY (id);


--
-- Name: screen_capture_settings screen_capture_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.screen_capture_settings
    ADD CONSTRAINT screen_capture_settings_pkey PRIMARY KEY (id);


--
-- Name: shrine_places shrine_places_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shrine_places
    ADD CONSTRAINT shrine_places_pkey PRIMARY KEY (id);


--
-- Name: shrine_places shrine_places_slug_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shrine_places
    ADD CONSTRAINT shrine_places_slug_key UNIQUE (slug);


--
-- Name: trip_buses trip_buses_id_trip_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_buses
    ADD CONSTRAINT trip_buses_id_trip_id_key UNIQUE (id, trip_id);


--
-- Name: trip_buses trip_buses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_buses
    ADD CONSTRAINT trip_buses_pkey PRIMARY KEY (id);


--
-- Name: trip_buses trip_buses_trip_id_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_buses
    ADD CONSTRAINT trip_buses_trip_id_name_key UNIQUE (trip_id, name);


--
-- Name: trip_group_location_requests trip_group_location_requests_group_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_group_location_requests
    ADD CONSTRAINT trip_group_location_requests_group_id_key UNIQUE (group_id);


--
-- Name: trip_group_location_requests trip_group_location_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_group_location_requests
    ADD CONSTRAINT trip_group_location_requests_pkey PRIMARY KEY (id);


--
-- Name: trip_group_members trip_group_members_participant_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_group_members
    ADD CONSTRAINT trip_group_members_participant_id_key UNIQUE (participant_id);


--
-- Name: trip_group_members trip_group_members_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_group_members
    ADD CONSTRAINT trip_group_members_pkey PRIMARY KEY (group_id, participant_id);


--
-- Name: trip_groups trip_groups_id_trip_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_groups
    ADD CONSTRAINT trip_groups_id_trip_id_key UNIQUE (id, trip_id);


--
-- Name: trip_groups trip_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_groups
    ADD CONSTRAINT trip_groups_pkey PRIMARY KEY (id);


--
-- Name: trip_groups trip_groups_trip_id_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_groups
    ADD CONSTRAINT trip_groups_trip_id_name_key UNIQUE (trip_id, name);


--
-- Name: trip_guidance_responses trip_guidance_responses_guidance_id_participant_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_guidance_responses
    ADD CONSTRAINT trip_guidance_responses_guidance_id_participant_id_key UNIQUE (guidance_id, participant_id);


--
-- Name: trip_guidance_responses trip_guidance_responses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_guidance_responses
    ADD CONSTRAINT trip_guidance_responses_pkey PRIMARY KEY (id);


--
-- Name: trip_guidance_updates trip_guidance_updates_id_trip_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_guidance_updates
    ADD CONSTRAINT trip_guidance_updates_id_trip_id_key UNIQUE (id, trip_id);


--
-- Name: trip_guidance_updates trip_guidance_updates_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_guidance_updates
    ADD CONSTRAINT trip_guidance_updates_pkey PRIMARY KEY (id);


--
-- Name: trip_navigation_destinations trip_navigation_destinations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_navigation_destinations
    ADD CONSTRAINT trip_navigation_destinations_pkey PRIMARY KEY (id);


--
-- Name: trip_navigation_state trip_navigation_state_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_navigation_state
    ADD CONSTRAINT trip_navigation_state_pkey PRIMARY KEY (id);


--
-- Name: trip_participants trip_participants_id_trip_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_participants
    ADD CONSTRAINT trip_participants_id_trip_id_key UNIQUE (id, trip_id);


--
-- Name: trip_participants trip_participants_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_participants
    ADD CONSTRAINT trip_participants_pkey PRIMARY KEY (id);


--
-- Name: trip_participants trip_participants_trip_id_participant_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_participants
    ADD CONSTRAINT trip_participants_trip_id_participant_code_key UNIQUE (trip_id, participant_code);


--
-- Name: trips trips_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trips
    ADD CONSTRAINT trips_pkey PRIMARY KEY (id);


--
-- Name: wake_up_call_recipients wake_up_call_recipients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wake_up_call_recipients
    ADD CONSTRAINT wake_up_call_recipients_pkey PRIMARY KEY (call_id, user_id);


--
-- Name: wake_up_calls wake_up_calls_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wake_up_calls
    ADD CONSTRAINT wake_up_calls_pkey PRIMARY KEY (id);


--
-- Name: wake_up_notification_attempts wake_up_notification_attempts_call_id_device_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wake_up_notification_attempts
    ADD CONSTRAINT wake_up_notification_attempts_call_id_device_id_key UNIQUE (call_id, device_id);


--
-- Name: wake_up_notification_attempts wake_up_notification_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wake_up_notification_attempts
    ADD CONSTRAINT wake_up_notification_attempts_pkey PRIMARY KEY (id);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_11_29 messages_2026_11_29_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages_2026_11_29
    ADD CONSTRAINT messages_2026_11_29_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_11_30 messages_2026_11_30_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages_2026_11_30
    ADD CONSTRAINT messages_2026_11_30_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_12_01 messages_2026_12_01_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages_2026_12_01
    ADD CONSTRAINT messages_2026_12_01_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_12_02 messages_2026_12_02_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages_2026_12_02
    ADD CONSTRAINT messages_2026_12_02_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_12_03 messages_2026_12_03_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages_2026_12_03
    ADD CONSTRAINT messages_2026_12_03_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages messages_payload_exclusive; Type: CHECK CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.messages
    ADD CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL))) NOT VALID;


--
-- Name: subscription pk_subscription; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.subscription
    ADD CONSTRAINT pk_subscription PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: buckets_analytics buckets_analytics_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_analytics
    ADD CONSTRAINT buckets_analytics_pkey PRIMARY KEY (id);


--
-- Name: buckets buckets_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets
    ADD CONSTRAINT buckets_pkey PRIMARY KEY (id);


--
-- Name: buckets_vectors buckets_vectors_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_vectors
    ADD CONSTRAINT buckets_vectors_pkey PRIMARY KEY (id);


--
-- Name: iceberg_namespaces iceberg_namespaces_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.iceberg_namespaces
    ADD CONSTRAINT iceberg_namespaces_pkey PRIMARY KEY (id);


--
-- Name: iceberg_tables iceberg_tables_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.iceberg_tables
    ADD CONSTRAINT iceberg_tables_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_name_key; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_name_key UNIQUE (name);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: objects objects_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT objects_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_pkey PRIMARY KEY (id);


--
-- Name: vector_indexes vector_indexes_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_pkey PRIMARY KEY (id);


--
-- Name: hooks hooks_pkey; Type: CONSTRAINT; Schema: supabase_functions; Owner: supabase_functions_admin
--

ALTER TABLE ONLY supabase_functions.hooks
    ADD CONSTRAINT hooks_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: supabase_functions; Owner: supabase_functions_admin
--

ALTER TABLE ONLY supabase_functions.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (version);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: supabase_migrations; Owner: postgres
--

ALTER TABLE ONLY supabase_migrations.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: seed_files seed_files_pkey; Type: CONSTRAINT; Schema: supabase_migrations; Owner: postgres
--

ALTER TABLE ONLY supabase_migrations.seed_files
    ADD CONSTRAINT seed_files_pkey PRIMARY KEY (path);


--
-- Name: extensions_tenant_external_id_index; Type: INDEX; Schema: _realtime; Owner: supabase_admin
--

CREATE INDEX extensions_tenant_external_id_index ON _realtime.extensions USING btree (tenant_external_id);


--
-- Name: extensions_tenant_external_id_type_index; Type: INDEX; Schema: _realtime; Owner: supabase_admin
--

CREATE UNIQUE INDEX extensions_tenant_external_id_type_index ON _realtime.extensions USING btree (tenant_external_id, type);


--
-- Name: feature_flags_name_index; Type: INDEX; Schema: _realtime; Owner: supabase_admin
--

CREATE UNIQUE INDEX feature_flags_name_index ON _realtime.feature_flags USING btree (name);


--
-- Name: tenants_external_id_index; Type: INDEX; Schema: _realtime; Owner: supabase_admin
--

CREATE UNIQUE INDEX tenants_external_id_index ON _realtime.tenants USING btree (external_id);


--
-- Name: audit_logs_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX audit_logs_instance_id_idx ON auth.audit_log_entries USING btree (instance_id);


--
-- Name: confirmation_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX confirmation_token_idx ON auth.users USING btree (confirmation_token) WHERE ((confirmation_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: custom_oauth_providers_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_created_at_idx ON auth.custom_oauth_providers USING btree (created_at);


--
-- Name: custom_oauth_providers_enabled_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_enabled_idx ON auth.custom_oauth_providers USING btree (enabled);


--
-- Name: custom_oauth_providers_identifier_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_identifier_idx ON auth.custom_oauth_providers USING btree (identifier);


--
-- Name: custom_oauth_providers_provider_type_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_provider_type_idx ON auth.custom_oauth_providers USING btree (provider_type);


--
-- Name: email_change_token_current_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_current_idx ON auth.users USING btree (email_change_token_current) WHERE ((email_change_token_current)::text !~ '^[0-9 ]*$'::text);


--
-- Name: email_change_token_new_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_new_idx ON auth.users USING btree (email_change_token_new) WHERE ((email_change_token_new)::text !~ '^[0-9 ]*$'::text);


--
-- Name: factor_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX factor_id_created_at_idx ON auth.mfa_factors USING btree (user_id, created_at);


--
-- Name: flow_state_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX flow_state_created_at_idx ON auth.flow_state USING btree (created_at DESC);


--
-- Name: identities_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_email_idx ON auth.identities USING btree (email text_pattern_ops);


--
-- Name: INDEX identities_email_idx; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.identities_email_idx IS 'Auth: Ensures indexed queries on the email column';


--
-- Name: identities_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_user_id_idx ON auth.identities USING btree (user_id);


--
-- Name: idx_auth_code; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_auth_code ON auth.flow_state USING btree (auth_code);


--
-- Name: idx_oauth_client_states_created_at; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_oauth_client_states_created_at ON auth.oauth_client_states USING btree (created_at);


--
-- Name: idx_user_id_auth_method; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_user_id_auth_method ON auth.flow_state USING btree (user_id, authentication_method);


--
-- Name: mfa_challenge_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_challenge_created_at_idx ON auth.mfa_challenges USING btree (created_at DESC);


--
-- Name: mfa_factors_user_friendly_name_unique; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX mfa_factors_user_friendly_name_unique ON auth.mfa_factors USING btree (friendly_name, user_id) WHERE (TRIM(BOTH FROM friendly_name) <> ''::text);


--
-- Name: mfa_factors_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_factors_user_id_idx ON auth.mfa_factors USING btree (user_id);


--
-- Name: oauth_auth_pending_exp_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_auth_pending_exp_idx ON auth.oauth_authorizations USING btree (expires_at) WHERE (status = 'pending'::auth.oauth_authorization_status);


--
-- Name: oauth_clients_deleted_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_clients_deleted_at_idx ON auth.oauth_clients USING btree (deleted_at);


--
-- Name: oauth_consents_active_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_client_idx ON auth.oauth_consents USING btree (client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_active_user_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_user_client_idx ON auth.oauth_consents USING btree (user_id, client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_user_order_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_user_order_idx ON auth.oauth_consents USING btree (user_id, granted_at DESC);


--
-- Name: one_time_tokens_relates_to_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_relates_to_hash_idx ON auth.one_time_tokens USING hash (relates_to);


--
-- Name: one_time_tokens_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_token_hash_hash_idx ON auth.one_time_tokens USING hash (token_hash);


--
-- Name: one_time_tokens_user_id_token_type_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX one_time_tokens_user_id_token_type_key ON auth.one_time_tokens USING btree (user_id, token_type);


--
-- Name: reauthentication_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX reauthentication_token_idx ON auth.users USING btree (reauthentication_token) WHERE ((reauthentication_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: recovery_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX recovery_token_idx ON auth.users USING btree (recovery_token) WHERE ((recovery_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: refresh_tokens_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_idx ON auth.refresh_tokens USING btree (instance_id);


--
-- Name: refresh_tokens_instance_id_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_user_id_idx ON auth.refresh_tokens USING btree (instance_id, user_id);


--
-- Name: refresh_tokens_parent_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_parent_idx ON auth.refresh_tokens USING btree (parent);


--
-- Name: refresh_tokens_session_id_revoked_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_session_id_revoked_idx ON auth.refresh_tokens USING btree (session_id, revoked);


--
-- Name: refresh_tokens_updated_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_updated_at_idx ON auth.refresh_tokens USING btree (updated_at DESC);


--
-- Name: saml_providers_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_providers_sso_provider_id_idx ON auth.saml_providers USING btree (sso_provider_id);


--
-- Name: saml_relay_states_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_created_at_idx ON auth.saml_relay_states USING btree (created_at DESC);


--
-- Name: saml_relay_states_for_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_for_email_idx ON auth.saml_relay_states USING btree (for_email);


--
-- Name: saml_relay_states_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_sso_provider_id_idx ON auth.saml_relay_states USING btree (sso_provider_id);


--
-- Name: sessions_not_after_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_not_after_idx ON auth.sessions USING btree (not_after DESC);


--
-- Name: sessions_oauth_client_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_oauth_client_id_idx ON auth.sessions USING btree (oauth_client_id);


--
-- Name: sessions_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_user_id_idx ON auth.sessions USING btree (user_id);


--
-- Name: sso_domains_domain_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_domains_domain_idx ON auth.sso_domains USING btree (lower(domain));


--
-- Name: sso_domains_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_domains_sso_provider_id_idx ON auth.sso_domains USING btree (sso_provider_id);


--
-- Name: sso_providers_resource_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_providers_resource_id_idx ON auth.sso_providers USING btree (lower(resource_id));


--
-- Name: sso_providers_resource_id_pattern_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_providers_resource_id_pattern_idx ON auth.sso_providers USING btree (resource_id text_pattern_ops);


--
-- Name: unique_phone_factor_per_user; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX unique_phone_factor_per_user ON auth.mfa_factors USING btree (user_id, phone);


--
-- Name: user_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX user_id_created_at_idx ON auth.sessions USING btree (user_id, created_at);


--
-- Name: users_email_partial_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX users_email_partial_key ON auth.users USING btree (email) WHERE (is_sso_user = false);


--
-- Name: INDEX users_email_partial_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.users_email_partial_key IS 'Auth: A partial unique index that applies only when is_sso_user is false';


--
-- Name: users_instance_id_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_email_idx ON auth.users USING btree (instance_id, lower((email)::text));


--
-- Name: users_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_idx ON auth.users USING btree (instance_id);


--
-- Name: users_is_anonymous_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_is_anonymous_idx ON auth.users USING btree (is_anonymous);


--
-- Name: webauthn_challenges_expires_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_challenges_expires_at_idx ON auth.webauthn_challenges USING btree (expires_at);


--
-- Name: webauthn_challenges_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_challenges_user_id_idx ON auth.webauthn_challenges USING btree (user_id);


--
-- Name: webauthn_credentials_credential_id_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX webauthn_credentials_credential_id_key ON auth.webauthn_credentials USING btree (credential_id);


--
-- Name: webauthn_credentials_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_credentials_user_id_idx ON auth.webauthn_credentials USING btree (user_id);


--
-- Name: account_families_name_unique_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX account_families_name_unique_idx ON public.account_families USING btree (lower(btrim(name)));


--
-- Name: admin_push_attempts_message_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX admin_push_attempts_message_idx ON public.admin_push_notification_attempts USING btree (message_id);


--
-- Name: anonymous_questions_round_state_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX anonymous_questions_round_state_idx ON public.anonymous_questions USING btree (round_id, is_checked, created_at);


--
-- Name: bus_boardings_one_open_per_trip_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX bus_boardings_one_open_per_trip_idx ON public.bus_boardings USING btree (trip_id) WHERE (closed_at IS NULL);


--
-- Name: bus_boardings_trip_history_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX bus_boardings_trip_history_idx ON public.bus_boardings USING btree (trip_id, opened_at DESC);


--
-- Name: bus_selection_push_attempts_trip_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX bus_selection_push_attempts_trip_idx ON public.bus_selection_push_attempts USING btree (trip_id);


--
-- Name: daily_program_one_live_item_push_job; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX daily_program_one_live_item_push_job ON public.daily_program_push_jobs USING btree (item_id) WHERE ((cancelled_at IS NULL) AND (item_id IS NOT NULL));


--
-- Name: daily_program_push_due_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX daily_program_push_due_idx ON public.daily_program_push_jobs USING btree (scheduled_at) WHERE (cancelled_at IS NULL);


--
-- Name: daily_program_push_pending_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX daily_program_push_pending_idx ON public.daily_program_push_attempts USING btree (job_id) WHERE (claimed_at IS NULL);


--
-- Name: emergency_duty_notifications_recipient_created_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX emergency_duty_notifications_recipient_created_idx ON public.emergency_duty_notifications USING btree (recipient_profile_id, created_at DESC);


--
-- Name: emergency_request_recipients_profile_created_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX emergency_request_recipients_profile_created_idx ON public.emergency_request_recipients USING btree (recipient_profile_id, created_at DESC);


--
-- Name: emergency_requests_requester_created_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX emergency_requests_requester_created_idx ON public.emergency_requests USING btree (requester_profile_id, created_at DESC);


--
-- Name: emergency_send_restrictions_current_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX emergency_send_restrictions_current_idx ON public.emergency_send_restrictions USING btree (profile_id) WHERE (revoked_at IS NULL);


--
-- Name: group_checks_one_active_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX group_checks_one_active_idx ON public.group_checks USING btree (((closed_at IS NULL))) WHERE (closed_at IS NULL);


--
-- Name: group_location_push_attempts_request_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX group_location_push_attempts_request_idx ON public.group_location_push_attempts USING btree (request_id);


--
-- Name: organization_groups_name_unique; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX organization_groups_name_unique ON public.organization_groups USING btree (name);


--
-- Name: profiles_family_id_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX profiles_family_id_idx ON public.profiles USING btree (family_id) WHERE (family_id IS NOT NULL);


--
-- Name: profiles_role_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX profiles_role_idx ON public.profiles USING btree (role);


--
-- Name: push_notification_devices_profile_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX push_notification_devices_profile_idx ON public.push_notification_devices USING btree (profile_id);


--
-- Name: question_round_push_attempts_round_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX question_round_push_attempts_round_idx ON public.question_round_push_attempts USING btree (round_id);


--
-- Name: question_rounds_one_active_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX question_rounds_one_active_idx ON public.question_rounds USING btree (((closed_at IS NULL))) WHERE (closed_at IS NULL);


--
-- Name: role_assignment_audit_target_created_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX role_assignment_audit_target_created_idx ON public.role_assignment_audit USING btree (target_user_id, created_at DESC);


--
-- Name: trip_buses_leader_once_per_trip_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX trip_buses_leader_once_per_trip_idx ON public.trip_buses USING btree (trip_id, leader_participant_id) WHERE (leader_participant_id IS NOT NULL);


--
-- Name: trip_group_location_requests_visibility_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX trip_group_location_requests_visibility_idx ON public.trip_group_location_requests USING btree (trip_id, status, location_expires_at);


--
-- Name: trip_group_members_group_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX trip_group_members_group_idx ON public.trip_group_members USING btree (group_id, participant_id);


--
-- Name: trip_guidance_history_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX trip_guidance_history_idx ON public.trip_guidance_updates USING btree (trip_id, published_at DESC);


--
-- Name: trip_guidance_one_open_per_trip_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX trip_guidance_one_open_per_trip_idx ON public.trip_guidance_updates USING btree (trip_id) WHERE (closed_at IS NULL);


--
-- Name: trip_guidance_responses_status_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX trip_guidance_responses_status_idx ON public.trip_guidance_responses USING btree (guidance_id, status, updated_at DESC);


--
-- Name: trip_navigation_destinations_active_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX trip_navigation_destinations_active_idx ON public.trip_navigation_destinations USING btree (sort_order, id) WHERE (archived_at IS NULL);


--
-- Name: trip_participants_assignment_family_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX trip_participants_assignment_family_idx ON public.trip_participants USING btree (trip_id, assignment_family_id, bus_id) WHERE (assignment_family_id IS NOT NULL);


--
-- Name: trip_participants_bus_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX trip_participants_bus_idx ON public.trip_participants USING btree (bus_id, participant_code) WHERE (bus_id IS NOT NULL);


--
-- Name: trip_participants_profile_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX trip_participants_profile_idx ON public.trip_participants USING btree (profile_id, trip_id) WHERE (profile_id IS NOT NULL);


--
-- Name: trips_one_active_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX trips_one_active_idx ON public.trips USING btree (((archived_at IS NULL))) WHERE (archived_at IS NULL);


--
-- Name: wake_up_call_recipients_user_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX wake_up_call_recipients_user_idx ON public.wake_up_call_recipients USING btree (user_id);


--
-- Name: wake_up_calls_due_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX wake_up_calls_due_idx ON public.wake_up_calls USING btree (scheduled_for) WHERE ((closed_at IS NULL) AND (activated_at IS NULL));


--
-- Name: ix_realtime_subscription_entity; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX ix_realtime_subscription_entity ON realtime.subscription USING btree (entity);


--
-- Name: messages_inserted_at_topic_index; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_inserted_at_topic_index ON ONLY realtime.messages USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_11_29_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_2026_11_29_inserted_at_topic_idx ON realtime.messages_2026_11_29 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_11_30_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_2026_11_30_inserted_at_topic_idx ON realtime.messages_2026_11_30 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_12_01_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_2026_12_01_inserted_at_topic_idx ON realtime.messages_2026_12_01 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_12_02_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_2026_12_02_inserted_at_topic_idx ON realtime.messages_2026_12_02 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_12_03_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_2026_12_03_inserted_at_topic_idx ON realtime.messages_2026_12_03 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: subscription_subscription_id_entity_filters_action_filter_selec; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE UNIQUE INDEX subscription_subscription_id_entity_filters_action_filter_selec ON realtime.subscription USING btree (subscription_id, entity, filters, action_filter, COALESCE(selected_columns, '{}'::text[]));


--
-- Name: bname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bname ON storage.buckets USING btree (name);


--
-- Name: bucketid_objname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bucketid_objname ON storage.objects USING btree (bucket_id, name);


--
-- Name: buckets_analytics_unique_name_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX buckets_analytics_unique_name_idx ON storage.buckets_analytics USING btree (name) WHERE (deleted_at IS NULL);


--
-- Name: idx_iceberg_namespaces_bucket_id; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX idx_iceberg_namespaces_bucket_id ON storage.iceberg_namespaces USING btree (catalog_id, name);


--
-- Name: idx_iceberg_tables_location; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX idx_iceberg_tables_location ON storage.iceberg_tables USING btree (location);


--
-- Name: idx_iceberg_tables_namespace_id; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX idx_iceberg_tables_namespace_id ON storage.iceberg_tables USING btree (catalog_id, namespace_id, name);


--
-- Name: idx_multipart_uploads_list; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_multipart_uploads_list ON storage.s3_multipart_uploads USING btree (bucket_id, key, created_at);


--
-- Name: idx_objects_bucket_id_name; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name ON storage.objects USING btree (bucket_id, name COLLATE "C");


--
-- Name: idx_objects_bucket_id_name_lower; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name_lower ON storage.objects USING btree (bucket_id, lower(name) COLLATE "C");


--
-- Name: name_prefix_search; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX name_prefix_search ON storage.objects USING btree (name text_pattern_ops);


--
-- Name: vector_indexes_name_bucket_id_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX vector_indexes_name_bucket_id_idx ON storage.vector_indexes USING btree (name, bucket_id);


--
-- Name: supabase_functions_hooks_h_table_id_h_name_idx; Type: INDEX; Schema: supabase_functions; Owner: supabase_functions_admin
--

CREATE INDEX supabase_functions_hooks_h_table_id_h_name_idx ON supabase_functions.hooks USING btree (hook_table_id, hook_name);


--
-- Name: supabase_functions_hooks_request_id_idx; Type: INDEX; Schema: supabase_functions; Owner: supabase_functions_admin
--

CREATE INDEX supabase_functions_hooks_request_id_idx ON supabase_functions.hooks USING btree (request_id);


--
-- Name: messages_2026_11_29_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_11_29_inserted_at_topic_idx;


--
-- Name: messages_2026_11_29_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_11_29_pkey;


--
-- Name: messages_2026_11_30_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_11_30_inserted_at_topic_idx;


--
-- Name: messages_2026_11_30_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_11_30_pkey;


--
-- Name: messages_2026_12_01_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_12_01_inserted_at_topic_idx;


--
-- Name: messages_2026_12_01_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_12_01_pkey;


--
-- Name: messages_2026_12_02_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_12_02_inserted_at_topic_idx;


--
-- Name: messages_2026_12_02_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_12_02_pkey;


--
-- Name: messages_2026_12_03_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_12_03_inserted_at_topic_idx;


--
-- Name: messages_2026_12_03_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_12_03_pkey;


--
-- Name: users create_profile_after_auth_signup; Type: TRIGGER; Schema: auth; Owner: supabase_auth_admin
--

CREATE TRIGGER create_profile_after_auth_signup AFTER INSERT ON auth.users FOR EACH ROW EXECUTE FUNCTION public.handle_new_auth_user();


--
-- Name: users enforce_registration_enabled; Type: TRIGGER; Schema: auth; Owner: supabase_auth_admin
--

CREATE TRIGGER enforce_registration_enabled BEFORE INSERT ON auth.users FOR EACH ROW EXECUTE FUNCTION public.enforce_registration_enabled();


--
-- Name: users protect_auth_user_account_deletion; Type: TRIGGER; Schema: auth; Owner: supabase_auth_admin
--

CREATE TRIGGER protect_auth_user_account_deletion BEFORE DELETE ON auth.users FOR EACH ROW EXECUTE FUNCTION public.protect_account_deletion();


--
-- Name: trip_navigation_destinations bump_trip_navigation_revision; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bump_trip_navigation_revision AFTER INSERT OR DELETE OR UPDATE ON public.trip_navigation_destinations FOR EACH STATEMENT EXECUTE FUNCTION public.bump_trip_navigation_revision();


--
-- Name: daily_program_items cancel_daily_program_item_push; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER cancel_daily_program_item_push BEFORE DELETE ON public.daily_program_items FOR EACH ROW EXECUTE FUNCTION public.queue_daily_program_item_push();


--
-- Name: profiles capture_birth_date_before_profile_insert; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER capture_birth_date_before_profile_insert BEFORE INSERT ON public.profiles FOR EACH ROW EXECUTE FUNCTION public.capture_registration_birth_date();


--
-- Name: profiles capture_family_members_before_profile_insert; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER capture_family_members_before_profile_insert BEFORE INSERT ON public.profiles FOR EACH ROW EXECUTE FUNCTION public.capture_registration_family_members();


--
-- Name: profiles clear_emergency_duty_after_role_change; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER clear_emergency_duty_after_role_change AFTER UPDATE OF role ON public.profiles FOR EACH ROW EXECUTE FUNCTION public.clear_emergency_duty_after_role_change();


--
-- Name: religious_contents clear_reader_layout_on_body_change; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER clear_reader_layout_on_body_change BEFORE UPDATE OF body, translation_language ON public.religious_contents FOR EACH ROW EXECUTE FUNCTION public.clear_reader_layout_on_body_change();


--
-- Name: emergency_requests enforce_emergency_send_restriction; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER enforce_emergency_send_restriction BEFORE INSERT ON public.emergency_requests FOR EACH ROW EXECUTE FUNCTION public.enforce_emergency_send_restriction();


--
-- Name: organization_groups organization_groups_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER organization_groups_updated_at BEFORE UPDATE ON public.organization_groups FOR EACH ROW EXECUTE FUNCTION public.set_bus_management_updated_at();


--
-- Name: trips prepare_bus_selection_notification; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER prepare_bus_selection_notification AFTER UPDATE OF bus_selection_started_at ON public.trips FOR EACH ROW EXECUTE FUNCTION public.prepare_bus_selection_notification();


--
-- Name: group_checks prepare_group_check_notification; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER prepare_group_check_notification AFTER INSERT ON public.group_checks FOR EACH ROW WHEN ((new.closed_at IS NULL)) EXECUTE FUNCTION public.prepare_group_check_notification();


--
-- Name: organization_group_location_requests prepare_group_location_notification; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER prepare_group_location_notification AFTER INSERT ON public.organization_group_location_requests FOR EACH ROW EXECUTE FUNCTION public.prepare_group_location_notification();


--
-- Name: daily_program_items queue_daily_program_item_push; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER queue_daily_program_item_push AFTER INSERT OR UPDATE OF push_scheduled_at ON public.daily_program_items FOR EACH ROW EXECUTE FUNCTION public.queue_daily_program_item_push();


--
-- Name: religious_contents reader_catalog_delete; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER reader_catalog_delete AFTER DELETE ON public.religious_contents FOR EACH ROW WHEN (old.is_published) EXECUTE FUNCTION public.bump_reader_catalog_version();


--
-- Name: religious_contents reader_catalog_insert; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER reader_catalog_insert AFTER INSERT ON public.religious_contents FOR EACH ROW WHEN (new.is_published) EXECUTE FUNCTION public.bump_reader_catalog_version();


--
-- Name: religious_contents reader_catalog_truncate; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER reader_catalog_truncate AFTER TRUNCATE ON public.religious_contents FOR EACH STATEMENT EXECUTE FUNCTION public.bump_reader_catalog_version();


--
-- Name: religious_contents reader_catalog_update; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER reader_catalog_update AFTER UPDATE ON public.religious_contents FOR EACH ROW WHEN ((old.is_published OR new.is_published)) EXECUTE FUNCTION public.bump_reader_catalog_version();


--
-- Name: profiles remove_profile_active_emergencies; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER remove_profile_active_emergencies BEFORE DELETE ON public.profiles FOR EACH ROW EXECUTE FUNCTION public.remove_profile_active_emergencies();


--
-- Name: emergency_requests require_emergency_location_label; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER require_emergency_location_label BEFORE INSERT ON public.emergency_requests FOR EACH ROW EXECUTE FUNCTION public.require_emergency_location_label();


--
-- Name: trip_participants reset_presence_on_bus_change; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER reset_presence_on_bus_change BEFORE UPDATE OF bus_id ON public.trip_participants FOR EACH ROW EXECUTE FUNCTION public.reset_presence_on_bus_change();


--
-- Name: account_families set_account_families_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_account_families_updated_at BEFORE UPDATE ON public.account_families FOR EACH ROW EXECUTE FUNCTION public.set_profile_updated_at();


--
-- Name: bus_boarding_responses set_bus_boarding_responses_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_bus_boarding_responses_updated_at BEFORE UPDATE ON public.bus_boarding_responses FOR EACH ROW EXECUTE FUNCTION public.set_bus_management_updated_at();


--
-- Name: daily_programs set_daily_programs_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_daily_programs_updated_at BEFORE UPDATE ON public.daily_programs FOR EACH ROW EXECUTE FUNCTION public.set_trip_guidance_updated_at();


--
-- Name: group_check_responses set_group_check_responses_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_group_check_responses_updated_at BEFORE UPDATE ON public.group_check_responses FOR EACH ROW EXECUTE FUNCTION public.set_group_check_response_updated_at();


--
-- Name: profiles set_profiles_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_profiles_updated_at BEFORE UPDATE ON public.profiles FOR EACH ROW EXECUTE FUNCTION public.set_profile_updated_at();


--
-- Name: push_notification_devices set_push_notification_devices_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_push_notification_devices_updated_at BEFORE UPDATE ON public.push_notification_devices FOR EACH ROW EXECUTE FUNCTION public.set_bus_management_updated_at();


--
-- Name: religious_contents set_religious_contents_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_religious_contents_updated_at BEFORE UPDATE ON public.religious_contents FOR EACH ROW EXECUTE FUNCTION public.set_profile_updated_at();


--
-- Name: trip_groups set_trip_groups_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_trip_groups_updated_at BEFORE UPDATE ON public.trip_groups FOR EACH ROW EXECUTE FUNCTION public.set_bus_management_updated_at();


--
-- Name: trip_guidance_responses set_trip_guidance_responses_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_trip_guidance_responses_updated_at BEFORE UPDATE ON public.trip_guidance_responses FOR EACH ROW EXECUTE FUNCTION public.set_trip_guidance_updated_at();


--
-- Name: trip_guidance_updates set_trip_guidance_updates_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_trip_guidance_updates_updated_at BEFORE UPDATE ON public.trip_guidance_updates FOR EACH ROW EXECUTE FUNCTION public.set_trip_guidance_updated_at();


--
-- Name: trip_navigation_destinations set_trip_navigation_destinations_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_trip_navigation_destinations_updated_at BEFORE UPDATE ON public.trip_navigation_destinations FOR EACH ROW EXECUTE FUNCTION public.set_trip_guidance_updated_at();


--
-- Name: trip_participants set_trip_participants_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER set_trip_participants_updated_at BEFORE UPDATE ON public.trip_participants FOR EACH ROW EXECUTE FUNCTION public.set_bus_management_updated_at();


--
-- Name: daily_programs sync_daily_program_items; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER sync_daily_program_items AFTER INSERT OR UPDATE OF details ON public.daily_programs FOR EACH ROW EXECUTE FUNCTION public.sync_daily_program_items();


--
-- Name: profiles sync_profile_names; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER sync_profile_names BEFORE INSERT OR UPDATE OF name, surname, display_name ON public.profiles FOR EACH ROW EXECUTE FUNCTION public.sync_profile_names();


--
-- Name: daily_program_items validate_daily_program_item_push_schedule; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER validate_daily_program_item_push_schedule BEFORE INSERT OR UPDATE OF push_scheduled_at ON public.daily_program_items FOR EACH ROW EXECUTE FUNCTION public.validate_daily_program_item_push_schedule();


--
-- Name: subscription tr_check_filters; Type: TRIGGER; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TRIGGER tr_check_filters BEFORE INSERT OR UPDATE ON realtime.subscription FOR EACH ROW EXECUTE FUNCTION realtime.subscription_check_filters();


--
-- Name: buckets enforce_bucket_name_length_trigger; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER enforce_bucket_name_length_trigger BEFORE INSERT OR UPDATE OF name ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_bucket_name_length();


--
-- Name: buckets protect_buckets_delete; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_buckets_delete BEFORE DELETE ON storage.buckets FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects protect_objects_delete; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_objects_delete BEFORE DELETE ON storage.objects FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects update_objects_updated_at; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER update_objects_updated_at BEFORE UPDATE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.update_updated_at_column();


--
-- Name: extensions extensions_tenant_external_id_fkey; Type: FK CONSTRAINT; Schema: _realtime; Owner: supabase_admin
--

ALTER TABLE ONLY _realtime.extensions
    ADD CONSTRAINT extensions_tenant_external_id_fkey FOREIGN KEY (tenant_external_id) REFERENCES _realtime.tenants(external_id) ON DELETE CASCADE;


--
-- Name: identities identities_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: mfa_challenges mfa_challenges_auth_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_auth_factor_id_fkey FOREIGN KEY (factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- Name: mfa_factors mfa_factors_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: one_time_tokens one_time_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: refresh_tokens refresh_tokens_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: saml_providers saml_providers_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_flow_state_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_flow_state_id_fkey FOREIGN KEY (flow_state_id) REFERENCES auth.flow_state(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_oauth_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_oauth_client_id_fkey FOREIGN KEY (oauth_client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: sso_domains sso_domains_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: webauthn_challenges webauthn_challenges_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: webauthn_credentials webauthn_credentials_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: account_families account_families_created_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.account_families
    ADD CONSTRAINT account_families_created_by_profile_id_fkey FOREIGN KEY (created_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: admin_push_messages admin_push_messages_created_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin_push_messages
    ADD CONSTRAINT admin_push_messages_created_by_profile_id_fkey FOREIGN KEY (created_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: admin_push_notification_attempts admin_push_notification_attempts_device_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin_push_notification_attempts
    ADD CONSTRAINT admin_push_notification_attempts_device_id_fkey FOREIGN KEY (device_id) REFERENCES public.push_notification_devices(id) ON DELETE SET NULL;


--
-- Name: admin_push_notification_attempts admin_push_notification_attempts_message_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin_push_notification_attempts
    ADD CONSTRAINT admin_push_notification_attempts_message_id_fkey FOREIGN KEY (message_id) REFERENCES public.admin_push_messages(id) ON DELETE CASCADE;


--
-- Name: admin_push_notification_attempts admin_push_notification_attempts_recipient_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin_push_notification_attempts
    ADD CONSTRAINT admin_push_notification_attempts_recipient_profile_id_fkey FOREIGN KEY (recipient_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: anonymous_questions anonymous_questions_round_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.anonymous_questions
    ADD CONSTRAINT anonymous_questions_round_id_fkey FOREIGN KEY (round_id) REFERENCES public.question_rounds(id) ON DELETE CASCADE;


--
-- Name: bus_boarding_escalations bus_boarding_escalations_boarding_matches_trip; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boarding_escalations
    ADD CONSTRAINT bus_boarding_escalations_boarding_matches_trip FOREIGN KEY (boarding_id, trip_id) REFERENCES public.bus_boardings(id, trip_id) ON DELETE CASCADE;


--
-- Name: bus_boarding_escalations bus_boarding_escalations_escalated_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boarding_escalations
    ADD CONSTRAINT bus_boarding_escalations_escalated_by_profile_id_fkey FOREIGN KEY (escalated_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: bus_boarding_escalations bus_boarding_escalations_participant_matches_trip; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boarding_escalations
    ADD CONSTRAINT bus_boarding_escalations_participant_matches_trip FOREIGN KEY (participant_id, trip_id) REFERENCES public.trip_participants(id, trip_id) ON DELETE CASCADE;


--
-- Name: bus_boarding_responses bus_boarding_responses_boarding_matches_trip; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boarding_responses
    ADD CONSTRAINT bus_boarding_responses_boarding_matches_trip FOREIGN KEY (boarding_id, trip_id) REFERENCES public.bus_boardings(id, trip_id) ON DELETE CASCADE;


--
-- Name: bus_boarding_responses bus_boarding_responses_participant_matches_trip; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boarding_responses
    ADD CONSTRAINT bus_boarding_responses_participant_matches_trip FOREIGN KEY (participant_id, trip_id) REFERENCES public.trip_participants(id, trip_id) ON DELETE CASCADE;


--
-- Name: bus_boarding_responses bus_boarding_responses_updated_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boarding_responses
    ADD CONSTRAINT bus_boarding_responses_updated_by_profile_id_fkey FOREIGN KEY (updated_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: bus_boardings bus_boardings_created_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boardings
    ADD CONSTRAINT bus_boardings_created_by_profile_id_fkey FOREIGN KEY (created_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: bus_boardings bus_boardings_trip_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_boardings
    ADD CONSTRAINT bus_boardings_trip_id_fkey FOREIGN KEY (trip_id) REFERENCES public.trips(id) ON DELETE CASCADE;


--
-- Name: bus_selection_notifications bus_selection_notifications_trip_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_selection_notifications
    ADD CONSTRAINT bus_selection_notifications_trip_id_fkey FOREIGN KEY (trip_id) REFERENCES public.trips(id) ON DELETE CASCADE;


--
-- Name: bus_selection_push_attempts bus_selection_push_attempts_device_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_selection_push_attempts
    ADD CONSTRAINT bus_selection_push_attempts_device_id_fkey FOREIGN KEY (device_id) REFERENCES public.push_notification_devices(id) ON DELETE SET NULL;


--
-- Name: bus_selection_push_attempts bus_selection_push_attempts_recipient_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_selection_push_attempts
    ADD CONSTRAINT bus_selection_push_attempts_recipient_profile_id_fkey FOREIGN KEY (recipient_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: bus_selection_push_attempts bus_selection_push_attempts_trip_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bus_selection_push_attempts
    ADD CONSTRAINT bus_selection_push_attempts_trip_id_fkey FOREIGN KEY (trip_id) REFERENCES public.bus_selection_notifications(trip_id) ON DELETE CASCADE;


--
-- Name: daily_program_items daily_program_items_program_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_program_items
    ADD CONSTRAINT daily_program_items_program_id_fkey FOREIGN KEY (program_id) REFERENCES public.daily_programs(id) ON DELETE CASCADE;


--
-- Name: daily_program_push_attempts daily_program_push_attempts_device_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_program_push_attempts
    ADD CONSTRAINT daily_program_push_attempts_device_id_fkey FOREIGN KEY (device_id) REFERENCES public.push_notification_devices(id) ON DELETE SET NULL;


--
-- Name: daily_program_push_attempts daily_program_push_attempts_job_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_program_push_attempts
    ADD CONSTRAINT daily_program_push_attempts_job_id_fkey FOREIGN KEY (job_id) REFERENCES public.daily_program_push_jobs(id) ON DELETE CASCADE;


--
-- Name: daily_program_push_attempts daily_program_push_attempts_recipient_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_program_push_attempts
    ADD CONSTRAINT daily_program_push_attempts_recipient_profile_id_fkey FOREIGN KEY (recipient_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: daily_program_push_jobs daily_program_push_jobs_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_program_push_jobs
    ADD CONSTRAINT daily_program_push_jobs_item_id_fkey FOREIGN KEY (item_id) REFERENCES public.daily_program_items(id) ON DELETE SET NULL;


--
-- Name: daily_program_push_jobs daily_program_push_jobs_program_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_program_push_jobs
    ADD CONSTRAINT daily_program_push_jobs_program_id_fkey FOREIGN KEY (program_id) REFERENCES public.daily_programs(id) ON DELETE CASCADE;


--
-- Name: emergency_duty_notification_attempts emergency_duty_notification_attempts_notification_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_duty_notification_attempts
    ADD CONSTRAINT emergency_duty_notification_attempts_notification_id_fkey FOREIGN KEY (notification_id) REFERENCES public.emergency_duty_notifications(id) ON DELETE CASCADE;


--
-- Name: emergency_duty_notification_attempts emergency_duty_notification_attempts_push_device_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_duty_notification_attempts
    ADD CONSTRAINT emergency_duty_notification_attempts_push_device_id_fkey FOREIGN KEY (push_device_id) REFERENCES public.push_notification_devices(id) ON DELETE CASCADE;


--
-- Name: emergency_duty_notifications emergency_duty_notifications_assigned_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_duty_notifications
    ADD CONSTRAINT emergency_duty_notifications_assigned_by_profile_id_fkey FOREIGN KEY (assigned_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: emergency_duty_notifications emergency_duty_notifications_recipient_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_duty_notifications
    ADD CONSTRAINT emergency_duty_notifications_recipient_profile_id_fkey FOREIGN KEY (recipient_profile_id) REFERENCES public.profiles(id) ON DELETE CASCADE;


--
-- Name: emergency_notification_attempts emergency_notification_attemp_request_id_recipient_profile_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_notification_attempts
    ADD CONSTRAINT emergency_notification_attemp_request_id_recipient_profile_fkey FOREIGN KEY (request_id, recipient_profile_id) REFERENCES public.emergency_request_recipients(request_id, recipient_profile_id) ON DELETE CASCADE;


--
-- Name: emergency_notification_attempts emergency_notification_attempts_push_device_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_notification_attempts
    ADD CONSTRAINT emergency_notification_attempts_push_device_id_fkey FOREIGN KEY (push_device_id) REFERENCES public.push_notification_devices(id) ON DELETE CASCADE;


--
-- Name: emergency_request_recipients emergency_request_recipients_recipient_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_request_recipients
    ADD CONSTRAINT emergency_request_recipients_recipient_profile_id_fkey FOREIGN KEY (recipient_profile_id) REFERENCES public.profiles(id) ON DELETE CASCADE;


--
-- Name: emergency_request_recipients emergency_request_recipients_request_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_request_recipients
    ADD CONSTRAINT emergency_request_recipients_request_id_fkey FOREIGN KEY (request_id) REFERENCES public.emergency_requests(id) ON DELETE CASCADE;


--
-- Name: emergency_requests emergency_requests_completed_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_requests
    ADD CONSTRAINT emergency_requests_completed_by_profile_id_fkey FOREIGN KEY (completed_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: emergency_requests emergency_requests_requester_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_requests
    ADD CONSTRAINT emergency_requests_requester_profile_id_fkey FOREIGN KEY (requester_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: emergency_send_restrictions emergency_send_restrictions_created_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_send_restrictions
    ADD CONSTRAINT emergency_send_restrictions_created_by_profile_id_fkey FOREIGN KEY (created_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: emergency_send_restrictions emergency_send_restrictions_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_send_restrictions
    ADD CONSTRAINT emergency_send_restrictions_profile_id_fkey FOREIGN KEY (profile_id) REFERENCES public.profiles(id) ON DELETE CASCADE;


--
-- Name: emergency_send_restrictions emergency_send_restrictions_revoked_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_send_restrictions
    ADD CONSTRAINT emergency_send_restrictions_revoked_by_profile_id_fkey FOREIGN KEY (revoked_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: emergency_team_duties emergency_team_duties_assigned_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_team_duties
    ADD CONSTRAINT emergency_team_duties_assigned_by_profile_id_fkey FOREIGN KEY (assigned_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: emergency_team_duties emergency_team_duties_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.emergency_team_duties
    ADD CONSTRAINT emergency_team_duties_profile_id_fkey FOREIGN KEY (profile_id) REFERENCES public.profiles(id) ON DELETE CASCADE;


--
-- Name: general_alarm_notification_attempts general_alarm_notification_attempts_boarding_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.general_alarm_notification_attempts
    ADD CONSTRAINT general_alarm_notification_attempts_boarding_id_fkey FOREIGN KEY (boarding_id) REFERENCES public.bus_boardings(id) ON DELETE CASCADE;


--
-- Name: general_alarm_notification_attempts general_alarm_notification_attempts_participant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.general_alarm_notification_attempts
    ADD CONSTRAINT general_alarm_notification_attempts_participant_id_fkey FOREIGN KEY (participant_id) REFERENCES public.trip_participants(id) ON DELETE CASCADE;


--
-- Name: general_alarm_notification_attempts general_alarm_notification_attempts_push_device_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.general_alarm_notification_attempts
    ADD CONSTRAINT general_alarm_notification_attempts_push_device_id_fkey FOREIGN KEY (push_device_id) REFERENCES public.push_notification_devices(id) ON DELETE CASCADE;


--
-- Name: group_check_push_attempts group_check_push_attempts_check_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_check_push_attempts
    ADD CONSTRAINT group_check_push_attempts_check_id_fkey FOREIGN KEY (check_id) REFERENCES public.group_checks(id) ON DELETE CASCADE;


--
-- Name: group_check_push_attempts group_check_push_attempts_device_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_check_push_attempts
    ADD CONSTRAINT group_check_push_attempts_device_id_fkey FOREIGN KEY (device_id) REFERENCES public.push_notification_devices(id) ON DELETE SET NULL;


--
-- Name: group_check_push_attempts group_check_push_attempts_recipient_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_check_push_attempts
    ADD CONSTRAINT group_check_push_attempts_recipient_profile_id_fkey FOREIGN KEY (recipient_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: group_check_responses group_check_responses_check_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_check_responses
    ADD CONSTRAINT group_check_responses_check_id_fkey FOREIGN KEY (check_id) REFERENCES public.group_checks(id) ON DELETE CASCADE;


--
-- Name: group_check_responses group_check_responses_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_check_responses
    ADD CONSTRAINT group_check_responses_profile_id_fkey FOREIGN KEY (profile_id) REFERENCES public.profiles(id) ON DELETE CASCADE;


--
-- Name: group_checks group_checks_created_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_checks
    ADD CONSTRAINT group_checks_created_by_profile_id_fkey FOREIGN KEY (created_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: group_location_push_attempts group_location_push_attempts_device_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_location_push_attempts
    ADD CONSTRAINT group_location_push_attempts_device_id_fkey FOREIGN KEY (device_id) REFERENCES public.push_notification_devices(id) ON DELETE SET NULL;


--
-- Name: group_location_push_attempts group_location_push_attempts_recipient_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_location_push_attempts
    ADD CONSTRAINT group_location_push_attempts_recipient_profile_id_fkey FOREIGN KEY (recipient_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: group_location_push_attempts group_location_push_attempts_request_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_location_push_attempts
    ADD CONSTRAINT group_location_push_attempts_request_id_fkey FOREIGN KEY (request_id) REFERENCES public.organization_group_location_requests(id) ON DELETE CASCADE;


--
-- Name: organization_group_location_requests organization_group_location_reques_group_id_leader_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organization_group_location_requests
    ADD CONSTRAINT organization_group_location_reques_group_id_leader_user_id_fkey FOREIGN KEY (group_id, leader_user_id) REFERENCES public.organization_group_members(group_id, user_id) ON DELETE CASCADE;


--
-- Name: organization_group_members organization_group_members_group_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organization_group_members
    ADD CONSTRAINT organization_group_members_group_id_fkey FOREIGN KEY (group_id) REFERENCES public.organization_groups(id) ON DELETE CASCADE;


--
-- Name: organization_group_members organization_group_members_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organization_group_members
    ADD CONSTRAINT organization_group_members_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.profiles(user_id) ON DELETE CASCADE;


--
-- Name: profiles profiles_family_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_family_id_fkey FOREIGN KEY (family_id) REFERENCES public.account_families(id) ON DELETE SET NULL;


--
-- Name: profiles profiles_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: push_notification_devices push_notification_devices_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.push_notification_devices
    ADD CONSTRAINT push_notification_devices_profile_id_fkey FOREIGN KEY (profile_id) REFERENCES public.profiles(id) ON DELETE CASCADE;


--
-- Name: question_round_push_attempts question_round_push_attempts_device_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.question_round_push_attempts
    ADD CONSTRAINT question_round_push_attempts_device_id_fkey FOREIGN KEY (device_id) REFERENCES public.push_notification_devices(id) ON DELETE SET NULL;


--
-- Name: question_round_push_attempts question_round_push_attempts_recipient_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.question_round_push_attempts
    ADD CONSTRAINT question_round_push_attempts_recipient_profile_id_fkey FOREIGN KEY (recipient_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: question_round_push_attempts question_round_push_attempts_round_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.question_round_push_attempts
    ADD CONSTRAINT question_round_push_attempts_round_id_fkey FOREIGN KEY (round_id) REFERENCES public.question_rounds(id) ON DELETE CASCADE;


--
-- Name: question_submission_limits question_submission_limits_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.question_submission_limits
    ADD CONSTRAINT question_submission_limits_profile_id_fkey FOREIGN KEY (profile_id) REFERENCES public.profiles(id) ON DELETE CASCADE;


--
-- Name: question_submission_limits question_submission_limits_round_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.question_submission_limits
    ADD CONSTRAINT question_submission_limits_round_id_fkey FOREIGN KEY (round_id) REFERENCES public.question_rounds(id) ON DELETE CASCADE;


--
-- Name: religious_content_imports religious_content_imports_content_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.religious_content_imports
    ADD CONSTRAINT religious_content_imports_content_id_fkey FOREIGN KEY (content_id) REFERENCES public.religious_contents(id) ON DELETE CASCADE;


--
-- Name: role_assignment_audit role_assignment_audit_changed_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_assignment_audit
    ADD CONSTRAINT role_assignment_audit_changed_by_profile_id_fkey FOREIGN KEY (changed_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: trip_buses trip_buses_leader_matches_trip; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_buses
    ADD CONSTRAINT trip_buses_leader_matches_trip FOREIGN KEY (leader_participant_id, trip_id) REFERENCES public.trip_participants(id, trip_id) ON DELETE SET NULL (leader_participant_id);


--
-- Name: trip_buses trip_buses_trip_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_buses
    ADD CONSTRAINT trip_buses_trip_id_fkey FOREIGN KEY (trip_id) REFERENCES public.trips(id) ON DELETE CASCADE;


--
-- Name: daily_programs trip_daily_programs_published_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.daily_programs
    ADD CONSTRAINT trip_daily_programs_published_by_profile_id_fkey FOREIGN KEY (published_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: trip_group_location_requests trip_group_location_requests_group_matches_trip; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_group_location_requests
    ADD CONSTRAINT trip_group_location_requests_group_matches_trip FOREIGN KEY (group_id, trip_id) REFERENCES public.trip_groups(id, trip_id) ON DELETE CASCADE;


--
-- Name: trip_group_location_requests trip_group_location_requests_requested_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_group_location_requests
    ADD CONSTRAINT trip_group_location_requests_requested_by_profile_id_fkey FOREIGN KEY (requested_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: trip_group_members trip_group_members_group_matches_trip; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_group_members
    ADD CONSTRAINT trip_group_members_group_matches_trip FOREIGN KEY (group_id, trip_id) REFERENCES public.trip_groups(id, trip_id) ON DELETE CASCADE;


--
-- Name: trip_group_members trip_group_members_participant_matches_trip; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_group_members
    ADD CONSTRAINT trip_group_members_participant_matches_trip FOREIGN KEY (participant_id, trip_id) REFERENCES public.trip_participants(id, trip_id) ON DELETE CASCADE;


--
-- Name: trip_groups trip_groups_created_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_groups
    ADD CONSTRAINT trip_groups_created_by_profile_id_fkey FOREIGN KEY (created_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: trip_groups trip_groups_leader_matches_trip; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_groups
    ADD CONSTRAINT trip_groups_leader_matches_trip FOREIGN KEY (leader_participant_id, trip_id) REFERENCES public.trip_participants(id, trip_id) ON DELETE RESTRICT;


--
-- Name: trip_groups trip_groups_trip_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_groups
    ADD CONSTRAINT trip_groups_trip_id_fkey FOREIGN KEY (trip_id) REFERENCES public.trips(id) ON DELETE CASCADE;


--
-- Name: trip_guidance_responses trip_guidance_responses_acknowledged_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_guidance_responses
    ADD CONSTRAINT trip_guidance_responses_acknowledged_by_profile_id_fkey FOREIGN KEY (acknowledged_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: trip_guidance_responses trip_guidance_responses_guidance_matches_trip; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_guidance_responses
    ADD CONSTRAINT trip_guidance_responses_guidance_matches_trip FOREIGN KEY (guidance_id, trip_id) REFERENCES public.trip_guidance_updates(id, trip_id) ON DELETE CASCADE;


--
-- Name: trip_guidance_responses trip_guidance_responses_participant_matches_trip; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_guidance_responses
    ADD CONSTRAINT trip_guidance_responses_participant_matches_trip FOREIGN KEY (participant_id, trip_id) REFERENCES public.trip_participants(id, trip_id) ON DELETE CASCADE;


--
-- Name: trip_guidance_updates trip_guidance_updates_published_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_guidance_updates
    ADD CONSTRAINT trip_guidance_updates_published_by_profile_id_fkey FOREIGN KEY (published_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: trip_guidance_updates trip_guidance_updates_trip_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_guidance_updates
    ADD CONSTRAINT trip_guidance_updates_trip_id_fkey FOREIGN KEY (trip_id) REFERENCES public.trips(id) ON DELETE CASCADE;


--
-- Name: trip_navigation_destinations trip_navigation_destinations_created_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_navigation_destinations
    ADD CONSTRAINT trip_navigation_destinations_created_by_profile_id_fkey FOREIGN KEY (created_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: trip_navigation_destinations trip_navigation_destinations_trip_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_navigation_destinations
    ADD CONSTRAINT trip_navigation_destinations_trip_id_fkey FOREIGN KEY (trip_id) REFERENCES public.trips(id) ON DELETE SET NULL;


--
-- Name: trip_participants trip_participants_assignment_family_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_participants
    ADD CONSTRAINT trip_participants_assignment_family_id_fkey FOREIGN KEY (assignment_family_id) REFERENCES public.account_families(id) ON DELETE SET NULL;


--
-- Name: trip_participants trip_participants_bus_matches_trip; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_participants
    ADD CONSTRAINT trip_participants_bus_matches_trip FOREIGN KEY (bus_id, trip_id) REFERENCES public.trip_buses(id, trip_id) ON DELETE SET NULL (bus_id);


--
-- Name: trip_participants trip_participants_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_participants
    ADD CONSTRAINT trip_participants_profile_id_fkey FOREIGN KEY (profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: trip_participants trip_participants_trip_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trip_participants
    ADD CONSTRAINT trip_participants_trip_id_fkey FOREIGN KEY (trip_id) REFERENCES public.trips(id) ON DELETE CASCADE;


--
-- Name: trips trips_created_by_profile_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trips
    ADD CONSTRAINT trips_created_by_profile_id_fkey FOREIGN KEY (created_by_profile_id) REFERENCES public.profiles(id) ON DELETE SET NULL;


--
-- Name: wake_up_call_recipients wake_up_call_recipients_call_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wake_up_call_recipients
    ADD CONSTRAINT wake_up_call_recipients_call_id_fkey FOREIGN KEY (call_id) REFERENCES public.wake_up_calls(id) ON DELETE CASCADE;


--
-- Name: wake_up_call_recipients wake_up_call_recipients_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wake_up_call_recipients
    ADD CONSTRAINT wake_up_call_recipients_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.profiles(user_id) ON DELETE CASCADE;


--
-- Name: wake_up_calls wake_up_calls_created_by_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wake_up_calls
    ADD CONSTRAINT wake_up_calls_created_by_user_id_fkey FOREIGN KEY (created_by_user_id) REFERENCES public.profiles(user_id) ON DELETE SET NULL;


--
-- Name: wake_up_notification_attempts wake_up_notification_attempts_call_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wake_up_notification_attempts
    ADD CONSTRAINT wake_up_notification_attempts_call_id_fkey FOREIGN KEY (call_id) REFERENCES public.wake_up_calls(id) ON DELETE CASCADE;


--
-- Name: wake_up_notification_attempts wake_up_notification_attempts_device_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wake_up_notification_attempts
    ADD CONSTRAINT wake_up_notification_attempts_device_id_fkey FOREIGN KEY (device_id) REFERENCES public.push_notification_devices(id) ON DELETE CASCADE;


--
-- Name: iceberg_namespaces iceberg_namespaces_catalog_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.iceberg_namespaces
    ADD CONSTRAINT iceberg_namespaces_catalog_id_fkey FOREIGN KEY (catalog_id) REFERENCES storage.buckets_analytics(id) ON DELETE CASCADE;


--
-- Name: iceberg_tables iceberg_tables_catalog_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.iceberg_tables
    ADD CONSTRAINT iceberg_tables_catalog_id_fkey FOREIGN KEY (catalog_id) REFERENCES storage.buckets_analytics(id) ON DELETE CASCADE;


--
-- Name: iceberg_tables iceberg_tables_namespace_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.iceberg_tables
    ADD CONSTRAINT iceberg_tables_namespace_id_fkey FOREIGN KEY (namespace_id) REFERENCES storage.iceberg_namespaces(id) ON DELETE CASCADE;


--
-- Name: objects objects_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT "objects_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_upload_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_upload_id_fkey FOREIGN KEY (upload_id) REFERENCES storage.s3_multipart_uploads(id) ON DELETE CASCADE;


--
-- Name: vector_indexes vector_indexes_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets_vectors(id);


--
-- Name: audit_log_entries; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.audit_log_entries ENABLE ROW LEVEL SECURITY;

--
-- Name: flow_state; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.flow_state ENABLE ROW LEVEL SECURITY;

--
-- Name: identities; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.identities ENABLE ROW LEVEL SECURITY;

--
-- Name: instances; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.instances ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_amr_claims; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_amr_claims ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_challenges; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_challenges ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_factors; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_factors ENABLE ROW LEVEL SECURITY;

--
-- Name: one_time_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.one_time_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: refresh_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.refresh_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_relay_states; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_relay_states ENABLE ROW LEVEL SECURITY;

--
-- Name: schema_migrations; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.schema_migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: sessions; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_domains; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_domains ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: users; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.users ENABLE ROW LEVEL SECURITY;

--
-- Name: account_families Admins and assigned members can read account families; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Admins and assigned members can read account families" ON public.account_families FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR (EXISTS ( SELECT 1
   FROM public.profiles own_profile
  WHERE ((own_profile.user_id = ( SELECT auth.uid() AS uid)) AND (own_profile.family_id = account_families.id))))));


--
-- Name: anonymous_questions Admins and scholars can read anonymous questions; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Admins and scholars can read anonymous questions" ON public.anonymous_questions FOR SELECT TO authenticated USING (( SELECT public.can_manage_question_rounds() AS can_manage_question_rounds));


--
-- Name: profiles Admins can read all profiles; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Admins can read all profiles" ON public.profiles FOR SELECT TO authenticated USING (( SELECT public.is_admin() AS is_admin));


--
-- Name: bus_boarding_escalations Admins can read boarding escalations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Admins can read boarding escalations" ON public.bus_boarding_escalations FOR SELECT TO authenticated USING (( SELECT public.is_admin() AS is_admin));


--
-- Name: religious_content_imports Admins read original reader imports; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Admins read original reader imports" ON public.religious_content_imports FOR SELECT TO authenticated USING (( SELECT public.is_admin() AS is_admin));


--
-- Name: religious_contents Admins read reader drafts; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Admins read reader drafts" ON public.religious_contents FOR SELECT TO authenticated USING (( SELECT public.is_admin() AS is_admin));


--
-- Name: trip_navigation_destinations Authenticated users can read active navigation destinations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated users can read active navigation destinations" ON public.trip_navigation_destinations FOR SELECT TO authenticated USING ((archived_at IS NULL));


--
-- Name: daily_program_items Authenticated users can read daily program items; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated users can read daily program items" ON public.daily_program_items FOR SELECT TO authenticated USING ((( SELECT auth.uid() AS uid) IS NOT NULL));


--
-- Name: trip_navigation_state Authenticated users can read navigation revision; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated users can read navigation revision" ON public.trip_navigation_state FOR SELECT TO authenticated USING ((id = 1));


--
-- Name: daily_programs Authenticated users can read the complete daily program; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authenticated users can read the complete daily program" ON public.daily_programs FOR SELECT TO authenticated USING ((( SELECT auth.uid() AS uid) IS NOT NULL));


--
-- Name: emergency_requests Authorized teams can read their emergency dashboard; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Authorized teams can read their emergency dashboard" ON public.emergency_requests FOR SELECT TO authenticated USING ((EXISTS ( SELECT 1
   FROM public.profiles actor
  WHERE ((actor.user_id = ( SELECT auth.uid() AS uid)) AND ((actor.role = 'admin'::public.app_role) OR ((actor.role = 'medical_staff'::public.app_role) AND (emergency_requests.target_team = 'medical'::text)) OR ((actor.role = 'organization_team'::public.app_role) AND (emergency_requests.target_team = 'travel'::text)))))));


--
-- Name: registration_settings Clients can read registration availability; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Clients can read registration availability" ON public.registration_settings FOR SELECT TO authenticated, anon USING ((id = 1));


--
-- Name: screen_capture_settings Clients can read screen capture settings; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Clients can read screen capture settings" ON public.screen_capture_settings FOR SELECT TO authenticated, anon USING ((id = 1));


--
-- Name: lock_app Home lock is publicly readable; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Home lock is publicly readable" ON public.lock_app FOR SELECT TO authenticated, anon USING ((id = 1));


--
-- Name: trip_group_location_requests Leaders and admins can read current group location requests; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Leaders and admins can read current group location requests" ON public.trip_group_location_requests FOR SELECT TO authenticated USING ((((status = 'pending'::public.trip_group_location_status) OR (location_expires_at > now())) AND (( SELECT public.is_admin() AS is_admin) OR ( SELECT public.is_trip_group_leader(trip_group_location_requests.group_id) AS is_trip_group_leader))));


--
-- Name: trip_group_members Members and admins can read trip group membership; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Members and admins can read trip group membership" ON public.trip_group_members FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR ( SELECT public.is_trip_group_member(trip_group_members.group_id) AS is_trip_group_member)));


--
-- Name: trip_groups Members and admins can read trip groups; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Members and admins can read trip groups" ON public.trip_groups FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR ( SELECT public.is_trip_group_member(trip_groups.id) AS is_trip_group_member)));


--
-- Name: religious_contents Published religious contents are public; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Published religious contents are public" ON public.religious_contents FOR SELECT TO authenticated, anon USING ((is_published AND (((verification_status = 'verified'::text) AND (content_policy = 'approved_for_offline'::text)) OR (is_imported AND (verification_status = 'needs_review'::text) AND (content_policy = 'pending_rights_review'::text)))));


--
-- Name: reader_catalog_version Readers can check the catalog version; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Readers can check the catalog version" ON public.reader_catalog_version FOR SELECT TO authenticated, anon USING ((id = 1));


--
-- Name: emergency_duty_notifications Recipients can read their emergency duty notifications; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Recipients can read their emergency duty notifications" ON public.emergency_duty_notifications FOR SELECT TO authenticated USING ((recipient_profile_id = ( SELECT profiles.id
   FROM public.profiles profiles
  WHERE (profiles.user_id = ( SELECT auth.uid() AS uid)))));


--
-- Name: emergency_request_recipients Recipients can read their emergency receipt; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Recipients can read their emergency receipt" ON public.emergency_request_recipients FOR SELECT TO authenticated USING ((recipient_profile_id = ( SELECT profiles.id
   FROM public.profiles profiles
  WHERE (profiles.user_id = ( SELECT auth.uid() AS uid)))));


--
-- Name: emergency_requests Senders and recipients can read emergency requests; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Senders and recipients can read emergency requests" ON public.emergency_requests FOR SELECT TO authenticated USING (((requester_profile_id = ( SELECT profiles.id
   FROM public.profiles profiles
  WHERE (profiles.user_id = ( SELECT auth.uid() AS uid)))) OR (EXISTS ( SELECT 1
   FROM public.emergency_request_recipients recipients
  WHERE ((recipients.request_id = emergency_requests.id) AND (recipients.recipient_profile_id = ( SELECT profiles.id
           FROM public.profiles profiles
          WHERE (profiles.user_id = ( SELECT auth.uid() AS uid)))))))));


--
-- Name: trip_buses Signed-in accounts can read active trip buses; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Signed-in accounts can read active trip buses" ON public.trip_buses FOR SELECT TO authenticated USING ((EXISTS ( SELECT 1
   FROM public.trips trips
  WHERE ((trips.id = trip_buses.trip_id) AND (trips.archived_at IS NULL)))));


--
-- Name: trips Signed-in accounts can read the active trip; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Signed-in accounts can read the active trip" ON public.trips FOR SELECT TO authenticated USING ((archived_at IS NULL));


--
-- Name: group_checks Signed-in users can read group checks; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Signed-in users can read group checks" ON public.group_checks FOR SELECT TO authenticated USING (true);


--
-- Name: question_rounds Signed-in users can read question rounds; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Signed-in users can read question rounds" ON public.question_rounds FOR SELECT TO authenticated USING (true);


--
-- Name: shrine_places Signed-in users read additional shrines; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Signed-in users read additional shrines" ON public.shrine_places FOR SELECT TO authenticated USING ((( SELECT auth.uid() AS uid) IS NOT NULL));


--
-- Name: emergency_team_duties Team members can read their own emergency duty; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Team members can read their own emergency duty" ON public.emergency_team_duties FOR SELECT TO authenticated USING ((profile_id = ( SELECT profiles.id
   FROM public.profiles profiles
  WHERE (profiles.user_id = ( SELECT auth.uid() AS uid)))));


--
-- Name: bus_boardings Trip members and admins can read boarding rounds; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Trip members and admins can read boarding rounds" ON public.bus_boardings FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR ( SELECT public.is_trip_member(bus_boardings.trip_id) AS is_trip_member)));


--
-- Name: trip_buses Trip members and admins can read buses; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Trip members and admins can read buses" ON public.trip_buses FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR ( SELECT public.is_trip_member(trip_buses.trip_id) AS is_trip_member)));


--
-- Name: trip_guidance_updates Trip members and admins can read guidance; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Trip members and admins can read guidance" ON public.trip_guidance_updates FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR ( SELECT public.is_trip_member(trip_guidance_updates.trip_id) AS is_trip_member)));


--
-- Name: trips Trip members and admins can read trips; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Trip members and admins can read trips" ON public.trips FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR ( SELECT public.is_trip_member(trips.id) AS is_trip_member)));


--
-- Name: bus_boarding_responses Users can read linked boarding responses and admins can read al; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can read linked boarding responses and admins can read al" ON public.bus_boarding_responses FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR (EXISTS ( SELECT 1
   FROM (public.trip_participants participants
     JOIN public.profiles profiles ON ((profiles.id = participants.profile_id)))
  WHERE ((participants.id = bus_boarding_responses.participant_id) AND (profiles.user_id = ( SELECT auth.uid() AS uid)))))));


--
-- Name: trip_participants Users can read linked participants and admins can read all; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can read linked participants and admins can read all" ON public.trip_participants FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR (profile_id = ( SELECT profiles.id
   FROM public.profiles profiles
  WHERE (profiles.user_id = ( SELECT auth.uid() AS uid))))));


--
-- Name: trip_guidance_responses Users can read own guidance responses and admins can read all; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can read own guidance responses and admins can read all" ON public.trip_guidance_responses FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR (EXISTS ( SELECT 1
   FROM (public.trip_participants participants
     JOIN public.profiles profiles ON ((profiles.id = participants.profile_id)))
  WHERE ((participants.id = trip_guidance_responses.participant_id) AND (profiles.user_id = ( SELECT auth.uid() AS uid)))))));


--
-- Name: profiles Users can read their own profile; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can read their own profile" ON public.profiles FOR SELECT TO authenticated USING ((( SELECT auth.uid() AS uid) = user_id));


--
-- Name: profiles Users can update their own profile; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update their own profile" ON public.profiles FOR UPDATE TO authenticated USING ((( SELECT auth.uid() AS uid) = user_id)) WITH CHECK ((( SELECT auth.uid() AS uid) = user_id));


--
-- Name: group_check_responses Users read own responses and admins read all; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users read own responses and admins read all" ON public.group_check_responses FOR SELECT TO authenticated USING (((EXISTS ( SELECT 1
   FROM public.profiles
  WHERE ((profiles.id = group_check_responses.profile_id) AND (profiles.user_id = ( SELECT auth.uid() AS uid))))) OR ( SELECT public.is_admin() AS is_admin)));


--
-- Name: account_families; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.account_families ENABLE ROW LEVEL SECURITY;

--
-- Name: admin_push_messages; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.admin_push_messages ENABLE ROW LEVEL SECURITY;

--
-- Name: admin_push_notification_attempts; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.admin_push_notification_attempts ENABLE ROW LEVEL SECURITY;

--
-- Name: anonymous_questions; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.anonymous_questions ENABLE ROW LEVEL SECURITY;

--
-- Name: bus_boarding_escalations; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.bus_boarding_escalations ENABLE ROW LEVEL SECURITY;

--
-- Name: bus_boarding_responses; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.bus_boarding_responses ENABLE ROW LEVEL SECURITY;

--
-- Name: bus_boardings; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.bus_boardings ENABLE ROW LEVEL SECURITY;

--
-- Name: bus_selection_notifications; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.bus_selection_notifications ENABLE ROW LEVEL SECURITY;

--
-- Name: bus_selection_push_attempts; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.bus_selection_push_attempts ENABLE ROW LEVEL SECURITY;

--
-- Name: daily_program_items; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.daily_program_items ENABLE ROW LEVEL SECURITY;

--
-- Name: daily_program_push_attempts; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.daily_program_push_attempts ENABLE ROW LEVEL SECURITY;

--
-- Name: daily_program_push_jobs; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.daily_program_push_jobs ENABLE ROW LEVEL SECURITY;

--
-- Name: daily_programs; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.daily_programs ENABLE ROW LEVEL SECURITY;

--
-- Name: emergency_duty_notification_attempts; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.emergency_duty_notification_attempts ENABLE ROW LEVEL SECURITY;

--
-- Name: emergency_duty_notifications; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.emergency_duty_notifications ENABLE ROW LEVEL SECURITY;

--
-- Name: emergency_notification_attempts; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.emergency_notification_attempts ENABLE ROW LEVEL SECURITY;

--
-- Name: emergency_request_recipients; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.emergency_request_recipients ENABLE ROW LEVEL SECURITY;

--
-- Name: emergency_requests; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.emergency_requests ENABLE ROW LEVEL SECURITY;

--
-- Name: emergency_send_restrictions; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.emergency_send_restrictions ENABLE ROW LEVEL SECURITY;

--
-- Name: emergency_team_duties; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.emergency_team_duties ENABLE ROW LEVEL SECURITY;

--
-- Name: general_alarm_notification_attempts; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.general_alarm_notification_attempts ENABLE ROW LEVEL SECURITY;

--
-- Name: group_check_push_attempts; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.group_check_push_attempts ENABLE ROW LEVEL SECURITY;

--
-- Name: group_check_responses; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.group_check_responses ENABLE ROW LEVEL SECURITY;

--
-- Name: group_checks; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.group_checks ENABLE ROW LEVEL SECURITY;

--
-- Name: group_location_push_attempts; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.group_location_push_attempts ENABLE ROW LEVEL SECURITY;

--
-- Name: lock_app; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.lock_app ENABLE ROW LEVEL SECURITY;

--
-- Name: organization_group_location_requests; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.organization_group_location_requests ENABLE ROW LEVEL SECURITY;

--
-- Name: organization_group_location_requests organization_group_locations_read; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY organization_group_locations_read ON public.organization_group_location_requests FOR SELECT TO authenticated USING ((((status = 'pending'::public.trip_group_location_status) OR (location_expires_at > now())) AND (( SELECT public.is_admin() AS is_admin) OR (leader_user_id = ( SELECT auth.uid() AS uid)))));


--
-- Name: organization_group_members; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.organization_group_members ENABLE ROW LEVEL SECURITY;

--
-- Name: organization_group_members organization_group_members_read; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY organization_group_members_read ON public.organization_group_members FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR public.is_organization_group_member(group_id)));


--
-- Name: organization_groups; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.organization_groups ENABLE ROW LEVEL SECURITY;

--
-- Name: organization_groups organization_groups_read; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY organization_groups_read ON public.organization_groups FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR public.is_organization_group_member(id)));


--
-- Name: profiles; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

--
-- Name: push_notification_devices; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.push_notification_devices ENABLE ROW LEVEL SECURITY;

--
-- Name: question_round_push_attempts; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.question_round_push_attempts ENABLE ROW LEVEL SECURITY;

--
-- Name: question_rounds; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.question_rounds ENABLE ROW LEVEL SECURITY;

--
-- Name: question_submission_limits; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.question_submission_limits ENABLE ROW LEVEL SECURITY;

--
-- Name: reader_catalog_version; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.reader_catalog_version ENABLE ROW LEVEL SECURITY;

--
-- Name: registration_settings; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.registration_settings ENABLE ROW LEVEL SECURITY;

--
-- Name: religious_content_imports; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.religious_content_imports ENABLE ROW LEVEL SECURITY;

--
-- Name: religious_contents; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.religious_contents ENABLE ROW LEVEL SECURITY;

--
-- Name: role_assignment_audit; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.role_assignment_audit ENABLE ROW LEVEL SECURITY;

--
-- Name: screen_capture_settings; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.screen_capture_settings ENABLE ROW LEVEL SECURITY;

--
-- Name: shrine_places; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.shrine_places ENABLE ROW LEVEL SECURITY;

--
-- Name: trip_buses; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_buses ENABLE ROW LEVEL SECURITY;

--
-- Name: trip_group_location_requests; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_group_location_requests ENABLE ROW LEVEL SECURITY;

--
-- Name: trip_group_members; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_group_members ENABLE ROW LEVEL SECURITY;

--
-- Name: trip_groups; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_groups ENABLE ROW LEVEL SECURITY;

--
-- Name: trip_guidance_responses; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_guidance_responses ENABLE ROW LEVEL SECURITY;

--
-- Name: trip_guidance_updates; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_guidance_updates ENABLE ROW LEVEL SECURITY;

--
-- Name: trip_navigation_destinations; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_navigation_destinations ENABLE ROW LEVEL SECURITY;

--
-- Name: trip_navigation_state; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_navigation_state ENABLE ROW LEVEL SECURITY;

--
-- Name: trip_participants; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.trip_participants ENABLE ROW LEVEL SECURITY;

--
-- Name: trips; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.trips ENABLE ROW LEVEL SECURITY;

--
-- Name: wake_up_call_recipients; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.wake_up_call_recipients ENABLE ROW LEVEL SECURITY;

--
-- Name: wake_up_call_recipients wake_up_call_recipients_read; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY wake_up_call_recipients_read ON public.wake_up_call_recipients FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR (user_id = ( SELECT auth.uid() AS uid))));


--
-- Name: wake_up_calls; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.wake_up_calls ENABLE ROW LEVEL SECURITY;

--
-- Name: wake_up_calls wake_up_calls_read; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY wake_up_calls_read ON public.wake_up_calls FOR SELECT TO authenticated USING ((( SELECT public.is_admin() AS is_admin) OR ((activated_at IS NOT NULL) AND (scheduled_for <= now()) AND (EXISTS ( SELECT 1
   FROM public.wake_up_call_recipients
  WHERE ((wake_up_call_recipients.call_id = wake_up_calls.id) AND (wake_up_call_recipients.user_id = ( SELECT auth.uid() AS uid))))))));


--
-- Name: wake_up_notification_attempts; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.wake_up_notification_attempts ENABLE ROW LEVEL SECURITY;

--
-- Name: messages; Type: ROW SECURITY; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.messages ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_analytics; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_analytics ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_vectors; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_vectors ENABLE ROW LEVEL SECURITY;

--
-- Name: iceberg_namespaces; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.iceberg_namespaces ENABLE ROW LEVEL SECURITY;

--
-- Name: iceberg_tables; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.iceberg_tables ENABLE ROW LEVEL SECURITY;

--
-- Name: migrations; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: objects; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads_parts; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads_parts ENABLE ROW LEVEL SECURITY;

--
-- Name: vector_indexes; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.vector_indexes ENABLE ROW LEVEL SECURITY;

--
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: postgres
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


ALTER PUBLICATION supabase_realtime OWNER TO postgres;

--
-- Name: supabase_realtime anonymous_questions; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.anonymous_questions;


--
-- Name: supabase_realtime bus_boarding_escalations; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.bus_boarding_escalations;


--
-- Name: supabase_realtime bus_boarding_responses; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.bus_boarding_responses;


--
-- Name: supabase_realtime bus_boardings; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.bus_boardings;


--
-- Name: supabase_realtime daily_programs; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.daily_programs;


--
-- Name: supabase_realtime emergency_duty_notifications; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.emergency_duty_notifications;


--
-- Name: supabase_realtime emergency_request_recipients; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.emergency_request_recipients;


--
-- Name: supabase_realtime emergency_requests; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.emergency_requests;


--
-- Name: supabase_realtime emergency_team_duties; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.emergency_team_duties;


--
-- Name: supabase_realtime group_check_responses; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.group_check_responses;


--
-- Name: supabase_realtime group_checks; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.group_checks;


--
-- Name: supabase_realtime lock_app; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.lock_app;


--
-- Name: supabase_realtime organization_group_location_requests; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.organization_group_location_requests;


--
-- Name: supabase_realtime organization_group_members; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.organization_group_members;


--
-- Name: supabase_realtime organization_groups; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.organization_groups;


--
-- Name: supabase_realtime profiles; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.profiles;


--
-- Name: supabase_realtime question_rounds; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.question_rounds;


--
-- Name: supabase_realtime registration_settings; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.registration_settings;


--
-- Name: supabase_realtime screen_capture_settings; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.screen_capture_settings;


--
-- Name: supabase_realtime trip_buses; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.trip_buses;


--
-- Name: supabase_realtime trip_group_location_requests; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.trip_group_location_requests;


--
-- Name: supabase_realtime trip_group_members; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.trip_group_members;


--
-- Name: supabase_realtime trip_groups; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.trip_groups;


--
-- Name: supabase_realtime trip_guidance_responses; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.trip_guidance_responses;


--
-- Name: supabase_realtime trip_guidance_updates; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.trip_guidance_updates;


--
-- Name: supabase_realtime trip_navigation_destinations; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.trip_navigation_destinations;


--
-- Name: supabase_realtime trip_navigation_state; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.trip_navigation_state;


--
-- Name: supabase_realtime trip_participants; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.trip_participants;


--
-- Name: supabase_realtime trips; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.trips;


--
-- Name: supabase_realtime wake_up_call_recipients; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.wake_up_call_recipients;


--
-- Name: supabase_realtime wake_up_calls; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public.wake_up_calls;


--
-- Name: SCHEMA auth; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA auth TO anon;
GRANT USAGE ON SCHEMA auth TO authenticated;
GRANT USAGE ON SCHEMA auth TO service_role;
GRANT ALL ON SCHEMA auth TO supabase_auth_admin;
GRANT ALL ON SCHEMA auth TO dashboard_user;
GRANT USAGE ON SCHEMA auth TO postgres;


--
-- Name: SCHEMA extensions; Type: ACL; Schema: -; Owner: postgres
--

GRANT USAGE ON SCHEMA extensions TO anon;
GRANT USAGE ON SCHEMA extensions TO authenticated;
GRANT USAGE ON SCHEMA extensions TO service_role;
GRANT ALL ON SCHEMA extensions TO dashboard_user;


--
-- Name: SCHEMA net; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA net TO supabase_functions_admin;
GRANT USAGE ON SCHEMA net TO postgres;
GRANT USAGE ON SCHEMA net TO anon;
GRANT USAGE ON SCHEMA net TO authenticated;
GRANT USAGE ON SCHEMA net TO service_role;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT USAGE ON SCHEMA public TO postgres;
GRANT USAGE ON SCHEMA public TO anon;
GRANT USAGE ON SCHEMA public TO authenticated;
GRANT USAGE ON SCHEMA public TO service_role;


--
-- Name: SCHEMA realtime; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA realtime TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA realtime TO anon;
GRANT USAGE ON SCHEMA realtime TO service_role;
GRANT ALL ON SCHEMA realtime TO supabase_realtime_admin WITH GRANT OPTION;
GRANT USAGE ON SCHEMA realtime TO authenticated;


--
-- Name: SCHEMA storage; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA storage TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA storage TO anon;
GRANT USAGE ON SCHEMA storage TO authenticated;
GRANT USAGE ON SCHEMA storage TO service_role;
GRANT ALL ON SCHEMA storage TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON SCHEMA storage TO dashboard_user;


--
-- Name: SCHEMA supabase_functions; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA supabase_functions TO postgres;
GRANT USAGE ON SCHEMA supabase_functions TO anon;
GRANT USAGE ON SCHEMA supabase_functions TO authenticated;
GRANT USAGE ON SCHEMA supabase_functions TO service_role;
GRANT ALL ON SCHEMA supabase_functions TO supabase_functions_admin;


--
-- Name: SCHEMA vault; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA vault TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA vault TO service_role;


--
-- Name: FUNCTION email(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.email() TO dashboard_user;


--
-- Name: FUNCTION jwt(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.jwt() TO postgres;
GRANT ALL ON FUNCTION auth.jwt() TO dashboard_user;


--
-- Name: FUNCTION role(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.role() TO dashboard_user;


--
-- Name: FUNCTION uid(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.uid() TO dashboard_user;


--
-- Name: FUNCTION armor(bytea); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.armor(bytea) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION armor(bytea, text[], text[]); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION crypt(text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.crypt(text, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink(text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink(text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink(text, boolean); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink(text, boolean) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink(text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink(text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink(text, text, boolean); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink(text, text, boolean) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_build_sql_delete(text, int2vector, integer, text[]); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_build_sql_delete(text, int2vector, integer, text[]) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_build_sql_insert(text, int2vector, integer, text[], text[]); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_build_sql_insert(text, int2vector, integer, text[], text[]) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_build_sql_update(text, int2vector, integer, text[], text[]); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_build_sql_update(text, int2vector, integer, text[], text[]) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_cancel_query(text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_cancel_query(text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_close(text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_close(text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_close(text, boolean); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_close(text, boolean) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_close(text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_close(text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_close(text, text, boolean); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_close(text, text, boolean) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_connect(text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_connect(text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_connect(text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_connect(text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_connect_u(text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.dblink_connect_u(text) FROM postgres;


--
-- Name: FUNCTION dblink_connect_u(text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.dblink_connect_u(text, text) FROM postgres;


--
-- Name: FUNCTION dblink_current_query(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_current_query() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_disconnect(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_disconnect() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_disconnect(text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_disconnect(text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_error_message(text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_error_message(text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_exec(text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_exec(text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_exec(text, boolean); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_exec(text, boolean) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_exec(text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_exec(text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_exec(text, text, boolean); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_exec(text, text, boolean) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_fdw_validator(options text[], catalog oid); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_fdw_validator(options text[], catalog oid) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_fetch(text, integer); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_fetch(text, integer) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_fetch(text, integer, boolean); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_fetch(text, integer, boolean) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_fetch(text, text, integer); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_fetch(text, text, integer) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_fetch(text, text, integer, boolean); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_fetch(text, text, integer, boolean) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_get_connections(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_get_connections() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_get_notify(OUT notify_name text, OUT be_pid integer, OUT extra text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_get_notify(OUT notify_name text, OUT be_pid integer, OUT extra text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_get_notify(conname text, OUT notify_name text, OUT be_pid integer, OUT extra text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_get_notify(conname text, OUT notify_name text, OUT be_pid integer, OUT extra text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_get_pkey(text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_get_pkey(text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_get_result(text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_get_result(text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_get_result(text, boolean); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_get_result(text, boolean) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_is_busy(text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_is_busy(text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_open(text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_open(text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_open(text, text, boolean); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_open(text, text, boolean) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_open(text, text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_open(text, text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_open(text, text, text, boolean); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_open(text, text, text, boolean) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dblink_send_query(text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dblink_send_query(text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION dearmor(text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.dearmor(text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION decrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION digest(bytea, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION digest(text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.digest(text, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION encrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION encrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION gen_random_bytes(integer); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION gen_random_uuid(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO dashboard_user;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION gen_salt(text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.gen_salt(text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION gen_salt(text, integer); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION grant_pg_cron_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_cron_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO dashboard_user;


--
-- Name: FUNCTION grant_pg_graphql_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.grant_pg_graphql_access() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION grant_pg_net_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_net_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO dashboard_user;


--
-- Name: FUNCTION hmac(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION hmac(text, text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_armor_headers(text, OUT key text, OUT value text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_key_id(bytea); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgrst_ddl_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_ddl_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgrst_drop_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_drop_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION set_graphql_placeholder(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.set_graphql_placeholder() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_generate_v1(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO dashboard_user;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_generate_v1mc(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO dashboard_user;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_generate_v3(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_generate_v4(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO dashboard_user;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_generate_v5(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO dashboard_user;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_nil(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.uuid_nil() TO dashboard_user;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_ns_dns(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO dashboard_user;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_ns_oid(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO dashboard_user;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_ns_url(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO dashboard_user;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_ns_x500(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO dashboard_user;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION graphql("operationName" text, query text, variables jsonb, extensions jsonb); Type: ACL; Schema: graphql_public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO postgres;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO anon;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO authenticated;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO service_role;


--
-- Name: FUNCTION http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer); Type: ACL; Schema: net; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;
GRANT ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin;
GRANT ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO postgres;
GRANT ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO anon;
GRANT ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO authenticated;
GRANT ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO service_role;


--
-- Name: FUNCTION http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer); Type: ACL; Schema: net; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;
GRANT ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin;
GRANT ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO postgres;
GRANT ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO anon;
GRANT ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO authenticated;
GRANT ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO service_role;


--
-- Name: FUNCTION pg_reload_conf(); Type: ACL; Schema: pg_catalog; Owner: supabase_admin
--

GRANT ALL ON FUNCTION pg_catalog.pg_reload_conf() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION get_auth(p_usename text); Type: ACL; Schema: pgbouncer; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION pgbouncer.get_auth(p_usename text) FROM PUBLIC;
GRANT ALL ON FUNCTION pgbouncer.get_auth(p_usename text) TO pgbouncer;


--
-- Name: FUNCTION acknowledge_wake_up_call(p_call_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.acknowledge_wake_up_call(p_call_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.acknowledge_wake_up_call(p_call_id bigint) TO authenticated;


--
-- Name: TABLE trip_guidance_responses; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.trip_guidance_responses TO service_role;
GRANT SELECT ON TABLE public.trip_guidance_responses TO authenticated;


--
-- Name: FUNCTION admin_acknowledge_trip_guidance_problem(p_response_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_acknowledge_trip_guidance_problem(p_response_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_acknowledge_trip_guidance_problem(p_response_id bigint) TO authenticated;


--
-- Name: TABLE trips; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.trips TO service_role;
GRANT SELECT ON TABLE public.trips TO authenticated;


--
-- Name: FUNCTION admin_archive_trip(p_trip_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_archive_trip(p_trip_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_archive_trip(p_trip_id bigint) TO authenticated;


--
-- Name: TABLE trip_navigation_destinations; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.trip_navigation_destinations TO service_role;
GRANT SELECT ON TABLE public.trip_navigation_destinations TO authenticated;


--
-- Name: FUNCTION admin_archive_trip_navigation_destination(p_destination_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_archive_trip_navigation_destination(p_destination_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_archive_trip_navigation_destination(p_destination_id bigint) TO authenticated;


--
-- Name: TABLE trip_participants; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.trip_participants TO service_role;
GRANT SELECT ON TABLE public.trip_participants TO authenticated;


--
-- Name: FUNCTION admin_assign_trip_family(p_trip_id bigint, p_bus_id bigint, p_family_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_assign_trip_family(p_trip_id bigint, p_bus_id bigint, p_family_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_assign_trip_family(p_trip_id bigint, p_bus_id bigint, p_family_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_assign_trip_group(p_trip_id bigint, p_bus_id bigint, p_group_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_assign_trip_group(p_trip_id bigint, p_bus_id bigint, p_group_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_assign_trip_group(p_trip_id bigint, p_bus_id bigint, p_group_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_assign_trip_group(p_trip_id bigint, p_bus_id bigint, p_group_id bigint, p_leader_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_assign_trip_group(p_trip_id bigint, p_bus_id bigint, p_group_id bigint, p_leader_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_assign_trip_group(p_trip_id bigint, p_bus_id bigint, p_group_id bigint, p_leader_user_id uuid) TO authenticated;


--
-- Name: FUNCTION admin_assign_trip_person(p_trip_id bigint, p_bus_id bigint, p_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_assign_trip_person(p_trip_id bigint, p_bus_id bigint, p_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_assign_trip_person(p_trip_id bigint, p_bus_id bigint, p_user_id uuid) TO authenticated;


--
-- Name: TABLE bus_boardings; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.bus_boardings TO service_role;
GRANT SELECT ON TABLE public.bus_boardings TO authenticated;


--
-- Name: FUNCTION admin_close_bus_boarding(p_boarding_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_close_bus_boarding(p_boarding_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_close_bus_boarding(p_boarding_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_close_wake_up_call(p_call_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_close_wake_up_call(p_call_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_close_wake_up_call(p_call_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_copy_trip_bus_setup(p_source_trip_id bigint, p_name text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_copy_trip_bus_setup(p_source_trip_id bigint, p_name text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_copy_trip_bus_setup(p_source_trip_id bigint, p_name text) TO authenticated;


--
-- Name: TABLE shrine_places; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.shrine_places TO service_role;
GRANT SELECT ON TABLE public.shrine_places TO authenticated;


--
-- Name: FUNCTION admin_create_shrine(p_entry jsonb); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_create_shrine(p_entry jsonb) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_create_shrine(p_entry jsonb) TO authenticated;


--
-- Name: FUNCTION admin_create_trip(p_name text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_create_trip(p_name text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_create_trip(p_name text) TO authenticated;


--
-- Name: TABLE trip_buses; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.trip_buses TO service_role;
GRANT SELECT ON TABLE public.trip_buses TO authenticated;


--
-- Name: FUNCTION admin_create_trip_bus(p_trip_id bigint, p_name text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_create_trip_bus(p_trip_id bigint, p_name text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_create_trip_bus(p_trip_id bigint, p_name text) TO authenticated;


--
-- Name: FUNCTION admin_create_trip_bus_with_leader(p_trip_id bigint, p_name text, p_leader_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_create_trip_bus_with_leader(p_trip_id bigint, p_name text, p_leader_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_create_trip_bus_with_leader(p_trip_id bigint, p_name text, p_leader_user_id uuid) TO authenticated;


--
-- Name: TABLE account_families; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.account_families TO service_role;
GRANT SELECT ON TABLE public.account_families TO authenticated;


--
-- Name: FUNCTION admin_delete_account_family(p_family_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_delete_account_family(p_family_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_delete_account_family(p_family_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_delete_emergency_request(p_request_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_delete_emergency_request(p_request_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_delete_emergency_request(p_request_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_delete_organization_group(p_group_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_delete_organization_group(p_group_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_delete_organization_group(p_group_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_delete_trip_bus_setup(p_trip_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_delete_trip_bus_setup(p_trip_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_delete_trip_bus_setup(p_trip_id bigint) TO authenticated;


--
-- Name: TABLE trip_groups; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.trip_groups TO service_role;
GRANT SELECT ON TABLE public.trip_groups TO authenticated;


--
-- Name: FUNCTION admin_delete_trip_group(p_group_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_delete_trip_group(p_group_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_delete_trip_group(p_group_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_delete_user(p_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_delete_user(p_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_delete_user(p_user_id uuid) TO authenticated;


--
-- Name: TABLE bus_boarding_escalations; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.bus_boarding_escalations TO service_role;
GRANT SELECT ON TABLE public.bus_boarding_escalations TO authenticated;


--
-- Name: FUNCTION admin_escalate_bus_boarding_participant(p_boarding_id bigint, p_participant_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_escalate_bus_boarding_participant(p_boarding_id bigint, p_participant_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_escalate_bus_boarding_participant(p_boarding_id bigint, p_participant_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_get_emergency_send_restriction(p_user_id uuid, p_request_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_get_emergency_send_restriction(p_user_id uuid, p_request_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_get_emergency_send_restriction(p_user_id uuid, p_request_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_group_check_results(p_check_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_group_check_results(p_check_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_group_check_results(p_check_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_list_account_families(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_list_account_families() FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_list_account_families() TO authenticated;


--
-- Name: FUNCTION admin_list_push_messages(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_list_push_messages() FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_list_push_messages() TO authenticated;


--
-- Name: FUNCTION admin_list_users(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_list_users() FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_list_users() TO authenticated;


--
-- Name: FUNCTION admin_move_trip_person(p_trip_id bigint, p_bus_id bigint, p_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_move_trip_person(p_trip_id bigint, p_bus_id bigint, p_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_move_trip_person(p_trip_id bigint, p_bus_id bigint, p_user_id uuid) TO authenticated;


--
-- Name: FUNCTION admin_prepare_push_message(p_title text, p_body text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_prepare_push_message(p_title text, p_body text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_prepare_push_message(p_title text, p_body text) TO authenticated;


--
-- Name: FUNCTION admin_prepare_push_message(p_title text, p_body text, p_audience text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_prepare_push_message(p_title text, p_body text, p_audience text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_prepare_push_message(p_title text, p_body text, p_audience text) TO authenticated;


--
-- Name: TABLE trip_guidance_updates; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.trip_guidance_updates TO service_role;
GRANT SELECT ON TABLE public.trip_guidance_updates TO authenticated;


--
-- Name: FUNCTION admin_publish_trip_guidance(p_trip_id bigint, p_current_place_name text, p_current_place_slug text, p_current_latitude double precision, p_current_longitude double precision, p_next_program_name text, p_departure_at timestamp with time zone, p_meeting_point text, p_meeting_latitude double precision, p_meeting_longitude double precision, p_relevant_gate text, p_distance_hint text, p_description text, p_acts text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_publish_trip_guidance(p_trip_id bigint, p_current_place_name text, p_current_place_slug text, p_current_latitude double precision, p_current_longitude double precision, p_next_program_name text, p_departure_at timestamp with time zone, p_meeting_point text, p_meeting_latitude double precision, p_meeting_longitude double precision, p_relevant_gate text, p_distance_hint text, p_description text, p_acts text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_publish_trip_guidance(p_trip_id bigint, p_current_place_name text, p_current_place_slug text, p_current_latitude double precision, p_current_longitude double precision, p_next_program_name text, p_departure_at timestamp with time zone, p_meeting_point text, p_meeting_latitude double precision, p_meeting_longitude double precision, p_relevant_gate text, p_distance_hint text, p_description text, p_acts text) TO authenticated;


--
-- Name: FUNCTION admin_remove_trip_bus_leader(p_bus_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_remove_trip_bus_leader(p_bus_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_remove_trip_bus_leader(p_bus_id bigint) TO authenticated;


--
-- Name: TABLE organization_group_location_requests; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.organization_group_location_requests TO service_role;
GRANT SELECT ON TABLE public.organization_group_location_requests TO authenticated;


--
-- Name: FUNCTION admin_request_organization_group_location(p_group_id bigint, p_leader_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_request_organization_group_location(p_group_id bigint, p_leader_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_request_organization_group_location(p_group_id bigint, p_leader_user_id uuid) TO authenticated;


--
-- Name: TABLE trip_group_location_requests; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.trip_group_location_requests TO service_role;
GRANT SELECT ON TABLE public.trip_group_location_requests TO authenticated;


--
-- Name: FUNCTION admin_request_trip_group_location(p_group_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_request_trip_group_location(p_group_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_request_trip_group_location(p_group_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_restrict_emergency_sender(p_duration_hours integer, p_reason text, p_user_id uuid, p_request_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_restrict_emergency_sender(p_duration_hours integer, p_reason text, p_user_id uuid, p_request_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_restrict_emergency_sender(p_duration_hours integer, p_reason text, p_user_id uuid, p_request_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_revoke_emergency_send_restriction(p_restriction_id bigint, p_user_id uuid, p_request_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_revoke_emergency_send_restriction(p_restriction_id bigint, p_user_id uuid, p_request_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_revoke_emergency_send_restriction(p_restriction_id bigint, p_user_id uuid, p_request_id bigint) TO authenticated;


--
-- Name: TABLE organization_groups; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.organization_groups TO service_role;
GRANT SELECT ON TABLE public.organization_groups TO authenticated;


--
-- Name: FUNCTION admin_save_organization_group(p_name text, p_leader_user_ids uuid[], p_member_user_ids uuid[], p_family_ids bigint[], p_group_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_save_organization_group(p_name text, p_leader_user_ids uuid[], p_member_user_ids uuid[], p_family_ids bigint[], p_group_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_save_organization_group(p_name text, p_leader_user_ids uuid[], p_member_user_ids uuid[], p_family_ids bigint[], p_group_id bigint) TO authenticated;


--
-- Name: TABLE religious_contents; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.religious_contents TO service_role;
GRANT SELECT ON TABLE public.religious_contents TO anon;
GRANT SELECT ON TABLE public.religious_contents TO authenticated;


--
-- Name: FUNCTION admin_save_reader_content(p_content jsonb, p_paragraphs jsonb, p_raw_text text, p_raw_german text, p_expected_updated_at timestamp with time zone); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_save_reader_content(p_content jsonb, p_paragraphs jsonb, p_raw_text text, p_raw_german text, p_expected_updated_at timestamp with time zone) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_save_reader_content(p_content jsonb, p_paragraphs jsonb, p_raw_text text, p_raw_german text, p_expected_updated_at timestamp with time zone) TO authenticated;


--
-- Name: TABLE daily_program_items; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.daily_program_items TO service_role;
GRANT SELECT ON TABLE public.daily_program_items TO authenticated;


--
-- Name: FUNCTION admin_schedule_daily_program_item_push(p_item_id bigint, p_scheduled_at timestamp with time zone, p_send_now boolean); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_schedule_daily_program_item_push(p_item_id bigint, p_scheduled_at timestamp with time zone, p_send_now boolean) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_schedule_daily_program_item_push(p_item_id bigint, p_scheduled_at timestamp with time zone, p_send_now boolean) TO authenticated;


--
-- Name: TABLE daily_programs; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.daily_programs TO service_role;
GRANT SELECT ON TABLE public.daily_programs TO authenticated;


--
-- Name: FUNCTION admin_schedule_daily_program_push(p_program_id bigint, p_scheduled_at timestamp with time zone); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_schedule_daily_program_push(p_program_id bigint, p_scheduled_at timestamp with time zone) FROM PUBLIC;


--
-- Name: TABLE wake_up_calls; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.wake_up_calls TO service_role;
GRANT SELECT ON TABLE public.wake_up_calls TO authenticated;


--
-- Name: FUNCTION admin_schedule_wake_up_call(p_message text, p_scheduled_for timestamp with time zone, p_call_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_schedule_wake_up_call(p_message text, p_scheduled_for timestamp with time zone, p_call_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_schedule_wake_up_call(p_message text, p_scheduled_for timestamp with time zone, p_call_id bigint) TO authenticated;


--
-- Name: TABLE bus_boarding_responses; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.bus_boarding_responses TO service_role;
GRANT SELECT ON TABLE public.bus_boarding_responses TO authenticated;


--
-- Name: FUNCTION admin_set_bus_boarding_status(p_boarding_id bigint, p_participant_id bigint, p_status public.bus_boarding_status); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_set_bus_boarding_status(p_boarding_id bigint, p_participant_id bigint, p_status public.bus_boarding_status) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_set_bus_boarding_status(p_boarding_id bigint, p_participant_id bigint, p_status public.bus_boarding_status) TO authenticated;


--
-- Name: FUNCTION admin_set_registration_enabled(p_enabled boolean); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_set_registration_enabled(p_enabled boolean) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_set_registration_enabled(p_enabled boolean) TO authenticated;


--
-- Name: FUNCTION admin_set_screen_capture_allowed(p_allowed boolean); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_set_screen_capture_allowed(p_allowed boolean) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_set_screen_capture_allowed(p_allowed boolean) TO authenticated;


--
-- Name: FUNCTION admin_set_trip_bus_leader(p_bus_id bigint, p_leader_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_set_trip_bus_leader(p_bus_id bigint, p_leader_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_set_trip_bus_leader(p_bus_id bigint, p_leader_user_id uuid) TO authenticated;


--
-- Name: FUNCTION admin_set_user_battery_empty(p_user_id uuid, p_is_battery_empty boolean); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_set_user_battery_empty(p_user_id uuid, p_is_battery_empty boolean) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_set_user_battery_empty(p_user_id uuid, p_is_battery_empty boolean) TO authenticated;


--
-- Name: TABLE profiles; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.profiles TO service_role;
GRANT SELECT ON TABLE public.profiles TO authenticated;


--
-- Name: COLUMN profiles.display_name; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE(display_name) ON TABLE public.profiles TO authenticated;


--
-- Name: COLUMN profiles.party_size; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE(party_size) ON TABLE public.profiles TO authenticated;


--
-- Name: COLUMN profiles.luggage_count; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE(luggage_count) ON TABLE public.profiles TO authenticated;


--
-- Name: COLUMN profiles.sim_card_count; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE(sim_card_count) ON TABLE public.profiles TO authenticated;


--
-- Name: FUNCTION admin_set_user_role(p_user_id uuid, p_role public.app_role); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_set_user_role(p_user_id uuid, p_role public.app_role) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_set_user_role(p_user_id uuid, p_role public.app_role) TO authenticated;


--
-- Name: FUNCTION admin_set_user_sick(p_user_id uuid, p_is_sick boolean); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_set_user_sick(p_user_id uuid, p_is_sick boolean) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_set_user_sick(p_user_id uuid, p_is_sick boolean) TO authenticated;


--
-- Name: FUNCTION admin_start_bus_boarding(p_trip_id bigint, p_title text, p_departure_at timestamp with time zone); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_start_bus_boarding(p_trip_id bigint, p_title text, p_departure_at timestamp with time zone) FROM PUBLIC;


--
-- Name: FUNCTION admin_start_trip_bus_selection(p_trip_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_start_trip_bus_selection(p_trip_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_start_trip_bus_selection(p_trip_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_start_wake_up_call(p_message text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_start_wake_up_call(p_message text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_start_wake_up_call(p_message text) TO authenticated;


--
-- Name: FUNCTION admin_trip_bus_roster(p_trip_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_trip_bus_roster(p_trip_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_trip_bus_roster(p_trip_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_update_trip_guidance(p_guidance_id bigint, p_current_place_name text, p_current_place_slug text, p_current_latitude double precision, p_current_longitude double precision, p_next_program_name text, p_departure_at timestamp with time zone, p_meeting_point text, p_meeting_latitude double precision, p_meeting_longitude double precision, p_relevant_gate text, p_distance_hint text, p_description text, p_acts text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_update_trip_guidance(p_guidance_id bigint, p_current_place_name text, p_current_place_slug text, p_current_latitude double precision, p_current_longitude double precision, p_next_program_name text, p_departure_at timestamp with time zone, p_meeting_point text, p_meeting_latitude double precision, p_meeting_longitude double precision, p_relevant_gate text, p_distance_hint text, p_description text, p_acts text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_update_trip_guidance(p_guidance_id bigint, p_current_place_name text, p_current_place_slug text, p_current_latitude double precision, p_current_longitude double precision, p_next_program_name text, p_departure_at timestamp with time zone, p_meeting_point text, p_meeting_latitude double precision, p_meeting_longitude double precision, p_relevant_gate text, p_distance_hint text, p_description text, p_acts text) TO authenticated;


--
-- Name: FUNCTION admin_upsert_account_family(p_name text, p_member_user_ids uuid[], p_family_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_upsert_account_family(p_name text, p_member_user_ids uuid[], p_family_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_upsert_account_family(p_name text, p_member_user_ids uuid[], p_family_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_upsert_daily_programs(p_programs jsonb); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_upsert_daily_programs(p_programs jsonb) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_upsert_daily_programs(p_programs jsonb) TO authenticated;


--
-- Name: FUNCTION admin_upsert_trip_group(p_trip_id bigint, p_name text, p_leader_participant_id bigint, p_member_participant_ids bigint[], p_group_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_upsert_trip_group(p_trip_id bigint, p_name text, p_leader_participant_id bigint, p_member_participant_ids bigint[], p_group_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_upsert_trip_group(p_trip_id bigint, p_name text, p_leader_participant_id bigint, p_member_participant_ids bigint[], p_group_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_upsert_trip_navigation_destination(p_trip_id bigint, p_name text, p_latitude double precision, p_longitude double precision, p_details text, p_destination_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_upsert_trip_navigation_destination(p_trip_id bigint, p_name text, p_latitude double precision, p_longitude double precision, p_details text, p_destination_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_upsert_trip_navigation_destination(p_trip_id bigint, p_name text, p_latitude double precision, p_longitude double precision, p_details text, p_destination_id bigint) TO authenticated;


--
-- Name: FUNCTION admin_upsert_trip_participant(p_trip_id bigint, p_participant_code text, p_display_name text, p_user_id uuid, p_bus_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.admin_upsert_trip_participant(p_trip_id bigint, p_participant_code text, p_display_name text, p_user_id uuid, p_bus_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.admin_upsert_trip_participant(p_trip_id bigint, p_participant_code text, p_display_name text, p_user_id uuid, p_bus_id bigint) TO authenticated;


--
-- Name: FUNCTION bump_reader_catalog_version(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.bump_reader_catalog_version() FROM PUBLIC;


--
-- Name: FUNCTION bump_trip_navigation_revision(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.bump_trip_navigation_revision() FROM PUBLIC;


--
-- Name: FUNCTION can_delete_account(p_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.can_delete_account(p_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.can_delete_account(p_user_id uuid) TO service_role;


--
-- Name: FUNCTION can_dispatch_general_alarm(p_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.can_dispatch_general_alarm(p_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.can_dispatch_general_alarm(p_user_id uuid) TO service_role;


--
-- Name: FUNCTION can_manage_question_rounds(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.can_manage_question_rounds() FROM PUBLIC;
GRANT ALL ON FUNCTION public.can_manage_question_rounds() TO authenticated;


--
-- Name: FUNCTION capture_registration_birth_date(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.capture_registration_birth_date() FROM PUBLIC;


--
-- Name: FUNCTION capture_registration_family_members(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.capture_registration_family_members() FROM PUBLIC;


--
-- Name: FUNCTION claim_admin_push_notifications(p_message_id bigint, p_requester_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.claim_admin_push_notifications(p_message_id bigint, p_requester_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.claim_admin_push_notifications(p_message_id bigint, p_requester_user_id uuid) TO service_role;


--
-- Name: FUNCTION claim_bus_selection_notifications(p_trip_id bigint, p_requester_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.claim_bus_selection_notifications(p_trip_id bigint, p_requester_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.claim_bus_selection_notifications(p_trip_id bigint, p_requester_user_id uuid) TO service_role;


--
-- Name: FUNCTION claim_due_daily_program_notifications(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.claim_due_daily_program_notifications() FROM PUBLIC;
GRANT ALL ON FUNCTION public.claim_due_daily_program_notifications() TO service_role;


--
-- Name: FUNCTION claim_due_general_alarm_notifications(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.claim_due_general_alarm_notifications() FROM PUBLIC;
GRANT ALL ON FUNCTION public.claim_due_general_alarm_notifications() TO service_role;


--
-- Name: FUNCTION claim_due_wake_up_notifications(p_call_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.claim_due_wake_up_notifications(p_call_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.claim_due_wake_up_notifications(p_call_id bigint) TO service_role;


--
-- Name: FUNCTION claim_emergency_duty_notification_attempts(p_notification_id bigint, p_assigner_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.claim_emergency_duty_notification_attempts(p_notification_id bigint, p_assigner_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.claim_emergency_duty_notification_attempts(p_notification_id bigint, p_assigner_user_id uuid) TO service_role;


--
-- Name: FUNCTION claim_emergency_notification_attempts(p_request_id bigint, p_requester_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.claim_emergency_notification_attempts(p_request_id bigint, p_requester_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.claim_emergency_notification_attempts(p_request_id bigint, p_requester_user_id uuid) TO service_role;


--
-- Name: FUNCTION claim_group_check_notifications(p_check_id bigint, p_requester_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.claim_group_check_notifications(p_check_id bigint, p_requester_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.claim_group_check_notifications(p_check_id bigint, p_requester_user_id uuid) TO service_role;


--
-- Name: FUNCTION claim_group_location_notifications(p_request_id bigint, p_requester_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.claim_group_location_notifications(p_request_id bigint, p_requester_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.claim_group_location_notifications(p_request_id bigint, p_requester_user_id uuid) TO service_role;


--
-- Name: FUNCTION claim_question_round_notifications(p_round_id bigint, p_requester_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.claim_question_round_notifications(p_round_id bigint, p_requester_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.claim_question_round_notifications(p_round_id bigint, p_requester_user_id uuid) TO service_role;


--
-- Name: FUNCTION claim_wake_up_notifications(p_call_id bigint, p_requester_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.claim_wake_up_notifications(p_call_id bigint, p_requester_user_id uuid) FROM PUBLIC;
GRANT ALL ON FUNCTION public.claim_wake_up_notifications(p_call_id bigint, p_requester_user_id uuid) TO service_role;


--
-- Name: FUNCTION clear_emergency_duty_after_role_change(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.clear_emergency_duty_after_role_change() FROM PUBLIC;


--
-- Name: FUNCTION clear_reader_layout_on_body_change(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.clear_reader_layout_on_body_change() FROM PUBLIC;


--
-- Name: TABLE group_checks; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.group_checks TO service_role;
GRANT SELECT ON TABLE public.group_checks TO authenticated;


--
-- Name: FUNCTION close_group_check(p_check_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.close_group_check(p_check_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.close_group_check(p_check_id bigint) TO authenticated;


--
-- Name: TABLE question_rounds; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.question_rounds TO service_role;
GRANT SELECT ON TABLE public.question_rounds TO authenticated;


--
-- Name: FUNCTION close_question_round(p_round_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.close_question_round(p_round_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.close_question_round(p_round_id bigint) TO authenticated;


--
-- Name: FUNCTION complete_emergency_duty_notification_attempt(p_attempt_id bigint, p_accepted boolean, p_error_code text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.complete_emergency_duty_notification_attempt(p_attempt_id bigint, p_accepted boolean, p_error_code text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.complete_emergency_duty_notification_attempt(p_attempt_id bigint, p_accepted boolean, p_error_code text) TO service_role;


--
-- Name: FUNCTION complete_emergency_notification_attempt(p_attempt_id bigint, p_accepted boolean, p_error_code text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.complete_emergency_notification_attempt(p_attempt_id bigint, p_accepted boolean, p_error_code text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.complete_emergency_notification_attempt(p_attempt_id bigint, p_accepted boolean, p_error_code text) TO service_role;


--
-- Name: FUNCTION complete_emergency_request(p_request_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.complete_emergency_request(p_request_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.complete_emergency_request(p_request_id bigint) TO authenticated;


--
-- Name: FUNCTION complete_general_alarm_notification_attempts(p_attempt_ids bigint[], p_accepted boolean, p_error_code text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.complete_general_alarm_notification_attempts(p_attempt_ids bigint[], p_accepted boolean, p_error_code text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.complete_general_alarm_notification_attempts(p_attempt_ids bigint[], p_accepted boolean, p_error_code text) TO service_role;


--
-- Name: FUNCTION enforce_emergency_send_restriction(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.enforce_emergency_send_restriction() FROM PUBLIC;


--
-- Name: FUNCTION enforce_registration_enabled(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.enforce_registration_enabled() FROM PUBLIC;


--
-- Name: FUNCTION ensure_trip_profile_bus_assignment(p_trip_id bigint, p_bus_id bigint, p_profile_id bigint, p_assignment_family_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.ensure_trip_profile_bus_assignment(p_trip_id bigint, p_bus_id bigint, p_profile_id bigint, p_assignment_family_id bigint) FROM PUBLIC;


--
-- Name: FUNCTION get_my_emergency_send_restriction(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.get_my_emergency_send_restriction() FROM PUBLIC;
GRANT ALL ON FUNCTION public.get_my_emergency_send_restriction() TO authenticated;


--
-- Name: FUNCTION get_organization_group_members(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.get_organization_group_members() FROM PUBLIC;
GRANT ALL ON FUNCTION public.get_organization_group_members() TO authenticated;


--
-- Name: FUNCTION get_registration_enabled(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.get_registration_enabled() FROM PUBLIC;
GRANT ALL ON FUNCTION public.get_registration_enabled() TO anon;
GRANT ALL ON FUNCTION public.get_registration_enabled() TO authenticated;


--
-- Name: FUNCTION get_trip_group_member_summaries(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.get_trip_group_member_summaries() FROM PUBLIC;
GRANT ALL ON FUNCTION public.get_trip_group_member_summaries() TO authenticated;


--
-- Name: FUNCTION is_admin(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.is_admin() FROM PUBLIC;
GRANT ALL ON FUNCTION public.is_admin() TO authenticated;


--
-- Name: FUNCTION is_organization_group_member(p_group_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.is_organization_group_member(p_group_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.is_organization_group_member(p_group_id bigint) TO authenticated;


--
-- Name: FUNCTION is_trip_group_leader(p_group_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.is_trip_group_leader(p_group_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.is_trip_group_leader(p_group_id bigint) TO authenticated;


--
-- Name: FUNCTION is_trip_group_member(p_group_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.is_trip_group_member(p_group_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.is_trip_group_member(p_group_id bigint) TO authenticated;


--
-- Name: FUNCTION is_trip_member(p_trip_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.is_trip_member(p_trip_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.is_trip_member(p_trip_id bigint) TO authenticated;


--
-- Name: FUNCTION list_emergency_dashboard(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.list_emergency_dashboard() FROM PUBLIC;
GRANT ALL ON FUNCTION public.list_emergency_dashboard() TO authenticated;


--
-- Name: FUNCTION list_my_emergency_duty_notifications(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.list_my_emergency_duty_notifications() FROM PUBLIC;
GRANT ALL ON FUNCTION public.list_my_emergency_duty_notifications() TO authenticated;


--
-- Name: FUNCTION list_my_emergency_messages(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.list_my_emergency_messages() FROM PUBLIC;
GRANT ALL ON FUNCTION public.list_my_emergency_messages() TO authenticated;


--
-- Name: FUNCTION mark_emergency_duty_notification_read(p_notification_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.mark_emergency_duty_notification_read(p_notification_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.mark_emergency_duty_notification_read(p_notification_id bigint) TO authenticated;


--
-- Name: FUNCTION mark_emergency_request_read(p_request_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.mark_emergency_request_read(p_request_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.mark_emergency_request_read(p_request_id bigint) TO authenticated;


--
-- Name: FUNCTION move_trip_profile_to_bus(p_trip_id bigint, p_bus_id bigint, p_profile_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.move_trip_profile_to_bus(p_trip_id bigint, p_bus_id bigint, p_profile_id bigint) FROM PUBLIC;


--
-- Name: FUNCTION open_question_round(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.open_question_round() FROM PUBLIC;
GRANT ALL ON FUNCTION public.open_question_round() TO authenticated;


--
-- Name: FUNCTION open_question_round(p_audience text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.open_question_round(p_audience text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.open_question_round(p_audience text) TO authenticated;


--
-- Name: FUNCTION open_question_round(p_target_member_type public.member_type); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.open_question_round(p_target_member_type public.member_type) FROM PUBLIC;
GRANT ALL ON FUNCTION public.open_question_round(p_target_member_type public.member_type) TO authenticated;


--
-- Name: FUNCTION parse_registration_birth_date(p_value jsonb); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.parse_registration_birth_date(p_value jsonb) FROM PUBLIC;


--
-- Name: FUNCTION prepare_bus_selection_notification(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.prepare_bus_selection_notification() FROM PUBLIC;


--
-- Name: FUNCTION prepare_group_check_notification(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.prepare_group_check_notification() FROM PUBLIC;


--
-- Name: FUNCTION prepare_group_location_notification(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.prepare_group_location_notification() FROM PUBLIC;


--
-- Name: FUNCTION protect_account_deletion(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.protect_account_deletion() FROM PUBLIC;


--
-- Name: FUNCTION queue_daily_program_item_push(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.queue_daily_program_item_push() FROM PUBLIC;


--
-- Name: FUNCTION reader_body_from_blocks(blocks jsonb); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.reader_body_from_blocks(blocks jsonb) FROM PUBLIC;


--
-- Name: FUNCTION register_push_notification_device(p_expo_push_token text, p_platform text, p_locale text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.register_push_notification_device(p_expo_push_token text, p_platform text, p_locale text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.register_push_notification_device(p_expo_push_token text, p_platform text, p_locale text) TO authenticated;


--
-- Name: FUNCTION register_push_notification_device(p_expo_push_token text, p_platform text, p_locale text, p_wake_up_channel_id text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.register_push_notification_device(p_expo_push_token text, p_platform text, p_locale text, p_wake_up_channel_id text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.register_push_notification_device(p_expo_push_token text, p_platform text, p_locale text, p_wake_up_channel_id text) TO authenticated;


--
-- Name: FUNCTION remove_profile_active_emergencies(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.remove_profile_active_emergencies() FROM PUBLIC;


--
-- Name: FUNCTION require_emergency_location_label(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.require_emergency_location_label() FROM PUBLIC;


--
-- Name: FUNCTION reset_presence_on_bus_change(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.reset_presence_on_bus_change() FROM PUBLIC;


--
-- Name: FUNCTION resolve_emergency_restriction_profile(p_user_id uuid, p_request_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.resolve_emergency_restriction_profile(p_user_id uuid, p_request_id bigint) FROM PUBLIC;


--
-- Name: FUNCTION respond_to_bus_boarding(p_boarding_id bigint, p_participant_id bigint, p_status public.bus_boarding_status); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.respond_to_bus_boarding(p_boarding_id bigint, p_participant_id bigint, p_status public.bus_boarding_status) FROM PUBLIC;
GRANT ALL ON FUNCTION public.respond_to_bus_boarding(p_boarding_id bigint, p_participant_id bigint, p_status public.bus_boarding_status) TO authenticated;


--
-- Name: TABLE group_check_responses; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.group_check_responses TO service_role;
GRANT SELECT ON TABLE public.group_check_responses TO authenticated;


--
-- Name: FUNCTION respond_to_group_check(p_check_id bigint, p_answer boolean); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.respond_to_group_check(p_check_id bigint, p_answer boolean) FROM PUBLIC;
GRANT ALL ON FUNCTION public.respond_to_group_check(p_check_id bigint, p_answer boolean) TO authenticated;


--
-- Name: FUNCTION respond_to_organization_group_location(p_request_id bigint, p_share boolean, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.respond_to_organization_group_location(p_request_id bigint, p_share boolean, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision) FROM PUBLIC;
GRANT ALL ON FUNCTION public.respond_to_organization_group_location(p_request_id bigint, p_share boolean, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision) TO authenticated;


--
-- Name: FUNCTION respond_to_trip_group_location(p_request_id bigint, p_share boolean, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.respond_to_trip_group_location(p_request_id bigint, p_share boolean, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision) FROM PUBLIC;
GRANT ALL ON FUNCTION public.respond_to_trip_group_location(p_request_id bigint, p_share boolean, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision) TO authenticated;


--
-- Name: FUNCTION respond_to_trip_guidance(p_guidance_id bigint, p_participant_id bigint, p_status public.trip_guidance_status); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.respond_to_trip_guidance(p_guidance_id bigint, p_participant_id bigint, p_status public.trip_guidance_status) FROM PUBLIC;
GRANT ALL ON FUNCTION public.respond_to_trip_guidance(p_guidance_id bigint, p_participant_id bigint, p_status public.trip_guidance_status) TO authenticated;


--
-- Name: FUNCTION select_trip_bus(p_trip_id bigint, p_bus_id bigint); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.select_trip_bus(p_trip_id bigint, p_bus_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION public.select_trip_bus(p_trip_id bigint, p_bus_id bigint) TO authenticated;


--
-- Name: TABLE anonymous_questions; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.anonymous_questions TO service_role;
GRANT SELECT ON TABLE public.anonymous_questions TO authenticated;


--
-- Name: FUNCTION set_anonymous_question_checked(p_question_id bigint, p_is_checked boolean); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.set_anonymous_question_checked(p_question_id bigint, p_is_checked boolean) FROM PUBLIC;
GRANT ALL ON FUNCTION public.set_anonymous_question_checked(p_question_id bigint, p_is_checked boolean) TO authenticated;


--
-- Name: FUNCTION set_trip_bus_presence(p_trip_id bigint, p_bus_id bigint, p_is_on_bus boolean); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.set_trip_bus_presence(p_trip_id bigint, p_bus_id bigint, p_is_on_bus boolean) FROM PUBLIC;
GRANT ALL ON FUNCTION public.set_trip_bus_presence(p_trip_id bigint, p_bus_id bigint, p_is_on_bus boolean) TO authenticated;


--
-- Name: FUNCTION start_group_check(p_question text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.start_group_check(p_question text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.start_group_check(p_question text) TO authenticated;


--
-- Name: FUNCTION submit_anonymous_question(p_round_id bigint, p_question text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.submit_anonymous_question(p_round_id bigint, p_question text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.submit_anonymous_question(p_round_id bigint, p_question text) TO authenticated;


--
-- Name: FUNCTION submit_emergency_request(p_target_team text, p_message text, p_location_label text, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.submit_emergency_request(p_target_team text, p_message text, p_location_label text, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision) FROM PUBLIC;
GRANT ALL ON FUNCTION public.submit_emergency_request(p_target_team text, p_message text, p_location_label text, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision) TO authenticated;


--
-- Name: FUNCTION sync_daily_program_items(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.sync_daily_program_items() FROM PUBLIC;


--
-- Name: FUNCTION sync_profile_names(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.sync_profile_names() FROM PUBLIC;


--
-- Name: FUNCTION unregister_push_notification_device(p_expo_push_token text); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.unregister_push_notification_device(p_expo_push_token text) FROM PUBLIC;
GRANT ALL ON FUNCTION public.unregister_push_notification_device(p_expo_push_token text) TO authenticated;


--
-- Name: FUNCTION validate_daily_program_item_push_schedule(); Type: ACL; Schema: public; Owner: postgres
--

REVOKE ALL ON FUNCTION public.validate_daily_program_item_push_schedule() FROM PUBLIC;


--
-- Name: FUNCTION apply_rls(wal jsonb, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO anon;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO authenticated;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO service_role;


--
-- Name: FUNCTION broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO postgres;
GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO dashboard_user;


--
-- Name: FUNCTION build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO postgres;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO anon;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO service_role;


--
-- Name: FUNCTION "cast"(val text, type_ regtype); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO postgres;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO dashboard_user;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO anon;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO authenticated;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO service_role;


--
-- Name: FUNCTION check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO postgres;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO anon;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO authenticated;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO service_role;


--
-- Name: FUNCTION check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO anon;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO authenticated;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO service_role;


--
-- Name: FUNCTION is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO postgres;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO anon;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO service_role;


--
-- Name: FUNCTION list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO dashboard_user;


--
-- Name: FUNCTION quote_wal2json(entity regclass); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO postgres;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO anon;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO authenticated;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO service_role;


--
-- Name: FUNCTION send(payload jsonb, event text, topic text, private boolean); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO dashboard_user;


--
-- Name: FUNCTION send_binary(payload bytea, event text, topic text, private boolean); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) TO dashboard_user;


--
-- Name: FUNCTION subscription_check_filters(); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO postgres;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO dashboard_user;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO anon;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO authenticated;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO service_role;


--
-- Name: FUNCTION to_regrole(role_name text); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO postgres;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO anon;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO authenticated;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO service_role;


--
-- Name: FUNCTION topic(); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.topic() TO postgres;
GRANT ALL ON FUNCTION realtime.topic() TO dashboard_user;


--
-- Name: FUNCTION wal2json_escape_identifier(name text); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.wal2json_escape_identifier(name text) TO postgres;
GRANT ALL ON FUNCTION realtime.wal2json_escape_identifier(name text) TO dashboard_user;


--
-- Name: FUNCTION http_request(); Type: ACL; Schema: supabase_functions; Owner: supabase_functions_admin
--

REVOKE ALL ON FUNCTION supabase_functions.http_request() FROM PUBLIC;
GRANT ALL ON FUNCTION supabase_functions.http_request() TO postgres;
GRANT ALL ON FUNCTION supabase_functions.http_request() TO anon;
GRANT ALL ON FUNCTION supabase_functions.http_request() TO authenticated;
GRANT ALL ON FUNCTION supabase_functions.http_request() TO service_role;


--
-- Name: FUNCTION _crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO service_role;


--
-- Name: FUNCTION create_secret(new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: FUNCTION update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: TABLE audit_log_entries; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.audit_log_entries TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.audit_log_entries TO postgres;
GRANT SELECT ON TABLE auth.audit_log_entries TO postgres WITH GRANT OPTION;


--
-- Name: TABLE custom_oauth_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.custom_oauth_providers TO postgres;
GRANT ALL ON TABLE auth.custom_oauth_providers TO dashboard_user;


--
-- Name: TABLE flow_state; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.flow_state TO postgres;
GRANT SELECT ON TABLE auth.flow_state TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.flow_state TO dashboard_user;


--
-- Name: TABLE identities; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.identities TO postgres;
GRANT SELECT ON TABLE auth.identities TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.identities TO dashboard_user;


--
-- Name: TABLE instances; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.instances TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.instances TO postgres;
GRANT SELECT ON TABLE auth.instances TO postgres WITH GRANT OPTION;


--
-- Name: TABLE mfa_amr_claims; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_amr_claims TO postgres;
GRANT SELECT ON TABLE auth.mfa_amr_claims TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_amr_claims TO dashboard_user;


--
-- Name: TABLE mfa_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_challenges TO postgres;
GRANT SELECT ON TABLE auth.mfa_challenges TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_challenges TO dashboard_user;


--
-- Name: TABLE mfa_factors; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_factors TO postgres;
GRANT SELECT ON TABLE auth.mfa_factors TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_factors TO dashboard_user;


--
-- Name: TABLE oauth_authorizations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_authorizations TO postgres;
GRANT ALL ON TABLE auth.oauth_authorizations TO dashboard_user;


--
-- Name: TABLE oauth_client_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_client_states TO postgres;
GRANT ALL ON TABLE auth.oauth_client_states TO dashboard_user;


--
-- Name: TABLE oauth_clients; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_clients TO postgres;
GRANT ALL ON TABLE auth.oauth_clients TO dashboard_user;


--
-- Name: TABLE oauth_consents; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_consents TO postgres;
GRANT ALL ON TABLE auth.oauth_consents TO dashboard_user;


--
-- Name: TABLE one_time_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.one_time_tokens TO postgres;
GRANT SELECT ON TABLE auth.one_time_tokens TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.one_time_tokens TO dashboard_user;


--
-- Name: TABLE refresh_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.refresh_tokens TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.refresh_tokens TO postgres;
GRANT SELECT ON TABLE auth.refresh_tokens TO postgres WITH GRANT OPTION;


--
-- Name: SEQUENCE refresh_tokens_id_seq; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO dashboard_user;
GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO postgres;


--
-- Name: TABLE saml_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_providers TO postgres;
GRANT SELECT ON TABLE auth.saml_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_providers TO dashboard_user;


--
-- Name: TABLE saml_relay_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_relay_states TO postgres;
GRANT SELECT ON TABLE auth.saml_relay_states TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_relay_states TO dashboard_user;


--
-- Name: TABLE schema_migrations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT SELECT ON TABLE auth.schema_migrations TO postgres WITH GRANT OPTION;


--
-- Name: TABLE sessions; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sessions TO postgres;
GRANT SELECT ON TABLE auth.sessions TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sessions TO dashboard_user;


--
-- Name: TABLE sso_domains; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_domains TO postgres;
GRANT SELECT ON TABLE auth.sso_domains TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_domains TO dashboard_user;


--
-- Name: TABLE sso_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_providers TO postgres;
GRANT SELECT ON TABLE auth.sso_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_providers TO dashboard_user;


--
-- Name: TABLE users; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.users TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.users TO postgres;
GRANT SELECT ON TABLE auth.users TO postgres WITH GRANT OPTION;


--
-- Name: TABLE webauthn_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.webauthn_challenges TO postgres;
GRANT ALL ON TABLE auth.webauthn_challenges TO dashboard_user;


--
-- Name: TABLE webauthn_credentials; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.webauthn_credentials TO postgres;
GRANT ALL ON TABLE auth.webauthn_credentials TO dashboard_user;


--
-- Name: TABLE pg_stat_statements; Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON TABLE extensions.pg_stat_statements TO postgres WITH GRANT OPTION;


--
-- Name: TABLE pg_stat_statements_info; Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON TABLE extensions.pg_stat_statements_info TO postgres WITH GRANT OPTION;


--
-- Name: SEQUENCE account_families_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.account_families_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.account_families_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.account_families_id_seq TO service_role;


--
-- Name: TABLE admin_push_messages; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.admin_push_messages TO service_role;


--
-- Name: SEQUENCE admin_push_messages_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.admin_push_messages_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.admin_push_messages_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.admin_push_messages_id_seq TO service_role;


--
-- Name: TABLE admin_push_notification_attempts; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.admin_push_notification_attempts TO service_role;


--
-- Name: SEQUENCE admin_push_notification_attempts_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.admin_push_notification_attempts_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.admin_push_notification_attempts_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.admin_push_notification_attempts_id_seq TO service_role;


--
-- Name: SEQUENCE anonymous_questions_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.anonymous_questions_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.anonymous_questions_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.anonymous_questions_id_seq TO service_role;


--
-- Name: SEQUENCE bus_boarding_escalations_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.bus_boarding_escalations_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.bus_boarding_escalations_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.bus_boarding_escalations_id_seq TO service_role;


--
-- Name: SEQUENCE bus_boarding_responses_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.bus_boarding_responses_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.bus_boarding_responses_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.bus_boarding_responses_id_seq TO service_role;


--
-- Name: SEQUENCE bus_boardings_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.bus_boardings_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.bus_boardings_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.bus_boardings_id_seq TO service_role;


--
-- Name: TABLE bus_selection_notifications; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.bus_selection_notifications TO service_role;


--
-- Name: TABLE bus_selection_push_attempts; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.bus_selection_push_attempts TO service_role;


--
-- Name: SEQUENCE bus_selection_push_attempts_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.bus_selection_push_attempts_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.bus_selection_push_attempts_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.bus_selection_push_attempts_id_seq TO service_role;


--
-- Name: SEQUENCE daily_program_items_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.daily_program_items_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.daily_program_items_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.daily_program_items_id_seq TO service_role;


--
-- Name: TABLE daily_program_push_attempts; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.daily_program_push_attempts TO service_role;


--
-- Name: SEQUENCE daily_program_push_attempts_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.daily_program_push_attempts_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.daily_program_push_attempts_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.daily_program_push_attempts_id_seq TO service_role;


--
-- Name: TABLE daily_program_push_jobs; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.daily_program_push_jobs TO service_role;


--
-- Name: SEQUENCE daily_program_push_jobs_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.daily_program_push_jobs_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.daily_program_push_jobs_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.daily_program_push_jobs_id_seq TO service_role;


--
-- Name: TABLE emergency_duty_notification_attempts; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.emergency_duty_notification_attempts TO service_role;


--
-- Name: SEQUENCE emergency_duty_notification_attempts_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.emergency_duty_notification_attempts_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.emergency_duty_notification_attempts_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.emergency_duty_notification_attempts_id_seq TO service_role;


--
-- Name: TABLE emergency_duty_notifications; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.emergency_duty_notifications TO service_role;
GRANT SELECT ON TABLE public.emergency_duty_notifications TO authenticated;


--
-- Name: SEQUENCE emergency_duty_notifications_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.emergency_duty_notifications_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.emergency_duty_notifications_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.emergency_duty_notifications_id_seq TO service_role;


--
-- Name: TABLE emergency_notification_attempts; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.emergency_notification_attempts TO service_role;


--
-- Name: SEQUENCE emergency_notification_attempts_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.emergency_notification_attempts_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.emergency_notification_attempts_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.emergency_notification_attempts_id_seq TO service_role;


--
-- Name: TABLE emergency_request_recipients; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.emergency_request_recipients TO service_role;
GRANT SELECT ON TABLE public.emergency_request_recipients TO authenticated;


--
-- Name: TABLE emergency_requests; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.emergency_requests TO service_role;
GRANT SELECT ON TABLE public.emergency_requests TO authenticated;


--
-- Name: SEQUENCE emergency_requests_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.emergency_requests_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.emergency_requests_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.emergency_requests_id_seq TO service_role;


--
-- Name: TABLE emergency_send_restrictions; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.emergency_send_restrictions TO service_role;


--
-- Name: SEQUENCE emergency_send_restrictions_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.emergency_send_restrictions_id_seq TO service_role;


--
-- Name: TABLE emergency_team_duties; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.emergency_team_duties TO service_role;
GRANT SELECT ON TABLE public.emergency_team_duties TO authenticated;


--
-- Name: TABLE general_alarm_notification_attempts; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.general_alarm_notification_attempts TO service_role;


--
-- Name: SEQUENCE general_alarm_notification_attempts_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.general_alarm_notification_attempts_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.general_alarm_notification_attempts_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.general_alarm_notification_attempts_id_seq TO service_role;


--
-- Name: TABLE group_check_push_attempts; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.group_check_push_attempts TO service_role;


--
-- Name: SEQUENCE group_check_push_attempts_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.group_check_push_attempts_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.group_check_push_attempts_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.group_check_push_attempts_id_seq TO service_role;


--
-- Name: SEQUENCE group_check_responses_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.group_check_responses_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.group_check_responses_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.group_check_responses_id_seq TO service_role;


--
-- Name: SEQUENCE group_checks_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.group_checks_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.group_checks_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.group_checks_id_seq TO service_role;


--
-- Name: TABLE group_location_push_attempts; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.group_location_push_attempts TO service_role;


--
-- Name: SEQUENCE group_location_push_attempts_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.group_location_push_attempts_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.group_location_push_attempts_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.group_location_push_attempts_id_seq TO service_role;


--
-- Name: TABLE lock_app; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.lock_app TO service_role;
GRANT SELECT ON TABLE public.lock_app TO anon;
GRANT SELECT ON TABLE public.lock_app TO authenticated;


--
-- Name: SEQUENCE organization_group_location_requests_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.organization_group_location_requests_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.organization_group_location_requests_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.organization_group_location_requests_id_seq TO service_role;


--
-- Name: TABLE organization_group_members; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.organization_group_members TO service_role;
GRANT SELECT ON TABLE public.organization_group_members TO authenticated;


--
-- Name: SEQUENCE organization_groups_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.organization_groups_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.organization_groups_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.organization_groups_id_seq TO service_role;


--
-- Name: SEQUENCE profiles_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.profiles_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.profiles_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.profiles_id_seq TO service_role;


--
-- Name: TABLE published_reader_documents; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.published_reader_documents TO service_role;
GRANT SELECT ON TABLE public.published_reader_documents TO anon;
GRANT SELECT ON TABLE public.published_reader_documents TO authenticated;


--
-- Name: TABLE push_notification_devices; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.push_notification_devices TO service_role;


--
-- Name: SEQUENCE push_notification_devices_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.push_notification_devices_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.push_notification_devices_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.push_notification_devices_id_seq TO service_role;


--
-- Name: TABLE question_round_push_attempts; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.question_round_push_attempts TO service_role;


--
-- Name: SEQUENCE question_round_push_attempts_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.question_round_push_attempts_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.question_round_push_attempts_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.question_round_push_attempts_id_seq TO service_role;


--
-- Name: SEQUENCE question_rounds_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.question_rounds_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.question_rounds_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.question_rounds_id_seq TO service_role;


--
-- Name: TABLE question_submission_limits; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.question_submission_limits TO service_role;


--
-- Name: TABLE reader_catalog_version; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.reader_catalog_version TO service_role;
GRANT SELECT ON TABLE public.reader_catalog_version TO anon;
GRANT SELECT ON TABLE public.reader_catalog_version TO authenticated;


--
-- Name: TABLE registration_settings; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.registration_settings TO service_role;
GRANT SELECT ON TABLE public.registration_settings TO authenticated;
GRANT SELECT ON TABLE public.registration_settings TO anon;


--
-- Name: TABLE religious_content_imports; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.religious_content_imports TO service_role;
GRANT SELECT ON TABLE public.religious_content_imports TO authenticated;


--
-- Name: TABLE role_assignment_audit; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.role_assignment_audit TO service_role;


--
-- Name: SEQUENCE role_assignment_audit_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.role_assignment_audit_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.role_assignment_audit_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.role_assignment_audit_id_seq TO service_role;


--
-- Name: TABLE screen_capture_settings; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.screen_capture_settings TO service_role;
GRANT SELECT ON TABLE public.screen_capture_settings TO anon;
GRANT SELECT ON TABLE public.screen_capture_settings TO authenticated;


--
-- Name: SEQUENCE trip_buses_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.trip_buses_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.trip_buses_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.trip_buses_id_seq TO service_role;


--
-- Name: SEQUENCE trip_daily_programs_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.trip_daily_programs_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.trip_daily_programs_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.trip_daily_programs_id_seq TO service_role;


--
-- Name: SEQUENCE trip_group_location_requests_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.trip_group_location_requests_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.trip_group_location_requests_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.trip_group_location_requests_id_seq TO service_role;


--
-- Name: TABLE trip_group_members; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.trip_group_members TO service_role;
GRANT SELECT ON TABLE public.trip_group_members TO authenticated;


--
-- Name: SEQUENCE trip_groups_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.trip_groups_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.trip_groups_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.trip_groups_id_seq TO service_role;


--
-- Name: SEQUENCE trip_guidance_responses_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.trip_guidance_responses_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.trip_guidance_responses_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.trip_guidance_responses_id_seq TO service_role;


--
-- Name: SEQUENCE trip_guidance_updates_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.trip_guidance_updates_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.trip_guidance_updates_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.trip_guidance_updates_id_seq TO service_role;


--
-- Name: SEQUENCE trip_navigation_destinations_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.trip_navigation_destinations_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.trip_navigation_destinations_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.trip_navigation_destinations_id_seq TO service_role;


--
-- Name: TABLE trip_navigation_state; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.trip_navigation_state TO service_role;
GRANT SELECT ON TABLE public.trip_navigation_state TO authenticated;


--
-- Name: SEQUENCE trip_participants_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.trip_participants_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.trip_participants_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.trip_participants_id_seq TO service_role;


--
-- Name: SEQUENCE trips_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.trips_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.trips_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.trips_id_seq TO service_role;


--
-- Name: TABLE wake_up_call_recipients; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.wake_up_call_recipients TO service_role;
GRANT SELECT ON TABLE public.wake_up_call_recipients TO authenticated;


--
-- Name: SEQUENCE wake_up_calls_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.wake_up_calls_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.wake_up_calls_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.wake_up_calls_id_seq TO service_role;


--
-- Name: TABLE wake_up_notification_attempts; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,REFERENCES,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE public.wake_up_notification_attempts TO service_role;


--
-- Name: SEQUENCE wake_up_notification_attempts_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT UPDATE ON SEQUENCE public.wake_up_notification_attempts_id_seq TO anon;
GRANT UPDATE ON SEQUENCE public.wake_up_notification_attempts_id_seq TO authenticated;
GRANT UPDATE ON SEQUENCE public.wake_up_notification_attempts_id_seq TO service_role;


--
-- Name: TABLE messages; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages TO postgres;
GRANT ALL ON TABLE realtime.messages TO dashboard_user;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO anon;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO authenticated;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO service_role;


--
-- Name: TABLE messages_2026_11_29; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages_2026_11_29 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_11_29 TO dashboard_user;


--
-- Name: TABLE messages_2026_11_30; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages_2026_11_30 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_11_30 TO dashboard_user;


--
-- Name: TABLE messages_2026_12_01; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages_2026_12_01 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_12_01 TO dashboard_user;


--
-- Name: TABLE messages_2026_12_02; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages_2026_12_02 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_12_02 TO dashboard_user;


--
-- Name: TABLE messages_2026_12_03; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages_2026_12_03 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_12_03 TO dashboard_user;


--
-- Name: TABLE schema_migrations; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.schema_migrations TO postgres;
GRANT ALL ON TABLE realtime.schema_migrations TO dashboard_user;


--
-- Name: TABLE subscription; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.subscription TO postgres;
GRANT ALL ON TABLE realtime.subscription TO dashboard_user;
GRANT SELECT ON TABLE realtime.subscription TO anon;
GRANT SELECT ON TABLE realtime.subscription TO authenticated;
GRANT SELECT ON TABLE realtime.subscription TO service_role;


--
-- Name: SEQUENCE subscription_id_seq; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO postgres;
GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO dashboard_user;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO anon;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO authenticated;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO service_role;


--
-- Name: TABLE buckets; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.buckets TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE storage.buckets TO service_role;
GRANT ALL ON TABLE storage.buckets TO authenticated;
GRANT ALL ON TABLE storage.buckets TO anon;


--
-- Name: TABLE buckets_analytics; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.buckets_analytics TO service_role;
GRANT ALL ON TABLE storage.buckets_analytics TO authenticated;
GRANT ALL ON TABLE storage.buckets_analytics TO anon;


--
-- Name: TABLE buckets_vectors; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.buckets_vectors TO service_role;
GRANT SELECT ON TABLE storage.buckets_vectors TO authenticated;
GRANT SELECT ON TABLE storage.buckets_vectors TO anon;


--
-- Name: TABLE iceberg_namespaces; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.iceberg_namespaces TO service_role;
GRANT SELECT ON TABLE storage.iceberg_namespaces TO authenticated;
GRANT SELECT ON TABLE storage.iceberg_namespaces TO anon;


--
-- Name: TABLE iceberg_tables; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.iceberg_tables TO service_role;
GRANT SELECT ON TABLE storage.iceberg_tables TO authenticated;
GRANT SELECT ON TABLE storage.iceberg_tables TO anon;


--
-- Name: TABLE objects; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.objects TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE storage.objects TO service_role;
GRANT ALL ON TABLE storage.objects TO authenticated;
GRANT ALL ON TABLE storage.objects TO anon;


--
-- Name: TABLE s3_multipart_uploads; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO anon;


--
-- Name: TABLE s3_multipart_uploads_parts; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads_parts TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO anon;


--
-- Name: TABLE vector_indexes; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.vector_indexes TO service_role;
GRANT SELECT ON TABLE storage.vector_indexes TO authenticated;
GRANT SELECT ON TABLE storage.vector_indexes TO anon;


--
-- Name: TABLE hooks; Type: ACL; Schema: supabase_functions; Owner: supabase_functions_admin
--

GRANT ALL ON TABLE supabase_functions.hooks TO postgres;
GRANT ALL ON TABLE supabase_functions.hooks TO anon;
GRANT ALL ON TABLE supabase_functions.hooks TO authenticated;
GRANT ALL ON TABLE supabase_functions.hooks TO service_role;


--
-- Name: SEQUENCE hooks_id_seq; Type: ACL; Schema: supabase_functions; Owner: supabase_functions_admin
--

GRANT ALL ON SEQUENCE supabase_functions.hooks_id_seq TO postgres;
GRANT ALL ON SEQUENCE supabase_functions.hooks_id_seq TO anon;
GRANT ALL ON SEQUENCE supabase_functions.hooks_id_seq TO authenticated;
GRANT ALL ON SEQUENCE supabase_functions.hooks_id_seq TO service_role;


--
-- Name: TABLE migrations; Type: ACL; Schema: supabase_functions; Owner: supabase_functions_admin
--

GRANT ALL ON TABLE supabase_functions.migrations TO postgres;
GRANT ALL ON TABLE supabase_functions.migrations TO anon;
GRANT ALL ON TABLE supabase_functions.migrations TO authenticated;
GRANT ALL ON TABLE supabase_functions.migrations TO service_role;


--
-- Name: TABLE secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.secrets TO service_role;


--
-- Name: TABLE decrypted_secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.decrypted_secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.decrypted_secrets TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON SEQUENCES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON FUNCTIONS TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON TABLES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT UPDATE ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT UPDATE ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT UPDATE ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: supabase_functions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA supabase_functions GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA supabase_functions GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA supabase_functions GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA supabase_functions GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: supabase_functions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA supabase_functions GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA supabase_functions GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA supabase_functions GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA supabase_functions GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: supabase_functions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA supabase_functions GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA supabase_functions GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA supabase_functions GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA supabase_functions GRANT ALL ON TABLES TO service_role;


--
-- Name: issue_graphql_placeholder; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_graphql_placeholder ON sql_drop
         WHEN TAG IN ('DROP EXTENSION')
   EXECUTE FUNCTION extensions.set_graphql_placeholder();


ALTER EVENT TRIGGER issue_graphql_placeholder OWNER TO supabase_admin;

--
-- Name: issue_pg_cron_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_cron_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_cron_access();


ALTER EVENT TRIGGER issue_pg_cron_access OWNER TO supabase_admin;

--
-- Name: issue_pg_graphql_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_graphql_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_graphql_access();


ALTER EVENT TRIGGER issue_pg_graphql_access OWNER TO supabase_admin;

--
-- Name: issue_pg_net_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_net_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_net_access();


ALTER EVENT TRIGGER issue_pg_net_access OWNER TO supabase_admin;

--
-- Name: pgrst_ddl_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_ddl_watch ON ddl_command_end
   EXECUTE FUNCTION extensions.pgrst_ddl_watch();


ALTER EVENT TRIGGER pgrst_ddl_watch OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_drop_watch ON sql_drop
   EXECUTE FUNCTION extensions.pgrst_drop_watch();


ALTER EVENT TRIGGER pgrst_drop_watch OWNER TO supabase_admin;

--
-- PostgreSQL database dump complete
--

\unrestrict l35WVpLdHBsblb2uk37LSFjfWx7uCnvDTHRfSOSMmPaBDiu2sug0I9Jf7h6Cxz7
