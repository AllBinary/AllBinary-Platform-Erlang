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
% package org.allbinary.logic.math.vector
% import org.allbinary.logic.math.BasicDecimal

-module('MathVector').
-allbinary_package('org.allbinary.logic.math.vector').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements MathVectorInterface
-allbinary_implements(['MathVectorInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, magnitudeBasicDecimal, undefined),
    allbinary_java:init_field(This, direction, 0),
    allbinary_java:init_field(This, resultBasicDecimal, undefined),
    ok.


new(MagnitudeBasicDecimal, Direction) when is_integer(Direction) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MagnitudeBasicDecimal, Direction),
    This.

'$init'(This, MagnitudeBasicDecimal, Direction) when is_integer(Direction) ->
    init_fields(This),
        erlang:put({This, magnitudeBasicDecimal}, MagnitudeBasicDecimal),
        erlang:put({This, direction}, Direction).

getMagnitude(This) ->
        erlang:get({This, magnitudeBasicDecimal}).

getDirection(This) ->
        erlang:get({This, direction}).

getResult(This) ->
        erlang:get({This, resultBasicDecimal}).

