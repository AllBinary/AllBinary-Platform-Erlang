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
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.game.input.GameInput
% import org.allbinary.game.physics.velocity.BasicVelocityProperties
% import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.math.BasicDecimal

-module('UpDownVectorAI').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicAI', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, velocityInterface, undefined),
    erlang:put({This, index}, 0),
    ok.


new(OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerLayerInterface, GameInput),
    This.

'$init'(This, OwnerLayerInterface, GameInput) ->
        'BasicAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This),
        VelocityInterfaceCompositeInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        erlang:put({This, velocityInterface}, (erlang:get({VelocityInterfaceCompositeInterface, '$class'})):getVelocityProperties(VelocityInterfaceCompositeInterface)),
        (fun(Target_N66005) -> (erlang:get({Target_N66005, '$class'})):setint(Target_N66005, 0) end)((fun(Target_N66012) -> (erlang:get({Target_N66012, '$class'})):getVelocityYBasicDecimalP(Target_N66012) end)(erlang:get({This, velocityInterface}))).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        Y = ((fun(Target_N66146) -> (erlang:get({Target_N66146, '$class'})):getHeight(Target_N66146) end)((erlang:get({This, '$class'})):getOwnerLayerInterface(This)) * 270),
        case (erlang:get({This, index}) < 5) of
            true ->
            erlang:put({local, ?MODULE, 'N66116', basicDecimal}, (fun(Target_N66451) -> (erlang:get({Target_N66451, '$class'})):getVelocityYBasicDecimalP(Target_N66451) end)(erlang:get({This, velocityInterface}))),
            (fun(Target_N66489) -> (erlang:get({Target_N66489, '$class'})):setint(Target_N66489, 0) end)(erlang:get({local, ?MODULE, 'N66116', basicDecimal})),
            (fun(Target_N66516) -> (erlang:get({Target_N66516, '$class'})):addint(Target_N66516, Y) end)(erlang:get({local, ?MODULE, 'N66116', basicDecimal})),
            erlang:put({This, index}, erlang:get({This, index}) + 1);
            false ->
            case (erlang:get({This, index}) < 10) of
            true ->
            erlang:put({local, ?MODULE, 'N66116', basicDecimal}, (fun(Target_N66312) -> (erlang:get({Target_N66312, '$class'})):getVelocityYBasicDecimalP(Target_N66312) end)(erlang:get({This, velocityInterface}))),
            (fun(Target_N66350) -> (erlang:get({Target_N66350, '$class'})):setint(Target_N66350, 0) end)(erlang:get({local, ?MODULE, 'N66116', basicDecimal})),
            (fun(Target_N66377) -> (erlang:get({Target_N66377, '$class'})):subtractint(Target_N66377, Y) end)(erlang:get({local, ?MODULE, 'N66116', basicDecimal})),
            erlang:put({This, index}, erlang:get({This, index}) + 1);
            false ->
            erlang:put({This, index}, 0),
            (erlang:get({This, '$class'})):processAI(This, AllBinaryLayerManager)
        end
        end.

