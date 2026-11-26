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
% package org.allbinary.business.context.modules.storefront.statistics.inventory
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.commerce.inventory.item.ItemInterface
% import org.allbinary.business.user.commerce.money.Money
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityInterface
% import org.allbinary.logic.StdUtil

-module('StoreFrontInventoryStatistics').
-allbinary_package('org.allbinary.business.context.modules.storefront.statistics.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements StoreFrontInventoryStatisticsInterface
-allbinary_implements(['StoreFrontInventoryStatisticsInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, totalNumberOfItems, 0),
    allbinary_java:init_field(This, totalInventorySaleValueMoney, undefined),
    ok.


new(StoreFrontInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreFrontInterface),
    This.

'$init'(This, StoreFrontInterface) ->
    init_fields(This),
        erlang:put({This, totalInventorySaleValueMoney}, 'Money':new()),
        InventoryEntityInterface = (fun(Target_N66041) -> (erlang:get({Target_N66041, '$class'})):getInventoryEntityInstance(Target_N66041) end)('InventoryEntityFactory':getInstance()),
        ItemVector = (erlang:get({InventoryEntityInterface, '$class'})):getItems(InventoryEntityInterface, StoreFrontInterface),
        Size = (erlang:get({ItemVector, '$class'})):size(ItemVector),
        lists:foreach(fun(Index) ->
            ItemInterface = (erlang:get({ItemVector, '$class'})):get(ItemVector, Index),
            NumberInStock = (fun(Target_N66266) -> (erlang:get({Target_N66266, '$class'})):intValue(Target_N66266) end)(allbinary_java:to_string((erlang:get({ItemInterface, '$class'})):getNumber(ItemInterface))),
            erlang:put({This, totalNumberOfItems}, (erlang:get({This, totalNumberOfItems}) + NumberInStock)),
            ItemPriceMoney = (erlang:get({ItemInterface, '$class'})):getPrice(ItemInterface),
            (erlang:get({ItemPriceMoney, '$class'})):multiply(ItemPriceMoney, NumberInStock),
            (fun(Target_N66442) -> (erlang:get({Target_N66442, '$class'})):add(Target_N66442, (erlang:get({ItemPriceMoney, '$class'})):toString(ItemPriceMoney)) end)(erlang:get({This, totalInventorySaleValueMoney}))
        end, lists:seq(0, Size - 1)).

getNumber(This) ->
        erlang:get({This, totalNumberOfItems}).

getTotal(This) ->
        erlang:get({This, totalInventorySaleValueMoney}).

toHashMap(This) ->
        HashMap = (fun(Target_N66716) -> (erlang:get({Target_N66716, '$class'})):createHashMap(Target_N66716) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'StoreFrontInventoryStatisticsData':getInstance(), 'NUMBEROFITEMS'}), (fun(Target_N66800) -> (erlang:get({Target_N66800, '$class'})):toString(Target_N66800) end)((erlang:get({This, '$class'})):getNumber(This))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'StoreFrontInventoryStatisticsData':getInstance(), 'TOTALVALUE'}), (fun(Target_N66866) -> (erlang:get({Target_N66866, '$class'})):toString(Target_N66866) end)((erlang:get({This, '$class'})):getTotal(This))),
        HashMap.

toVector(This) ->
        undefined.

getKey(This) ->
        undefined.

