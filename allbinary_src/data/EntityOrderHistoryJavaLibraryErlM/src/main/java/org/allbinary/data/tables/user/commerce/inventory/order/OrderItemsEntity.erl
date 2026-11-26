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
% package org.allbinary.data.tables.user.commerce.inventory.order
% import java.util.HashMap
% import java.util.ListIterator
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.HistoryDbInitInfo
% import org.allbinary.logic.StdUtil
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.address.ShippingAddressData
% import org.allbinary.business.user.commerce.inventory.basket.BasketInterface
% import org.allbinary.business.user.commerce.inventory.basket.BasketReview
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.Item
% import org.allbinary.business.user.commerce.inventory.item.ItemInterface
% import org.allbinary.business.user.commerce.inventory.order.OrderData
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
% import org.allbinary.business.user.commerce.inventory.order.OrderInterface
% import org.allbinary.business.user.commerce.shipping.ShippingMethodData
% import org.allbinary.data.generator.OrderItemIdGenerator
% import org.allbinary.data.tables.TableDataFactory
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('OrderItemsEntity').
-allbinary_package('org.allbinary.data.tables.user.commerce.inventory.order').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements OrderItemsEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['OrderItemsEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    erlang:put({This, tableName}, "orderitems"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'HistoryDbInitInfo':new()),
        init_fields(This),
        (erlang:get({This, '$class'})):setTableName(This, erlang:get({This, tableName})).

insert(This, UserName, Order) when (is_list(UserName) orelse UserName =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66919', vector}, 'BasicArrayListD':new()),
        try
            Basket = (erlang:get({Order, '$class'})):getBasket(Order),
            Items = (erlang:get({Basket, '$class'})):getIds(Basket),
            ZERO_STRING = erlang:get({'TableDataFactory':getInstance(), 'ZERO_STRING'}),
            EMPTY_STRING = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
            InventoryEntity = (fun(Target_N67191) -> (erlang:get({Target_N67191, '$class'})):getInventoryEntityInstance(Target_N67191) end)('InventoryEntityFactory':getInstance()),
            ItemsArray = (erlang:get({Items, '$class'})):toArray(Items),
            ItemsSize = array:size(ItemsArray),
            lists:foreach(fun(I) ->
                Item = array:get(I, ItemsArray),
                ItemInterface = (erlang:get({InventoryEntity, '$class'})):getItem(InventoryEntity, Item),
                erlang:put({local, ?MODULE, 'N66919', vector}, 'BasicArrayListD':new()),
                (fun(Target_N67475) -> (erlang:get({Target_N67475, '$class'})):add(Target_N67475, (fun(Target_N67492) -> (erlang:get({Target_N67492, '$class'})):getNext(Target_N67492) end)('OrderItemIdGenerator':new())) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N67522) -> (erlang:get({Target_N67522, '$class'})):add(Target_N67522, (erlang:get({Order, '$class'})):getId(Order)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N67561) -> (erlang:get({Target_N67561, '$class'})):add(Target_N67561, erlang:get({'TableDataFactory':getInstance(), 'INTEGER_MAX_VALUE_STRING'})) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N67608) -> (erlang:get({Target_N67608, '$class'})):add(Target_N67608, UserName) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N67639) -> (erlang:get({Target_N67639, '$class'})):add(Target_N67639, (erlang:get({Order, '$class'})):getStoreName(Order)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N67678) -> (erlang:get({Target_N67678, '$class'})):add(Target_N67678, (erlang:get({ItemInterface, '$class'})):getId(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N67717) -> (erlang:get({Target_N67717, '$class'})):add(Target_N67717, (fun(Target_N67734) -> (erlang:get({Target_N67734, '$class'})):toString(Target_N67734) end)((erlang:get({Basket, '$class'})):getNumberOf(Basket, Item))) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N67775) -> (erlang:get({Target_N67775, '$class'})):add(Target_N67775, (erlang:get({ItemInterface, '$class'})):getNewOrUsed(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N67814) -> (erlang:get({Target_N67814, '$class'})):add(Target_N67814, (erlang:get({ItemInterface, '$class'})):getSummary(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N67853) -> (erlang:get({Target_N67853, '$class'})):add(Target_N67853, (erlang:get({ItemInterface, '$class'})):getDistributor(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N67892) -> (erlang:get({Target_N67892, '$class'})):add(Target_N67892, (erlang:get({ItemInterface, '$class'})):getIdUsedByDistributor(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N67931) -> (erlang:get({Target_N67931, '$class'})):add(Target_N67931, (erlang:get({ItemInterface, '$class'})):getProducedBy(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N67970) -> (erlang:get({Target_N67970, '$class'})):add(Target_N67970, (erlang:get({ItemInterface, '$class'})):getProductionDate(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68009) -> (erlang:get({Target_N68009, '$class'})):add(Target_N68009, (erlang:get({ItemInterface, '$class'})):getStartProductionDate(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68048) -> (erlang:get({Target_N68048, '$class'})):add(Target_N68048, (erlang:get({ItemInterface, '$class'})):getDescription(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68087) -> (erlang:get({Target_N68087, '$class'})):add(Target_N68087, (erlang:get({ItemInterface, '$class'})):getKeywords(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68126) -> (erlang:get({Target_N68126, '$class'})):add(Target_N68126, (erlang:get({ItemInterface, '$class'})):getCategory(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68165) -> (erlang:get({Target_N68165, '$class'})):add(Target_N68165, (erlang:get({ItemInterface, '$class'})):getType(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68204) -> (erlang:get({Target_N68204, '$class'})):add(Target_N68204, (erlang:get({ItemInterface, '$class'})):getSmallImage(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68243) -> (erlang:get({Target_N68243, '$class'})):add(Target_N68243, (erlang:get({ItemInterface, '$class'})):getMediumImage(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68282) -> (erlang:get({Target_N68282, '$class'})):add(Target_N68282, (erlang:get({ItemInterface, '$class'})):getLargeImage(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68321) -> (erlang:get({Target_N68321, '$class'})):add(Target_N68321, (erlang:get({ItemInterface, '$class'})):getWeight(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68360) -> (erlang:get({Target_N68360, '$class'})):add(Target_N68360, (fun(Target_N68377) -> (erlang:get({Target_N68377, '$class'})):toString(Target_N68377) end)((erlang:get({ItemInterface, '$class'})):getPrice(ItemInterface))) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68407) -> (erlang:get({Target_N68407, '$class'})):add(Target_N68407, (erlang:get({ItemInterface, '$class'})):getComment(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68446) -> (erlang:get({Target_N68446, '$class'})):add(Target_N68446, (erlang:get({ItemInterface, '$class'})):getCustoms(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68485) -> (erlang:get({Target_N68485, '$class'})):add(Target_N68485, (erlang:get({ItemInterface, '$class'})):getDownloads(ItemInterface)) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68524) -> (erlang:get({Target_N68524, '$class'})):add(Target_N68524, EMPTY_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68555) -> (erlang:get({Target_N68555, '$class'})):add(Target_N68555, EMPTY_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68586) -> (erlang:get({Target_N68586, '$class'})):add(Target_N68586, EMPTY_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68617) -> (erlang:get({Target_N68617, '$class'})):add(Target_N68617, EMPTY_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68648) -> (erlang:get({Target_N68648, '$class'})):add(Target_N68648, EMPTY_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68679) -> (erlang:get({Target_N68679, '$class'})):add(Target_N68679, EMPTY_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68710) -> (erlang:get({Target_N68710, '$class'})):add(Target_N68710, EMPTY_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68741) -> (erlang:get({Target_N68741, '$class'})):add(Target_N68741, EMPTY_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68772) -> (erlang:get({Target_N68772, '$class'})):add(Target_N68772, EMPTY_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68803) -> (erlang:get({Target_N68803, '$class'})):add(Target_N68803, EMPTY_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68834) -> (erlang:get({Target_N68834, '$class'})):add(Target_N68834, EMPTY_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68865) -> (erlang:get({Target_N68865, '$class'})):add(Target_N68865, EMPTY_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68896) -> (erlang:get({Target_N68896, '$class'})):add(Target_N68896, EMPTY_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68927) -> (erlang:get({Target_N68927, '$class'})):add(Target_N68927, ZERO_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68958) -> (erlang:get({Target_N68958, '$class'})):add(Target_N68958, ZERO_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N68989) -> (erlang:get({Target_N68989, '$class'})):add(Target_N68989, ZERO_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (fun(Target_N69020) -> (erlang:get({Target_N69020, '$class'})):add(Target_N69020, ZERO_STRING) end)(erlang:get({local, ?MODULE, 'N66919', vector})),
                (erlang:get({This, '$class'})):insert(This, erlang:get({local, ?MODULE, 'N66919', vector}))
            end, lists:seq(0, ItemsSize - 1)),
            case (fun(Target_N69143) -> (erlang:get({Target_N69143, '$class'})):contains(Target_N69143, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69202) -> (erlang:get({Target_N69202, '$class'})):putF(Target_N69202, allbinary_java:string_concat(["Command Success Added: ", (erlang:get({Items, '$class'})):size(Items)]), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT'))) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69279) -> (erlang:get({Target_N69279, '$class'})):contains(Target_N69279, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69338) -> (erlang:get({Target_N69338, '$class'})):put(Target_N69338, allbinary_java:string_concat(["Command Failed: ", (fun(Target_N69366) -> (erlang:get({Target_N69366, '$class'})):toString(Target_N69366) end)(erlang:get({local, ?MODULE, 'N66919', vector}))]), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
insert(This, Argument1, Argument2) ->
    'AbSqlBean':insert(This, Argument1, Argument2).

setStatus(This, OrderId, GroupId, Status) when (is_list(OrderId) orelse OrderId =:= undefined), (is_list(GroupId) orelse GroupId =:= undefined), (is_list(Status) orelse Status =:= undefined) ->
        try
            WhereHashMap = (fun(Target_N69511) -> (erlang:get({Target_N69511, '$class'})):createHashMap(Target_N69511) end)('StdUtil':getInstance()),
            UpdateHashMap = (fun(Target_N69562) -> (erlang:get({Target_N69562, '$class'})):createHashMap(Target_N69562) end)('StdUtil':getInstance()),
            (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get(allbinary_java:static_key('OrderData', 'ID')), OrderId),
            (erlang:get({WhereHashMap, '$class'})):put(WhereHashMap, erlang:get(allbinary_java:static_key('ShippingMethodData', 'GROUP')), GroupId),
            (erlang:get({UpdateHashMap, '$class'})):put(UpdateHashMap, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), Status),
            'AbSqlBean':updateWhere(This, WhereHashMap, UpdateHashMap)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69792) -> (erlang:get({Target_N69792, '$class'})):contains(Target_N69792, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69851) -> (erlang:get({Target_N69851, '$class'})):put(Target_N69851, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "setStatus", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
setStatus(This, Argument1, Argument2, Argument3) ->
    'AbSqlBean':setStatus(This, Argument1, Argument2, Argument3).

isEverythingShipped(This, OrderId) when (is_list(OrderId) orelse OrderId =:= undefined) ->
        try
        try
            ItemStatusVector = 'AbSqlBean':getColumnWhere(This, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), erlang:get(allbinary_java:static_key('OrderData', 'ID')), OrderId),
            Size = (erlang:get({ItemStatusVector, '$class'})):size(ItemStatusVector),
            lists:foreach(fun(Index) ->
                Status = (erlang:get({ItemStatusVector, '$class'})):get(ItemStatusVector, Index),
                case ((erlang:get({Status, '$class'})):compareTo(Status, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED'))) =/= 0) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70384) -> (erlang:get({Target_N70384, '$class'})):contains(Target_N70384, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70443) -> (erlang:get({Target_N70443, '$class'})):put(Target_N70443, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "isEverythingShipped", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isEverythingShipped(This, Argument1) ->
    'AbSqlBean':isEverythingShipped(This, Argument1).

getBasketReview(This, OrderId) when (is_list(OrderId) orelse OrderId =:= undefined) ->
        try
        try
            BasketReview = 'BasketReview':new(),
            KeyValues = (fun(Target_N70637) -> (erlang:get({Target_N70637, '$class'})):createHashMap(Target_N70637) end)('StdUtil':getInstance()),
            (erlang:get({KeyValues, '$class'})):put(KeyValues, erlang:get(allbinary_java:static_key('OrderData', 'ID')), OrderId),
            Items = 'AbSqlBean':getRows(This, KeyValues),
            EntryData = 'EntryData':getInstance(),
            case ((Items =/= undefined) andalso ((erlang:get({Items, '$class'})):size(Items) > 0)) of
                true ->
                EMPTY_STRING = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
                ItemsArray = (erlang:get({Items, '$class'})):toArray(Items),
                ItemsSize = array:size(ItemsArray),
                lists:foreach(fun(I) ->
                    ItemHashMap = array:get(I, ItemsArray),
                    (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'INBASKETS'}), EMPTY_STRING),
                    (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get({EntryData, 'ENABLE'}), EMPTY_STRING),
                    (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get({EntryData, 'TIMECREATED'}), EMPTY_STRING),
                    (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get({EntryData, 'LASTMODIFIED'}), EMPTY_STRING),
                    (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'GROUPS'}), EMPTY_STRING),
                    (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'OPTIONS'}), EMPTY_STRING),
                    (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'PERMISSIONS'}), EMPTY_STRING),
                    (erlang:get({ItemHashMap, '$class'})):put(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'SPECIALS'}), EMPTY_STRING),
                    Item = 'Item':new(ItemHashMap),
                    (erlang:get({BasketReview, '$class'})):addItem(BasketReview, Item)
                end, lists:seq(0, ItemsSize - 1)),
                throw({'$return', BasketReview});
                false ->
                throw({'$return', undefined})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71653) -> (erlang:get({Target_N71653, '$class'})):contains(Target_N71653, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71712) -> (erlang:get({Target_N71712, '$class'})):put(Target_N71712, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "getBasketReview", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getBasketReview(This, Argument1) ->
    'AbSqlBean':getBasketReview(This, Argument1).

createTableStatement(This) ->
        EntryData = 'EntryData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "CREATE TABLE "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, tableName})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " ("),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({EntryData, 'ID'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderData', 'ID'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingMethodData', 'GROUP'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'StoreFrontData':getInstance(), 'NAME'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'ID'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'NUMBER'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'NEWORUSED'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'SUMMARY'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'DISTRIBUTOR'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'IDUSEDBYDISTRIBUTOR'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'PRODUCEDBY'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'PRODUCTIONDATE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'STARTPRODUCTIONDATE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'DESCRIPTION'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'CATEGORY'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'TYPE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'SMALLIMAGE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'MEDIUMIMAGE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'LARGEIMAGE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'WEIGHT'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'PRICE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(20) NOT NULL,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'COMMENT'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'CUSTOMS'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, basicItemData}), 'DOWNLOADS'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingMethodData', 'COST'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TAX'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingAddressData', 'NAME'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingAddressData', 'STREET'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingAddressData', 'CITY'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingAddressData', 'STATE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingAddressData', 'CODE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingAddressData', 'COUNTRY'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('ShippingMethodData', 'NAME'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({EntryData, 'SPECIAL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(255) ,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'STATUS'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELINFO'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELTYPE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATE'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "PRIMARY KEY("),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({EntryData, 'ID'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ") )"),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

insert(This, Values) ->
        'AbSqlBean':insert(This, Values).

