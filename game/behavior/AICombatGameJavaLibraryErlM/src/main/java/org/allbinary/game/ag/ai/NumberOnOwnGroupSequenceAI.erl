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
% package org.allbinary.game.ag.ai
% import org.allbinary.ai.ArtificialIntelligenceInterface
% import org.allbinary.game.ag.ai.sequence.SequenceAI
% import org.allbinary.game.input.GameInput
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager

-module('NumberOnOwnGroupSequenceAI').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SequenceAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SequenceAI', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, numberOnSameTeam, undefined),
    ok.


new(NumberOnSameTeam, ArtificialIntelligenceInterface, OwnerLayerInterface, GameInput) when (is_tuple(NumberOnSameTeam) orelse NumberOnSameTeam =:= undefined), (is_tuple(ArtificialIntelligenceInterface) orelse ArtificialIntelligenceInterface =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, NumberOnSameTeam, ArtificialIntelligenceInterface, OwnerLayerInterface, GameInput),
    This.

'$init'(This, NumberOnSameTeam, ArtificialIntelligenceInterface, OwnerLayerInterface, GameInput) when (is_tuple(NumberOnSameTeam) orelse NumberOnSameTeam =:= undefined), (is_tuple(ArtificialIntelligenceInterface) orelse ArtificialIntelligenceInterface =:= undefined) ->
        'SequenceAI':'$init'(This, ArtificialIntelligenceInterface, OwnerLayerInterface, GameInput),
        init_fields(This),
        erlang:put({This, numberOnSameTeam}, NumberOnSameTeam).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        LayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        Index = (erlang:get({This, '$class'})):getIndex(This),
        case (array:size(erlang:get({This, numberOnSameTeam})) > Index) of
            true ->
            Size = (fun(Target_N66122) -> (erlang:get({Target_N66122, '$class'})):getGroupSizeFromInterface(Target_N66122, LayerInterface) end)('GroupLayerManagerListener':getInstance()),
            case ((fun(Target_N66176) -> (erlang:get({Target_N66176, '$class'})):intValue(Target_N66176) end)(array:get(Index, erlang:get({This, numberOnSameTeam}))) > Size) of
                true ->
                (erlang:get({This, '$class'})):next(This);
                false -> ok
            end;
            false -> ok
        end,
        'SequenceAI':processAI(This, AllBinaryLayerManager).

