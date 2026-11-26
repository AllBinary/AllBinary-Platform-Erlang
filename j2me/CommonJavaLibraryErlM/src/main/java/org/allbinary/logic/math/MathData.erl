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
% package org.allbinary.logic.math
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps

-module('MathData').
-allbinary_package('org.allbinary.logic.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MathData':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'EQUALS', undefined),
    erlang:put({This, 'PLUS'}, "+"),
    erlang:put({This, 'GREATER_THAN'}, ">"),
    allbinary_java:init_field(This, 'MINUS', undefined),
    allbinary_java:init_field(This, 'DIVIDE', undefined),
    allbinary_java:init_field(This, 'MULTIPLY', undefined),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('MathData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        CommonSeps = 'CommonSeps':getInstance(),
        erlang:put({This, 'EQUALS'}, erlang:get({CommonSeps, 'EQUALS'})),
        erlang:put({This, 'MINUS'}, erlang:get({CommonSeps, 'DASH'})),
        erlang:put({This, 'DIVIDE'}, erlang:get({CommonSeps, 'FORWARD_SLASH'})),
        erlang:put({This, 'MULTIPLY'}, erlang:get({'CommonPhoneStrings':getInstance(), 'STAR'})).

