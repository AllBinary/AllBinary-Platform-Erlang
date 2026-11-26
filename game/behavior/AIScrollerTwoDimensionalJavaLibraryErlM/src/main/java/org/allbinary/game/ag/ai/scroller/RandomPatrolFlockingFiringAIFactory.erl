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
% import org.allbinary.ai.ArtificialIntelligenceInterface
% import org.allbinary.game.ag.ai.ArrayAI
% import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface
% import org.allbinary.game.input.GameInput
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.util.ABHashtable

-module('RandomPatrolFlockingFiringAIFactory').
-allbinary_package('org.allbinary.game.ag.ai.scroller').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ArtificialIntelligenceInterfaceFactoryInterface
-allbinary_implements(['ArtificialIntelligenceInterfaceFactoryInterface']).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


% throws Exception
getInstance(This, Hashtable, OwnerLayerInterface, GameInput) ->
        erlang:put({local, ?MODULE, 'N65774', artificialIntelligenceInterface}, array:new(2, {default, undefined})),
        erlang:put({local, ?MODULE, 'N65774', artificialIntelligenceInterface}, array:set(0, 'RandomPatrolAI':new(Hashtable, OwnerLayerInterface, GameInput), erlang:get({local, ?MODULE, 'N65774', artificialIntelligenceInterface}))),
        erlang:put({local, ?MODULE, 'N65774', artificialIntelligenceInterface}, array:set(1, 'TimedFireAI':new(1800, OwnerLayerInterface, GameInput), erlang:get({local, ?MODULE, 'N65774', artificialIntelligenceInterface}))),
        'ArrayAI':new(erlang:get({local, ?MODULE, 'N65774', artificialIntelligenceInterface}), OwnerLayerInterface, GameInput).

