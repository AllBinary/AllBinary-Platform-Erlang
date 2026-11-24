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
% package org.allbinary.graphics.form
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.form.item.ABCustomItem

-module('MultipleScrollSelectionFormHorizontalPaintable').
-allbinary_package('org.allbinary.graphics.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ItemIndexPaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ItemIndexPaintable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, multipleScrollSelectionForm, undefined),
    ok.


new(MultipleScrollSelectionForm) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, MultipleScrollSelectionForm),
    This.

'$init'(This, MultipleScrollSelectionForm) ->
    'ItemIndexPaintable':'$init'(This),
    init_fields(This),
        put({This, multipleScrollSelectionForm}, MultipleScrollSelectionForm).

% throws Exception
paint(This, Graphics, Index, Item, Dx, Dy) when is_integer(Index), is_integer(Dx), is_integer(Dy) ->
        (get({get({This, multipleScrollSelectionForm}), '$class'})):paintHorizontal(get({This, multipleScrollSelectionForm}), Graphics, Index, Item, Dx, Dy);
paint(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'ItemIndexPaintable':paint(This, Argument1, Argument2, Argument3, Argument4, Argument5).

