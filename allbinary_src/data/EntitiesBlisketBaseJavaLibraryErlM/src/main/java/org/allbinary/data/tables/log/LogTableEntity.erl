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
% package org.allbinary.data.tables.log
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.LogDbInitInfo
% import org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList

-module('LogTableEntity').
-allbinary_package('org.allbinary.data.tables.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements LogTableEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['LogTableEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, tableName}, "log"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'LogDbInitInfo':new()),
        init_fields(This),
        (erlang:get({This, '$class'})):setTableName(This, erlang:get({This, tableName})).

createTableStatement(This) ->
        AbeHttpRequestInfoData = 'AbeHttpRequestInfoData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N66014) -> (erlang:get({Target_N66014, '$class'})):append(Target_N66014, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N66021) -> (erlang:get({Target_N66021, '$class'})):append(Target_N66021, erlang:get({erlang:get({This, sqlStrings}), 'ID'})) end)((fun(Target_N66028) -> (erlang:get({Target_N66028, '$class'})):append(Target_N66028, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N66035) -> (erlang:get({Target_N66035, '$class'})):append(Target_N66035, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N66042) -> (erlang:get({Target_N66042, '$class'})):append(Target_N66042, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N66049) -> (erlang:get({Target_N66049, '$class'})):append(Target_N66049, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N66056) -> (erlang:get({Target_N66056, '$class'})):append(Target_N66056, erlang:get({AbeHttpRequestInfoData, 'REMOTE_PORT'})) end)((fun(Target_N66063) -> (erlang:get({Target_N66063, '$class'})):append(Target_N66063, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N66070) -> (erlang:get({Target_N66070, '$class'})):append(Target_N66070, erlang:get({AbeHttpRequestInfoData, 'REQUEST_FILE_PATH'})) end)((fun(Target_N66077) -> (erlang:get({Target_N66077, '$class'})):append(Target_N66077, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N66084) -> (erlang:get({Target_N66084, '$class'})):append(Target_N66084, erlang:get({AbeHttpRequestInfoData, 'REMOTE_ADDRESS'})) end)((fun(Target_N66091) -> (erlang:get({Target_N66091, '$class'})):append(Target_N66091, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN'})) end)((fun(Target_N66098) -> (erlang:get({Target_N66098, '$class'})):append(Target_N66098, erlang:get({AbeHttpRequestInfoData, 'REMOTE_HOST'})) end)((fun(Target_N66105) -> (erlang:get({Target_N66105, '$class'})):append(Target_N66105, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N66112) -> (erlang:get({Target_N66112, '$class'})):append(Target_N66112, erlang:get({AbeHttpRequestInfoData, 'HTTP_USER_AGENT'})) end)((fun(Target_N66119) -> (erlang:get({Target_N66119, '$class'})):append(Target_N66119, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N66126) -> (erlang:get({Target_N66126, '$class'})):append(Target_N66126, erlang:get({erlang:get({This, sqlStrings}), 'ID'})) end)((fun(Target_N66133) -> (erlang:get({Target_N66133, '$class'})):append(Target_N66133, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N66140) -> (erlang:get({Target_N66140, '$class'})):append(Target_N66140, erlang:get({This, tableName})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

deleteWhere(This, Key, Value) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        'AbSqlBean':deleteWhere(This, Key, Value);
deleteWhere(This, Argument1, Argument2) ->
    'AbSqlBean':deleteWhere(This, Argument1, Argument2).

insert(This, Values) ->
        'AbSqlBean':insert(This, Values).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

