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
    erlang:put({This, 'SPECIAL_BUTTON_SIX'}, 'TouchButtonInput':new((erlang:get({'InputFactory':getInstance(), 'MAX'}) - 30), "Button 6")),
    erlang:put({This, 'SPECIAL_BUTTON_FIVE'}, 'TouchButtonInput':new((erlang:get({'InputFactory':getInstance(), 'MAX'}) - 31), "Button 5")),
    erlang:put({This, 'SPECIAL_BUTTON_FOUR'}, 'TouchButtonInput':new((erlang:get({'InputFactory':getInstance(), 'MAX'}) - 32), "Button 4")),
    erlang:put({This, 'SPECIAL_BUTTON_THREE'}, 'TouchButtonInput':new((erlang:get({'InputFactory':getInstance(), 'MAX'}) - 33), "Button 3")),
    erlang:put({This, 'SPECIAL_BUTTON_TWO'}, 'TouchButtonInput':new((erlang:get({'InputFactory':getInstance(), 'MAX'}) - 34), "Button 2")),
    erlang:put({This, 'SPECIAL_BUTTON_ONE'}, 'TouchButtonInput':new((erlang:get({'InputFactory':getInstance(), 'MAX'}) - 35), "Button 1")),
    erlang:put({This, 'UP'}, 'TouchButtonInput':new((erlang:get({'InputFactory':getInstance(), 'MAX'}) - 36), "Up Button")),
    erlang:put({This, 'LEFT'}, 'TouchButtonInput':new((erlang:get({'InputFactory':getInstance(), 'MAX'}) - 37), "Left Button")),
    erlang:put({This, 'RIGHT'}, 'TouchButtonInput':new((erlang:get({'InputFactory':getInstance(), 'MAX'}) - 38), "Right Button")),
    erlang:put({This, 'DOWN'}, 'TouchButtonInput':new((erlang:get({'InputFactory':getInstance(), 'MAX'}) - 39), "Down Button")),
    erlang:put({This, 'NONE'}, 'TouchButtonInput':new((erlang:get({'InputFactory':getInstance(), 'MAX'}) - 40), "No Button")),
    erlang:put({This, initialized}, false),
    erlang:put({This, list}, 'BasicArrayListD':new()),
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
        case (erlang:get(allbinary_java:static_key('BasicTouchInputFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('BasicTouchInputFactory', instance), 'BasicTouchInputFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('BasicTouchInputFactory', instance)).

init(This, InputToGameKeyMapping) ->
        case (not erlang:get({This, initialized})) of
            true ->
            erlang:put({This, initialized}, true),
            (fun(Target_N67170) -> (erlang:get({Target_N67170, '$class'})):add(Target_N67170, erlang:get({This, 'UP'})) end)(erlang:get({This, list})),
            (fun(Target_N67207) -> (erlang:get({Target_N67207, '$class'})):add(Target_N67207, erlang:get({This, 'LEFT'})) end)(erlang:get({This, list})),
            (fun(Target_N67244) -> (erlang:get({Target_N67244, '$class'})):add(Target_N67244, erlang:get({This, 'RIGHT'})) end)(erlang:get({This, list})),
            (fun(Target_N67281) -> (erlang:get({Target_N67281, '$class'})):add(Target_N67281, erlang:get({This, 'DOWN'})) end)(erlang:get({This, list})),
            (fun(Target_N67318) -> (erlang:get({Target_N67318, '$class'})):add(Target_N67318, erlang:get({This, 'SPECIAL_BUTTON_TWO'})) end)(erlang:get({This, list})),
            (fun(Target_N67352) -> (erlang:get({Target_N67352, '$class'})):add(Target_N67352, erlang:get({This, 'SPECIAL_BUTTON_FOUR'})) end)(erlang:get({This, list})),
            (fun(Target_N67386) -> (erlang:get({Target_N67386, '$class'})):add(Target_N67386, erlang:get({This, 'SPECIAL_BUTTON_THREE'})) end)(erlang:get({This, list})),
            (fun(Target_N67420) -> (erlang:get({Target_N67420, '$class'})):add(Target_N67420, erlang:get({This, 'SPECIAL_BUTTON_ONE'})) end)(erlang:get({This, list})),
            (fun(Target_N67454) -> (erlang:get({Target_N67454, '$class'})):add(Target_N67454, erlang:get({This, 'SPECIAL_BUTTON_FIVE'})) end)(erlang:get({This, list})),
            (fun(Target_N67488) -> (erlang:get({Target_N67488, '$class'})):add(Target_N67488, erlang:get({This, 'SPECIAL_BUTTON_SIX'})) end)(erlang:get({This, list})),
            (erlang:get({This, '$class'})):updateAllList(This, erlang:get({This, list}), InputToGameKeyMapping);
            false -> ok
        end.

updateAll(This, InputToGameKeyMapping) ->
        (erlang:get({This, '$class'})):updateAllList(This, (erlang:get({This, '$class'})):getList(This), InputToGameKeyMapping).

updateAllList(This, List, InputToGameKeyMapping) ->
        (fun(Target_N67693) -> (erlang:get({Target_N67693, '$class'})):putF(Target_N67693, (fun(Target_N67713) -> (erlang:get({Target_N67713, '$class'})):toString(Target_N67713) end)((fun(Target_N67720) -> (erlang:get({Target_N67720, '$class'})):appendint(Target_N67720, (erlang:get({List, '$class'})):size(List)) end)((fun(Target_N67727) -> (erlang:get({Target_N67727, '$class'})):append(Target_N67727, erlang:get({'CommonLabels':getInstance(), 'START'})) end)('StringMaker':new()))), This, "updateAll") end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            TouchButtonInput = (erlang:get({List, '$class'})):get(List, Index),
            (erlang:get({TouchButtonInput, '$class'})):update(TouchButtonInput, InputToGameKeyMapping)
        end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)).

getList(This) ->
        erlang:get({This, list}).

