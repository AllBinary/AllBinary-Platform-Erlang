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
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.modules.storefront.StoreFront
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.inventory.basket.BasketData
% import org.allbinary.business.user.commerce.inventory.basket.BasketInterface
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasketRequestHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TagHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TagHelper', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    allbinary_java:init_field(This, propertiesHashMap, undefined),
    allbinary_java:init_field(This, pageContext, undefined),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, num, undefined),
    erlang:put({This, 'MAX'}, 200),
    ok.


new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        erlang:put({This, propertiesHashMap}, PropertiesHashMap),
        erlang:put({This, pageContext}, PageContext),
        erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)),
        StoreName = (erlang:get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'})),
        case (StoreName =/= undefined) of
            true ->
            erlang:put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance(StoreName));
            false ->
            erlang:put({This, storeFrontInterface}, 'StoreFront':new())
        end,
        erlang:put({This, weblisketSession}, 'WeblisketSession':new(PropertiesHashMap, PageContext)),
        (erlang:get({This, '$class'})):getFormData(This).

getFormData(This) ->
        erlang:put({This, id}, (fun(Target_N66983) -> (erlang:get({Target_N66983, '$class'})):getParameter(Target_N66983, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)(erlang:get({This, request}))),
        erlang:put({This, num}, (fun(Target_N67041) -> (erlang:get({Target_N67041, '$class'})):getParameter(Target_N67041, erlang:get(allbinary_java:static_key('BasketData', 'ITEMTOTALINBASKET'))) end)(erlang:get({This, request}))).

addItemToBasket(This) ->
        try
        try
            case ((erlang:get({This, id}) =/= undefined) andalso (erlang:get({This, num}) =/= undefined)) of
                true ->
                Basket = (fun(Target_N67176) -> (erlang:get({Target_N67176, '$class'})):getBasket(Target_N67176) end)((fun(Target_N67183) -> (erlang:get({Target_N67183, '$class'})):getOrder(Target_N67183) end)(erlang:get({This, weblisketSession}))),
                case ((fun(Target_N67226) -> (erlang:get({Target_N67226, '$class'})):getItem(Target_N67226, erlang:get({This, id})) end)((fun(Target_N67233) -> (erlang:get({Target_N67233, '$class'})):getInventoryEntityInstance(Target_N67233) end)('InventoryEntityFactory':getInstance())) =:= undefined) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                (erlang:get({Basket, '$class'})):addItem(Basket, erlang:get({This, id}), erlang:get({This, num}));
                false -> ok
            end,
            case (fun(Target_N67352) -> (erlang:get({Target_N67352, '$class'})):contains(Target_N67352, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67411) -> (erlang:get({Target_N67411, '$class'})):putF(Target_N67411, "Successfully added item to Basket", This, "addItemToBasket()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67483) -> (erlang:get({Target_N67483, '$class'})):contains(Target_N67483, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67542) -> (erlang:get({Target_N67542, '$class'})):put(Target_N67542, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "addItemToBasket()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

removeItemFromBasket(This) ->
        try
        try
            case (erlang:get({This, id}) =/= undefined) of
                true ->
                Basket = (fun(Target_N67720) -> (erlang:get({Target_N67720, '$class'})):getBasket(Target_N67720) end)((fun(Target_N67727) -> (erlang:get({Target_N67727, '$class'})):getOrder(Target_N67727) end)(erlang:get({This, weblisketSession}))),
                (erlang:get({Basket, '$class'})):removeItem(Basket, erlang:get({This, id}));
                false -> ok
            end,
            case (fun(Target_N67803) -> (erlang:get({Target_N67803, '$class'})):contains(Target_N67803, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67862) -> (erlang:get({Target_N67862, '$class'})):putF(Target_N67862, "Successfully removed item from Basket", This, "removeItemFromBasket()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67934) -> (erlang:get({Target_N67934, '$class'})):contains(Target_N67934, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67993) -> (erlang:get({Target_N67993, '$class'})):put(Target_N67993, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "removeItemFromBasket()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

adjustBasket(This) ->
        try
        try
            Basket = (fun(Target_N68144) -> (erlang:get({Target_N68144, '$class'})):getBasket(Target_N68144) end)((fun(Target_N68151) -> (erlang:get({Target_N68151, '$class'})):getOrder(Target_N68151) end)(erlang:get({This, weblisketSession}))),
            case ((erlang:get({This, id}) =/= undefined) andalso (erlang:get({This, num}) =/= undefined)) of
                true ->
                (erlang:get({Basket, '$class'})):adjustItem(Basket, erlang:get({This, id}), erlang:get({This, num}));
                false -> ok
            end,
            case (fun(Target_N68286) -> (erlang:get({Target_N68286, '$class'})):contains(Target_N68286, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68345) -> (erlang:get({Target_N68345, '$class'})):putF(Target_N68345, "Successfull Adjusted Basket", This, "adjustBasket()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68421) -> (erlang:get({Target_N68421, '$class'})):contains(Target_N68421, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68480) -> (erlang:get({Target_N68480, '$class'})):put(Target_N68480, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "adjustBasket()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

