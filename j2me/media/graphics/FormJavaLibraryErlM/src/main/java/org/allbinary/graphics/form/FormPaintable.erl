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
% import org.allbinary.graphics.paint.Paintable

-module('FormPaintable').
-allbinary_package('org.allbinary.graphics.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Paintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, form, undefined),
    ok.


new(Form) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Form),
    This.

'$init'(This, Form) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, form}, Form).

paint(This, Graphics) ->
        (fun(Target_N65764) -> (erlang:get({Target_N65764, '$class'})):paint(Target_N65764, Graphics) end)(erlang:get({This, form})).

getForm(This) ->
        erlang:get({This, form}).

