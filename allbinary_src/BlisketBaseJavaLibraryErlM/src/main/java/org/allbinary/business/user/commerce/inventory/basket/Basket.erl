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
% package org.allbinary.business.user.commerce.inventory.basket
% import java.io.Serializable
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.business.user.commerce.inventory.item.ItemInterface
% import org.allbinary.business.user.commerce.money.Money
% import org.allbinary.business.user.commerce.money.MoneyException
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity
% import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
% import org.allbinary.logic.StdUtil

-module('Basket').
-allbinary_package('org.allbinary.business.user.commerce.inventory.basket').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BasketInterface
% implements Serializable
-allbinary_implements(['BasketInterface', 'Serializable']).

init_fields(This) ->
    erlang:put({This, items}, (fun(Target_N65942) -> (erlang:get({Target_N65942, '$class'})):createHashMap(Target_N65942) end)('StdUtil':getInstance())),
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

addItem(This, Id, Num) when (is_list(Id) orelse Id =:= undefined), (is_list(Num) orelse Num =:= undefined) ->
        case (fun(Target_N66010) -> (erlang:get({Target_N66010, '$class'})):containsKey(Target_N66010, Id) end)(erlang:get({This, items})) of
            true ->
            OldNumStr = allbinary_java:to_string((fun(Target_N66121) -> (erlang:get({Target_N66121, '$class'})):get(Target_N66121, Id) end)(erlang:get({This, items}))),
            OldNumInt = allbinary_java:to_string(OldNumStr),
            NumInt = allbinary_java:to_string(Num),
            NewNumInt = ((erlang:get({OldNumInt, '$class'})):intValue(OldNumInt) + (erlang:get({NumInt, '$class'})):intValue(NumInt)),
            (fun(Target_N66368) -> (erlang:get({Target_N66368, '$class'})):put(Target_N66368, Id, (erlang:get({NewNumInt, '$class'})):toString(NewNumInt)) end)(erlang:get({This, items}));
            false ->
            (fun(Target_N66048) -> (erlang:get({Target_N66048, '$class'})):put(Target_N66048, Id, Num) end)(erlang:get({This, items}))
        end.

removeItem(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        (fun(Target_N66483) -> (erlang:get({Target_N66483, '$class'})):remove(Target_N66483, Id) end)(erlang:get({This, items})).

adjustItem(This, Id, Num) when (is_list(Id) orelse Id =:= undefined), (is_list(Num) orelse Num =:= undefined) ->
        case ((fun(Target_N66566) -> (erlang:get({Target_N66566, '$class'})):intValue(Target_N66566) end)(allbinary_java:to_string(Num)) > 0) of
            true ->
            (fun(Target_N66655) -> (erlang:get({Target_N66655, '$class'})):put(Target_N66655, Id, Num) end)(erlang:get({This, items}));
            false ->
            (fun(Target_N66614) -> (erlang:get({Target_N66614, '$class'})):remove(Target_N66614, Id) end)(erlang:get({This, items}))
        end.

getTotalWeight(This) ->
        ItemsAndNumberInBasket = (erlang:get({This, '$class'})):getItems(This),
        TotalWeight = 'Money':new(),
        case ((erlang:get({ItemsAndNumberInBasket, '$class'})):size(ItemsAndNumberInBasket) > 0) of
            true ->
            Items = (erlang:get({ItemsAndNumberInBasket, '$class'})):keySet(ItemsAndNumberInBasket),
            erlang:put({local, ?MODULE, 'N66751', product}, undefined),
            erlang:put({local, ?MODULE, 'N66751', weightFloat}, undefined),
            ItemArray = (erlang:get({Items, '$class'})):toArray(Items),
            Size = array:size(ItemArray),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66751', product}, allbinary_java:to_string(array:get(Index, ItemArray))),
                erlang:put({local, ?MODULE, 'N66751', weightFloat}, (fun(Target_N67188) -> (erlang:get({Target_N67188, '$class'})):getWeight(Target_N67188, erlang:get({local, ?MODULE, 'N66751', product})) end)('InventoryEntity':new())),
                erlang:put({local, ?MODULE, 'N66751', weightFloat}, ((fun(Target_N67255) -> (erlang:get({Target_N67255, '$class'})):floatValue(Target_N67255) end)((erlang:get({This, '$class'})):getNumberOf(This, erlang:get({local, ?MODULE, 'N66751', product}))) * (fun(Target_N67282) -> (erlang:get({Target_N67282, '$class'})):floatValue(Target_N67282) end)(erlang:get({local, ?MODULE, 'N66751', weightFloat})))),
                (erlang:get({TotalWeight, '$class'})):add(TotalWeight, (fun(Target_N67323) -> (erlang:get({Target_N67323, '$class'})):toString(Target_N67323) end)(erlang:get({local, ?MODULE, 'N66751', weightFloat})))
            end, lists:seq(0, Size - 1));
            false -> ok
        end,
        (erlang:get({TotalWeight, '$class'})):toString(TotalWeight).

getNumberOfItems(This) ->
        (fun(Target_N67477) -> (erlang:get({Target_N67477, '$class'})):size(Target_N67477) end)(erlang:get({This, items})).

getIds(This) ->
        Set = (fun(Target_N67540) -> (erlang:get({Target_N67540, '$class'})):keySet(Target_N67540) end)(erlang:get({This, items})),
        Set.

getItems(This) ->
        erlang:get({This, items}).

getNumberOf(This, Product) when (is_list(Product) orelse Product =:= undefined) ->
        NumStr = (fun(Target_N67676) -> (erlang:get({Target_N67676, '$class'})):get(Target_N67676, Product) end)(erlang:get({This, items})),
        allbinary_java:to_string(NumStr).

% throws MoneyException
getSubTotal(This) ->
        ItemsAndNumberInBasket = (erlang:get({This, '$class'})):getItems(This),
        SubTotal = 'Money':new(),
        case ((erlang:get({ItemsAndNumberInBasket, '$class'})):size(ItemsAndNumberInBasket) > 0) of
            true ->
            Items = (erlang:get({ItemsAndNumberInBasket, '$class'})):keySet(ItemsAndNumberInBasket),
            InventoryEntityFactory = 'InventoryEntityFactory':getInstance(),
            InventoryEntity = (erlang:get({InventoryEntityFactory, '$class'})):getInventoryEntityInstance(InventoryEntityFactory),
            ItemArray = (erlang:get({Items, '$class'})):toArray(Items),
            Size = array:size(ItemArray),
            lists:foreach(fun(Index) ->
                Product = allbinary_java:to_string(array:get(Index, ItemArray)),
                ItemInterface = (erlang:get({InventoryEntity, '$class'})):getItem(InventoryEntity, Product),
                ProductTotal = (erlang:get({ItemInterface, '$class'})):getPrice(ItemInterface),
                (erlang:get({ProductTotal, '$class'})):multiply(ProductTotal, (fun(Target_N68363) -> (erlang:get({Target_N68363, '$class'})):intValue(Target_N68363) end)((erlang:get({This, '$class'})):getNumberOf(This, Product))),
                (erlang:get({SubTotal, '$class'})):add(SubTotal, (erlang:get({ProductTotal, '$class'})):toString(ProductTotal))
            end, lists:seq(0, Size - 1));
            false -> ok
        end,
        SubTotal.

