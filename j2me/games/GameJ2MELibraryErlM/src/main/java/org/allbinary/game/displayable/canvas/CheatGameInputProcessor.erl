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
    put({?MODULE, inputProcessor}, get(allbinary_java:static_key('SpecialGameInputFactory', 'NO_SPECIAL_GAME_INPUT'))),
    ok.

init_fields(This) ->
    put({This, 'PROCESS_GAME'}, "processGame"),
    allbinary_java:init_field(This, gameCanvas, undefined),
    put({This, gameKeyFactory}, 'GameKeyFactory':getInstance()),
    ok.


new(GameCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, GameCanvas),
    This.

'$init'(This, GameCanvas) ->
        'PlayerGameInput':'$init'(This, 'BasicArrayListD':new(), 'BasicArrayListD':new(), (-1)),
        init_fields(This),
        put({This, gameCanvas}, GameCanvas).

update(This) ->
        try
            GameLayerManager = (get({get({This, gameCanvas}), '$class'})):getLayerManager(get({This, gameCanvas})),
            List = (get({This, '$class'})):getGameKeyEventList(This),
            Size = (get({List, '$class'})):size(List),
            try lists:foreach(fun(Index) ->
                AnyType = array:get(Index, get({List, objectArray})),
                Key = 'GameKeyEventUtil':getKey(AnyType),
                case (Key =:= (get({get({get({This, gameKeyFactory}), 'LEVEL_DOWN'}), '$class'})):getId(get({get({This, gameKeyFactory}), 'LEVEL_DOWN'}))) of
                    true ->
                    (fun(Target_N66617) -> (get({Target_N66617, '$class'})):strafeLeft(Target_N66617) end)(get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false ->
                    case (Key =:= (get({get({get({This, gameKeyFactory}), 'LEVEL_UP'}), '$class'})):getId(get({get({This, gameKeyFactory}), 'LEVEL_UP'}))) of
                    true ->
                    (fun(Target_N66573) -> (get({Target_N66573, '$class'})):strafeRight(Target_N66573) end)(get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false -> ok
                end
                end,
                case (Key =:= (get({get({get({This, gameKeyFactory}), 'LEFT'}), '$class'})):getId(get({get({This, gameKeyFactory}), 'LEFT'}))) of
                    true ->
                    (fun(Target_N67201) -> (get({Target_N67201, '$class'})):left(Target_N67201) end)(get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false ->
                    case (Key =:= (get({get({get({This, gameKeyFactory}), 'RIGHT'}), '$class'})):getId(get({get({This, gameKeyFactory}), 'RIGHT'}))) of
                    true ->
                    (fun(Target_N67157) -> (get({Target_N67157, '$class'})):right(Target_N67157) end)(get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false ->
                    case (Key =:= (get({get({get({This, gameKeyFactory}), 'UP'}), '$class'})):getId(get({get({This, gameKeyFactory}), 'UP'}))) of
                    true ->
                    (fun(Target_N67113) -> (get({Target_N67113, '$class'})):up(Target_N67113) end)(get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false ->
                    case (Key =:= (get({get({get({This, gameKeyFactory}), 'DOWN'}), '$class'})):getId(get({get({This, gameKeyFactory}), 'DOWN'}))) of
                    true ->
                    (fun(Target_N67069) -> (get({Target_N67069, '$class'})):down(Target_N67069) end)(get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false ->
                    case (Key =:= (get({get({get({This, gameKeyFactory}), 'KEY_NUM1'}), '$class'})):getId(get({get({This, gameKeyFactory}), 'KEY_NUM1'}))) of
                    true ->
                    (fun(Target_N66994) -> (get({Target_N66994, '$class'})):special1(Target_N66994, GameLayerManager, get(allbinary_java:static_key('GameKeyEvent', 'NONE'))) end)(get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false ->
                    case (Key =:= (get({get({get({This, gameKeyFactory}), 'KEY_NUM3'}), '$class'})):getId(get({get({This, gameKeyFactory}), 'KEY_NUM3'}))) of
                    true ->
                    (fun(Target_N66919) -> (get({Target_N66919, '$class'})):special2(Target_N66919, GameLayerManager, get(allbinary_java:static_key('GameKeyEvent', 'NONE'))) end)(get(allbinary_java:static_key('CheatGameInputProcessor', inputProcessor))),
                    throw('$break');
                    false -> ok
                end
                end
                end
                end
                end
                end
            end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end,
            (get({List, '$class'})):clear(List)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, get({get({This, commonStrings}), 'UPDATE'}), E)
        end.

