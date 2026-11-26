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
% package org.allbinary.game.configuration.feature

-module('MainFeatureFactory').
-allbinary_package('org.allbinary.game.configuration.feature').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MainFeatureFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'FULL_SCREEN'}, 'Feature':new("Full Screen")),
    erlang:put({This, 'TITLE_BAR'}, 'Feature':new("Title Bar")),
    erlang:put({This, 'STATIC'}, 'Feature':new("Static Dependent Feature")),
    erlang:put({This, 'LOAD_ONDEMAND'}, 'Feature':new("Load OnDemand")),
    erlang:put({This, 'LOAD_ALL'}, 'Feature':new("Load All")),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('MainFeatureFactory', instance)).

