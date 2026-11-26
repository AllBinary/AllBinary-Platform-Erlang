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
% package org.allbinary.game.ag.ai.sequence
% import org.allbinary.ai.ArtificialIntelligence
% import org.allbinary.ai.ArtificialIntelligenceInterface
% import org.allbinary.ai.ArtificialIntelligenceTransitionInterface
% import org.allbinary.game.ag.ai.ArrayAI
% import org.allbinary.game.input.GameInput
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('SequenceAI').
-allbinary_package('org.allbinary.game.ag.ai.sequence').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ArrayAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ArrayAI', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SEQUENCE_AI'}, "Sequence AI"),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, index, 0),
    ok.


new(ArtificialIntelligenceInterfaceArray, OwnerLayerInterface, GameInput) when (is_tuple(ArtificialIntelligenceInterfaceArray) orelse ArtificialIntelligenceInterfaceArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ArtificialIntelligenceInterfaceArray, OwnerLayerInterface, GameInput),
    This.

'$init'(This, ArtificialIntelligenceInterfaceArray, OwnerLayerInterface, GameInput) when (is_tuple(ArtificialIntelligenceInterfaceArray) orelse ArtificialIntelligenceInterfaceArray =:= undefined) ->
        'ArrayAI':'$init'(This, ArtificialIntelligenceInterfaceArray, OwnerLayerInterface, GameInput),
        init_fields(This).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        (fun(Target_N66067) -> (erlang:get({Target_N66067, '$class'})):processAI(Target_N66067, AllBinaryLayerManager) end)(array:get(erlang:get({This, index}), (erlang:get({This, '$class'})):getArtificialIntelligenceInterface(This))).

next(This) ->
        erlang:put({This, index}, erlang:get({This, index}) + 1),
        ArtificialIntelligenceInterface = (erlang:get({This, '$class'})):getSelectedArtificialIntelligenceInterface(This),
        case ((erlang:get({ArtificialIntelligenceInterface, '$class'})):getId(ArtificialIntelligenceInterface) =:= erlang:get(allbinary_java:static_key('ArtificialIntelligence', 'AI_ID'))) of
            true ->
            ArtificialIntelligenceTransitionInterface = ArtificialIntelligenceInterface,
            (erlang:get({ArtificialIntelligenceTransitionInterface, '$class'})):transition(ArtificialIntelligenceTransitionInterface);
            false -> ok
        end.

getIndex(This) ->
        erlang:get({This, index}).

setIndex(This, Index) when is_integer(Index) ->
        erlang:put({This, index}, Index);
setIndex(This, Argument1) ->
    'ArrayAI':setIndex(This, Argument1).

getSelectedArtificialIntelligenceInterface(This) ->
        array:get(erlang:get({This, index}), (erlang:get({This, '$class'})):getArtificialIntelligenceInterface(This)).

getName(This) ->
        erlang:get(allbinary_java:static_key('SequenceAI', 'SEQUENCE_AI')).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'ArrayAI':toString(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Selected AI: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66768) -> (erlang:get({Target_N66768, '$class'})):toString(Target_N66768, (erlang:get({This, '$class'})):getSelectedArtificialIntelligenceInterface(This)) end)('StringUtil':getInstance())),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

