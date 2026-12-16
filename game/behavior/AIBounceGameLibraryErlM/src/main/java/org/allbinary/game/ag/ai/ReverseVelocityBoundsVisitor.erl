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
% import org.allbinary.bounds.BoundsVisitorInterface
% import org.allbinary.game.physics.velocity.VelocityInterface
% import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface
% import org.allbinary.layer.LayerInterface
% import org.allbinary.logic.communication.log.LogUtil

-module('ReverseVelocityBoundsVisitor').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BoundsVisitorInterface
-allbinary_implements(['BoundsVisitorInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, velocityInterface, undefined),
    allbinary_java:init_field(This, 'layerInterface_pReverseVelocityBoundsVisitor', undefined),
    ok.


new(LayerInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerInterface),
    This.

'$init'(This, LayerInterface) ->
    init_fields(This),
        erlang:put({This, 'layerInterface_pReverseVelocityBoundsVisitor'}, LayerInterface),
        VelocityInterfaceCompositeInterface = LayerInterface,
        erlang:put({This, velocityInterface}, (erlang:get({VelocityInterfaceCompositeInterface, '$class'})):getVelocityProperties(VelocityInterfaceCompositeInterface)).

getX(This) ->
        (fun(Target_N66056) -> (erlang:get({Target_N66056, '$class'})):getXP(Target_N66056) end)(erlang:get({This, 'layerInterface_pReverseVelocityBoundsVisitor'})).

getY(This) ->
        (fun(Target_N66116) -> (erlang:get({Target_N66116, '$class'})):getYP(Target_N66116) end)(erlang:get({This, 'layerInterface_pReverseVelocityBoundsVisitor'})).

minX(This) ->
        case ((fun(Target_N66180) -> (erlang:get({Target_N66180, '$class'})):getUnscaled(Target_N66180) end)((fun(Target_N66187) -> (erlang:get({Target_N66187, '$class'})):getVelocityXBasicDecimalP(Target_N66187) end)(erlang:get({This, velocityInterface}))) < 0) of
            true ->
            (fun(Target_N66215) -> (erlang:get({Target_N66215, '$class'})):multiplyint(Target_N66215, (-1)) end)((fun(Target_N66222) -> (erlang:get({Target_N66222, '$class'})):getVelocityXBasicDecimalP(Target_N66222) end)(erlang:get({This, velocityInterface})));
            false -> ok
        end.

maxX(This) ->
        case ((fun(Target_N66303) -> (erlang:get({Target_N66303, '$class'})):getUnscaled(Target_N66303) end)((fun(Target_N66310) -> (erlang:get({Target_N66310, '$class'})):getVelocityXBasicDecimalP(Target_N66310) end)(erlang:get({This, velocityInterface}))) > 0) of
            true ->
            (fun(Target_N66338) -> (erlang:get({Target_N66338, '$class'})):multiplyint(Target_N66338, (-1)) end)((fun(Target_N66345) -> (erlang:get({Target_N66345, '$class'})):getVelocityXBasicDecimalP(Target_N66345) end)(erlang:get({This, velocityInterface})));
            false -> ok
        end.

minY(This) ->
        case ((fun(Target_N66426) -> (erlang:get({Target_N66426, '$class'})):getUnscaled(Target_N66426) end)((fun(Target_N66433) -> (erlang:get({Target_N66433, '$class'})):getVelocityYBasicDecimalP(Target_N66433) end)(erlang:get({This, velocityInterface}))) < 0) of
            true ->
            (fun(Target_N66461) -> (erlang:get({Target_N66461, '$class'})):multiplyint(Target_N66461, (-1)) end)((fun(Target_N66468) -> (erlang:get({Target_N66468, '$class'})):getVelocityYBasicDecimalP(Target_N66468) end)(erlang:get({This, velocityInterface})));
            false -> ok
        end.

maxY(This) ->
        case ((fun(Target_N66549) -> (erlang:get({Target_N66549, '$class'})):getUnscaled(Target_N66549) end)((fun(Target_N66556) -> (erlang:get({Target_N66556, '$class'})):getVelocityYBasicDecimalP(Target_N66556) end)(erlang:get({This, velocityInterface}))) > 0) of
            true ->
            (fun(Target_N66584) -> (erlang:get({Target_N66584, '$class'})):multiplyint(Target_N66584, (-1)) end)((fun(Target_N66591) -> (erlang:get({Target_N66591, '$class'})):getVelocityYBasicDecimalP(Target_N66591) end)(erlang:get({This, velocityInterface})));
            false -> ok
        end.

