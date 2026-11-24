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
    put({?MODULE, instance}, get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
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
    put({This, initialized}, false),
    put({This, list}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        case (get(allbinary_java:static_key('BasicTouchInputFactory', instance)) =:= get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            put(allbinary_java:static_key('BasicTouchInputFactory', instance), 'BasicTouchInputFactory':new());
            false -> ok
        end,
        get(allbinary_java:static_key('BasicTouchInputFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        MAX = get({'InputFactory':getInstance(), 'MAX'}),
        put({This, 'SPECIAL_BUTTON_SEVEN_TESTING_ONLY'}, 'TouchButtonInput':new((MAX - 41), "Button 7 - Testing Only May Cross Over Key Values")),
        put({This, 'SPECIAL_BUTTON_EIGHT_TESTING_ONLY'}, 'TouchButtonInput':new((MAX - 42), "Button 8 - Testing Only May Cross Over Key Values")),
        put({This, 'SPECIAL_BUTTON_SIX'}, 'TouchButtonInput':new((MAX - 30), "Button 6")),
        put({This, 'SPECIAL_BUTTON_FIVE'}, 'TouchButtonInput':new((MAX - 31), "Button 5")),
        put({This, 'SPECIAL_BUTTON_FOUR'}, 'TouchButtonInput':new((MAX - 32), "Button 4")),
        put({This, 'SPECIAL_BUTTON_THREE'}, 'TouchButtonInput':new((MAX - 33), "Button 3")),
        put({This, 'SPECIAL_BUTTON_TWO'}, 'TouchButtonInput':new((MAX - 34), "Button 2")),
        put({This, 'SPECIAL_BUTTON_ONE'}, 'TouchButtonInput':new((MAX - 35), "Button 1")),
        put({This, 'UP'}, 'TouchButtonInput':new((MAX - 36), "Up Button")),
        put({This, 'LEFT'}, 'TouchButtonInput':new((MAX - 37), "Left Button")),
        put({This, 'RIGHT'}, 'TouchButtonInput':new((MAX - 38), "Right Button")),
        put({This, 'DOWN'}, 'TouchButtonInput':new((MAX - 39), "Down Button")),
        put({This, 'NONE'}, 'TouchButtonInput':new((MAX - 40), "No Button")).

init(This, InputToGameKeyMapping) ->
        case (not get({This, initialized})) of
            true ->
            put({This, initialized}, true),
            (get({get({This, list}), '$class'})):add(get({This, list}), get({This, 'UP'})),
            (get({get({This, list}), '$class'})):add(get({This, list}), get({This, 'LEFT'})),
            (get({get({This, list}), '$class'})):add(get({This, list}), get({This, 'RIGHT'})),
            (get({get({This, list}), '$class'})):add(get({This, list}), get({This, 'DOWN'})),
            (get({get({This, list}), '$class'})):add(get({This, list}), get({This, 'SPECIAL_BUTTON_TWO'})),
            (get({get({This, list}), '$class'})):add(get({This, list}), get({This, 'SPECIAL_BUTTON_FOUR'})),
            (get({get({This, list}), '$class'})):add(get({This, list}), get({This, 'SPECIAL_BUTTON_THREE'})),
            (get({get({This, list}), '$class'})):add(get({This, list}), get({This, 'SPECIAL_BUTTON_ONE'})),
            (get({get({This, list}), '$class'})):add(get({This, list}), get({This, 'SPECIAL_BUTTON_FIVE'})),
            (get({get({This, list}), '$class'})):add(get({This, list}), get({This, 'SPECIAL_BUTTON_SIX'})),
            (get({get({This, list}), '$class'})):add(get({This, list}), get({This, 'SPECIAL_BUTTON_SIX'})),
            (get({get({This, list}), '$class'})):add(get({This, list}), get({This, 'SPECIAL_BUTTON_SEVEN_TESTING_ONLY'})),
            (get({get({This, list}), '$class'})):add(get({This, list}), get({This, 'SPECIAL_BUTTON_EIGHT_TESTING_ONLY'})),
            (get({This, '$class'})):updateAllFromList(This, get({This, list}), InputToGameKeyMapping);
            false -> ok
        end.

updateAll(This, InputToGameKeyMapping) ->
        (get({This, '$class'})):updateAllFromList(This, get({This, list}), InputToGameKeyMapping).

updateAllFromList(This, List, InputToGameKeyMapping) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N68149) -> (get({Target_N68149, '$class'})):toString(Target_N68149) end)((fun(Target_N68156) -> (get({Target_N68156, '$class'})):appendint(Target_N68156, (get({List, '$class'})):size(List)) end)((fun(Target_N68163) -> (get({Target_N68163, '$class'})):append(Target_N68163, get({'CommonLabels':getInstance(), 'START_LABEL'})) end)('StringMaker':new()))), This, "updateAll"),
        put({local, touchButtonInput}, undefined),
        lists:foreach(fun(Index) ->
            put({local, touchButtonInput}, array:get(Index, get({List, objectArray}))),
            (get({get({local, touchButtonInput}), '$class'})):update(get({local, touchButtonInput}), InputToGameKeyMapping)
        end, lists:seq(((get({List, '$class'})):size(List) - 1), 0, -1)).

getList(This) ->
        get({This, list}).

