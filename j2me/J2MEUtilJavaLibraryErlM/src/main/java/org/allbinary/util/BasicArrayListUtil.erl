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
% package org.allbinary.util
% import jsinterop.annotations.JsType
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonPhoneStrings
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsProperty

-module('BasicArrayListUtil').
-allbinary_package('org.allbinary.util').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicArrayListUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NULL_ARRAY_OF_ARRAY'}, array:new(0, {default, array:new(0, {default, undefined})})),
    erlang:put({This, myRandomFactory}, 'MyRandomFactory':getInstance()),
    erlang:put({This, immutableInstance}, 'ImmutableBasicArrayList':new("Immutable", 0)),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('BasicArrayListUtil', instance)).

getRandom(This, List) ->
        I_random = (erlang:get({This, '$class'})):getRandomIndex(This, List),
        array:get(I_random, erlang:get({List, objectArray})).

getRandomIndex(This, List) ->
        (fun(Target_N66217) -> (erlang:get({Target_N66217, '$class'})):getAbsoluteNextInt(Target_N66217, (erlang:get({List, '$class'})):size(List)) end)(erlang:get({This, myRandomFactory})).

reverse(This, List) ->
        LastMinusOneIndex = ((erlang:get({List, '$class'})):size(List) - 2),
        erlang:put({local, ?MODULE, 'N66305', temp}, undefined),
        Size = (LastMinusOneIndex div 2),
        erlang:put({local, ?MODULE, 'N66305', secondSwapIndex}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66305', secondSwapIndex}, (LastMinusOneIndex - Index)),
            erlang:put({local, ?MODULE, 'N66305', temp}, (erlang:get({List, '$class'})):removeAt(List, Index)),
            (erlang:get({List, '$class'})):addAt(List, Index, (erlang:get({List, '$class'})):removeAt(List, erlang:get({local, ?MODULE, 'N66305', secondSwapIndex}))),
            (erlang:get({List, '$class'})):addAt(List, (erlang:get({local, ?MODULE, 'N66305', secondSwapIndex}) + 1), erlang:get({local, ?MODULE, 'N66305', temp}))
        end, lists:seq(0, Size)).

log(This, List) ->
        S_LABEL = " s: ",
        Size = (erlang:get({List, '$class'})):size(List),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'TOTAL_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Size),
        lists:foreach(fun(Index) ->
            UsedList = array:get(Index, erlang:get({List, objectArray})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, S_LABEL),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({UsedList, '$class'})):size(UsedList))
        end, lists:seq((Size - 1), 0, -1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getImmutableInstance(This) ->
        erlang:get({This, immutableInstance}).

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        CommonPhoneStrings = 'CommonPhoneStrings':getInstance(),
        List = 'BasicArrayListD':new(),
        (erlang:get({List, '$class'})):add(List, erlang:get({CommonPhoneStrings, 'ONE'})),
        (erlang:get({List, '$class'})):add(List, erlang:get({CommonPhoneStrings, 'TWO'})),
        (erlang:get({List, '$class'})):add(List, erlang:get({CommonPhoneStrings, 'THREE'})),
        (erlang:get({List, '$class'})):add(List, erlang:get({CommonPhoneStrings, 'FOUR'})),
        (erlang:get({List, '$class'})):add(List, erlang:get({CommonPhoneStrings, 'FIVE'})),
        (erlang:get({List, '$class'})):add(List, erlang:get({CommonPhoneStrings, 'SIX'})),
        (erlang:get({List, '$class'})):add(List, erlang:get({CommonPhoneStrings, 'SEVEN'})),
        (erlang:get({List, '$class'})):add(List, erlang:get({CommonPhoneStrings, 'EIGHT'})),
        (erlang:get({List, '$class'})):add(List, erlang:get({CommonPhoneStrings, 'NINE'})),
        (fun(Target_N67809) -> (erlang:get({Target_N67809, '$class'})):reverse(Target_N67809, List) end)('BasicArrayListUtil':getInstance()),
        io:format("~ts~n", [allbinary_java:to_string((erlang:get({List, '$class'})):toString(List))]).

