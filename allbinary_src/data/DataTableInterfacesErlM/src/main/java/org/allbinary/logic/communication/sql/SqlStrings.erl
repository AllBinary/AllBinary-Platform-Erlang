% Generated Code Do Not Modify
% package org.allbinary.logic.communication.sql
% import org.allbinary.string.CommonSeps

-module('SqlStrings').
-allbinary_package('org.allbinary.logic.communication.sql').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SqlStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'CREATE_DATABASE'}, "CREATE DATABASE "),
    erlang:put({This, 'DROP_TABLE'}, "DROP TABLE "),
    erlang:put({This, 'CREATE_TABLE'}, "CREATE TABLE "),
    erlang:put({This, 'START'}, " ("),
    erlang:put({This, 'SELECT'}, "SELECT "),
    erlang:put({This, 'FROM'}, " FROM "),
    erlang:put({This, 'SELECT_ALL'}, "SELECT *"),
    erlang:put({This, 'WHERE'}, " WHERE "),
    erlang:put({This, 'AND'}, " AND "),
    erlang:put({This, 'UPDATE'}, "UPDATE "),
    erlang:put({This, 'SET'}, " SET "),
    erlang:put({This, 'SELECT_ALL_FROM'}, allbinary_java:string_concat([erlang:get({This, 'SELECT_ALL'}), erlang:get({This, 'FROM'})])),
    erlang:put({This, 'DELETE'}, "DELETE"),
    erlang:put({This, 'LIKE_QUOTE'}, " LIKE \""),
    erlang:put({This, 'INSERT_INTO'}, "INSERT INTO "),
    erlang:put({This, 'VALUES'}, " VALUES ('"),
    erlang:put({This, 'ORDER_BY'}, "ORDER BY"),
    erlang:put({This, 'COUNT'}, "COUNT("),
    erlang:put({This, 'ASC'}, "ASC"),
    erlang:put({This, 'DESC'}, "DESC"),
    erlang:put({This, 'PRIMARY_KEY'}, "PRIMARY KEY("),
    erlang:put({This, 'END'}, ") )"),
    erlang:put({This, 'EQUAL_QUOTE'}, " = \""),
    erlang:put({This, 'CLOSE_QUOTE'}, erlang:get({'CommonSeps':getInstance(), 'QUOTE'})),
    erlang:put({This, 'EQUAL_QUOTE_NO_SPACE'}, "=\""),
    erlang:put({This, 'ESCAPE'}, "\\"),
    erlang:put({This, 'DOUBLE_ESCAPE'}, "\\\\"),
    erlang:put({This, 'MORE_THAN_QUOTE'}, " > \""),
    erlang:put({This, 'LESS_THAN_QUOTE'}, " < \""),
    erlang:put({This, 'SINGLE_QUOTE_COMMA_SEP'}, "','"),
    erlang:put({This, 'ID'}, "ID"),
    erlang:put({This, 'SQL_STATEMENT_LABEL'}, "SQL Statement: "),
    erlang:put({This, 'COLUMN_VALUE'}, "\nColumn Value: "),
    erlang:put({This, 'CREATE_RETURN'}, " Created Successfully"),
    erlang:put({This, 'FIELD_VALUE'}, "\nField Value: "),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('SqlStrings', instance)).

