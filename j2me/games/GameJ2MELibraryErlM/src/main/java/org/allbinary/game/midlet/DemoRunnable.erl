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
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings

-module('DemoRunnable').
-allbinary_package('org.allbinary.game.midlet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, demoGameMidlet, undefined),
    allbinary_java:init_field(This, startDemoGameMidletEvent, undefined),
    ok.


new(DemoGameMidlet) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DemoGameMidlet),
    This.

'$init'(This, DemoGameMidlet) ->
    init_fields(This),
        erlang:put({This, demoGameMidlet}, DemoGameMidlet),
        erlang:put({This, startDemoGameMidletEvent}, 'DemoGameMidletEvent':new(erlang:get({This, demoGameMidlet}), erlang:get({'DemoGameMidletStateFactory':getInstance(), 'START_DEMO'}))).

run(This) ->
        try
            (fun(Target_N66111) -> (erlang:get({Target_N66111, '$class'})):putF(Target_N66111, (fun(Target_N66131) -> (erlang:get({Target_N66131, '$class'})):toString(Target_N66131) end)((fun(Target_N66138) -> (erlang:get({Target_N66138, '$class'})):append(Target_N66138, "GameCanvasRunnableInterface") end)((fun(Target_N66145) -> (erlang:get({Target_N66145, '$class'})):append(Target_N66145, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66229) -> (erlang:get({Target_N66229, '$class'})):commandAction(Target_N66229, erlang:get({'MyCommandsFactory':getInstance(), 'SET_DISPLAYABLE'}), 'ProgressCanvasFactory':getInstance()) end)(erlang:get({This, demoGameMidlet})),
            (fun(Target_N66295) -> (erlang:get({Target_N66295, '$class'})):setGameCanvasRunnableInterface(Target_N66295, (fun(Target_N66315) -> (erlang:get({Target_N66315, '$class'})):createDemoGameCanvasRunnableInterface(Target_N66315) end)(erlang:get({This, demoGameMidlet}))) end)(erlang:get({This, demoGameMidlet})),
            (fun(Target_N66344) -> (erlang:get({Target_N66344, '$class'})):demoSetup(Target_N66344) end)(erlang:get({This, demoGameMidlet})),
            (fun(Target_N66371) -> (erlang:get({Target_N66371, '$class'})):fireEvent(Target_N66371, erlang:get({This, startDemoGameMidletEvent})) end)('DemoGameMidletEventHandler':getInstance()),
            (fun(Target_N66417) -> (erlang:get({Target_N66417, '$class'})):startGameCanvasRunnableInterface(Target_N66417) end)(erlang:get({This, demoGameMidlet})),
            (fun(Target_N66440) -> (erlang:get({Target_N66440, '$class'})):postDemoSetup(Target_N66440) end)(erlang:get({This, demoGameMidlet})),
            (fun(Target_N66467) -> (erlang:get({Target_N66467, '$class'})):putF(Target_N66467, erlang:get({erlang:get({This, commonStrings}), 'END_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66546) -> (erlang:get({Target_N66546, '$class'})):put(Target_N66546, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

