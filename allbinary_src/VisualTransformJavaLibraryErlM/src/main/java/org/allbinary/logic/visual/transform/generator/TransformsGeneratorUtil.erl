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
% package org.allbinary.logic.visual.transform.generator
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoDomNode
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformsGeneratorUtil').
-allbinary_package('org.allbinary.logic.visual.transform.generator').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'TransformsGeneratorUtil':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        get(allbinary_java:static_key('TransformsGeneratorUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
generateComponentsFromObjectConfig(This, AbeClientInformation, TransformInfoInterface, Group) when (is_list(Group) orelse Group =:= undefined) ->
        case (fun(Target_N66146) -> (get({Target_N66146, '$class'})):contains(Target_N66146, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Started Group: ", Group]), This, "generateComponentsFromObjectConfig(2)");
            false -> ok
        end,
        TransformInfoObjectConfigInterface = (get({TransformInfoInterface, '$class'})):getObjectConfigInterface(TransformInfoInterface),
        Result = (get({This, '$class'})):generateComponentsFromObjectConfig(This, AbeClientInformation, TransformInfoObjectConfigInterface, TransformInfoInterface, Group),
        case (fun(Target_N66374) -> (get({Target_N66374, '$class'})):contains(Target_N66374, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["End Group: ", Group]), This, "generateComponentsFromObjectConfig(2)");
            false -> ok
        end,
        Result.

% throws Exception
generateComponentsFromObjectConfig(This, AbeClientInformation, TransformInfoObjectConfigInterface, TransformInfoInterface, Group) when (is_list(Group) orelse Group =:= undefined) ->
        case (fun(Target_N66607) -> (get({Target_N66607, '$class'})):contains(Target_N66607, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Started Group: ", Group]), This, "generateComponentsFromObjectConfig()");
            false -> ok
        end,
        TransformInfoObjectConfigComponentVector = (get({TransformInfoObjectConfigInterface, '$class'})):getTransformsGroup(TransformInfoObjectConfigInterface, Group),
        case (fun(Target_N66773) -> (get({Target_N66773, '$class'})):contains(Target_N66773, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            put({local, stringBuffer}, 'StringMaker':new()),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), "Processing "),
            (get({get({local, stringBuffer}), '$class'})):appendint(get({local, stringBuffer}), (get({TransformInfoObjectConfigComponentVector, '$class'})):size(TransformInfoObjectConfigComponentVector)),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), " Components Group: "),
            (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), Group),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), This, "generateComponentsFromObjectConfig()");
            false -> ok
        end,
        case ((get({TransformInfoObjectConfigComponentVector, '$class'})):size(TransformInfoObjectConfigComponentVector) < 1) of
            true ->
            erlang:error({'Exception', "No Pages Generated For Template."});
            false -> ok
        end,
        Size = (get({TransformInfoObjectConfigComponentVector, '$class'})):size(TransformInfoObjectConfigComponentVector),
        lists:foreach(fun(Index) ->
            TransformInfoObjectConfigComponent = (get({TransformInfoObjectConfigComponentVector, '$class'})):get(TransformInfoObjectConfigComponentVector, Index),
            (fun(Target_N67226) -> (get({Target_N67226, '$class'})):generate(Target_N67226, AbeClientInformation, TransformInfoObjectConfigComponent, TransformInfoInterface) end)('TransformGeneratorUtil':getInstance())
        end, lists:seq(0, Size - 1)),
        case (fun(Target_N67347) -> (get({Target_N67347, '$class'})):contains(Target_N67347, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Done Group: ", Group]), This, "generateComponentsFromObjectConfig()");
            false -> ok
        end,
        put({local, stringBuffer}, 'StringMaker':new()),
        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), "<!-- Generated all template views successfully for View: "),
        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), (get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)),
        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), "-->"),
        (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})).

