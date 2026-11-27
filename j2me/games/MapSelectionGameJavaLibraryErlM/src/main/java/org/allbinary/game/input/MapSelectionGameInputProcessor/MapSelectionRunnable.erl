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
% package org.allbinary.game.input.MapSelectionGameInputProcessor
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.util.BasicArrayList
% import org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil
% import org.allbinary.logic.system.security.licensing.LockedUtil
% import org.allbinary.canvas.Processor
% import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
% import org.allbinary.game.displayable.canvas.PreGameSelectorPaintable
% import org.allbinary.game.input.event.GameKeyEventHandler
% import org.allbinary.game.input.event.GameKeyEventUtil
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.media.audio.SelectSound
% import org.allbinary.media.graphics.geography.map.racetrack.MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface
% import org.allbinary.thread.ABRunnable
% import org.allbinary.thread.ThreadObjectUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.game.input.MapSelectionGameInputProcessor

-module('MapSelectionRunnable').
-allbinary_package('org.allbinary.game.input.MapSelectionGameInputProcessor').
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
            (fun(Target_N66356) -> (erlang:get({Target_N66356, '$class'})):add(Target_N66356, 'SelectSound':getInstance()) end)('SecondaryPlayerQueueFactory':getInstance()),
            Track = ((fun(Target_N66422) -> (erlang:get({Target_N66422, '$class'})):getSelectedIndex(Target_N66422) end)((fun(Target_N66429) -> (erlang:get({Target_N66429, '$class'})):getPreGameSelectionForm(Target_N66429) end)(erlang:get({erlang:get({This, inputProcessor}), preGameSelectorPaintable}))) + 1),
            Wave = (fun(Target_N66496) -> (erlang:get({Target_N66496, '$class'})):getFirstWaveWithTrack(Target_N66496, Track) end)(erlang:get({erlang:get({This, inputProcessor}), raceTrackGeographicMapInterfaceFactoryInterface})),
            (fun(Target_N66549) -> (erlang:get({Target_N66549, '$class'})):setCurrentLevel(Target_N66549, Wave) end)((fun(Target_N66556) -> (erlang:get({Target_N66556, '$class'})):getGameInfo(Target_N66556) end)((fun(Target_N66563) -> (erlang:get({Target_N66563, '$class'})):getLayerManager(Target_N66563) end)(erlang:get({erlang:get({This, inputProcessor}), gameCanvas})))),
            (fun(Target_N66607) -> (erlang:get({Target_N66607, '$class'})):buildGameInit(Target_N66607, false) end)(erlang:get({erlang:get({This, inputProcessor}), gameCanvas})),
            (fun(Target_N66645) -> (erlang:get({Target_N66645, '$class'})):removeListener(Target_N66645, (fun(Target_N66670) -> (erlang:get({Target_N66670, '$class'})):getPlayerGameInput(Target_N66670) end)(erlang:get({This, inputProcessor}))) end)('GameKeyEventHandler':getInstance()),
            (erlang:get({This, '$class'})):setRunning(This, false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({This, '$class'})):setRunning(This, false),
            LogUtil = 'LogUtil':getInstance(),
            CommonStrings = 'CommonStrings':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E)
        end.

