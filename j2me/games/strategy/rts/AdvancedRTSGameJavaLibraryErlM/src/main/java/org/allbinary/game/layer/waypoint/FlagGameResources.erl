% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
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
% package org.allbinary.game.layer.waypoint
% import org.allbinary.game.layer.resources.BasicGameResources
% import org.allbinary.game.layer.resources.GameGraphicsResourceUtil
% import org.allbinary.logic.string.StringUtil

-module('FlagGameResources').
-allbinary_package('org.allbinary.game.layer.waypoint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicGameResources']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicGameResources', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'ICON'}, "_icon"),
    erlang:put({?MODULE, 'BUILD'}, "_build"),
    erlang:put({?MODULE, 'DESTROY'}, "_destroy"),
    erlang:put({?MODULE, 'ICON_BUILD'}, allbinary_java:string_concat(["_icon", erlang:get(allbinary_java:static_key('FlagGameResources', 'BUILD'))])),
    ok.

init_fields(This) ->
    erlang:put({This, 'NAME'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, 'RESOURCE_ICON_ANIMATION'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, 'RESOURCE_ICON_BUILD'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, 'RESOURCE_ICON'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, 'ICON_SIZE'}, "_64_by_64.png"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BasicGameResources':'$init'(This),
    init_fields(This),
        ok.

% throws Exception
append(This, ROOT, SizeString) when (is_list(ROOT) orelse ROOT =:= undefined), (is_list(SizeString) orelse SizeString =:= undefined) ->
        'BasicGameResources':append(This, ROOT, SizeString),
        String = (fun(Target_N66221) -> (erlang:get({Target_N66221, '$class'})):getName(Target_N66221) end)('GameGraphicsResourceUtil':getInstance()),
        (fun(Target_N66264) -> (erlang:get({Target_N66264, '$class'})):delete(Target_N66264, 0, (fun(Target_N66293) -> (erlang:get({Target_N66293, '$class'})):length(Target_N66293) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66323) -> (erlang:get({Target_N66323, '$class'})):append(Target_N66323, ROOT) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66362) -> (erlang:get({Target_N66362, '$class'})):append(Target_N66362, erlang:get(allbinary_java:static_key('FlagGameResources', 'DESTROY'))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66409) -> (erlang:get({Target_N66409, '$class'})):append(Target_N66409, String) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66448) -> (erlang:get({Target_N66448, '$class'})):append(Target_N66448, SizeString) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        erlang:put({This, 'RESOURCE_DESTROY'}, (fun(Target_N66502) -> (erlang:get({Target_N66502, '$class'})):toString(Target_N66502) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))),
        (fun(Target_N66531) -> (erlang:get({Target_N66531, '$class'})):delete(Target_N66531, 0, (fun(Target_N66560) -> (erlang:get({Target_N66560, '$class'})):length(Target_N66560) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66590) -> (erlang:get({Target_N66590, '$class'})):append(Target_N66590, erlang:get(allbinary_java:static_key('FlagGameResources', 'ICON'))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66637) -> (erlang:get({Target_N66637, '$class'})):append(Target_N66637, ROOT) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        erlang:put({This, 'RESOURCE_ICON_ANIMATION'}, (fun(Target_N66691) -> (erlang:get({Target_N66691, '$class'})):toString(Target_N66691) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))),
        (fun(Target_N66720) -> (erlang:get({Target_N66720, '$class'})):delete(Target_N66720, 0, (fun(Target_N66749) -> (erlang:get({Target_N66749, '$class'})):length(Target_N66749) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66779) -> (erlang:get({Target_N66779, '$class'})):append(Target_N66779, ROOT) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66818) -> (erlang:get({Target_N66818, '$class'})):append(Target_N66818, erlang:get(allbinary_java:static_key('FlagGameResources', 'ICON'))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66865) -> (erlang:get({Target_N66865, '$class'})):append(Target_N66865, String) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66904) -> (erlang:get({Target_N66904, '$class'})):append(Target_N66904, erlang:get({This, 'ICON_SIZE'})) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        erlang:put({This, 'RESOURCE_ICON'}, (fun(Target_N66961) -> (erlang:get({Target_N66961, '$class'})):toString(Target_N66961) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))),
        (fun(Target_N66990) -> (erlang:get({Target_N66990, '$class'})):delete(Target_N66990, 0, (fun(Target_N67019) -> (erlang:get({Target_N67019, '$class'})):length(Target_N67019) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67049) -> (erlang:get({Target_N67049, '$class'})):append(Target_N67049, ROOT) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67088) -> (erlang:get({Target_N67088, '$class'})):append(Target_N67088, erlang:get(allbinary_java:static_key('FlagGameResources', 'ICON_BUILD'))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67135) -> (erlang:get({Target_N67135, '$class'})):append(Target_N67135, String) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67174) -> (erlang:get({Target_N67174, '$class'})):append(Target_N67174, erlang:get({This, 'ICON_SIZE'})) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        erlang:put({This, 'RESOURCE_ICON_BUILD'}, (fun(Target_N67231) -> (erlang:get({Target_N67231, '$class'})):toString(Target_N67231) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))));
append(This, Argument1, Argument2) ->
    'BasicGameResources':append(This, Argument1, Argument2).

