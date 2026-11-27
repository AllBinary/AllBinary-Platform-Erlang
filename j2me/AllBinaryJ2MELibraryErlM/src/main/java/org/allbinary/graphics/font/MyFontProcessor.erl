% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.graphics.font
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics

-module('MyFontProcessor').
-allbinary_package('org.allbinary.graphics.font').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MyFontProcessor':new()),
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
    init_fields(This).


defaultCharWidth(Font) ->
        (erlang:get({Font, '$class'})):charWidth(Font, $C).

defaultStringWidth(Font, Size) when is_integer(Size) ->
        ('MyFontProcessor':defaultCharWidth(Font) * Size).

getInstance() ->
        erlang:get(allbinary_java:static_key('MyFontProcessor', instance)).

process(This, Graphics) ->
        ok.

