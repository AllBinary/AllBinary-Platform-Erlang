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
% package org.allbinary.emulator.device
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.image.opengles.OpenGLESImage

-module('TrueTypeFontUtil').
-allbinary_package('org.allbinary.emulator.device').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TrueTypeFontUtilBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TrueTypeFontUtilBase', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'TrueTypeFontUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, fontImage}, erlang:get(allbinary_java:static_key('OpenGLESImage', 'NULL_OPENGL_IMAGE'))),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TrueTypeFontUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'TrueTypeFontUtilBase':'$init'(This, 1),
        init_fields(This).

getAsTextureSize(This, TextureSize) when is_integer(TextureSize) ->
        erlang:error({'RuntimeException'});
getAsTextureSize(This, Argument1) ->
    'TrueTypeFontUtilBase':getAsTextureSize(This, Argument1).

getCellSize(This, CellSize) when is_integer(CellSize) ->
        erlang:error({'RuntimeException'});
getCellSize(This, Argument1) ->
    'TrueTypeFontUtilBase':getCellSize(This, Argument1).

getFontBitmap(This, Filename, FontSize, CellSize, BasicColor) when (is_list(Filename) orelse Filename =:= undefined), is_integer(FontSize), is_integer(CellSize) ->
        erlang:error({'RuntimeException'});
getFontBitmap(This, Argument1, Argument2, Argument3, Argument4) ->
    'TrueTypeFontUtilBase':getFontBitmap(This, Argument1, Argument2, Argument3, Argument4).

saveFontAtlasAsFile(This) ->
        ok.

getFontBitmapGL(This, Gl, Filename, CellSize, BasicColor) when (is_list(Filename) orelse Filename =:= undefined), is_integer(CellSize) ->
        erlang:error({'RuntimeException'});
getFontBitmapGL(This, Argument1, Argument2, Argument3, Argument4) ->
    'TrueTypeFontUtilBase':getFontBitmapGL(This, Argument1, Argument2, Argument3, Argument4).

getFontWidths(This, Filename, FontSize) when (is_list(Filename) orelse Filename =:= undefined), is_integer(FontSize) ->
        erlang:error({'RuntimeException'});
getFontWidths(This, Argument1, Argument2) ->
    'TrueTypeFontUtilBase':getFontWidths(This, Argument1, Argument2).

