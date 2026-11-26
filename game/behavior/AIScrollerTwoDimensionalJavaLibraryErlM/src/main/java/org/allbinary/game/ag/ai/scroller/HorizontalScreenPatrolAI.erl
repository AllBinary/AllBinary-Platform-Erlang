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
% package org.allbinary.game.ag.ai.scroller
% import javax.microedition.lcdui.Canvas
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.game.input.GameInput
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.audio.PlayerQueue
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.media.audio.Sound
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.ABHashtable

-module('HorizontalScreenPatrolAI').
-allbinary_package('org.allbinary.game.ag.ai.scroller').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicAI', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SOUND'}, (fun(Target_N66364) -> (erlang:get({Target_N66364, '$class'})):getAt(Target_N66364, 433) end)('SmallIntegerSingletonFactory':getInstance())),
    ok.

init_fields(This) ->
    erlang:put({This, keyDirection}, erlang:get(allbinary_java:static_key('Canvas', 'LEFT'))),
    erlang:put({This, displayInfoSingleton}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, firingX}, (fun(Target_N66110) -> (erlang:get({Target_N66110, '$class'})):getLastHalfWidth(Target_N66110) end)(erlang:get({This, displayInfoSingleton}))),
    erlang:put({This, firedIndex}, 0),
    erlang:put({This, 'MAX_FIRE'}, 28),
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(240)),
    erlang:put({This, secondaryPlayerQueue}, 'SecondaryPlayerQueueFactory':getInstance()),
    allbinary_java:init_field(This, sound, undefined),
    ok.


new(Hashtable, OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Hashtable, OwnerLayerInterface, GameInput),
    This.

'$init'(This, Hashtable, OwnerLayerInterface, GameInput) ->
        'BasicAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This),
        erlang:put({This, sound}, (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get(allbinary_java:static_key('HorizontalScreenPatrolAI', 'SOUND')))),
        case (erlang:get({This, sound}) =:= undefined) of
            true ->
            erlang:error({'Exception', "No Sound Provided!!"});
            false -> ok
        end.

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        'BasicAI':processKeyAI(This, erlang:get({This, keyDirection})),
        case (fun(Target_N66729) -> (erlang:get({Target_N66729, '$class'})):isTimeTNT(Target_N66729) end)(erlang:get({This, timeDelayHelper})) of
            true ->
            LayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
            CurrentOwnerLayerX = (erlang:get({LayerInterface, '$class'})):getXP(LayerInterface),
            case (CurrentOwnerLayerX < (-(erlang:get({LayerInterface, '$class'})):getWidth(LayerInterface))) of
                true ->
                Y = (fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):getAbsoluteNextIntAllowZero(Target_N66883, 50) end)('MyRandomFactory':getInstance()),
                (erlang:get({LayerInterface, '$class'})):setPosition(LayerInterface, (((fun(Target_N66954) -> (erlang:get({Target_N66954, '$class'})):getLastWidth(Target_N66954) end)(erlang:get({This, displayInfoSingleton})) + (erlang:get({LayerInterface, '$class'})):getWidth(LayerInterface)) + 50), Y, (erlang:get({LayerInterface, '$class'})):getZP(LayerInterface)),
                erlang:put({This, firedIndex}, 0),
                erlang:put({This, firingX}, ((fun(Target_N67072) -> (erlang:get({Target_N67072, '$class'})):getLastHalfWidth(Target_N67072) end)(erlang:get({This, displayInfoSingleton})) + (fun(Target_N67091) -> (erlang:get({Target_N67091, '$class'})):getNextInt(Target_N67091, (fun(Target_N67116) -> (erlang:get({Target_N67116, '$class'})):getLastHalfWidth(Target_N67116) end)(erlang:get({This, displayInfoSingleton}))) end)('MyRandomFactory':getInstance()))),
                (fun(Target_N67143) -> (erlang:get({Target_N67143, '$class'})):add(Target_N67143, erlang:get({This, sound})) end)(erlang:get({This, secondaryPlayerQueue}));
                false -> ok
            end,
            case ((CurrentOwnerLayerX < erlang:get({This, firingX})) andalso (CurrentOwnerLayerX > (-(erlang:get({LayerInterface, '$class'})):getWidth(LayerInterface)))) of
                true ->
                'BasicAI':processKeyAI(This, erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM1'))),
                GameLayerManager = AllBinaryLayerManager,
                erlang:put({local, ?MODULE, 'N66685', 'FIRE'}, ((((fun(Target_N67377) -> (erlang:get({Target_N67377, '$class'})):getCurrentLevel(Target_N67377) end)((erlang:get({GameLayerManager, '$class'})):getGameInfo(GameLayerManager)) + 12)) bsr 2)),
                case (erlang:get({local, ?MODULE, 'N66685', 'FIRE'}) > erlang:get({This, 'MAX_FIRE'})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66685', 'FIRE'}, erlang:get({This, 'MAX_FIRE'}));
                    false -> ok
                end,
                case (erlang:get({This, firedIndex}) > erlang:get({local, ?MODULE, 'N66685', 'FIRE'})) of
                    true ->
                    erlang:put({This, firedIndex}, 0),
                    erlang:put({This, firingX}, 'Integer':'MIN_VALUE'());
                    false -> ok
                end,
                erlang:put({This, firedIndex}, erlang:get({This, firedIndex}) + 1);
                false -> ok
            end;
            false -> ok
        end.

nextDirection(This) ->
        ok.

