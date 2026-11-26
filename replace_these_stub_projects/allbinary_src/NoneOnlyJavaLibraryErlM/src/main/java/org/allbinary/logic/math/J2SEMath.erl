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
% package org.allbinary.logic.math

-module('J2SEMath').
-allbinary_package('org.allbinary.logic.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'J2SEMath':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('J2SEMath', instance)).

round(This, Value) when is_number(Value) ->
        erlang:round(Value).

abs(This, Value) when is_number(Value) ->
        case ((Value < 0.0)) of true -> (-Value); false -> Value end.

absdouble(This, Value) when is_number(Value) ->
        case ((Value < 0.0)) of true -> (-Value); false -> Value end.

