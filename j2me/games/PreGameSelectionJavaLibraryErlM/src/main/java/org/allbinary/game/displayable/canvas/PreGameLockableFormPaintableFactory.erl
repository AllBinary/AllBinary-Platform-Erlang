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
% package org.allbinary.game.displayable.canvas
% import org.allbinary.graphics.form.ItemPaintable
% import org.allbinary.graphics.form.ItemPaintableFactory
% import org.allbinary.graphics.form.PaintableForm
% import org.allbinary.graphics.form.ScrollCurrentSelectionForm

-module('PreGameLockableFormPaintableFactory').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ItemPaintableFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ItemPaintableFactory', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, lockedIndex, 0),
    ok.


new(LockedIndex) when is_integer(LockedIndex) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LockedIndex),
    This.

'$init'(This, LockedIndex) when is_integer(LockedIndex) ->
    'ItemPaintableFactory':'$init'(This),
    init_fields(This),
        erlang:put({This, lockedIndex}, LockedIndex).

% throws Exception
getInstanceItemPaintable(This, PaintableForm) ->
        'PreGameLockablePaintable':new(PaintableForm, erlang:get({This, lockedIndex})).

