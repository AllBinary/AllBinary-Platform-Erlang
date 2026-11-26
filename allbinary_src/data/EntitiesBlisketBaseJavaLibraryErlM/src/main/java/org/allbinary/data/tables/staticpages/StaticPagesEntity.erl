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
% package org.allbinary.data.tables.staticpages
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.init.db.StaticPagesDbInitInfo
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.control.search.SearchData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StaticPagesEntity').
-allbinary_package('org.allbinary.data.tables.staticpages').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements StaticPagesEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['StaticPagesEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    erlang:put({This, 'TABLENAME'}, "staticpages"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'StaticPagesDbInitInfo':new()),
        init_fields(This),
        (erlang:get({This, '$class'})):setTableName(This, erlang:get({This, 'TABLENAME'})).

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N66329) -> (erlang:get({Target_N66329, '$class'})):contains(Target_N66329, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66388) -> (erlang:get({Target_N66388, '$class'})):putF(Target_N66388, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT'))) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66459) -> (erlang:get({Target_N66459, '$class'})):contains(Target_N66459, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66518) -> (erlang:get({Target_N66518, '$class'})):put(Target_N66518, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

getFile(This, Store, Keywords) when (is_list(Store) orelse Store =:= undefined), (is_list(Keywords) orelse Keywords =:= undefined) ->
        WhereHashMap = (fun(Target_N66660) -> (erlang:get({Target_N66660, '$class'})):createHashMap(Target_N66660) end)('StdUtil':getInstance()),
        (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), Store),
        (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'}), Keywords),
        File = 'AbSqlBean':getField(This, WhereHashMap, erlang:get(allbinary_java:static_key('SearchData', 'PAGE'))),
        File;
getFile(This, Argument1, Argument2) ->
    'AbSqlBean':getFile(This, Argument1, Argument2).

delete(This, Keywords) when (is_list(Keywords) orelse Keywords =:= undefined) ->
        'AbSqlBean':deleteWhere(This, erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'}), Keywords);
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

dropTable(This) ->
        ReturnStr = 'AbSqlBean':dropTable(This),
        ReturnStr.

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'}), (erlang:get({UpdatedValues, '$class'})):get(UpdatedValues, erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'})), UpdatedValues).

createTableStatement(This) ->
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N67297) -> (erlang:get({Target_N67297, '$class'})):append(Target_N67297, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N67304) -> (erlang:get({Target_N67304, '$class'})):append(Target_N67304, erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'})) end)((fun(Target_N67311) -> (erlang:get({Target_N67311, '$class'})):append(Target_N67311, erlang:get({'CommonSeps':getInstance(), 'COMMA_SEP'})) end)((fun(Target_N67318) -> (erlang:get({Target_N67318, '$class'})):append(Target_N67318, erlang:get({'StoreFrontData':getInstance(), 'NAME'})) end)((fun(Target_N67325) -> (erlang:get({Target_N67325, '$class'})):append(Target_N67325, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N67332) -> (erlang:get({Target_N67332, '$class'})):append(Target_N67332, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67339) -> (erlang:get({Target_N67339, '$class'})):append(Target_N67339, erlang:get(allbinary_java:static_key('SearchData', 'PAGE'))) end)((fun(Target_N67346) -> (erlang:get({Target_N67346, '$class'})):append(Target_N67346, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67353) -> (erlang:get({Target_N67353, '$class'})):append(Target_N67353, erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'})) end)((fun(Target_N67360) -> (erlang:get({Target_N67360, '$class'})):append(Target_N67360, erlang:get({erlang:get({This, sqlTypeStrings}), 'SIXTY_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67367) -> (erlang:get({Target_N67367, '$class'})):append(Target_N67367, erlang:get({'StoreFrontData':getInstance(), 'NAME'})) end)((fun(Target_N67374) -> (erlang:get({Target_N67374, '$class'})):append(Target_N67374, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N67381) -> (erlang:get({Target_N67381, '$class'})):append(Target_N67381, erlang:get({This, 'TABLENAME'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

