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
% package org.allbinary.media.image.analysis
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('ColorAverage').
-allbinary_package('org.allbinary.media.image.analysis').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, avgRed, 0.0),
    allbinary_java:init_field(This, avgGreen, 0.0),
    allbinary_java:init_field(This, avgBlue, 0.0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setAvgRed(This, 0),
        (erlang:get({This, '$class'})):setAvgGreen(This, 0),
        (erlang:get({This, '$class'})):setAvgBlue(This, 0).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "getAvgRed(): "),
        (erlang:get({StringBuffer, '$class'})):appendfloat(StringBuffer, (erlang:get({This, '$class'})):getAvgRed(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "getAvgRed(): "),
        (erlang:get({StringBuffer, '$class'})):appendfloat(StringBuffer, (erlang:get({This, '$class'})):getAvgRed(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "getAvgGreen(): "),
        (erlang:get({StringBuffer, '$class'})):appendfloat(StringBuffer, (erlang:get({This, '$class'})):getAvgGreen(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getAvgRed(This) ->
        erlang:get({This, avgRed}).

setAvgRed(This, AvgRed) when is_number(AvgRed) ->
        erlang:put({This, avgRed}, AvgRed).

getAvgGreen(This) ->
        erlang:get({This, avgGreen}).

setAvgGreen(This, AvgGreen) when is_number(AvgGreen) ->
        erlang:put({This, avgGreen}, AvgGreen).

getAvgBlue(This) ->
        erlang:get({This, avgBlue}).

setAvgBlue(This, AvgBlue) when is_number(AvgBlue) ->
        erlang:put({This, avgBlue}, AvgBlue).

