% 
% AllBinary Open License Version 1 
% Copyright (c) 2002 AllBinary 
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
% package org.allbinary.data.tables.generator
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker

-module('IdGeneratorEntity').
-allbinary_package('org.allbinary.data.tables.generator').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements IdGeneratorEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['IdGeneratorEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tableName}, "idgenerator"),
    allbinary_java:init_field(This, tableData, undefined),
    erlang:put({This, 'NAME'}, "NAME"),
    erlang:put({This, 'VALUE'}, "VALUE"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        erlang:put({This, tableData}, (fun(Target_N66076) -> (erlang:get({Target_N66076, '$class'})):toString(Target_N66076) end)((fun(Target_N66083) -> (erlang:get({Target_N66083, '$class'})):append(Target_N66083, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N66090) -> (erlang:get({Target_N66090, '$class'})):append(Target_N66090, erlang:get({This, 'NAME'})) end)((fun(Target_N66097) -> (erlang:get({Target_N66097, '$class'})):append(Target_N66097, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N66109) -> (erlang:get({Target_N66109, '$class'})):append(Target_N66109, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N66116) -> (erlang:get({Target_N66116, '$class'})):append(Target_N66116, erlang:get({This, 'VALUE'})) end)((fun(Target_N66123) -> (erlang:get({Target_N66123, '$class'})):append(Target_N66123, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N66130) -> (erlang:get({Target_N66130, '$class'})):append(Target_N66130, erlang:get({This, 'NAME'})) end)((fun(Target_N66137) -> (erlang:get({Target_N66137, '$class'})):append(Target_N66137, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N66144) -> (erlang:get({Target_N66144, '$class'})):append(Target_N66144, erlang:get({This, tableName})) end)((fun(Target_N66151) -> (erlang:get({Target_N66151, '$class'})):append(Target_N66151, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'})) end)('StringMaker':new())))))))))))),
        'AbSqlBean':setTableName(This, erlang:get({This, tableName})).

% throws Exception
get(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        KeysAndValues = (fun(Target_N66421) -> (erlang:get({Target_N66421, '$class'})):createHashMap(Target_N66421) end)('StdUtil':getInstance()),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({This, 'NAME'}), Name),
        HashMap = 'AbSqlBean':getRow(This, KeysAndValues),
        case ((fun(Target_N66559) -> (erlang:get({Target_N66559, '$class'})):compareTo(Target_N66559, Name) end)(((erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({This, 'NAME'})))) =/= 0) of
            true ->
            erlang:error({'Exception', "results do not match"});
            false -> ok
        end,
        Value = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({This, 'VALUE'})),
        list_to_integer(Value);
get(This, Argument1) ->
    'AbSqlBean':get(This, Argument1).

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            (fun(Target_N66862) -> (erlang:get({Target_N66862, '$class'})):putF(Target_N66862, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT'))) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66930) -> (erlang:get({Target_N66930, '$class'})):put(Target_N66930, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E) end)(erlang:get({This, logUtil}))
        end.

delete(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, erlang:get({This, 'NAME'}), Value),
            (fun(Target_N67106) -> (erlang:get({Target_N67106, '$class'})):putF(Target_N67106, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get({erlang:get({This, commonStrings}), delete})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67185) -> (erlang:get({Target_N67185, '$class'})):put(Target_N67185, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), delete}), E) end)(erlang:get({This, logUtil}))
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

update(This, Name, Value) when (is_list(Name) orelse Name =:= undefined) ->
        Map = (fun(Target_N67342) -> (erlang:get({Target_N67342, '$class'})):createHashMap(Target_N67342) end)('StdUtil':getInstance()),
        (erlang:get({Map, '$class'})):put(Map, erlang:get({This, 'NAME'}), Name),
        (erlang:get({Map, '$class'})):put(Map, erlang:get({This, 'VALUE'}), Value),
        (erlang:get({This, '$class'})):update(This, Map);
update(This, Argument1, Argument2) ->
    'AbSqlBean':update(This, Argument1, Argument2).

update(This, HashMap) ->
        'AbSqlBean':updateWhere(This, erlang:get({This, 'NAME'}), (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({This, 'NAME'})), HashMap).

createTable(This) ->
        ReturnStr = 'AbSqlBean':createTable(This, erlang:get({This, tableData})),
        ReturnStr.

dropTable(This) ->
        'AbSqlBean':dropTable(This).

deleteWhere(This, Key, Value) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        'AbSqlBean':deleteWhere(This, Key, Value);
deleteWhere(This, Argument1, Argument2) ->
    'AbSqlBean':deleteWhere(This, Argument1, Argument2).

