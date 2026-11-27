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
% package org.allbinary.image
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.graphics.paint.PaintableInterface

-module('PaintableToImageUtil').
-allbinary_package('org.allbinary.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PaintableToImageUtil':new()),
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


% throws Exception
getImage(PaintableInterface, Width, Height) when is_integer(Width), is_integer(Height) ->
        Image = (fun(Target_N65728) -> (erlang:get({Target_N65728, '$class'})):get(Target_N65728, 'Class':getName(erlang:get({erlang:get(allbinary_java:static_key('PaintableToImageUtil', instance)), '$class'})), Width, Height) end)('GameFeatureImageCacheFactory':getInstance()),
        Graphics = (erlang:get({Image, '$class'})):getGraphics(Image),
        (erlang:get({PaintableInterface, '$class'})):paint(PaintableInterface, Graphics),
        Image.

