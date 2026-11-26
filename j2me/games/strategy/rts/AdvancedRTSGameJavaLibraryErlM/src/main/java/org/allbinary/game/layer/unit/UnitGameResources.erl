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
% package org.allbinary.game.layer.unit
% import org.allbinary.game.layer.resources.BasicGameResources
% import org.allbinary.game.layer.resources.GameGraphicsResourceUtil
% import org.allbinary.AndroidUtil
% import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
% import org.allbinary.logic.string.StringUtil

-module('UnitGameResources').
-allbinary_package('org.allbinary.game.layer.unit').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicGameResources']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicGameResources', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'ICON'}, "_icon"),
    erlang:put({?MODULE, 'BUILD'}, "_build"),
    erlang:put({?MODULE, 'DESTROY'}, "_destroy"),
    erlang:put({?MODULE, 'ICON_BUILD'}, allbinary_java:string_concat(["_icon", erlang:get(allbinary_java:static_key('UnitGameResources', 'BUILD'))])),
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
        String = (fun(Target_N66276) -> (erlang:get({Target_N66276, '$class'})):getName(Target_N66276) end)('GameGraphicsResourceUtil':getInstance()),
        (fun(Target_N66319) -> (erlang:get({Target_N66319, '$class'})):delete(Target_N66319, 0, (fun(Target_N66348) -> (erlang:get({Target_N66348, '$class'})):length(Target_N66348) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66378) -> (erlang:get({Target_N66378, '$class'})):append(Target_N66378, ROOT) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66417) -> (erlang:get({Target_N66417, '$class'})):append(Target_N66417, erlang:get(allbinary_java:static_key('UnitGameResources', 'DESTROY'))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66464) -> (erlang:get({Target_N66464, '$class'})):append(Target_N66464, String) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66503) -> (erlang:get({Target_N66503, '$class'})):append(Target_N66503, SizeString) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        erlang:put({This, 'RESOURCE_DESTROY'}, (fun(Target_N66557) -> (erlang:get({Target_N66557, '$class'})):toString(Target_N66557) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))),
        (fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):delete(Target_N66586, 0, (fun(Target_N66615) -> (erlang:get({Target_N66615, '$class'})):length(Target_N66615) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66645) -> (erlang:get({Target_N66645, '$class'})):append(Target_N66645, erlang:get(allbinary_java:static_key('UnitGameResources', 'ICON'))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66692) -> (erlang:get({Target_N66692, '$class'})):append(Target_N66692, ROOT) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        erlang:put({This, 'RESOURCE_ICON_ANIMATION'}, (fun(Target_N66746) -> (erlang:get({Target_N66746, '$class'})):toString(Target_N66746) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))),
        (fun(Target_N66775) -> (erlang:get({Target_N66775, '$class'})):delete(Target_N66775, 0, (fun(Target_N66804) -> (erlang:get({Target_N66804, '$class'})):length(Target_N66804) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66834) -> (erlang:get({Target_N66834, '$class'})):append(Target_N66834, ROOT) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66873) -> (erlang:get({Target_N66873, '$class'})):append(Target_N66873, erlang:get(allbinary_java:static_key('UnitGameResources', 'ICON'))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66920) -> (erlang:get({Target_N66920, '$class'})):append(Target_N66920, String) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66959) -> (erlang:get({Target_N66959, '$class'})):append(Target_N66959, erlang:get({This, 'ICON_SIZE'})) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        erlang:put({This, 'RESOURCE_ICON'}, (fun(Target_N67016) -> (erlang:get({Target_N67016, '$class'})):toString(Target_N67016) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))),
        (fun(Target_N67045) -> (erlang:get({Target_N67045, '$class'})):delete(Target_N67045, 0, (fun(Target_N67074) -> (erlang:get({Target_N67074, '$class'})):length(Target_N67074) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67104) -> (erlang:get({Target_N67104, '$class'})):append(Target_N67104, ROOT) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67143) -> (erlang:get({Target_N67143, '$class'})):append(Target_N67143, erlang:get(allbinary_java:static_key('UnitGameResources', 'ICON_BUILD'))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67190) -> (erlang:get({Target_N67190, '$class'})):append(Target_N67190, String) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67229) -> (erlang:get({Target_N67229, '$class'})):append(Target_N67229, erlang:get({This, 'ICON_SIZE'})) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        erlang:put({This, 'RESOURCE_ICON_BUILD'}, (fun(Target_N67286) -> (erlang:get({Target_N67286, '$class'})):toString(Target_N67286) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))));
append(This, Argument1, Argument2) ->
    'BasicGameResources':append(This, Argument1, Argument2).

% throws Exception
getString(This) ->
        try
        case 'AndroidUtil':isAndroid() of
            true ->
            throw({'$return', (fun(Target_N67445) -> (erlang:get({Target_N67445, '$class'})):getStringForFeature(Target_N67445, erlang:get({'GraphicsFeatureFactory':getInstance(), 'SPRITE_QUARTER_ROTATION_GRAPHICS'})) end)('GameGraphicsResourceUtil':getInstance())});
            false ->
            throw({'$return', 'BasicGameResources':getString(This)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

