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
% package org.allbinary.game.layer.drop
% import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil

-module('DropLayerFactory').
-allbinary_package('org.allbinary.game.layer.drop').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'DROP_LAYER_FACTORY'}, 'DropLayerFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    erlang:put({This, basicArrayListUtil}, 'BasicArrayListUtil':getInstance()),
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

clear(This) ->
        (fun(Target_N65823) -> (erlang:get({Target_N65823, '$class'})):clear(Target_N65823) end)(erlang:get({This, list})).

getInstance() ->
        erlang:get(allbinary_java:static_key('DropLayerFactory', 'DROP_LAYER_FACTORY')).

getSize(This) ->
        (fun(Target_N65925) -> (erlang:get({Target_N65925, '$class'})):size(Target_N65925) end)(erlang:get({This, list})).

getRandomInstance(This) ->
        (fun(Target_N66031) -> (erlang:get({Target_N66031, '$class'})):getRandom(Target_N66031, erlang:get({This, list})) end)(erlang:get({This, basicArrayListUtil})).

add(This, LayerInterfaceFactoryInterface) ->
        (fun(Target_N66107) -> (erlang:get({Target_N66107, '$class'})):add(Target_N66107, LayerInterfaceFactoryInterface) end)(erlang:get({This, list})).

getList(This) ->
        erlang:get({This, list}).

