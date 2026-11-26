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
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.math.PositionStrings
% import org.allbinary.string.CommonSeps

-module('Vertex').
-allbinary_package('org.allbinary.logic.math.vector').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, x}, 'BasicDecimal':new(0)),
    erlang:put({This, y}, 'BasicDecimal':new(0)),
    erlang:put({This, z}, 'BasicDecimal':new(0)),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        PositionStrings = 'PositionStrings':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'X_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66016) -> (erlang:get({Target_N66016, '$class'})):toString(Target_N66016) end)(erlang:get({This, x}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'Y_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66144) -> (erlang:get({Target_N66144, '$class'})):toString(Target_N66144) end)(erlang:get({This, y}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'Z_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66272) -> (erlang:get({Target_N66272, '$class'})):toString(Target_N66272) end)(erlang:get({This, z}))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

