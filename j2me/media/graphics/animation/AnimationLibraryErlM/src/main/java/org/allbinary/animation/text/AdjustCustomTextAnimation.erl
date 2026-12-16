% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.animation.text
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.AnimationBehavior

-module('AdjustCustomTextAnimation').
-allbinary_package('org.allbinary.animation.text').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CustomTextAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CustomTextAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'dx_pAdjustCustomTextAnimation', 0),
    allbinary_java:init_field(This, 'dy_pAdjustCustomTextAnimation', 0),
    ok.


new(Text, FontSize, Dx, Dy, AnimationBehavior) when (is_list(Text) orelse Text =:= undefined), is_integer(FontSize), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Text, FontSize, Dx, Dy, AnimationBehavior),
    This.

'$init'(This, Text, FontSize, Dx, Dy, AnimationBehavior) when (is_list(Text) orelse Text =:= undefined), is_integer(FontSize), is_integer(Dx), is_integer(Dy) ->
        'CustomTextAnimation':'$init'(This, Text, FontSize, AnimationBehavior),
        init_fields(This),
        erlang:put({This, 'dx_pAdjustCustomTextAnimation'}, Dx),
        erlang:put({This, 'dy_pAdjustCustomTextAnimation'}, Dy).

getDx(This) ->
        erlang:get({This, 'dx_pAdjustCustomTextAnimation'}).

setDx(This, Dx) when is_integer(Dx) ->
        erlang:put({This, 'dx_pAdjustCustomTextAnimation'}, Dx);
setDx(This, Argument1) ->
    'CustomTextAnimation':setDx(This, Argument1).

getDy(This) ->
        erlang:get({This, 'dy_pAdjustCustomTextAnimation'}).

setDy(This, Dy) when is_integer(Dy) ->
        erlang:put({This, 'dy_pAdjustCustomTextAnimation'}, Dy);
setDy(This, Argument1) ->
    'CustomTextAnimation':setDy(This, Argument1).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        'CustomTextAnimation':paintXY(This, Graphics, (X + erlang:get({This, 'dx_pAdjustCustomTextAnimation'})), (Y + erlang:get({This, 'dy_pAdjustCustomTextAnimation'})));
paintXY(This, Argument1, Argument2, Argument3) ->
    'CustomTextAnimation':paintXY(This, Argument1, Argument2, Argument3).

