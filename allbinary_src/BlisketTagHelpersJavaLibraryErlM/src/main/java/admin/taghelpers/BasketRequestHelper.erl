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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, basicItemData}, 'BasicItemData':getInstance()),
    allbinary_java:init_field(This, weblisketSession, undefined),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    allbinary_java:init_field(This, propertiesHashMap, undefined),
    allbinary_java:init_field(This, pageContext, undefined),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, num, undefined),
    put({This, 'MAX'}, 200),
    ok.


new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
    'TagHelper':'$init'(This),
    init_fields(This),
        put({This, propertiesHashMap}, PropertiesHashMap),
        put({This, pageContext}, PageContext),
        put({This, request}, (get({PageContext, '$class'})):getRequest(PageContext)),
        StoreName = (get({PropertiesHashMap, '$class'})):get(PropertiesHashMap, get({'StoreFrontData':getInstance(), 'NAME'})),
        case (StoreName =/= undefined) of
            true ->
            put({This, storeFrontInterface}, 'StoreFrontFactory':getInstance(StoreName));
            false ->
            put({This, storeFrontInterface}, 'StoreFront':new())
        end,
        put({This, weblisketSession}, 'WeblisketSession':new(PropertiesHashMap, PageContext)),
        (get({This, '$class'})):getFormData(This).

getFormData(This) ->
        put({This, id}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get({get({This, basicItemData}), 'ID'}))),
        put({This, num}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('BasketData', 'ITEMTOTALINBASKET')))).

addItemToBasket(This) ->
        try
        try
            case ((get({This, id}) =/= undefined) andalso (get({This, num}) =/= undefined)) of
                true ->
                Basket = (fun(Target_N67176) -> (get({Target_N67176, '$class'})):getBasket(Target_N67176) end)((get({get({This, weblisketSession}), '$class'})):getOrder(get({This, weblisketSession}))),
                case ((fun(Target_N67226) -> (get({Target_N67226, '$class'})):getItem(Target_N67226, get({This, id})) end)((fun(Target_N67233) -> (get({Target_N67233, '$class'})):getInventoryEntityInstance(Target_N67233) end)('InventoryEntityFactory':getInstance())) =:= undefined) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                (get({Basket, '$class'})):addItem(Basket, get({This, id}), get({This, num}));
                false -> ok
            end,
            case (fun(Target_N67352) -> (get({Target_N67352, '$class'})):contains(Target_N67352, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Successfully added item to Basket", This, "addItemToBasket()");
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67483) -> (get({Target_N67483, '$class'})):contains(Target_N67483, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "addItemToBasket()", E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

removeItemFromBasket(This) ->
        try
        try
            case (get({This, id}) =/= undefined) of
                true ->
                Basket = (fun(Target_N67720) -> (get({Target_N67720, '$class'})):getBasket(Target_N67720) end)((get({get({This, weblisketSession}), '$class'})):getOrder(get({This, weblisketSession}))),
                (get({Basket, '$class'})):removeItem(Basket, get({This, id}));
                false -> ok
            end,
            case (fun(Target_N67803) -> (get({Target_N67803, '$class'})):contains(Target_N67803, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Successfully removed item from Basket", This, "removeItemFromBasket()");
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67934) -> (get({Target_N67934, '$class'})):contains(Target_N67934, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "removeItemFromBasket()", E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

adjustBasket(This) ->
        try
        try
            Basket = (fun(Target_N68144) -> (get({Target_N68144, '$class'})):getBasket(Target_N68144) end)((get({get({This, weblisketSession}), '$class'})):getOrder(get({This, weblisketSession}))),
            case ((get({This, id}) =/= undefined) andalso (get({This, num}) =/= undefined)) of
                true ->
                (get({Basket, '$class'})):adjustItem(Basket, get({This, id}), get({This, num}));
                false -> ok
            end,
            case (fun(Target_N68286) -> (get({Target_N68286, '$class'})):contains(Target_N68286, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Successfull Adjusted Basket", This, "adjustBasket()");
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68421) -> (get({Target_N68421, '$class'})):contains(Target_N68421, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "adjustBasket()", E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

