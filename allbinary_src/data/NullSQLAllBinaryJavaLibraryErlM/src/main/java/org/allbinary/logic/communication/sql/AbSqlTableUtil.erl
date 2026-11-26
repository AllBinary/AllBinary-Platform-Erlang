%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.logic.communication.sql
% import org.allbinary.business.installer.Portion
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('AbSqlTableUtil').
-allbinary_package('org.allbinary.logic.communication.sql').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AbSqlTableUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'TABLE_LABEL'}, "Table: "),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, sqlStrings}, 'SqlStrings':getInstance()),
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
        erlang:get(allbinary_java:static_key('AbSqlTableUtil', instance)).

backupTable(This, AbSqlTable) ->
        TableName = (erlang:get({AbSqlTable, '$class'})):getTableName(AbSqlTable),
        allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'TABLE_LABEL'}), TableName]), " Backup Failed"]).

restoreTable(This, AbSqlTable, Portion) ->
        TableName = (erlang:get({AbSqlTable, '$class'})):getTableName(AbSqlTable),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'TABLE_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, TableName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Restoration Failed"),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

