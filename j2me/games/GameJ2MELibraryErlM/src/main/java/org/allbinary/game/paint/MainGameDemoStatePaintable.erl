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
% import org.allbinary.graphics.paint.Paintable

-module('MainGameDemoStatePaintable').
-allbinary_package('org.allbinary.game.paint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Paintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, ownershipPaintableInterface, undefined),
    allbinary_java:init_field(This, menuPaintableInterface, undefined),
    ok.


new(OwnershipPaintableInterface, MenuPaintableInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnershipPaintableInterface, MenuPaintableInterface),
    This.

'$init'(This, OwnershipPaintableInterface, MenuPaintableInterface) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, ownershipPaintableInterface}, OwnershipPaintableInterface),
        erlang:put({This, menuPaintableInterface}, MenuPaintableInterface).

paint(This, Graphics) ->
        (fun(Target_N65847) -> (erlang:get({Target_N65847, '$class'})):paint(Target_N65847, Graphics) end)(erlang:get({This, menuPaintableInterface})),
        (fun(Target_N65881) -> (erlang:get({Target_N65881, '$class'})):paint(Target_N65881, Graphics) end)(erlang:get({This, ownershipPaintableInterface})).

getOwnershipPaintableInterface(This) ->
        erlang:get({This, ownershipPaintableInterface}).

getMenuPaintableInterface(This) ->
        erlang:get({This, menuPaintableInterface}).

