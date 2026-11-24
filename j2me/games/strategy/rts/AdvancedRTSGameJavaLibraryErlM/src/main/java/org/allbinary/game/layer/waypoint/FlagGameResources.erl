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
    put({?MODULE, 'ICON'}, "_icon"),
    put({?MODULE, 'BUILD'}, "_build"),
    put({?MODULE, 'DESTROY'}, "_destroy"),
    put({?MODULE, 'ICON_BUILD'}, allbinary_java:string_concat(["_icon", get(allbinary_java:static_key('FlagGameResources', 'BUILD'))])),
    ok.

init_fields(This) ->
    put({This, 'NAME'}, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    put({This, 'RESOURCE_ICON_ANIMATION'}, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    put({This, 'RESOURCE_ICON_BUILD'}, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    put({This, 'RESOURCE_ICON'}, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    put({This, 'ICON_SIZE'}, "_64_by_64.png"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BasicGameResources':'$init'(This),
    init_fields(This),
        ok.

% throws Exception
append(This, ROOT, SizeString) when (is_list(ROOT) orelse ROOT =:= undefined), (is_list(SizeString) orelse SizeString =:= undefined) ->
        'BasicGameResources':append(This, ROOT, SizeString),
        String = (fun(Target_N66221) -> (get({Target_N66221, '$class'})):getName(Target_N66221) end)('GameGraphicsResourceUtil':getInstance()),
        (fun(Target_N66264) -> (get({Target_N66264, '$class'})):delete(Target_N66264, 0, (fun(Target_N66293) -> (get({Target_N66293, '$class'})):length(Target_N66293) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66323) -> (get({Target_N66323, '$class'})):append(Target_N66323, ROOT) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66362) -> (get({Target_N66362, '$class'})):append(Target_N66362, get(allbinary_java:static_key('FlagGameResources', 'DESTROY'))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66409) -> (get({Target_N66409, '$class'})):append(Target_N66409, String) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66448) -> (get({Target_N66448, '$class'})):append(Target_N66448, SizeString) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        put({This, 'RESOURCE_DESTROY'}, (fun(Target_N66502) -> (get({Target_N66502, '$class'})):toString(Target_N66502) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))),
        (fun(Target_N66531) -> (get({Target_N66531, '$class'})):delete(Target_N66531, 0, (fun(Target_N66560) -> (get({Target_N66560, '$class'})):length(Target_N66560) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66590) -> (get({Target_N66590, '$class'})):append(Target_N66590, get(allbinary_java:static_key('FlagGameResources', 'ICON'))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66637) -> (get({Target_N66637, '$class'})):append(Target_N66637, ROOT) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        put({This, 'RESOURCE_ICON_ANIMATION'}, (fun(Target_N66691) -> (get({Target_N66691, '$class'})):toString(Target_N66691) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))),
        (fun(Target_N66720) -> (get({Target_N66720, '$class'})):delete(Target_N66720, 0, (fun(Target_N66749) -> (get({Target_N66749, '$class'})):length(Target_N66749) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66779) -> (get({Target_N66779, '$class'})):append(Target_N66779, ROOT) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66818) -> (get({Target_N66818, '$class'})):append(Target_N66818, get(allbinary_java:static_key('FlagGameResources', 'ICON'))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66865) -> (get({Target_N66865, '$class'})):append(Target_N66865, String) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66904) -> (get({Target_N66904, '$class'})):append(Target_N66904, get({This, 'ICON_SIZE'})) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        put({This, 'RESOURCE_ICON'}, (fun(Target_N66961) -> (get({Target_N66961, '$class'})):toString(Target_N66961) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))),
        (fun(Target_N66990) -> (get({Target_N66990, '$class'})):delete(Target_N66990, 0, (fun(Target_N67019) -> (get({Target_N67019, '$class'})):length(Target_N67019) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67049) -> (get({Target_N67049, '$class'})):append(Target_N67049, ROOT) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67088) -> (get({Target_N67088, '$class'})):append(Target_N67088, get(allbinary_java:static_key('FlagGameResources', 'ICON_BUILD'))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67135) -> (get({Target_N67135, '$class'})):append(Target_N67135, String) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67174) -> (get({Target_N67174, '$class'})):append(Target_N67174, get({This, 'ICON_SIZE'})) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        put({This, 'RESOURCE_ICON_BUILD'}, (fun(Target_N67231) -> (get({Target_N67231, '$class'})):toString(Target_N67231) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))));
append(This, Argument1, Argument2) ->
    'BasicGameResources':append(This, Argument1, Argument2).

