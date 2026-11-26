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

-module('TempHorizontalItemIndexDx').
-allbinary_package('org.allbinary.graphics.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ItemIndexDx']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ItemIndexDx', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, scrollCurrentSelectionForm, undefined),
    ok.


new(ScrollCurrentSelectionForm) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ScrollCurrentSelectionForm),
    This.

'$init'(This, ScrollCurrentSelectionForm) ->
    'ItemIndexDx':'$init'(This),
    init_fields(This),
        erlang:put({This, scrollCurrentSelectionForm}, ScrollCurrentSelectionForm).

% throws Exception
getDx(This, Index, Item, Dx, Dy) when is_integer(Index), is_integer(Dx), is_integer(Dy) ->
        (fun(Target_N65744) -> (erlang:get({Target_N65744, '$class'})):getXTempHorizontalForm(Target_N65744, Index, Item, Dx, Dy) end)(erlang:get({This, scrollCurrentSelectionForm}));
getDx(This, Argument1, Argument2, Argument3, Argument4) ->
    'ItemIndexDx':getDx(This, Argument1, Argument2, Argument3, Argument4).

