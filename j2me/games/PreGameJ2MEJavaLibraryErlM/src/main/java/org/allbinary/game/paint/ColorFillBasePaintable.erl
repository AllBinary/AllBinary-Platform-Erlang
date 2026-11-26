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
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.ColorCompositeInterface
% import org.allbinary.graphics.paint.Paintable

-module('ColorFillBasePaintable').
-allbinary_package('org.allbinary.game.paint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ColorCompositeInterface
-allbinary_super(['Paintable']).
-allbinary_implements(['ColorCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, basicColor}, erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})),
    allbinary_java:init_field(This, colorP, 0),
    ok.


new(BasicColor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicColor),
    This.

'$init'(This, BasicColor) ->
    'Paintable':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor).

setBasicColorP(This, BasicColor) ->
        erlang:put({This, basicColor}, BasicColor),
        (erlang:get({This, '$class'})):setColor(This, (fun(Target_N65949) -> (erlang:get({Target_N65949, '$class'})):intValue(Target_N65949) end)((erlang:get({This, '$class'})):getBasicColorP(This))).

getBasicColorP(This) ->
        erlang:get({This, basicColor}).

getColor(This) ->
        erlang:get({This, colorP}).

setColor(This, Color) when is_integer(Color) ->
        erlang:put({This, colorP}, Color);
setColor(This, Argument1) ->
    'Paintable':setColor(This, Argument1).

paint(This, Graphics) ->
        ok.

