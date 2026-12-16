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
% package org.allbinary.logic.util.event
% import org.allbinary.logic.util.cache.BaseCircularPool
% import org.allbinary.util.CircularIndexUtil

-module('AllBinaryEventCircularPool').
-allbinary_package('org.allbinary.logic.util.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseCircularPool']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseCircularPool', Function, Arguments).

init_fields(This) ->
    ok.


new(Max) when is_integer(Max) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Max),
    This.

'$init'(This, Max) when is_integer(Max) ->
    'BaseCircularPool':'$init'(This),
    init_fields(This),
        erlang:put({This, 'OBJECT_ARRAY'}, array:new(Max, {default, undefined})),
        erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(Max)).

initAllBinaryEventCircularPool(This, AllBinaryEventObjectFactoryInterface) ->
        (fun(Target_N65802) -> (erlang:get({Target_N65802, '$class'})):setIndex(Target_N65802, 0) end)(erlang:get({This, circularIndexUtil})),
        Size = (fun(Target_N65840) -> (erlang:get({Target_N65840, '$class'})):getSize(Target_N65840) end)(erlang:get({This, circularIndexUtil})),
        lists:foreach(fun(Index) ->
            erlang:put({This, 'OBJECT_ARRAY'}, array:set(Index, (erlang:get({AllBinaryEventObjectFactoryInterface, '$class'})):getInstance(AllBinaryEventObjectFactoryInterface), erlang:get({This, 'OBJECT_ARRAY'})))
        end, allbinary_java:seq(0, Size - 1)).

