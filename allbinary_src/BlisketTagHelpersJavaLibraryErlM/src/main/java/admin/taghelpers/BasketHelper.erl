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
% package admin.taghelpers
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.inventory.basket.BasketInterface
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasketHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TagHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TagHelper', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    allbinary_java:init_field(This, propertiesHashMap, undefined),
    allbinary_java:init_field(This, pageContext, undefined),
    erlang:put({This, 'MAX'}, 200),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        erlang:put({This, propertiesHashMap}, HashMap),
        erlang:put({This, pageContext}, PageContext),
        StoreName = (fun(Target_N66246) -> (erlang:get({Target_N66246, '$class'})):get(Target_N66246, erlang:get({'StoreFrontData':getInstance(), 'NAME'})) end)(erlang:get({This, propertiesHashMap})),
        case (StoreName =/= undefined) of
            true ->
            erlang:put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance(StoreName));
            false -> ok
        end,
        erlang:put({This, weblisketSession}, 'WeblisketSession':new(HashMap, PageContext)).

isBasketEmpty(This) ->
        try
        try
            Basket = (fun(Target_N66520) -> (erlang:get({Target_N66520, '$class'})):getBasket(Target_N66520) end)((fun(Target_N66527) -> (erlang:get({Target_N66527, '$class'})):getOrder(Target_N66527) end)(erlang:get({This, weblisketSession}))),
            case ((fun(Target_N66570) -> (erlang:get({Target_N66570, '$class'})):intValue(Target_N66570) end)((erlang:get({Basket, '$class'})):getNumberOfItems(Basket)) =< 0) of
                true ->
                throw({'$return', true});
                false ->
                throw({'$return', false})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66669) -> (erlang:get({Target_N66669, '$class'})):contains(Target_N66669, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66728) -> (erlang:get({Target_N66728, '$class'})):put(Target_N66728, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "isBasketEmpty()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

