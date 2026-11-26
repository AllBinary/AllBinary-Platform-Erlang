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
% import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.system.security.licensing.ClientInformationFactory
% import org.allbinary.thread.PrimaryThreadPool
% import org.allbinary.game.displayable.canvas.NullGameCanvasRunnable
% import org.allbinary.util.ABHashtable

-module('DemoGameMidlet').
-allbinary_package('org.allbinary.game.midlet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameMidlet']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameMidlet', Function, Arguments).

init_fields(This) ->
    ok.


new(ClientInformationFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ClientInformationFactory),
    This.

'$init'(This, ClientInformationFactory) ->
        'GameMidlet':'$init'(This, ClientInformationFactory),
        init_fields(This).

% throws Exception
isContinue(This) ->
        try
        Hashtable = (erlang:get({This, '$class'})):getStartStateHashtable(This),
        case ((Hashtable =/= undefined) andalso ((erlang:get({Hashtable, '$class'})):size(Hashtable) > 0)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getHighestLevel(This) ->
        1.

% throws Exception
createDemoGameCanvasRunnableInterface(This) ->
        (fun(Target_N66173) -> (erlang:get({Target_N66173, '$class'})):putF(Target_N66173, erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'}), This, erlang:get({erlang:get({This, commonStrings}), 'CREATE'})) end)(erlang:get({This, logUtil})),
        erlang:get(allbinary_java:static_key('NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')).

% throws Exception
createGameCanvasRunnable(This, AllBinaryGameLayerManager) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

% throws Exception
createGameCanvasRunnableInterface(This) ->
        (erlang:get({This, '$class'})):createGameCanvasRunnable(This, (erlang:get({This, '$class'})):createGameLayerManager(This)).

demoSetup(This) ->
        ok.

postDemoSetup(This) ->
        ok.

% throws Exception
setDemo(This) ->
        (fun(Target_N66516) -> (erlang:get({Target_N66516, '$class'})):putF(Target_N66516, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "setDemo") end)(erlang:get({This, logUtil})),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):start(ProgressCanvas),
        (fun(Target_N66642) -> (erlang:get({Target_N66642, '$class'})):runTask(Target_N66642, 'DemoRunnable':new(This)) end)('PrimaryThreadPool':getInstance()).

% throws Exception
createGame(This) ->
        CREATE_GAME = "createGame",
        (fun(Target_N66780) -> (erlang:get({Target_N66780, '$class'})):putF(Target_N66780, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, CREATE_GAME) end)(erlang:get({This, logUtil})),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):start(ProgressCanvas),
        Hashtable = (erlang:get({This, '$class'})):getStartStateHashtable(This),
        (erlang:get({This, '$class'})):setStartStateHashtable(This, erlang:get({'StdUtil':getInstance(), 'NULL_TABLE'})),
        (fun(Target_N67009) -> (erlang:get({Target_N67009, '$class'})):runTask(Target_N67009, 'CreateGameRunnable':new(This, Hashtable)) end)('PrimaryThreadPool':getInstance()),
        (fun(Target_N67066) -> (erlang:get({Target_N67066, '$class'})):putF(Target_N67066, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, CREATE_GAME) end)(erlang:get({This, logUtil})).

isReady(This) ->
        true.

