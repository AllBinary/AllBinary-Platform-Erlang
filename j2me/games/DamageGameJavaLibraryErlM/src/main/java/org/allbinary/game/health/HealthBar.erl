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
% package org.allbinary.game.health
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.layer.AllBinaryLayer

-module('HealthBar').
-allbinary_package('org.allbinary.game.health').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements HealthListenerInterface
-allbinary_super(['Paintable']).
-allbinary_implements(['HealthListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, animationInterface, undefined),
    allbinary_java:init_field(This, healthInterface, undefined),
    allbinary_java:init_field(This, allbinaryLayer, undefined),
    ok.


new(LayerInterface, HealthInterface, AnimationInterface, Direction) when is_integer(Direction) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerInterface, HealthInterface, AnimationInterface, Direction),
    This.

'$init'(This, LayerInterface, HealthInterface, AnimationInterface, Direction) when is_integer(Direction) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, allbinaryLayer}, LayerInterface),
        erlang:put({This, animationInterface}, AnimationInterface),
        erlang:put({This, healthInterface}, HealthInterface),
        (fun(Target_N65886) -> (erlang:get({Target_N65886, '$class'})):addListener(Target_N65886, This) end)(erlang:get({This, healthInterface})),
        (erlang:get({This, '$class'})):onHealthChange(This).

onHealthChange(This) ->
        (fun(Target_N66030) -> (erlang:get({Target_N66030, '$class'})):onHealthChange(Target_N66030, allbinary_java:divide(((fun(Target_N66058) -> (erlang:get({Target_N66058, '$class'})):getHealth(Target_N66058) end)(erlang:get({This, healthInterface})) * (fun(Target_N66077) -> (erlang:get({Target_N66077, '$class'})):getWidth(Target_N66077) end)(erlang:get({This, allbinaryLayer}))), (fun(Target_N66097) -> (erlang:get({Target_N66097, '$class'})):getMaxHealth(Target_N66097) end)(erlang:get({This, healthInterface})))) end)(erlang:get({This, animationInterface})).

paint(This, Graphics) ->
        (fun(Target_N66159) -> (erlang:get({Target_N66159, '$class'})):paintXY(Target_N66159, Graphics, 0, 0) end)(erlang:get({This, animationInterface})).

paintThreed(This, Graphics) ->
        (fun(Target_N66257) -> (erlang:get({Target_N66257, '$class'})):paintThreedXYZ(Target_N66257, Graphics, 0, 0, 0) end)(erlang:get({This, animationInterface})).

