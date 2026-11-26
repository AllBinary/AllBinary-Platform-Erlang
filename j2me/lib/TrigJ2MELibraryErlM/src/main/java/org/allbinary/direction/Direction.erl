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
% package org.allbinary.direction
% import org.allbinary.logic.string.StringMaker

-module('Direction').
-allbinary_package('org.allbinary.direction').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, directionArray}, array:new(13, {default, undefined})),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, otherName, undefined),
    allbinary_java:init_field(This, value, 0),
    allbinary_java:init_field(This, frameFactor, 0),
    ok.


new(Name, OtherName, Value, FrameFactor) when (is_list(Name) orelse Name =:= undefined), (is_list(OtherName) orelse OtherName =:= undefined), is_integer(Value), is_integer(FrameFactor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, OtherName, Value, FrameFactor),
    This.

'$init'(This, Name, OtherName, Value, FrameFactor) when (is_list(Name) orelse Name =:= undefined), (is_list(OtherName) orelse OtherName =:= undefined), is_integer(Value), is_integer(FrameFactor) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, otherName}, OtherName),
        erlang:put({This, value}, Value),
        erlang:put({This, frameFactor}, FrameFactor),
        erlang:put(allbinary_java:static_key('Direction', directionArray), array:set(Value, This, erlang:get(allbinary_java:static_key('Direction', directionArray)))).

getInstance(Direction) when is_integer(Direction) ->
        array:get(Direction, erlang:get(allbinary_java:static_key('Direction', directionArray))).

getValue(This) ->
        erlang:get({This, value}).

getFrameFactor(This) ->
        erlang:get({This, frameFactor}).

getOtherName(This) ->
        erlang:get({This, otherName}).

getName(This) ->
        erlang:get({This, name}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Direction: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Or: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getOtherName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Value: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, value})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

