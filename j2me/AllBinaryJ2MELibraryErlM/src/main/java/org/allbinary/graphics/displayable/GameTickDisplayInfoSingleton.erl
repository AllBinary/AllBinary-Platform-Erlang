% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.graphics.displayable

-module('GameTickDisplayInfoSingleton').
-allbinary_package('org.allbinary.graphics.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameTickDisplayInfoSingleton':new()),
    ok.

init_fields(This) ->
    erlang:put({This, displayInfoSingleton}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, lastWidth}, (fun(Target_N65757) -> (erlang:get({Target_N65757, '$class'})):getLastWidth(Target_N65757) end)(erlang:get({This, displayInfoSingleton}))),
    erlang:put({This, lastHeight}, (fun(Target_N65802) -> (erlang:get({Target_N65802, '$class'})):getLastHeight(Target_N65802) end)(erlang:get({This, displayInfoSingleton}))),
    erlang:put({This, lastHalfWidth}, (fun(Target_N65847) -> (erlang:get({Target_N65847, '$class'})):getLastHalfWidth(Target_N65847) end)(erlang:get({This, displayInfoSingleton}))),
    erlang:put({This, lastHalfHeight}, (fun(Target_N65892) -> (erlang:get({Target_N65892, '$class'})):getLastHalfHeight(Target_N65892) end)(erlang:get({This, displayInfoSingleton}))),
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
        erlang:get(allbinary_java:static_key('GameTickDisplayInfoSingleton', instance)).

update(This) ->
        erlang:put({This, lastWidth}, (fun(Target_N65948) -> (erlang:get({Target_N65948, '$class'})):getLastWidth(Target_N65948) end)(erlang:get({This, displayInfoSingleton}))),
        erlang:put({This, lastHeight}, (fun(Target_N65987) -> (erlang:get({Target_N65987, '$class'})):getLastHeight(Target_N65987) end)(erlang:get({This, displayInfoSingleton}))),
        erlang:put({This, lastHalfWidth}, (fun(Target_N66026) -> (erlang:get({Target_N66026, '$class'})):getLastHalfWidth(Target_N66026) end)(erlang:get({This, displayInfoSingleton}))),
        erlang:put({This, lastHalfHeight}, (fun(Target_N66065) -> (erlang:get({Target_N66065, '$class'})):getLastHalfHeight(Target_N66065) end)(erlang:get({This, displayInfoSingleton}))).

getLastWidth(This) ->
        erlang:get({This, lastWidth}).

getLastHeight(This) ->
        erlang:get({This, lastHeight}).

getLastHalfWidth(This) ->
        erlang:get({This, lastHalfWidth}).

getLastHalfHeight(This) ->
        erlang:get({This, lastHalfHeight}).

