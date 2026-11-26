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
% package org.allbinary.game.paint
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.color.BasicColor

-module('OverScanColorFillPaintable').
-allbinary_package('org.allbinary.game.paint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ColorFillPaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ColorFillPaintable', Function, Arguments).

init_fields(This) ->
    ok.


new(BasicColor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicColor),
    This.

'$init'(This, BasicColor) ->
        'ColorFillPaintable':'$init'(This, BasicColor),
        init_fields(This).

paint(This, Graphics) ->
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, colorP})),
        (erlang:get({Graphics, '$class'})):fillRect(Graphics, (-(erlang:get({Graphics, '$class'})):getClipX(Graphics)), (-(erlang:get({Graphics, '$class'})):getClipY(Graphics)), ((fun(Target_N65815) -> (erlang:get({Target_N65815, '$class'})):getLastWidth(Target_N65815) end)(erlang:get({This, displayInfoSingleton})) + (((erlang:get({Graphics, '$class'})):getClipX(Graphics) * 2))), ((fun(Target_N65868) -> (erlang:get({Target_N65868, '$class'})):getLastHeight(Target_N65868) end)(erlang:get({This, displayInfoSingleton})) + (((erlang:get({Graphics, '$class'})):getClipY(Graphics) * 2)))).

