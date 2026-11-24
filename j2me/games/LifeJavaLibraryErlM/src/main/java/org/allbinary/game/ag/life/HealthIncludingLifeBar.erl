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
    put({This, '$class'}, ?MODULE),
    '$init'(This, LayerInterface, Life, HealthInterface, AnimationInterface, Direction),
    This.

'$init'(This, LayerInterface, Life, HealthInterface, AnimationInterface, Direction) when is_integer(Direction) ->
    'Paintable':'$init'(This),
    init_fields(This),
        put({This, allbinaryLayer}, LayerInterface),
        put({This, animationInterface}, AnimationInterface),
        put({This, life}, Life),
        put({This, healthInterface}, HealthInterface),
        (get({get({This, healthInterface}), '$class'})):addListener(get({This, healthInterface}), This),
        (get({This, '$class'})):onHealthChange(This).

onHealthChange(This) ->
        (get({get({This, animationInterface}), '$class'})):onHealthChange(get({This, animationInterface}), ((((((get({get({This, healthInterface}), '$class'})):getHealth(get({This, healthInterface})) + (((get({get({This, healthInterface}), '$class'})):getMaxHealth(get({This, healthInterface})) * (get({get({This, life}), '$class'})):get(get({This, life})))))) * (get({get({This, allbinaryLayer}), '$class'})):getWidth(get({This, allbinaryLayer})))) / (((get({get({This, healthInterface}), '$class'})):getMaxHealth(get({This, healthInterface})) + (((get({get({This, healthInterface}), '$class'})):getMaxHealth(get({This, healthInterface})) * (get({get({This, life}), '$class'})):getStartLives(get({This, life})))))))).

paint(This, Graphics) ->
        (get({get({This, animationInterface}), '$class'})):paintXY(get({This, animationInterface}), Graphics, 0, 0).

paintThreed(This, Graphics) ->
        (get({get({This, animationInterface}), '$class'})):paintThreedXYZ(get({This, animationInterface}), Graphics, 0, 0, 0).

