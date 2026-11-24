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
    put({?MODULE, 'ICON'}, "_icon"),
    put({?MODULE, 'BUILD'}, "_build"),
    put({?MODULE, 'DESTROY'}, "_destroy"),
    put({?MODULE, 'ICON_BUILD'}, allbinary_java:string_concat(["_icon", get(allbinary_java:static_key('UnitGameResources', 'BUILD'))])),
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
        String = (fun(Target_N66276) -> (get({Target_N66276, '$class'})):getName(Target_N66276) end)('GameGraphicsResourceUtil':getInstance()),
        (fun(Target_N66319) -> (get({Target_N66319, '$class'})):delete(Target_N66319, 0, (fun(Target_N66348) -> (get({Target_N66348, '$class'})):length(Target_N66348) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66378) -> (get({Target_N66378, '$class'})):append(Target_N66378, ROOT) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66417) -> (get({Target_N66417, '$class'})):append(Target_N66417, get(allbinary_java:static_key('UnitGameResources', 'DESTROY'))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66464) -> (get({Target_N66464, '$class'})):append(Target_N66464, String) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66503) -> (get({Target_N66503, '$class'})):append(Target_N66503, SizeString) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        put({This, 'RESOURCE_DESTROY'}, (fun(Target_N66557) -> (get({Target_N66557, '$class'})):toString(Target_N66557) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))),
        (fun(Target_N66586) -> (get({Target_N66586, '$class'})):delete(Target_N66586, 0, (fun(Target_N66615) -> (get({Target_N66615, '$class'})):length(Target_N66615) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66645) -> (get({Target_N66645, '$class'})):append(Target_N66645, get(allbinary_java:static_key('UnitGameResources', 'ICON'))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66692) -> (get({Target_N66692, '$class'})):append(Target_N66692, ROOT) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        put({This, 'RESOURCE_ICON_ANIMATION'}, (fun(Target_N66746) -> (get({Target_N66746, '$class'})):toString(Target_N66746) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))),
        (fun(Target_N66775) -> (get({Target_N66775, '$class'})):delete(Target_N66775, 0, (fun(Target_N66804) -> (get({Target_N66804, '$class'})):length(Target_N66804) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66834) -> (get({Target_N66834, '$class'})):append(Target_N66834, ROOT) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66873) -> (get({Target_N66873, '$class'})):append(Target_N66873, get(allbinary_java:static_key('UnitGameResources', 'ICON'))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66920) -> (get({Target_N66920, '$class'})):append(Target_N66920, String) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66959) -> (get({Target_N66959, '$class'})):append(Target_N66959, get({This, 'ICON_SIZE'})) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        put({This, 'RESOURCE_ICON'}, (fun(Target_N67016) -> (get({Target_N67016, '$class'})):toString(Target_N67016) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))),
        (fun(Target_N67045) -> (get({Target_N67045, '$class'})):delete(Target_N67045, 0, (fun(Target_N67074) -> (get({Target_N67074, '$class'})):length(Target_N67074) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67104) -> (get({Target_N67104, '$class'})):append(Target_N67104, ROOT) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67143) -> (get({Target_N67143, '$class'})):append(Target_N67143, get(allbinary_java:static_key('UnitGameResources', 'ICON_BUILD'))) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67190) -> (get({Target_N67190, '$class'})):append(Target_N67190, String) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N67229) -> (get({Target_N67229, '$class'})):append(Target_N67229, get({This, 'ICON_SIZE'})) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        put({This, 'RESOURCE_ICON_BUILD'}, (fun(Target_N67286) -> (get({Target_N67286, '$class'})):toString(Target_N67286) end)(get(allbinary_java:static_key('BasicGameResources', stringBuffer))));
append(This, Argument1, Argument2) ->
    'BasicGameResources':append(This, Argument1, Argument2).

% throws Exception
getString(This) ->
        try
        case 'AndroidUtil':isAndroid() of
            true ->
            throw({'$return', (fun(Target_N67445) -> (get({Target_N67445, '$class'})):getStringForFeature(Target_N67445, get({'GraphicsFeatureFactory':getInstance(), 'SPRITE_QUARTER_ROTATION_GRAPHICS'})) end)('GameGraphicsResourceUtil':getInstance())});
            false ->
            throw({'$return', 'BasicGameResources':getString(This)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

