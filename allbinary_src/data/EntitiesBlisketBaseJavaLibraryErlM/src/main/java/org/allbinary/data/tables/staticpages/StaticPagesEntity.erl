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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, basicItemData}, 'BasicItemData':getInstance()),
    put({This, 'TABLENAME'}, "staticpages"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'StaticPagesDbInitInfo':new()),
        init_fields(This),
        (get({This, '$class'})):setTableName(This, get({This, 'TABLENAME'})).

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N66329) -> (get({Target_N66329, '$class'})):contains(Target_N66329, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66459) -> (get({Target_N66459, '$class'})):contains(Target_N66459, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E);
                false -> ok
            end
        end.

getFile(This, Store, Keywords) when (is_list(Store) orelse Store =:= undefined), (is_list(Keywords) orelse Keywords =:= undefined) ->
        WhereHashMap = (fun(Target_N66660) -> (get({Target_N66660, '$class'})):createHashMap(Target_N66660) end)('StdUtil':getInstance()),
        (get({WhereHashMap, '$class'})):put(WhereHashMap, get({'StoreFrontData':getInstance(), 'NAME'}), Store),
        (get({WhereHashMap, '$class'})):put(WhereHashMap, get({get({This, basicItemData}), 'KEYWORDS'}), Keywords),
        File = 'AbSqlBean':getField(This, WhereHashMap, get(allbinary_java:static_key('SearchData', 'PAGE'))),
        File;
getFile(This, Argument1, Argument2) ->
    'AbSqlBean':getFile(This, Argument1, Argument2).

delete(This, Keywords) when (is_list(Keywords) orelse Keywords =:= undefined) ->
        'AbSqlBean':deleteWhere(This, get({get({This, basicItemData}), 'KEYWORDS'}), Keywords);
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

dropTable(This) ->
        ReturnStr = 'AbSqlBean':dropTable(This),
        ReturnStr.

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, get({get({This, basicItemData}), 'KEYWORDS'}), (get({UpdatedValues, '$class'})):get(UpdatedValues, get({get({This, basicItemData}), 'KEYWORDS'})), UpdatedValues).

createTableStatement(This) ->
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N67297) -> (get({Target_N67297, '$class'})):append(Target_N67297, get({get({This, sqlStrings}), 'END'})) end)((fun(Target_N67304) -> (get({Target_N67304, '$class'})):append(Target_N67304, get({get({This, basicItemData}), 'KEYWORDS'})) end)((fun(Target_N67311) -> (get({Target_N67311, '$class'})):append(Target_N67311, get({'CommonSeps':getInstance(), 'COMMA_SEP'})) end)((fun(Target_N67318) -> (get({Target_N67318, '$class'})):append(Target_N67318, get({'StoreFrontData':getInstance(), 'NAME'})) end)((fun(Target_N67325) -> (get({Target_N67325, '$class'})):append(Target_N67325, get({get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N67332) -> (get({Target_N67332, '$class'})):append(Target_N67332, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67339) -> (get({Target_N67339, '$class'})):append(Target_N67339, get(allbinary_java:static_key('SearchData', 'PAGE'))) end)((fun(Target_N67346) -> (get({Target_N67346, '$class'})):append(Target_N67346, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67353) -> (get({Target_N67353, '$class'})):append(Target_N67353, get({get({This, basicItemData}), 'KEYWORDS'})) end)((fun(Target_N67360) -> (get({Target_N67360, '$class'})):append(Target_N67360, get({get({This, sqlTypeStrings}), 'SIXTY_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67367) -> (get({Target_N67367, '$class'})):append(Target_N67367, get({'StoreFrontData':getInstance(), 'NAME'})) end)((fun(Target_N67374) -> (get({Target_N67374, '$class'})):append(Target_N67374, get({get({This, sqlStrings}), 'START'})) end)((fun(Target_N67381) -> (get({Target_N67381, '$class'})):append(Target_N67381, get({This, 'TABLENAME'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)).

