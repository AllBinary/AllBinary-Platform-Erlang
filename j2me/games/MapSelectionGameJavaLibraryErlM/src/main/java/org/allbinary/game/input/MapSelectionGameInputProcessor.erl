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
% package org.allbinary.game.input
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
% import org.allbinary.game.input.MapSelectionGameInputProcessor.MapSelectionRunnable

-module('MapSelectionGameInputProcessor').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GameInputProcessorInterface
% implements PlayerGameInputCompositeInterface
-allbinary_super(['Processor']).
-allbinary_implements(['GameInputProcessorInterface', 'PlayerGameInputCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Processor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, gameCanvas, undefined),
    allbinary_java:init_field(This, raceTrackGeographicMapInterfaceFactoryInterface, undefined),
    allbinary_java:init_field(This, preGameSelectorPaintable, undefined),
    erlang:put({This, inputTimeHelper}, 'TimeDelayHelper':new(650)),
    allbinary_java:init_field(This, playerGameInput, undefined),
    allbinary_java:init_field(This, lockedIndex, 0),
    erlang:put({This, abRunnable}, 'MapSelectionRunnable':new(This, This)),
    ok.


new(GameCanvas, RaceTrackGeographicMapInterfaceFactoryInterface, MapSelectorPaintable, LockedIndex) when is_integer(LockedIndex) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameCanvas, RaceTrackGeographicMapInterfaceFactoryInterface, MapSelectorPaintable, LockedIndex),
    This.

'$init'(This, GameCanvas, RaceTrackGeographicMapInterfaceFactoryInterface, MapSelectorPaintable, LockedIndex) when is_integer(LockedIndex) ->
    'Processor':'$init'(This),
    init_fields(This),
        erlang:put({This, gameCanvas}, GameCanvas),
        erlang:put({This, raceTrackGeographicMapInterfaceFactoryInterface}, RaceTrackGeographicMapInterfaceFactoryInterface),
        erlang:put({This, preGameSelectorPaintable}, MapSelectorPaintable),
        erlang:put({This, playerGameInput}, 'GameInputProcessorComposite':new("Map Selection", This)),
        erlang:put({This, lockedIndex}, LockedIndex).

% throws Exception
process(This) ->
        (fun(Target_N66773) -> (erlang:get({Target_N66773, '$class'})):update(Target_N66773) end)((erlang:get({This, '$class'})):getPlayerGameInput(This)).

% throws Exception
onInput(This, List) ->
        Size = (erlang:get({List, '$class'})):size(List),
        try lists:foreach(fun(Index) ->
            AnyType = (erlang:get({List, '$class'})):get(List, Index),
            Key = 'GameKeyEventUtil':getKey(AnyType),
            case ((((Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))) orelse (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')))) orelse (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')))) orelse (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')))) of
                true ->
                case (fun(Target_N67449) -> (erlang:get({Target_N67449, '$class'})):isTimeTNT(Target_N67449) end)(erlang:get({This, inputTimeHelper})) of
                    true ->
                    (fun(Target_N67476) -> (erlang:get({Target_N67476, '$class'})):add(Target_N67476, 'SelectSound':getInstance()) end)('SecondaryPlayerQueueFactory':getInstance()),
                    (fun(Target_N67523) -> (erlang:get({Target_N67523, '$class'})):processInputKey(Target_N67523, Key) end)((fun(Target_N67530) -> (erlang:get({Target_N67530, '$class'})):getPreGameSelectionForm(Target_N67530) end)(erlang:get({This, preGameSelectorPaintable}))),
                    throw('$break');
                    false -> ok
                end;
                false ->
                case (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0'))) of
                true ->
                SelectedIndex = (fun(Target_N67186) -> (erlang:get({Target_N67186, '$class'})):getSelectedIndex(Target_N67186) end)((fun(Target_N67193) -> (erlang:get({Target_N67193, '$class'})):getPreGameSelectionForm(Target_N67193) end)(erlang:get({This, preGameSelectorPaintable}))),
                case ((SelectedIndex < erlang:get({This, lockedIndex})) orelse (not (fun(Target_N67260) -> (erlang:get({Target_N67260, '$class'})):isLocked(Target_N67260) end)('LockedUtil':getInstance()))) of
                    true ->
                    case (not (fun(Target_N67333) -> (erlang:get({Target_N67333, '$class'})):isRunning(Target_N67333) end)(erlang:get({This, abRunnable}))) of
                        true ->
                        (fun(Target_N67358) -> (erlang:get({Target_N67358, '$class'})):setRunning(Target_N67358, true) end)(erlang:get({This, abRunnable})),
                        (fun(Target_N67385) -> (erlang:get({Target_N67385, '$class'})):processThread(Target_N67385, erlang:get({This, abRunnable})) end)('ThreadObjectUtil':getInstance());
                        false -> ok
                    end,
                    throw('$break');
                    false ->
                    (fun(Target_N67294) -> (erlang:get({Target_N67294, '$class'})):fire(Target_N67294) end)('LockedFeatureNotificationUtil':getInstance())
                end;
                false -> ok
            end
            end,
            (erlang:get({List, '$class'})):clear(List)
        end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end.

% throws Exception
processInput(This, LayerManager) ->
        ok.

initInputProcessors(This) ->
        ok.

getName(This) ->
        (erlang:get({This, '$class'})):toString(This).

getPlayerGameInput(This) ->
        erlang:get({This, playerGameInput}).

