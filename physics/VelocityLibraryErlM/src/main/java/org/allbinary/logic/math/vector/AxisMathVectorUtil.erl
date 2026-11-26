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
% import org.allbinary.math.NoDecimalTrigTable

-module('AxisMathVectorUtil').
-allbinary_package('org.allbinary.logic.math.vector').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AxisMathVectorUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, noDecimalTrigTable}, 'NoDecimalTrigTable':getInstance()),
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
        erlang:get(allbinary_java:static_key('AxisMathVectorUtil', instance)).

calculateX(This, Magnitude, Angle) when is_integer(Magnitude), is_integer(Angle) ->
        allbinary_java:divide((Magnitude * (fun(Target_N65794) -> (erlang:get({Target_N65794, '$class'})):cos(Target_N65794, Angle) end)(erlang:get({This, noDecimalTrigTable}))), 10).

calculateY(This, Magnitude, Angle) when is_integer(Magnitude), is_integer(Angle) ->
        allbinary_java:divide((Magnitude * (fun(Target_N65905) -> (erlang:get({Target_N65905, '$class'})):sin(Target_N65905, Angle) end)(erlang:get({This, noDecimalTrigTable}))), 10).

calculateZ(This, Magnitude, OtherAngle) when is_integer(Magnitude), is_integer(OtherAngle) ->
        allbinary_java:divide((Magnitude * (fun(Target_N66016) -> (erlang:get({Target_N66016, '$class'})):sin(Target_N66016, OtherAngle) end)(erlang:get({This, noDecimalTrigTable}))), 10).

