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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, basicItemData}, 'BasicItemData':getInstance()),
    put({This, tableName}, "orderitems"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'HistoryDbInitInfo':new()),
        init_fields(This),
        (get({This, '$class'})):setTableName(This, get({This, tableName})).

insert(This, UserName, Order) when (is_list(UserName) orelse UserName =:= undefined) ->
        put({local, vector}, 'BasicArrayListD':new()),
        try
            Basket = (get({Order, '$class'})):getBasket(Order),
            Items = (get({Basket, '$class'})):getIds(Basket),
            ZERO_STRING = get({'TableDataFactory':getInstance(), 'ZERO_STRING'}),
            EMPTY_STRING = get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
            InventoryEntity = (fun(Target_N67191) -> (get({Target_N67191, '$class'})):getInventoryEntityInstance(Target_N67191) end)('InventoryEntityFactory':getInstance()),
            ItemsArray = (get({Items, '$class'})):toArray(Items),
            ItemsSize = array:size(ItemsArray),
            lists:foreach(fun(I) ->
                Item = array:get(I, ItemsArray),
                ItemInterface = (get({InventoryEntity, '$class'})):getItem(InventoryEntity, Item),
                put({local, vector}, 'BasicArrayListD':new()),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (fun(Target_N67492) -> (get({Target_N67492, '$class'})):getNext(Target_N67492) end)('OrderItemIdGenerator':new())),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({Order, '$class'})):getId(Order)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), get({'TableDataFactory':getInstance(), 'INTEGER_MAX_VALUE_STRING'})),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), UserName),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({Order, '$class'})):getStoreName(Order)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getId(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (fun(Target_N67734) -> (get({Target_N67734, '$class'})):toString(Target_N67734) end)((get({Basket, '$class'})):getNumberOf(Basket, Item))),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getNewOrUsed(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getSummary(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getDistributor(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getIdUsedByDistributor(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getProducedBy(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getProductionDate(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getStartProductionDate(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getDescription(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getKeywords(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getCategory(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getType(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getSmallImage(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getMediumImage(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getLargeImage(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getWeight(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (fun(Target_N68377) -> (get({Target_N68377, '$class'})):toString(Target_N68377) end)((get({ItemInterface, '$class'})):getPrice(ItemInterface))),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getComment(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getCustoms(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), (get({ItemInterface, '$class'})):getDownloads(ItemInterface)),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), EMPTY_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), EMPTY_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), EMPTY_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), EMPTY_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), EMPTY_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), EMPTY_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), EMPTY_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), EMPTY_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), EMPTY_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), EMPTY_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), EMPTY_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), EMPTY_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), EMPTY_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), ZERO_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), ZERO_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), ZERO_STRING),
                (get({get({local, vector}), '$class'})):add(get({local, vector}), ZERO_STRING),
                (get({This, '$class'})):insert(This, get({local, vector}))
            end, lists:seq(0, ItemsSize - 1)),
            case (fun(Target_N69143) -> (get({Target_N69143, '$class'})):contains(Target_N69143, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Command Success Added: ", (get({Items, '$class'})):size(Items)]), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69279) -> (get({Target_N69279, '$class'})):contains(Target_N69279, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat(["Command Failed: ", (get({get({local, vector}), '$class'})):toString(get({local, vector}))]), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E);
                false -> ok
            end
        end;
insert(This, Argument1, Argument2) ->
    'AbSqlBean':insert(This, Argument1, Argument2).

setStatus(This, OrderId, GroupId, Status) when (is_list(OrderId) orelse OrderId =:= undefined), (is_list(GroupId) orelse GroupId =:= undefined), (is_list(Status) orelse Status =:= undefined) ->
        try
            WhereHashMap = (fun(Target_N69511) -> (get({Target_N69511, '$class'})):createHashMap(Target_N69511) end)('StdUtil':getInstance()),
            UpdateHashMap = (fun(Target_N69562) -> (get({Target_N69562, '$class'})):createHashMap(Target_N69562) end)('StdUtil':getInstance()),
            (get({WhereHashMap, '$class'})):put(WhereHashMap, get(allbinary_java:static_key('OrderData', 'ID')), OrderId),
            (get({WhereHashMap, '$class'})):put(WhereHashMap, get(allbinary_java:static_key('ShippingMethodData', 'GROUP')), GroupId),
            (get({UpdateHashMap, '$class'})):put(UpdateHashMap, get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), Status),
            'AbSqlBean':updateWhere(This, WhereHashMap, UpdateHashMap)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69792) -> (get({Target_N69792, '$class'})):contains(Target_N69792, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "setStatus", E);
                false -> ok
            end
        end;
setStatus(This, Argument1, Argument2, Argument3) ->
    'AbSqlBean':setStatus(This, Argument1, Argument2, Argument3).

isEverythingShipped(This, OrderId) when (is_list(OrderId) orelse OrderId =:= undefined) ->
        try
        try
            ItemStatusVector = 'AbSqlBean':getColumnWhere(This, get(allbinary_java:static_key('OrderHistoryData', 'STATUS')), get(allbinary_java:static_key('OrderData', 'ID')), OrderId),
            Size = (get({ItemStatusVector, '$class'})):size(ItemStatusVector),
            lists:foreach(fun(Index) ->
                Status = (get({ItemStatusVector, '$class'})):get(ItemStatusVector, Index),
                case ((get({Status, '$class'})):compareTo(Status, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED'))) =/= 0) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70384) -> (get({Target_N70384, '$class'})):contains(Target_N70384, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "isEverythingShipped", E);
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
            KeyValues = (fun(Target_N70637) -> (get({Target_N70637, '$class'})):createHashMap(Target_N70637) end)('StdUtil':getInstance()),
            (get({KeyValues, '$class'})):put(KeyValues, get(allbinary_java:static_key('OrderData', 'ID')), OrderId),
            Items = 'AbSqlBean':getRows(This, KeyValues),
            EntryData = 'EntryData':getInstance(),
            case ((Items =/= undefined) andalso ((get({Items, '$class'})):size(Items) > 0)) of
                true ->
                EMPTY_STRING = get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
                ItemsArray = (get({Items, '$class'})):toArray(Items),
                ItemsSize = array:size(ItemsArray),
                lists:foreach(fun(I) ->
                    ItemHashMap = array:get(I, ItemsArray),
                    (get({ItemHashMap, '$class'})):put(ItemHashMap, get({get({This, basicItemData}), 'INBASKETS'}), EMPTY_STRING),
                    (get({ItemHashMap, '$class'})):put(ItemHashMap, get({EntryData, 'ENABLE'}), EMPTY_STRING),
                    (get({ItemHashMap, '$class'})):put(ItemHashMap, get({EntryData, 'TIMECREATED'}), EMPTY_STRING),
                    (get({ItemHashMap, '$class'})):put(ItemHashMap, get({EntryData, 'LASTMODIFIED'}), EMPTY_STRING),
                    (get({ItemHashMap, '$class'})):put(ItemHashMap, get({get({This, basicItemData}), 'GROUPS'}), EMPTY_STRING),
                    (get({ItemHashMap, '$class'})):put(ItemHashMap, get({get({This, basicItemData}), 'OPTIONS'}), EMPTY_STRING),
                    (get({ItemHashMap, '$class'})):put(ItemHashMap, get({get({This, basicItemData}), 'PERMISSIONS'}), EMPTY_STRING),
                    (get({ItemHashMap, '$class'})):put(ItemHashMap, get({get({This, basicItemData}), 'SPECIALS'}), EMPTY_STRING),
                    Item = 'Item':new(ItemHashMap),
                    (get({BasketReview, '$class'})):addItem(BasketReview, Item)
                end, lists:seq(0, ItemsSize - 1)),
                throw({'$return', BasketReview});
                false ->
                throw({'$return', undefined})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71653) -> (get({Target_N71653, '$class'})):contains(Target_N71653, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "getBasketReview", E);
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
        (get({StringBuffer, '$class'})):append(StringBuffer, "CREATE TABLE "),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({This, tableName})),
        (get({StringBuffer, '$class'})):append(StringBuffer, " ("),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({EntryData, 'ID'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderData', 'ID'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingMethodData', 'GROUP'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('UserData', 'USERNAME'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({'StoreFrontData':getInstance(), 'NAME'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'ID'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'NUMBER'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'NEWORUSED'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'SUMMARY'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'DISTRIBUTOR'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'IDUSEDBYDISTRIBUTOR'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'PRODUCEDBY'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'PRODUCTIONDATE'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'STARTPRODUCTIONDATE'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'DESCRIPTION'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'KEYWORDS'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'CATEGORY'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'TYPE'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'SMALLIMAGE'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'MEDIUMIMAGE'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'LARGEIMAGE'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'WEIGHT'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'PRICE'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(20) NOT NULL,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'COMMENT'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'CUSTOMS'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, basicItemData}), 'DOWNLOADS'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingMethodData', 'COST'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'TAX'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingAddressData', 'NAME'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingAddressData', 'STREET'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingAddressData', 'CITY'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingAddressData', 'STATE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingAddressData', 'CODE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingAddressData', 'COUNTRY'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('ShippingMethodData', 'NAME'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({EntryData, 'SPECIAL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, " VARCHAR(255) ,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'STATUS'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'CANCELINFO'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'CANCELTYPE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDDATE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'ORDERDATE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'TRANSDATE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('OrderHistoryData', 'CANCELDATE'))),
        (get({StringBuffer, '$class'})):append(StringBuffer, " BIGINT(19) UNSIGNED ,"),
        (get({StringBuffer, '$class'})):append(StringBuffer, "PRIMARY KEY("),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({EntryData, 'ID'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, ") )"),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

insert(This, Values) ->
        'AbSqlBean':insert(This, Values).

