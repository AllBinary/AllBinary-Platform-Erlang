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
% package org.allbinary.input.motion.button
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.mapping.InputToGameKeyMapping
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('BasicTouchInputFactory').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, 'SPECIAL_BUTTON_SEVEN_TESTING_ONLY', undefined),
    allbinary_java:init_field(This, 'SPECIAL_BUTTON_EIGHT_TESTING_ONLY', undefined),
    allbinary_java:init_field(This, 'SPECIAL_BUTTON_SIX', undefined),
    allbinary_java:init_field(This, 'SPECIAL_BUTTON_FIVE', undefined),
    allbinary_java:init_field(This, 'SPECIAL_BUTTON_FOUR', undefined),
    allbinary_java:init_field(This, 'SPECIAL_BUTTON_THREE', undefined),
    allbinary_java:init_field(This, 'SPECIAL_BUTTON_TWO', undefined),
    allbinary_java:init_field(This, 'SPECIAL_BUTTON_ONE', undefined),
    allbinary_java:init_field(This, 'UP', undefined),
    allbinary_java:init_field(This, 'LEFT', undefined),
    allbinary_java:init_field(This, 'RIGHT', undefined),
    allbinary_java:init_field(This, 'DOWN', undefined),
    allbinary_java:init_field(This, 'NONE', undefined),
    erlang:put({This, initialized}, false),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('BasicTouchInputFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('BasicTouchInputFactory', instance), 'BasicTouchInputFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('BasicTouchInputFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        MAX = erlang:get({'InputFactory':getInstance(), 'MAX'}),
        erlang:put({This, 'SPECIAL_BUTTON_SEVEN_TESTING_ONLY'}, 'TouchButtonInput':new((MAX - 41), "Button 7 - Testing Only May Cross Over Key Values")),
        erlang:put({This, 'SPECIAL_BUTTON_EIGHT_TESTING_ONLY'}, 'TouchButtonInput':new((MAX - 42), "Button 8 - Testing Only May Cross Over Key Values")),
        erlang:put({This, 'SPECIAL_BUTTON_SIX'}, 'TouchButtonInput':new((MAX - 30), "Button 6")),
        erlang:put({This, 'SPECIAL_BUTTON_FIVE'}, 'TouchButtonInput':new((MAX - 31), "Button 5")),
        erlang:put({This, 'SPECIAL_BUTTON_FOUR'}, 'TouchButtonInput':new((MAX - 32), "Button 4")),
        erlang:put({This, 'SPECIAL_BUTTON_THREE'}, 'TouchButtonInput':new((MAX - 33), "Button 3")),
        erlang:put({This, 'SPECIAL_BUTTON_TWO'}, 'TouchButtonInput':new((MAX - 34), "Button 2")),
        erlang:put({This, 'SPECIAL_BUTTON_ONE'}, 'TouchButtonInput':new((MAX - 35), "Button 1")),
        erlang:put({This, 'UP'}, 'TouchButtonInput':new((MAX - 36), "Up Button")),
        erlang:put({This, 'LEFT'}, 'TouchButtonInput':new((MAX - 37), "Left Button")),
        erlang:put({This, 'RIGHT'}, 'TouchButtonInput':new((MAX - 38), "Right Button")),
        erlang:put({This, 'DOWN'}, 'TouchButtonInput':new((MAX - 39), "Down Button")),
        erlang:put({This, 'NONE'}, 'TouchButtonInput':new((MAX - 40), "No Button")).

init(This, InputToGameKeyMapping) ->
        case (not erlang:get({This, initialized})) of
            true ->
            erlang:put({This, initialized}, true),
            (fun(Target_N67463) -> (erlang:get({Target_N67463, '$class'})):add(Target_N67463, erlang:get({This, 'UP'})) end)(erlang:get({This, list})),
            (fun(Target_N67500) -> (erlang:get({Target_N67500, '$class'})):add(Target_N67500, erlang:get({This, 'LEFT'})) end)(erlang:get({This, list})),
            (fun(Target_N67537) -> (erlang:get({Target_N67537, '$class'})):add(Target_N67537, erlang:get({This, 'RIGHT'})) end)(erlang:get({This, list})),
            (fun(Target_N67574) -> (erlang:get({Target_N67574, '$class'})):add(Target_N67574, erlang:get({This, 'DOWN'})) end)(erlang:get({This, list})),
            (fun(Target_N67611) -> (erlang:get({Target_N67611, '$class'})):add(Target_N67611, erlang:get({This, 'SPECIAL_BUTTON_TWO'})) end)(erlang:get({This, list})),
            (fun(Target_N67648) -> (erlang:get({Target_N67648, '$class'})):add(Target_N67648, erlang:get({This, 'SPECIAL_BUTTON_FOUR'})) end)(erlang:get({This, list})),
            (fun(Target_N67685) -> (erlang:get({Target_N67685, '$class'})):add(Target_N67685, erlang:get({This, 'SPECIAL_BUTTON_THREE'})) end)(erlang:get({This, list})),
            (fun(Target_N67722) -> (erlang:get({Target_N67722, '$class'})):add(Target_N67722, erlang:get({This, 'SPECIAL_BUTTON_ONE'})) end)(erlang:get({This, list})),
            (fun(Target_N67759) -> (erlang:get({Target_N67759, '$class'})):add(Target_N67759, erlang:get({This, 'SPECIAL_BUTTON_FIVE'})) end)(erlang:get({This, list})),
            (fun(Target_N67796) -> (erlang:get({Target_N67796, '$class'})):add(Target_N67796, erlang:get({This, 'SPECIAL_BUTTON_SIX'})) end)(erlang:get({This, list})),
            (fun(Target_N67833) -> (erlang:get({Target_N67833, '$class'})):add(Target_N67833, erlang:get({This, 'SPECIAL_BUTTON_SIX'})) end)(erlang:get({This, list})),
            (fun(Target_N67870) -> (erlang:get({Target_N67870, '$class'})):add(Target_N67870, erlang:get({This, 'SPECIAL_BUTTON_SEVEN_TESTING_ONLY'})) end)(erlang:get({This, list})),
            (fun(Target_N67907) -> (erlang:get({Target_N67907, '$class'})):add(Target_N67907, erlang:get({This, 'SPECIAL_BUTTON_EIGHT_TESTING_ONLY'})) end)(erlang:get({This, list})),
            (erlang:get({This, '$class'})):updateAllFromList(This, erlang:get({This, list}), InputToGameKeyMapping);
            false -> ok
        end.

updateAll(This, InputToGameKeyMapping) ->
        (erlang:get({This, '$class'})):updateAllFromList(This, erlang:get({This, list}), InputToGameKeyMapping).

updateAllFromList(This, List, InputToGameKeyMapping) ->
        (fun(Target_N68129) -> (erlang:get({Target_N68129, '$class'})):putF(Target_N68129, (fun(Target_N68149) -> (erlang:get({Target_N68149, '$class'})):toString(Target_N68149) end)((fun(Target_N68156) -> (erlang:get({Target_N68156, '$class'})):appendint(Target_N68156, (erlang:get({List, '$class'})):size(List)) end)((fun(Target_N68163) -> (erlang:get({Target_N68163, '$class'})):append(Target_N68163, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})) end)('StringMaker':new()))), This, "updateAll") end)(erlang:get({This, logUtil})),
        erlang:put({local, ?MODULE, 'N68118', touchButtonInput}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68118', touchButtonInput}, array:get(Index, erlang:get({List, objectArray}))),
            (fun(Target_N68336) -> (erlang:get({Target_N68336, '$class'})):update(Target_N68336, InputToGameKeyMapping) end)(erlang:get({local, ?MODULE, 'N68118', touchButtonInput}))
        end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)).

getList(This) ->
        erlang:get({This, list}).

