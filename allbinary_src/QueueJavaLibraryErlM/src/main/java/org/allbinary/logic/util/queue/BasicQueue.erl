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
% package org.allbinary.logic.util.queue
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('BasicQueue').
-allbinary_package('org.allbinary.logic.util.queue').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, queueVector}, 'BasicArrayListD':new()),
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

% throws Exception
offer(This, AnyType) ->
        (fun(Target_N65713) -> (erlang:get({Target_N65713, '$class'})):add(Target_N65713, AnyType) end)(erlang:get({This, queueVector})),
        true.

remove(This, AnyType) ->
        (fun(Target_N65816) -> (erlang:get({Target_N65816, '$class'})):remove(Target_N65816, AnyType) end)(erlang:get({This, queueVector})).

removeLast(This) ->
        AnyType = (fun(Target_N65907) -> (erlang:get({Target_N65907, '$class'})):get(Target_N65907, ((fun(Target_N65931) -> (erlang:get({Target_N65931, '$class'})):size(Target_N65931) end)(erlang:get({This, queueVector})) - 1)) end)(erlang:get({This, queueVector})),
        (fun(Target_N65976) -> (erlang:get({Target_N65976, '$class'})):remove(Target_N65976, AnyType) end)(erlang:get({This, queueVector})),
        AnyType.

