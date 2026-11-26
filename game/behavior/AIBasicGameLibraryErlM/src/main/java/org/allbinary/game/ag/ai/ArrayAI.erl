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
% import org.allbinary.game.input.GameInput
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.game.ai.BasicAI

-module('ArrayAI').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicAI', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, artificialIntelligenceInterfaceArray, undefined),
    ok.


new(ArtificialIntelligenceInterface, OwnerLayerInterface, GameInput) when (is_tuple(ArtificialIntelligenceInterface) orelse ArtificialIntelligenceInterface =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ArtificialIntelligenceInterface, OwnerLayerInterface, GameInput),
    This.

'$init'(This, ArtificialIntelligenceInterface, OwnerLayerInterface, GameInput) when (is_tuple(ArtificialIntelligenceInterface) orelse ArtificialIntelligenceInterface =:= undefined) ->
        'BasicAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This),
        erlang:put({This, artificialIntelligenceInterfaceArray}, ArtificialIntelligenceInterface).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        Size = array:size(erlang:get({This, artificialIntelligenceInterfaceArray})),
        lists:foreach(fun(Index) ->
            (fun(Target_N65967) -> (erlang:get({Target_N65967, '$class'})):processAI(Target_N65967, AllBinaryLayerManager) end)(array:get(Index, erlang:get({This, artificialIntelligenceInterfaceArray})))
        end, lists:seq(0, Size - 1)).

getArtificialIntelligenceInterface(This) ->
        erlang:get({This, artificialIntelligenceInterfaceArray}).

