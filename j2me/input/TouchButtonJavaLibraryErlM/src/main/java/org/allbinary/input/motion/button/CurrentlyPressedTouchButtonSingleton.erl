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
% package org.allbinary.input.motion.button
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('CurrentlyPressedTouchButtonSingleton').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CurrentlyPressedTouchButtonSingleton':new()),
    ok.

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('CurrentlyPressedTouchButtonSingleton', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

size(This) ->
        (fun(Target_N65817) -> (erlang:get({Target_N65817, '$class'})):size(Target_N65817) end)(erlang:get({This, list})).

removeAt(This, Index) when is_integer(Index) ->
        (fun(Target_N65869) -> (erlang:get({Target_N65869, '$class'})):removeAt(Target_N65869, Index) end)(erlang:get({This, list})).

remove(This, TouchButtonInput) ->
        (fun(Target_N65958) -> (erlang:get({Target_N65958, '$class'})):remove(Target_N65958, TouchButtonInput) end)(erlang:get({This, list})).

get(This, Index) when is_integer(Index) ->
        array:get(Index, erlang:get({erlang:get({This, list}), objectArray})).

contains(This, TouchButtonInput) ->
        (fun(Target_N66131) -> (erlang:get({Target_N66131, '$class'})):contains(Target_N66131, TouchButtonInput) end)(erlang:get({This, list})).

add(This, TouchButtonInput) ->
        (fun(Target_N66211) -> (erlang:get({Target_N66211, '$class'})):add(Target_N66211, TouchButtonInput) end)(erlang:get({This, list})).

