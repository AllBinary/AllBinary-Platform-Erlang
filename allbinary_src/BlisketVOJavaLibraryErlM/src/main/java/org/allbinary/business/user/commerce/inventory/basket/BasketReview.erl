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
% import java.util.HashSet
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.user.commerce.inventory.item.Item
% import org.allbinary.business.user.commerce.inventory.item.ItemView
% import org.allbinary.logic.StdUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('BasketReview').
-allbinary_package('org.allbinary.business.user.commerce.inventory.basket').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, items}, 'BasicArrayListD':new()),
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

isValid(This) ->
        true.

addItem(This, Item) ->
        (fun(Target_N65971) -> (erlang:get({Target_N65971, '$class'})):add(Target_N65971, Item) end)(erlang:get({This, items})).

getItems(This) ->
        erlang:get({This, items}).

removeItem(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        ItemArray = (fun(Target_N66110) -> (erlang:get({Target_N66110, '$class'})):toArray(Target_N66110) end)(erlang:get({This, items})),
        Size = array:size(ItemArray),
        lists:foreach(fun(Index) ->
            Item = array:get(Index, ItemArray),
            case ((fun(Target_N66270) -> (erlang:get({Target_N66270, '$class'})):compareTo(Target_N66270, Id) end)((erlang:get({Item, '$class'})):getId(Item)) =:= 0) of
                true ->
                (fun(Target_N66318) -> (erlang:get({Target_N66318, '$class'})):remove(Target_N66318, Item) end)(erlang:get({This, items}));
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

adjustItem(This, Id, Num) when (is_list(Id) orelse Id =:= undefined), (is_list(Num) orelse Num =:= undefined) ->
        ItemArray = (fun(Target_N66481) -> (erlang:get({Target_N66481, '$class'})):toArray(Target_N66481) end)(erlang:get({This, items})),
        Size = array:size(ItemArray),
        lists:foreach(fun(Index) ->
            Item = array:get(Index, ItemArray),
            case ((fun(Target_N66641) -> (erlang:get({Target_N66641, '$class'})):compareTo(Target_N66641, Id) end)((erlang:get({Item, '$class'})):getId(Item)) =:= 0) of
                true ->
                (erlang:get({Item, '$class'})):setNumber(Item, Num);
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

getTotalWeight(This) ->
        erlang:put({local, ?MODULE, 'N66840', weightFloat}, 0.0),
        ItemArray = (fun(Target_N66893) -> (erlang:get({Target_N66893, '$class'})):toArray(Target_N66893) end)(erlang:get({This, items})),
        Size = array:size(ItemArray),
        lists:foreach(fun(Index) ->
            Item = array:get(Index, ItemArray),
            erlang:put({local, ?MODULE, 'N66840', weightFloat}, (erlang:get({local, ?MODULE, 'N66840', weightFloat}) + (fun(Target_N67061) -> (erlang:get({Target_N67061, '$class'})):floatValue(Target_N67061) end)((erlang:get({Item, '$class'})):getWeight(Item))))
        end, lists:seq(0, Size - 1)),
        (fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):toString(Target_N67171) end)(erlang:get({local, ?MODULE, 'N66840', weightFloat})).

getNumberOfItems(This) ->
        (fun(Target_N67249) -> (erlang:get({Target_N67249, '$class'})):size(Target_N67249) end)(erlang:get({This, items})).

getIds(This) ->
        IdSet = 'HashSet':new(),
        ItemArray = (fun(Target_N67358) -> (erlang:get({Target_N67358, '$class'})):toArray(Target_N67358) end)(erlang:get({This, items})),
        Size = array:size(ItemArray),
        lists:foreach(fun(Index) ->
            Item = array:get(Index, ItemArray),
            (erlang:get({IdSet, '$class'})):add(IdSet, (erlang:get({Item, '$class'})):getId(Item))
        end, lists:seq(0, Size - 1)),
        IdSet.

getNumberOf(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        try
        ItemArray = (fun(Target_N67688) -> (erlang:get({Target_N67688, '$class'})):toArray(Target_N67688) end)(erlang:get({This, items})),
        Size = array:size(ItemArray),
        lists:foreach(fun(Index) ->
            Item = array:get(Index, ItemArray),
            case ((fun(Target_N67848) -> (erlang:get({Target_N67848, '$class'})):compareTo(Target_N67848, Id) end)((erlang:get({Item, '$class'})):getId(Item)) =:= 0) of
                true ->
                throw({'$return', (erlang:get({Item, '$class'})):getNumber(Item)});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        0
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
toXmlNode(This, Document) ->
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('BasketData', 'BASKET'))),
        ItemArray = (fun(Target_N68150) -> (erlang:get({Target_N68150, '$class'})):toArray(Target_N68150) end)(erlang:get({This, items})),
        Size = array:size(ItemArray),
        lists:foreach(fun(Index) ->
            Item = array:get(Index, ItemArray),
            (erlang:get({Node, '$class'})):appendChild(Node, (fun(Target_N68323) -> (erlang:get({Target_N68323, '$class'})):toXmlNode(Target_N68323, Document) end)('ItemView':new(Item, 'BasicArrayListD':new())))
        end, lists:seq(0, Size - 1)),
        Node.

