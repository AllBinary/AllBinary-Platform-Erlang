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
% import org.allbinary.graphics.form.item.ABCustomItem

-module('ScrollSelectionFormTempHorizontalDx').
-allbinary_package('org.allbinary.graphics.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ItemIndexDx']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ItemIndexDx', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, scrollSelectionForm, undefined),
    ok.


new(ScrollSelectionForm) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ScrollSelectionForm),
    This.

'$init'(This, ScrollSelectionForm) ->
    'ItemIndexDx':'$init'(This),
    init_fields(This),
        erlang:put({This, scrollSelectionForm}, ScrollSelectionForm).

% throws Exception
getDx(This, Index, Item, Dx, Dy) when is_integer(Index), is_integer(Dx), is_integer(Dy) ->
        (fun(Target_N65751) -> (erlang:get({Target_N65751, '$class'})):getSelectedIndexForPointTempHorizontalDx(Target_N65751, Index, Item, Dx, Dy) end)(erlang:get({This, scrollSelectionForm}));
getDx(This, Argument1, Argument2, Argument3, Argument4) ->
    'ItemIndexDx':getDx(This, Argument1, Argument2, Argument3, Argument4).

