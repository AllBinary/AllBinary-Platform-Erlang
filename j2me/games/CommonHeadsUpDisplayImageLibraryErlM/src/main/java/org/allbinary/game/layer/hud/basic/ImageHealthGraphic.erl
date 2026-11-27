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
% package org.allbinary.game.layer.hud.basic
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationInterface
% import org.allbinary.game.health.HealthInterface
% import org.allbinary.graphics.Anchor
% import org.allbinary.image.ImageCacheFactory

-module('ImageHealthGraphic').
-allbinary_package('org.allbinary.game.layer.hud.basic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HealthGraphic']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HealthGraphic', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, image, undefined),
    ok.


new(AnimationInterface, HealthInterface, Location, Direction) when is_integer(Location), is_integer(Direction) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterface, HealthInterface, Location, Direction),
    This.

'$init'(This, AnimationInterface, HealthInterface, Location, Direction) when is_integer(Location), is_integer(Direction) ->
        'HealthGraphic':'$init'(This, AnimationInterface, HealthInterface, Location, Direction),
        init_fields(This),
        erlang:put({This, image}, array:new((fun(Target_N65879) -> (erlang:get({Target_N65879, '$class'})):getMaxHealth(Target_N65879) end)(erlang:get({This, healthInterface})), {default, undefined})),
        ImageCacheFactory = 'ImageCacheFactory':getInstance(),
        lists:foreach(fun(NumOfHealth) ->
            erlang:put({This, image}, array:set(NumOfHealth, (erlang:get({ImageCacheFactory, '$class'})):get(ImageCacheFactory, This, (NumOfHealth + (1 * 10)), 10), erlang:get({This, image})))
        end, lists:seq(0, erlang:get({This, max}))),
        lists:foreach(fun(NumOfHealth) ->
            lists:foreach(fun(Index) ->
                (fun(Target_N66123) -> (erlang:get({Target_N66123, '$class'})):paint(Target_N66123, (fun(Target_N66143) -> (erlang:get({Target_N66143, '$class'})):getGraphics(Target_N66143) end)(array:get(NumOfHealth, erlang:get({This, image}))), (NumOfHealth * 10), 0) end)(erlang:get({This, animationInterface}))
            end, lists:seq(0, NumOfHealth - 1))
        end, lists:seq(0, erlang:get({This, max}))).

paint(This, Graphics) ->
        (erlang:get({Graphics, '$class'})):drawImage(Graphics, array:get(erlang:get({This, max}), erlang:get({This, image})), erlang:get({This, x}), erlang:get({This, y}), erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))).

