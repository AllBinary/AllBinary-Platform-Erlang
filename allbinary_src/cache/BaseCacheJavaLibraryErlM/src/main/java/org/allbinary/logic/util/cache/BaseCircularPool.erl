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
% package org.allbinary.logic.util.cache
% import jsinterop.annotations.JsType
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.CircularIndexUtil
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsProperty

-module('BaseCircularPool').
-allbinary_package('org.allbinary.logic.util.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, circularIndexUtil}, erlang:get(allbinary_java:static_key('CircularIndexUtil', 'NULL_CIRCULAR_INDEX_UTIL'))),
    erlang:put({This, 'OBJECT_ARRAY'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT_ARRAY'})),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


% throws Exception
getNextInstance(This) ->
        AnyType = array:get((fun(Target_N65847) -> (erlang:get({Target_N65847, '$class'})):getIndex(Target_N65847) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, 'OBJECT_ARRAY'})),
        (fun(Target_N65897) -> (erlang:get({Target_N65897, '$class'})):next(Target_N65897) end)(erlang:get({This, circularIndexUtil})),
        AnyType.

init(This, AllBinaryObjectFactoryInterface) ->
        (fun(Target_N65988) -> (erlang:get({Target_N65988, '$class'})):setIndex(Target_N65988, 0) end)(erlang:get({This, circularIndexUtil})),
        Size = (fun(Target_N66026) -> (erlang:get({Target_N66026, '$class'})):getSize(Target_N66026) end)(erlang:get({This, circularIndexUtil})),
        lists:foreach(fun(Index) ->
            erlang:put({This, 'OBJECT_ARRAY'}, array:set(Index, (erlang:get({AllBinaryObjectFactoryInterface, '$class'})):getInstance(AllBinaryObjectFactoryInterface), erlang:get({This, 'OBJECT_ARRAY'})))
        end, lists:seq(0, Size - 1)).

% throws Exception
getInstance(This, Index) when is_integer(Index) ->
        array:get(Index, erlang:get({This, 'OBJECT_ARRAY'})).

