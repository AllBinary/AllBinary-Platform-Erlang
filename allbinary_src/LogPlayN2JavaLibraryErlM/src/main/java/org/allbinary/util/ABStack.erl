% 
% AllBinary Open License Version 1 
% Copyright (c) 2026 AllBinary 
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
% package org.allbinary.util
% import java.util.Stack
% import jsinterop.annotations.JsType

-module('ABStack').
-allbinary_package('org.allbinary.util').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Stack']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Stack', Function, Arguments).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Stack':'$init'(This),
    init_fields(This).


push(This, Item) ->
        'Stack':push(This, Item).

pop(This) ->
        'Stack':pop(This).

peek(This) ->
        'Stack':peek(This).

empty(This) ->
        'Stack':empty(This).

search(This, Obj) ->
        'Stack':search(This, Obj).

removeElement(This, Obj) ->
        'Stack':removeElement(This, Obj).

