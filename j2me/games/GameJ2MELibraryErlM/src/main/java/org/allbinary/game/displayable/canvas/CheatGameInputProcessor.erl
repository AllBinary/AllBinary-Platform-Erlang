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
% package org.allbinary.game.displayable.canvas
% import org.allbinary.game.input.GameKeyFactory
% import org.allbinary.game.input.PlayerGameInput
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.GameKeyEventUtil
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.special.SpecialGameInputFactory
% import org.allbinary.game.layer.special.SpecialGameInputInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('CheatGameInputProcessor').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PlayerGameInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlayerGameInput', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, inputProcessor}, erlang:get(allbinary_java:static_key('SpecialGameInputFactory', 'NO_SPECIAL_GAME_INPUT'))),
    ok.

init_fields(This) ->
    erlang:put({This, 'PROCESS_GAME'}, "processGame"),
    allbinary_java:init_field(This, gameCanvas, undefined),
    erlang:put({This, gameKeyFactory}, 'GameKeyFactory':getInstance()),
    ok.


new(GameCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameCanvas),
    This.

'$init'(This, GameCanvas) ->
        'PlayerGameInput':'$init'(This, 'BasicArrayListD':new(), 'BasicArrayListD':new(), (-1)),
        init_fields(This),
        erlang:put({This, gameCanvas}, GameCanvas).

update(This) ->
        try
            GameLayerManager = (fun(Target_N66226) -> (erlang:get({Target_N66226, '$class'})):getLayerManager(Target_N66226) end)(erlang:get({This, gameCanvas})),
            List = (erlang:get({This, '$class'})):getGameKeyEventList(This),
            Size = (erlang:get({List, '$class'})):size(List),
            try lists:foreach(fun(Index) ->
                AnyType = array:get(Index, erlang:get({List, objectArray})),
                Key = 'GameKeyEventUtil':getKey(AnyType),
                case (Key =:= (fun(Target_N66494) -> (erlang:get({Target_N66494, '$class'})):getId(Target_N66494) end)(erlang:get({erlang:get({This, gameKeyFactory}), 'LEVEL_DOWN'}))) of
                    true ->
                    (fun(Target_N66617) -> (erlang:get({Target_N66617, '$class'})):strafeLeft(Target_N66617) end)(erlang:get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false ->
                    case (Key =:= (fun(Target_N66537) -> (erlang:get({Target_N66537, '$class'})):getId(Target_N66537) end)(erlang:get({erlang:get({This, gameKeyFactory}), 'LEVEL_UP'}))) of
                    true ->
                    (fun(Target_N66573) -> (erlang:get({Target_N66573, '$class'})):strafeRight(Target_N66573) end)(erlang:get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false -> ok
                end
                end,
                case (Key =:= (fun(Target_N66668) -> (erlang:get({Target_N66668, '$class'})):getId(Target_N66668) end)(erlang:get({erlang:get({This, gameKeyFactory}), 'LEFT'}))) of
                    true ->
                    (fun(Target_N67201) -> (erlang:get({Target_N67201, '$class'})):left(Target_N67201) end)(erlang:get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false ->
                    case (Key =:= (fun(Target_N66711) -> (erlang:get({Target_N66711, '$class'})):getId(Target_N66711) end)(erlang:get({erlang:get({This, gameKeyFactory}), 'RIGHT'}))) of
                    true ->
                    (fun(Target_N67157) -> (erlang:get({Target_N67157, '$class'})):right(Target_N67157) end)(erlang:get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false ->
                    case (Key =:= (fun(Target_N66754) -> (erlang:get({Target_N66754, '$class'})):getId(Target_N66754) end)(erlang:get({erlang:get({This, gameKeyFactory}), 'UP'}))) of
                    true ->
                    (fun(Target_N67113) -> (erlang:get({Target_N67113, '$class'})):up(Target_N67113) end)(erlang:get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false ->
                    case (Key =:= (fun(Target_N66797) -> (erlang:get({Target_N66797, '$class'})):getId(Target_N66797) end)(erlang:get({erlang:get({This, gameKeyFactory}), 'DOWN'}))) of
                    true ->
                    (fun(Target_N67069) -> (erlang:get({Target_N67069, '$class'})):down(Target_N67069) end)(erlang:get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false ->
                    case (Key =:= (fun(Target_N66840) -> (erlang:get({Target_N66840, '$class'})):getId(Target_N66840) end)(erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM1'}))) of
                    true ->
                    (fun(Target_N66994) -> (erlang:get({Target_N66994, '$class'})):special1(Target_N66994, GameLayerManager, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))) end)(erlang:get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false ->
                    case (Key =:= (fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):getId(Target_N66883) end)(erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM3'}))) of
                    true ->
                    (fun(Target_N66919) -> (erlang:get({Target_N66919, '$class'})):special2(Target_N66919, GameLayerManager, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))) end)(erlang:get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false -> ok
                end
                end
                end
                end
                end
                end
            end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end,
            (erlang:get({List, '$class'})):clear(List)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67338) -> (erlang:get({Target_N67338, '$class'})):put(Target_N67338, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'}), E) end)(erlang:get({This, logUtil}))
        end.

