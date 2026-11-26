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
% import org.allbinary.game.ag.ai.tactical.BasicRandomAIFactory
% import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.game.input.GameInput
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.util.visitor.Visitor
% import org.allbinary.util.ABHashtable

-module('DiveAndDirectionalTrackingAIFactory').
-allbinary_package('org.allbinary.game.ag.ai').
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
        erlang:put({local, ?MODULE, 'N65839', visitorCanBeNull}, (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get(allbinary_java:static_key('BasicAI', 'AI_VISITOR')))),
        case (erlang:get({local, ?MODULE, 'N65839', visitorCanBeNull}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N65839', visitorCanBeNull}, 'ThrustAIVisitorFactory':getInstance());
            false -> ok
        end,
        Hashtable2 = (fun(Target_N65999) -> (erlang:get({Target_N65999, '$class'})):getInstance(Target_N65999) end)('BasicProbabilityAIDataFactory':new()),
        (erlang:get({Hashtable2, '$class'})):put(Hashtable2, erlang:get(allbinary_java:static_key('BasicAI', 'AI_VISITOR')), 'LastKeyAIVisitorFactory':getInstance()),
        ArtificialIntelligenceInterface = (fun(Target_N66127) -> (erlang:get({Target_N66127, '$class'})):getInstance(Target_N66127, Hashtable2, OwnerLayerInterface, GameInput) end)('BasicRandomAIFactory':new()),
        'DiveAndDirectionalTrackingAI':new(OwnerLayerInterface, ArtificialIntelligenceInterface, GameInput, erlang:get({local, ?MODULE, 'N65839', visitorCanBeNull})).

