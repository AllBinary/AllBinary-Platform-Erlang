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
% package org.allbinary.business.user.commerce.shipping
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.shipping.modules.ShippingInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('ShippingMethods').
-allbinary_package('org.allbinary.business.user.commerce.shipping').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ShippingMethodsInterface
-allbinary_implements(['ShippingMethodsInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, shippingVector, undefined),
    allbinary_java:init_field(This, defaultShippingMethodInterface, undefined),
    ok.


new(AbeClientInformation, StoreFrontInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, StoreFrontInterface),
    This.

'$init'(This, AbeClientInformation, StoreFrontInterface) ->
    init_fields(This),
        erlang:put({This, defaultShippingMethodInterface}, (fun(Target_N66115) -> (erlang:get({Target_N66115, '$class'})):getDefaultInstance(Target_N66115) end)('ShippingMethodsFactory':new(AbeClientInformation, StoreFrontInterface))),
        erlang:put({This, shippingVector}, (fun(Target_N66174) -> (erlang:get({Target_N66174, '$class'})):getInstance(Target_N66174) end)('ShippingMethodsFactory':new(AbeClientInformation, StoreFrontInterface))).

get(This) ->
        erlang:get({This, shippingVector}).

% throws Exception
getShippingInterface(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        erlang:put({local, ?MODULE, 'N66336', shipping}, undefined),
        Size = (fun(Target_N66389) -> (erlang:get({Target_N66389, '$class'})):size(Target_N66389) end)(erlang:get({This, shippingVector})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66336', shipping}, (fun(Target_N66446) -> (erlang:get({Target_N66446, '$class'})):get(Target_N66446, Index) end)(erlang:get({This, shippingVector}))),
            case ((erlang:get({Name, '$class'})):compareTo(Name, (fun(Target_N66511) -> (erlang:get({Target_N66511, '$class'})):getName(Target_N66511) end)(erlang:get({local, ?MODULE, 'N66336', shipping}))) =:= 0) of
                true ->
                throw({'$return', erlang:get({local, ?MODULE, 'N66336', shipping})});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        Error = allbinary_java:string_concat(["Error Finding Shipping: ", Name]),
        case (fun(Target_N66660) -> (erlang:get({Target_N66660, '$class'})):contains(Target_N66660, erlang:get({'LogConfigTypeFactory':getInstance(), 'SHIPPINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66719) -> (erlang:get({Target_N66719, '$class'})):putF(Target_N66719, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getShippingInterface(String name)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:error({'Exception', Error})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getDefault(This) ->
        erlang:get({This, defaultShippingMethodInterface}).

