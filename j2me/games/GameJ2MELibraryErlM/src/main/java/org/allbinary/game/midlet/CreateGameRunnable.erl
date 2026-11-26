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
% package org.allbinary.game.midlet
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable

-module('CreateGameRunnable').
-allbinary_package('org.allbinary.game.midlet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, demoGameMidlet, undefined),
    allbinary_java:init_field(This, hashtable, undefined),
    allbinary_java:init_field(This, startGameMidletEvent, undefined),
    ok.


new(DemoGameMidlet, Hashtable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DemoGameMidlet, Hashtable),
    This.

'$init'(This, DemoGameMidlet, Hashtable) ->
    init_fields(This),
        erlang:put({This, demoGameMidlet}, DemoGameMidlet),
        erlang:put({This, hashtable}, Hashtable),
        erlang:put({This, startGameMidletEvent}, 'DemoGameMidletEvent':new(This, erlang:get({'DemoGameMidletStateFactory':getInstance(), 'START_GAME'}))).

run(This) ->
        try
            (fun(Target_N66244) -> (erlang:get({Target_N66244, '$class'})):putF(Target_N66244, erlang:get({erlang:get({This, commonStrings}), 'START_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
            (fun(Target_N66361) -> (erlang:get({Target_N66361, '$class'})):commandAction(Target_N66361, erlang:get({'MyCommandsFactory':getInstance(), 'SET_DISPLAYABLE'}), ProgressCanvas) end)(erlang:get({This, demoGameMidlet})),
            (fun(Target_N66419) -> (erlang:get({Target_N66419, '$class'})):stopGameCanvasRunnableInterface(Target_N66419) end)(erlang:get({This, demoGameMidlet})),
            (fun(Target_N66446) -> (erlang:get({Target_N66446, '$class'})):setGameCanvasRunnableInterface(Target_N66446, (fun(Target_N66466) -> (erlang:get({Target_N66466, '$class'})):createGameCanvasRunnableInterface(Target_N66466) end)(erlang:get({This, demoGameMidlet}))) end)(erlang:get({This, demoGameMidlet})),
            (fun(Target_N66495) -> (erlang:get({Target_N66495, '$class'})):setLoadStateHashtable(Target_N66495, erlang:get({This, hashtable})) end)((fun(Target_N66502) -> (erlang:get({Target_N66502, '$class'})):getGameCanvasRunnableInterface(Target_N66502) end)(erlang:get({This, demoGameMidlet}))),
            (fun(Target_N66540) -> (erlang:get({Target_N66540, '$class'})):startGameCanvasRunnableInterface(Target_N66540) end)(erlang:get({This, demoGameMidlet})),
            (fun(Target_N66567) -> (erlang:get({Target_N66567, '$class'})):fireEvent(Target_N66567, erlang:get({This, startGameMidletEvent})) end)('DemoGameMidletEventHandler':getInstance()),
            (fun(Target_N66609) -> (erlang:get({Target_N66609, '$class'})):putF(Target_N66609, erlang:get({erlang:get({This, commonStrings}), 'END_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66688) -> (erlang:get({Target_N66688, '$class'})):put(Target_N66688, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

