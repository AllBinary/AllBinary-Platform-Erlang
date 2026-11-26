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
% package org.allbinary.layer
% import org.allbinary.logic.util.cache.BaseCircularPool
% import org.allbinary.util.CircularIndexUtil

-module('AllBinaryLayerCircularPool').
-allbinary_package('org.allbinary.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseCircularPool']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseCircularPool', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseCircularPool':'$init'(This),
    init_fields(This),
        ok.

% throws Exception
initAllBinaryLayerCircularPool(This, AllbinaryLayerFactoryInterface, Total) when is_integer(Total) ->
        erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(Total)),
        erlang:put({This, 'OBJECT_ARRAY'}, array:new(Total, {default, undefined})),
        lists:foreach(fun(LocalIndex) ->
            erlang:put({This, 'OBJECT_ARRAY'}, array:set(LocalIndex, (erlang:get({AllbinaryLayerFactoryInterface, '$class'})):getInstance(AllbinaryLayerFactoryInterface), erlang:get({This, 'OBJECT_ARRAY'})))
        end, lists:seq(0, Total - 1));
initAllBinaryLayerCircularPool(This, Argument1, Argument2) ->
    'BaseCircularPool':initAllBinaryLayerCircularPool(This, Argument1, Argument2).

