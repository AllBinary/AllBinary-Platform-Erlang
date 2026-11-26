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
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.NullCommandListener
% import org.allbinary.game.init.BasicBuildGameInitializerFactory
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.score.NoHighScoresFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('NullGameCanvas').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryGameCanvas']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryGameCanvas', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    erlang:put({?MODULE, 'NO_GAME'}, "No Background Game"),
    erlang:put({?MODULE, 'TYPE'}, 1),
    ok.

init_fields(This) ->
    erlang:put({This, runningNull}, true),
    ok.


createNull() ->
        try
        try
            throw({'$return', 'NullGameCanvas':new('AllBinaryGameLayerManager':getNullInstance())})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N65915) -> (erlang:get({Target_N65915, '$class'})):put(Target_N65915, erlang:get({'CommonStrings':getInstance(), 'EXCEPTION'}), "NullGameCanvas", erlang:get({'CommonStrings':getInstance(), 'GET_INSTANCE'}), E) end)('LogUtil':getInstance()),
            erlang:error({'RuntimeException'})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInstance() ->
        case (erlang:get(allbinary_java:static_key('NullGameCanvas', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('NullGameCanvas', instance), 'NullGameCanvas':createNull());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('NullGameCanvas', instance)).

% throws Exception
createCanvas(GameLayerManager) ->
        NullGameCanvas = 'NullGameCanvas':new(GameLayerManager),
        (erlang:get({NullGameCanvas, '$class'})):setInitialized(NullGameCanvas, true),
        (erlang:get({NullGameCanvas, '$class'})):setTitle(NullGameCanvas, erlang:get(allbinary_java:static_key('NullGameCanvas', 'NO_GAME'))),
        NullGameCanvas.

new(GameLayerManager) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameLayerManager),
    This.

'$init'(This, GameLayerManager) ->
        'AllBinaryGameCanvas':'$init'(This, erlang:get(allbinary_java:static_key('NullCommandListener', 'NULL_COMMAND_LISTENER')), GameLayerManager, 'NoHighScoresFactory':getInstance(), erlang:get(allbinary_java:static_key('BasicBuildGameInitializerFactory', 'NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY')), false),
        init_fields(This),
        'AllBinaryGameCanvas':setWait(This, 1200).

isGameOver(This) ->
        false.

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, runningNull}, Running);
setRunning(This, Argument1) ->
    'AllBinaryGameCanvas':setRunning(This, Argument1).

isRunning(This) ->
        erlang:get({This, runningNull}).

pause(This) ->
        (erlang:get({This, '$class'})):setPaused(This, true).

unPause(This) ->
        (erlang:get({This, '$class'})):setPaused(This, false).

initCommands(This, CmdListener) ->
        (erlang:get({This, '$class'})):removeAllCommands(This),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

% throws Exception
buildGameInit(This, IsProgress) when is_boolean(IsProgress) ->
        ok;
buildGameInit(This, Argument1) ->
    'AllBinaryGameCanvas':buildGameInit(This, Argument1).

draw(This, Graphics) ->
        ok.

run(This) ->
        try
            (fun(Target_N67278) -> (erlang:get({Target_N67278, '$class'})):putF(Target_N67278, erlang:get({erlang:get({This, commonStrings}), 'START_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N67345) -> (erlang:get({Target_N67345, '$class'})):putF(Target_N67345, erlang:get({erlang:get({This, commonStrings}), 'END_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67428) -> (erlang:get({Target_N67428, '$class'})):put(Target_N67428, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

getType(This) ->
        erlang:get(allbinary_java:static_key('NullGameCanvas', 'TYPE')).

