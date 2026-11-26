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
% package org.allbinary.game.ag.life
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.health.Health
% import org.allbinary.game.health.HealthBarAnimation
% import org.allbinary.game.health.HealthBarTwodAnimation
% import org.allbinary.game.health.HealthInterface
% import org.allbinary.game.health.HealthListenerInterface
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.layer.AllBinaryLayer

-module('HealthIncludingLifeBar').
-allbinary_package('org.allbinary.game.ag.life').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements HealthListenerInterface
-allbinary_super(['Paintable']).
-allbinary_implements(['HealthListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, animationInterface, undefined),
    allbinary_java:init_field(This, life, undefined),
    allbinary_java:init_field(This, healthInterface, undefined),
    allbinary_java:init_field(This, allbinaryLayer, undefined),
    ok.


% throws Exception
createHealthIncludingLifeBar(LayerInterface, Life, HealthInterface, Location, Direction) when is_integer(Location), is_integer(Direction) ->
        'HealthIncludingLifeBar':new(LayerInterface, Life, HealthInterface, 'HealthBarTwodAnimation':new(LayerInterface, Location), Direction);
createHealthIncludingLifeBar(Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'Paintable':createHealthIncludingLifeBar(Argument1, Argument2, Argument3, Argument4, Argument5).

new(LayerInterface, Life, HealthInterface, AnimationInterface, Direction) when is_integer(Direction) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerInterface, Life, HealthInterface, AnimationInterface, Direction),
    This.

'$init'(This, LayerInterface, Life, HealthInterface, AnimationInterface, Direction) when is_integer(Direction) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, allbinaryLayer}, LayerInterface),
        erlang:put({This, animationInterface}, AnimationInterface),
        erlang:put({This, life}, Life),
        erlang:put({This, healthInterface}, HealthInterface),
        (fun(Target_N66345) -> (erlang:get({Target_N66345, '$class'})):addListener(Target_N66345, This) end)(erlang:get({This, healthInterface})),
        (erlang:get({This, '$class'})):onHealthChange(This).

onHealthChange(This) ->
        (fun(Target_N66541) -> (erlang:get({Target_N66541, '$class'})):onHealthChange(Target_N66541, allbinary_java:divide((((((fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):getHealth(Target_N66579) end)(erlang:get({This, healthInterface})) + (((fun(Target_N66605) -> (erlang:get({Target_N66605, '$class'})):getMaxHealth(Target_N66605) end)(erlang:get({This, healthInterface})) * (fun(Target_N66624) -> (erlang:get({Target_N66624, '$class'})):get(Target_N66624) end)(erlang:get({This, life})))))) * (fun(Target_N66647) -> (erlang:get({Target_N66647, '$class'})):getWidth(Target_N66647) end)(erlang:get({This, allbinaryLayer})))), (((fun(Target_N66675) -> (erlang:get({Target_N66675, '$class'})):getMaxHealth(Target_N66675) end)(erlang:get({This, healthInterface})) + (((fun(Target_N66701) -> (erlang:get({Target_N66701, '$class'})):getMaxHealth(Target_N66701) end)(erlang:get({This, healthInterface})) * (fun(Target_N66720) -> (erlang:get({Target_N66720, '$class'})):getStartLives(Target_N66720) end)(erlang:get({This, life})))))))) end)(erlang:get({This, animationInterface})).

paint(This, Graphics) ->
        (fun(Target_N66786) -> (erlang:get({Target_N66786, '$class'})):paintXY(Target_N66786, Graphics, 0, 0) end)(erlang:get({This, animationInterface})).

paintThreed(This, Graphics) ->
        (fun(Target_N66884) -> (erlang:get({Target_N66884, '$class'})):paintThreedXYZ(Target_N66884, Graphics, 0, 0, 0) end)(erlang:get({This, animationInterface})).

