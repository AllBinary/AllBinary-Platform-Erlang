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
% package org.allbinary.animation.image
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.media.image.ImageModifierUtil

-module('ChangeColorProcessor').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ModifierBaseProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ModifierBaseProcessor', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'ChangeColorProcessor':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'ModifierBaseProcessor':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ChangeColorProcessor', instanceC)).

updateColor(This, ImageModifierUtil, OriginalImage, ImageToShow, Index, BasicColor) when is_integer(Index) ->
        (erlang:get({ImageModifierUtil, '$class'})):changeColor(ImageModifierUtil, OriginalImage, ImageToShow, Index, BasicColor);
updateColor(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'ModifierBaseProcessor':updateColor(This, Argument1, Argument2, Argument3, Argument4, Argument5).

