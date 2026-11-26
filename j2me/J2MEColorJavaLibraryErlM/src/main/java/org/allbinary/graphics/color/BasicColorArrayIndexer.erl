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
% package org.allbinary.graphics.color
% import jsinterop.annotations.JsType
% import org.allbinary.util.CircularIndexUtil
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsConstructor

-module('BasicColorArrayIndexer').
-allbinary_package('org.allbinary.graphics.color').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, basicColorArray, undefined),
    allbinary_java:init_field(This, circularIndexUtil, undefined),
    ok.


new(BasicColorArray) when (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicColorArray),
    This.

'$init'(This, BasicColorArray) when (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined) ->
    init_fields(This),
        erlang:put({This, basicColorArray}, BasicColorArray),
        erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(array:size(erlang:get({This, basicColorArray})))).

next(This) ->
        (fun(Target_N65888) -> (erlang:get({Target_N65888, '$class'})):next(Target_N65888) end)(erlang:get({This, circularIndexUtil})).

get(This) ->
        array:get((fun(Target_N65950) -> (erlang:get({Target_N65950, '$class'})):getIndex(Target_N65950) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, basicColorArray})).

getBasicColorArray(This) ->
        erlang:get({This, basicColorArray}).

