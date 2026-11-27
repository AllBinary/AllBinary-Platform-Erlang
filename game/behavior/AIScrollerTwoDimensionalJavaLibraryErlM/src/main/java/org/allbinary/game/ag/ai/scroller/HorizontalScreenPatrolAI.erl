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
% import javax.microedition.lcdui.MidpCanvas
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
    erlang:put({?MODULE, 'SOUND'}, (fun(Target_N66366) -> (erlang:get({Target_N66366, '$class'})):getAt(Target_N66366, 433) end)('SmallIntegerSingletonFactory':getInstance())),
    ok.

init_fields(This) ->
    erlang:put({This, keyDirection}, erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))),
    erlang:put({This, displayInfoSingleton}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, firingX}, (fun(Target_N66112) -> (erlang:get({Target_N66112, '$class'})):getLastHalfWidth(Target_N66112) end)(erlang:get({This, displayInfoSingleton}))),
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
        case (fun(Target_N66731) -> (erlang:get({Target_N66731, '$class'})):isTimeTNT(Target_N66731) end)(erlang:get({This, timeDelayHelper})) of
            true ->
            LayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
            CurrentOwnerLayerX = (erlang:get({LayerInterface, '$class'})):getXP(LayerInterface),
            case (CurrentOwnerLayerX < (-(erlang:get({LayerInterface, '$class'})):getWidth(LayerInterface))) of
                true ->
                Y = (fun(Target_N66885) -> (erlang:get({Target_N66885, '$class'})):getAbsoluteNextIntAllowZero(Target_N66885, 50) end)('MyRandomFactory':getInstance()),
                (erlang:get({LayerInterface, '$class'})):setPosition(LayerInterface, (((fun(Target_N66956) -> (erlang:get({Target_N66956, '$class'})):getLastWidth(Target_N66956) end)(erlang:get({This, displayInfoSingleton})) + (erlang:get({LayerInterface, '$class'})):getWidth(LayerInterface)) + 50), Y, (erlang:get({LayerInterface, '$class'})):getZP(LayerInterface)),
                erlang:put({This, firedIndex}, 0),
                erlang:put({This, firingX}, ((fun(Target_N67074) -> (erlang:get({Target_N67074, '$class'})):getLastHalfWidth(Target_N67074) end)(erlang:get({This, displayInfoSingleton})) + (fun(Target_N67093) -> (erlang:get({Target_N67093, '$class'})):getNextInt(Target_N67093, (fun(Target_N67118) -> (erlang:get({Target_N67118, '$class'})):getLastHalfWidth(Target_N67118) end)(erlang:get({This, displayInfoSingleton}))) end)('MyRandomFactory':getInstance()))),
                (fun(Target_N67145) -> (erlang:get({Target_N67145, '$class'})):add(Target_N67145, erlang:get({This, sound})) end)(erlang:get({This, secondaryPlayerQueue}));
                false -> ok
            end,
            case ((CurrentOwnerLayerX < erlang:get({This, firingX})) andalso (CurrentOwnerLayerX > (-(erlang:get({LayerInterface, '$class'})):getWidth(LayerInterface)))) of
                true ->
                'BasicAI':processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1'))),
                GameLayerManager = AllBinaryLayerManager,
                erlang:put({local, ?MODULE, 'N66687', 'FIRE'}, ((((fun(Target_N67380) -> (erlang:get({Target_N67380, '$class'})):getCurrentLevel(Target_N67380) end)((erlang:get({GameLayerManager, '$class'})):getGameInfo(GameLayerManager)) + 12)) bsr 2)),
                case (erlang:get({local, ?MODULE, 'N66687', 'FIRE'}) > erlang:get({This, 'MAX_FIRE'})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66687', 'FIRE'}, erlang:get({This, 'MAX_FIRE'}));
                    false -> ok
                end,
                case (erlang:get({This, firedIndex}) > erlang:get({local, ?MODULE, 'N66687', 'FIRE'})) of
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

