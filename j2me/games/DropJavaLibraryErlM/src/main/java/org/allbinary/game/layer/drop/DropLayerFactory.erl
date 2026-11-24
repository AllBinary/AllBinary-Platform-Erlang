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
    put({?MODULE, 'DROP_LAYER_FACTORY'}, 'DropLayerFactory':new()),
    ok.

init_fields(This) ->
    put({This, list}, 'BasicArrayListD':new()),
    put({This, basicArrayListUtil}, 'BasicArrayListUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

clear(This) ->
        (get({get({This, list}), '$class'})):clear(get({This, list})).

getInstance() ->
        get(allbinary_java:static_key('DropLayerFactory', 'DROP_LAYER_FACTORY')).

getSize(This) ->
        (get({get({This, list}), '$class'})):size(get({This, list})).

getRandomInstance(This) ->
        (get({get({This, basicArrayListUtil}), '$class'})):getRandom(get({This, basicArrayListUtil}), get({This, list})).

add(This, LayerInterfaceFactoryInterface) ->
        (get({get({This, list}), '$class'})):add(get({This, list}), LayerInterfaceFactoryInterface).

getList(This) ->
        get({This, list}).

