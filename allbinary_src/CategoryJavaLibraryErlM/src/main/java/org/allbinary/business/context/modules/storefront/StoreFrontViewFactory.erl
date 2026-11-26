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
% package org.allbinary.business.context.modules.storefront
% import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity
% import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreFrontViewFactory').
-allbinary_package('org.allbinary.business.context.modules.storefront').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance(StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        try
        LogUtil = 'LogUtil':getInstance(),
        try
            StoreFronts = (fun(Target_N66017) -> (erlang:get({Target_N66017, '$class'})):getStoreFrontsEntityInstance(Target_N66017) end)('StoreFrontsEntityFactory':getInstance()),
            throw({'$return', 'StoreFrontView':new((erlang:get({StoreFronts, '$class'})):getStoreFrontInterface(StoreFronts, StoreName))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            case (fun(Target_N66180) -> (erlang:get({Target_N66180, '$class'})):contains(Target_N66180, erlang:get({'LogConfigTypeFactory':getInstance(), 'FACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), "StoreFrontFactory", erlang:get({CommonStrings, 'GET_INSTANCE'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

