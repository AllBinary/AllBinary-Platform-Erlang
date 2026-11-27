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
% import org.allbinary.game.state.GameState
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.media.audio.SelectSound
% import org.allbinary.thread.ABRunnable
% import org.allbinary.thread.ThreadObjectUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.game.input.PreGameSelectionGameInputProcessor.PreGameSelectionRunnable

-module('PreGameSelectionGameInputProcessor').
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
    allbinary_java:init_field(This, preGameSelectorPaintable, undefined),
    erlang:put({This, inputTimeHelper}, 'TimeDelayHelper':new(650)),
    allbinary_java:init_field(This, nextGameState, undefined),
    allbinary_java:init_field(This, playerGameInput, undefined),
    allbinary_java:init_field(This, lockedIndex, 0),
    erlang:put({This, abRunnable}, 'PreGameSelectionRunnable':new(This, This)),
    ok.


new(GameCanvas, PreGameSelectorPaintable, NextGameState, LockedIndex) when is_integer(LockedIndex) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameCanvas, PreGameSelectorPaintable, NextGameState, LockedIndex),
    This.

'$init'(This, GameCanvas, PreGameSelectorPaintable, NextGameState, LockedIndex) when is_integer(LockedIndex) ->
    'Processor':'$init'(This),
    init_fields(This),
        erlang:put({This, gameCanvas}, GameCanvas),
        erlang:put({This, preGameSelectorPaintable}, PreGameSelectorPaintable),
        erlang:put({This, nextGameState}, NextGameState),
        erlang:put({This, playerGameInput}, 'GameInputProcessorComposite':new("Pre Game Selection", This)),
        erlang:put({This, lockedIndex}, LockedIndex).

% throws Exception
process(This) ->
        (fun(Target_N66758) -> (erlang:get({Target_N66758, '$class'})):update(Target_N66758) end)((erlang:get({This, '$class'})):getPlayerGameInput(This)).

% throws Exception
onInput(This, List) ->
        Size = (erlang:get({List, '$class'})):size(List),
        try lists:foreach(fun(Index) ->
            AnyType = (erlang:get({List, '$class'})):get(List, Index),
            Key = 'GameKeyEventUtil':getKey(AnyType),
            case ((((Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))) orelse (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')))) orelse (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')))) orelse (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')))) of
                true ->
                case (fun(Target_N67430) -> (erlang:get({Target_N67430, '$class'})):isTimeTNT(Target_N67430) end)(erlang:get({This, inputTimeHelper})) of
                    true ->
                    (fun(Target_N67457) -> (erlang:get({Target_N67457, '$class'})):add(Target_N67457, 'SelectSound':getInstance()) end)('SecondaryPlayerQueueFactory':getInstance()),
                    (fun(Target_N67504) -> (erlang:get({Target_N67504, '$class'})):processInputKey(Target_N67504, Key) end)((fun(Target_N67511) -> (erlang:get({Target_N67511, '$class'})):getPreGameSelectionForm(Target_N67511) end)((erlang:get({This, '$class'})):getPreGameSelectorPaintable(This))),
                    throw('$break');
                    false -> ok
                end;
                false ->
                case (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0'))) of
                true ->
                SelectedIndex = (fun(Target_N67167) -> (erlang:get({Target_N67167, '$class'})):getSelectedIndex(Target_N67167) end)((fun(Target_N67174) -> (erlang:get({Target_N67174, '$class'})):getPreGameSelectionForm(Target_N67174) end)(erlang:get({This, preGameSelectorPaintable}))),
                case ((SelectedIndex < erlang:get({This, lockedIndex})) orelse (not (fun(Target_N67241) -> (erlang:get({Target_N67241, '$class'})):isLocked(Target_N67241) end)('LockedUtil':getInstance()))) of
                    true ->
                    case (not (fun(Target_N67314) -> (erlang:get({Target_N67314, '$class'})):isRunning(Target_N67314) end)(erlang:get({This, abRunnable}))) of
                        true ->
                        (fun(Target_N67339) -> (erlang:get({Target_N67339, '$class'})):setRunning(Target_N67339, true) end)(erlang:get({This, abRunnable})),
                        (fun(Target_N67366) -> (erlang:get({Target_N67366, '$class'})):processThread(Target_N67366, erlang:get({This, abRunnable})) end)('ThreadObjectUtil':getInstance());
                        false -> ok
                    end,
                    throw('$break');
                    false ->
                    (fun(Target_N67275) -> (erlang:get({Target_N67275, '$class'})):fire(Target_N67275) end)('LockedFeatureNotificationUtil':getInstance())
                end;
                false -> ok
            end
            end
        end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end,
        (erlang:get({List, '$class'})):clear(List).

getPreGameSelectorPaintable(This) ->
        erlang:get({This, preGameSelectorPaintable}).

% throws Exception
processInput(This, LayerManager) ->
        ok.

initInputProcessors(This) ->
        ok.

getName(This) ->
        (erlang:get({This, '$class'})):toString(This).

getPlayerGameInput(This) ->
        erlang:get({This, playerGameInput}).

