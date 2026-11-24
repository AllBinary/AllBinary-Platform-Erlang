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
% package org.allbinary.business.context.modules.storefronts
% import java.util.HashMap
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.init.InitSql
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicStoreFrontsEntity').
-allbinary_package('org.allbinary.business.context.modules.storefronts').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['InitSql']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InitSql', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, tableName}, "storefronts"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'InitSql':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        (get({This, '$class'})):setTable(This, get({This, tableName})).

% throws Exception
getStoreFrontInterface(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        KeysAndValues = (fun(Target_N66057) -> (get({Target_N66057, '$class'})):createHashMap(Target_N66057) end)('StdUtil':getInstance()),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'StoreFrontData':getInstance(), 'NAME'}), Name),
        StoreHashMap = 'InitSql':getRow(This, KeysAndValues),
        case (StoreHashMap =:= undefined) of
            true ->
            erlang:error({'Exception', allbinary_java:string_concat(["No Such Store: ", Name])});
            false -> ok
        end,
        case (fun(Target_N66260) -> (get({Target_N66260, '$class'})):contains(Target_N66260, get({'LogConfigTypeFactory':getInstance(), 'FACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["StoreFront: ", (get({StoreHashMap, '$class'})):toString(StoreHashMap)]), This, "getStore()");
            false -> ok
        end,
        'BasicStoreFront':new(StoreHashMap);
getStoreFrontInterface(This, Argument1) ->
    'InitSql':getStoreFrontInterface(This, Argument1).

