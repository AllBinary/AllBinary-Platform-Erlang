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
% package org.allbinary.game.health
% import javax.microedition.lcdui.Graphics
% import org.allbinary.layer.AllBinaryLayer

-module('HealthBarTwodAnimation').
-allbinary_package('org.allbinary.game.health').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HealthBarAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HealthBarAnimation', Function, Arguments).

init_fields(This) ->
    ok.


new(LayerInterface, Location) when is_integer(Location) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerInterface, Location),
    This.

'$init'(This, LayerInterface, Location) when is_integer(Location) ->
        'HealthBarAnimation':'$init'(This, LayerInterface, Location),
        init_fields(This).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        Ax = (fun(Target_N65774) -> (erlang:get({Target_N65774, '$class'})):getX(Target_N65774) end)((fun(Target_N65781) -> (erlang:get({Target_N65781, '$class'})):getViewPosition(Target_N65781) end)(erlang:get({This, allbinaryLayer}))),
        (fun(Target_N65816) -> (erlang:get({Target_N65816, '$class'})):setBasicColorP3(Target_N65816, Graphics, erlang:get({This, basicColor}), erlang:get({This, colorP})) end)(erlang:get({This, basicSetColorUtil})),
        (erlang:get({Graphics, '$class'})):fillRect(Graphics, Ax, ((erlang:get({This, '$class'})):getY(This) - 1), erlang:get({This, x2}), erlang:get({This, thickness}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'HealthBarAnimation':paintXY(This, Argument1, Argument2, Argument3).

