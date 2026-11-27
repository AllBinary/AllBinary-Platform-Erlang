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
% package org.allbinary.game.layer.pickup
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.view.ViewPosition

-module('IconLayer').
-allbinary_package('org.allbinary.game.layer.pickup').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryLayer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryLayer', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_ICON_LAYER'}, 'IconLayer':new((fun(Target_N65841) -> (erlang:get({Target_N65841, '$class'})):getInstance(Target_N65841, 0) end)('NullAnimationFactory':getFactoryInstance()), 0, 0)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, animationInterface, undefined),
    ok.


new(AnimationInterface, Width, Height) when is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterface, Width, Height),
    This.

'$init'(This, AnimationInterface, Width, Height) when is_integer(Width), is_integer(Height) ->
        'AllBinaryLayer':'$init'(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), 'GameRectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), Width, Height), 'ViewPosition':getInstanceD()),
        init_fields(This),
        erlang:put({This, animationInterface}, AnimationInterface).

paint(This, Graphics) ->
        (fun(Target_N66138) -> (erlang:get({Target_N66138, '$class'})):paintXY(Target_N66138, Graphics, erlang:get({This, x}), erlang:get({This, y})) end)(erlang:get({This, animationInterface})).

paintThreed(This, Graphics) ->
        (fun(Target_N66250) -> (erlang:get({Target_N66250, '$class'})):paintThreedXYZ(Target_N66250, Graphics, erlang:get({This, x}), erlang:get({This, y}), erlang:get({This, z})) end)(erlang:get({This, animationInterface})).

getAnimationInterface(This) ->
        erlang:get({This, animationInterface}).

