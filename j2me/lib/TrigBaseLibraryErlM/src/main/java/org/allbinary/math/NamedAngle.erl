% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.math
% import jsinterop.annotations.JsType
% import jsinterop.annotations.JsProperty
% import jsinterop.annotations.JsConstructor

-module('NamedAngle').
-allbinary_package('org.allbinary.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Angle']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Angle', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    ok.


new(Angle, Name) when is_integer(Angle), (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Angle, Name),
    This.

'$init'(This, Angle, Name) when is_integer(Angle), (is_list(Name) orelse Name =:= undefined) ->
        'Angle':'$init'(This, Angle),
        init_fields(This),
        erlang:put({This, name}, Name).

