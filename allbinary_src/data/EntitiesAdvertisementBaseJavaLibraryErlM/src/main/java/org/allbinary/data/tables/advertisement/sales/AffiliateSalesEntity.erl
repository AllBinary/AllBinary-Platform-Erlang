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
% package org.allbinary.data.tables.advertisement.sales
% import java.util.HashMap
% import org.allbinary.business.DynamicObjectData
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.business.user.group.GroupData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AffiliateSalesEntity').
-allbinary_package('org.allbinary.data.tables.advertisement.sales').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AffiliateSalesEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['AffiliateSalesEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tableName}, "affiliate"),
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
        (erlang:get({This, '$class'})):setTableName(This, erlang:get({This, tableName})).

delete(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), Value),
            case (fun(Target_N66243) -> (erlang:get({Target_N66243, '$class'})):contains(Target_N66243, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66302) -> (erlang:get({Target_N66302, '$class'})):putF(Target_N66302, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get({erlang:get({This, commonStrings}), delete})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66384) -> (erlang:get({Target_N66384, '$class'})):contains(Target_N66384, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66443) -> (erlang:get({Target_N66443, '$class'})):put(Target_N66443, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), delete}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

createTableStatement(This) ->
        EntryData = 'EntryData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'START'})),
        (fun(Target_N66792) -> (erlang:get({Target_N66792, '$class'})):append(Target_N66792, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N66799) -> (erlang:get({Target_N66799, '$class'})):append(Target_N66799, erlang:get({EntryData, 'ID'})) end)((fun(Target_N66806) -> (erlang:get({Target_N66806, '$class'})):append(Target_N66806, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N66813) -> (erlang:get({Target_N66813, '$class'})):append(Target_N66813, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N66820) -> (erlang:get({Target_N66820, '$class'})):append(Target_N66820, erlang:get({EntryData, 'LASTMODIFIED'})) end)((fun(Target_N66827) -> (erlang:get({Target_N66827, '$class'})):append(Target_N66827, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N66834) -> (erlang:get({Target_N66834, '$class'})):append(Target_N66834, erlang:get({EntryData, 'TIMECREATED'})) end)((fun(Target_N66841) -> (erlang:get({Target_N66841, '$class'})):append(Target_N66841, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N66848) -> (erlang:get({Target_N66848, '$class'})):append(Target_N66848, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME'))) end)((fun(Target_N66855) -> (erlang:get({Target_N66855, '$class'})):append(Target_N66855, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N66862) -> (erlang:get({Target_N66862, '$class'})):append(Target_N66862, erlang:get(allbinary_java:static_key('GroupData', 'NAME'))) end)((fun(Target_N66874) -> (erlang:get({Target_N66874, '$class'})):append(Target_N66874, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N66881) -> (erlang:get({Target_N66881, '$class'})):append(Target_N66881, erlang:get({'StoreFrontData':getInstance(), 'NAME'})) end)((fun(Target_N66888) -> (erlang:get({Target_N66888, '$class'})):append(Target_N66888, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({EntryData, 'ID'})))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        ReturnStr = 'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)),
        ReturnStr.

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, erlang:get({'EntryData':getInstance(), 'ID'}), (erlang:get({UpdatedValues, '$class'})):get(UpdatedValues, erlang:get({'EntryData':getInstance(), 'ID'})), UpdatedValues).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

insert(This, Values) ->
        'AbSqlBean':insert(This, Values).

