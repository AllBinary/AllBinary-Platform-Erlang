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
% package org.allbinary.game.input.PreGameSelectionGameInputProcessor
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.util.BasicArrayList
% import org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil
% import org.allbinary.logic.system.security.licensing.LockedUtil
% import org.allbinary.canvas.Processor
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.displayable.canvas.PreGameSelectorPaintable
% import org.allbinary.game.input.event.GameKeyEventHandler
% import org.allbinary.game.input.event.GameKeyEventUtil
% import org.allbinary.game.state.GameState
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.media.audio.SelectSound
% import org.allbinary.thread.ABRunnable
% import org.allbinary.thread.ThreadObjectUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.game.input.PreGameSelectionGameInputProcessor

-module('PreGameSelectionRunnable').
-allbinary_package('org.allbinary.game.input.PreGameSelectionGameInputProcessor').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ABRunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ABRunnable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    allbinary_java:init_field(This, inputProcessor, undefined),
    ok.


new(Jouter, InputProcessor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, InputProcessor),
    This.

'$init'(This, Jouter, InputProcessor) ->
    'ABRunnable':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter),
        erlang:put({This, inputProcessor}, InputProcessor).

run(This) ->
        try
            (erlang:get({This, '$class'})):setRunning(This, true),
            (fun(Target_N66341) -> (erlang:get({Target_N66341, '$class'})):add(Target_N66341, 'SelectSound':getInstance()) end)('SecondaryPlayerQueueFactory':getInstance()),
            (fun(Target_N66388) -> (erlang:get({Target_N66388, '$class'})):setGameState(Target_N66388, erlang:get({erlang:get({This, inputProcessor}), nextGameState})) end)(erlang:get({erlang:get({This, inputProcessor}), gameCanvas})),
            (fun(Target_N66441) -> (erlang:get({Target_N66441, '$class'})):removeListener(Target_N66441, (fun(Target_N66466) -> (erlang:get({Target_N66466, '$class'})):getPlayerGameInput(Target_N66466) end)(erlang:get({This, inputProcessor}))) end)('GameKeyEventHandler':getInstance()),
            (erlang:get({This, '$class'})):setRunning(This, false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({This, '$class'})):setRunning(This, false),
            LogUtil = 'LogUtil':getInstance(),
            CommonStrings = 'CommonStrings':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E)
        end.

