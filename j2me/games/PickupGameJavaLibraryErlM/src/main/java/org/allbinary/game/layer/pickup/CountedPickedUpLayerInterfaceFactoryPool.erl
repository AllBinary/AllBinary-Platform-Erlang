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
% package org.allbinary.game.layer.pickup
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('CountedPickedUpLayerInterfaceFactoryPool').
-allbinary_package('org.allbinary.game.layer.pickup').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, 'SINGLETON'}, 'CountedPickedUpLayerInterfaceFactoryPool':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, list, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        put({This, list}, 'BasicArrayListD':new()).

getList(This) ->
        get({This, list}).

getInstance() ->
        get(allbinary_java:static_key('CountedPickedUpLayerInterfaceFactoryPool', 'SINGLETON')).

init() ->
        put(allbinary_java:static_key('CountedPickedUpLayerInterfaceFactoryPool', 'SINGLETON'), 'CountedPickedUpLayerInterfaceFactoryPool':new()).

