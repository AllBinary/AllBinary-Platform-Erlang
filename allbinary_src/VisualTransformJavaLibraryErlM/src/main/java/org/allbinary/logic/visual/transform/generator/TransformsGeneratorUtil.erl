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
    erlang:put({?MODULE, instance}, 'TransformsGeneratorUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TransformsGeneratorUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
generateComponentsFromObjectConfig(This, AbeClientInformation, TransformInfoInterface, Group) when (is_list(Group) orelse Group =:= undefined) ->
        case (fun(Target_N66146) -> (erlang:get({Target_N66146, '$class'})):contains(Target_N66146, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66205) -> (erlang:get({Target_N66205, '$class'})):putF(Target_N66205, allbinary_java:string_concat(["Started Group: ", Group]), This, "generateComponentsFromObjectConfig(2)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        TransformInfoObjectConfigInterface = (erlang:get({TransformInfoInterface, '$class'})):getObjectConfigInterface(TransformInfoInterface),
        Result = (erlang:get({This, '$class'})):generateComponentsFromObjectConfig(This, AbeClientInformation, TransformInfoObjectConfigInterface, TransformInfoInterface, Group),
        case (fun(Target_N66374) -> (erlang:get({Target_N66374, '$class'})):contains(Target_N66374, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66433) -> (erlang:get({Target_N66433, '$class'})):putF(Target_N66433, allbinary_java:string_concat(["End Group: ", Group]), This, "generateComponentsFromObjectConfig(2)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Result.

% throws Exception
generateComponentsFromObjectConfig(This, AbeClientInformation, TransformInfoObjectConfigInterface, TransformInfoInterface, Group) when (is_list(Group) orelse Group =:= undefined) ->
        case (fun(Target_N66607) -> (erlang:get({Target_N66607, '$class'})):contains(Target_N66607, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66666) -> (erlang:get({Target_N66666, '$class'})):putF(Target_N66666, allbinary_java:string_concat(["Started Group: ", Group]), This, "generateComponentsFromObjectConfig()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        TransformInfoObjectConfigComponentVector = (erlang:get({TransformInfoObjectConfigInterface, '$class'})):getTransformsGroup(TransformInfoObjectConfigInterface, Group),
        case (fun(Target_N66773) -> (erlang:get({Target_N66773, '$class'})):contains(Target_N66773, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            erlang:put({local, ?MODULE, 'N66596', stringBuffer}, 'StringMaker':new()),
            (fun(Target_N66871) -> (erlang:get({Target_N66871, '$class'})):append(Target_N66871, "Processing ") end)(erlang:get({local, ?MODULE, 'N66596', stringBuffer})),
            (fun(Target_N66898) -> (erlang:get({Target_N66898, '$class'})):appendint(Target_N66898, (erlang:get({TransformInfoObjectConfigComponentVector, '$class'})):size(TransformInfoObjectConfigComponentVector)) end)(erlang:get({local, ?MODULE, 'N66596', stringBuffer})),
            (fun(Target_N66937) -> (erlang:get({Target_N66937, '$class'})):append(Target_N66937, " Components Group: ") end)(erlang:get({local, ?MODULE, 'N66596', stringBuffer})),
            (fun(Target_N66964) -> (erlang:get({Target_N66964, '$class'})):append(Target_N66964, Group) end)(erlang:get({local, ?MODULE, 'N66596', stringBuffer})),
            (fun(Target_N66995) -> (erlang:get({Target_N66995, '$class'})):putF(Target_N66995, (fun(Target_N67015) -> (erlang:get({Target_N67015, '$class'})):toString(Target_N67015) end)(erlang:get({local, ?MODULE, 'N66596', stringBuffer})), This, "generateComponentsFromObjectConfig()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        case ((erlang:get({TransformInfoObjectConfigComponentVector, '$class'})):size(TransformInfoObjectConfigComponentVector) < 1) of
            true ->
            erlang:error({'Exception', "No Pages Generated For Template."});
            false -> ok
        end,
        Size = (erlang:get({TransformInfoObjectConfigComponentVector, '$class'})):size(TransformInfoObjectConfigComponentVector),
        lists:foreach(fun(Index) ->
            TransformInfoObjectConfigComponent = (erlang:get({TransformInfoObjectConfigComponentVector, '$class'})):get(TransformInfoObjectConfigComponentVector, Index),
            (fun(Target_N67226) -> (erlang:get({Target_N67226, '$class'})):generate(Target_N67226, AbeClientInformation, TransformInfoObjectConfigComponent, TransformInfoInterface) end)('TransformGeneratorUtil':getInstance())
        end, lists:seq(0, Size - 1)),
        case (fun(Target_N67347) -> (erlang:get({Target_N67347, '$class'})):contains(Target_N67347, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67406) -> (erlang:get({Target_N67406, '$class'})):putF(Target_N67406, allbinary_java:string_concat(["Done Group: ", Group]), This, "generateComponentsFromObjectConfig()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66596', stringBuffer}, 'StringMaker':new()),
        (fun(Target_N67498) -> (erlang:get({Target_N67498, '$class'})):append(Target_N67498, "<!-- Generated all template views successfully for View: ") end)(erlang:get({local, ?MODULE, 'N66596', stringBuffer})),
        (fun(Target_N67525) -> (erlang:get({Target_N67525, '$class'})):append(Target_N67525, (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)) end)(erlang:get({local, ?MODULE, 'N66596', stringBuffer})),
        (fun(Target_N67564) -> (erlang:get({Target_N67564, '$class'})):append(Target_N67564, "-->") end)(erlang:get({local, ?MODULE, 'N66596', stringBuffer})),
        (fun(Target_N67591) -> (erlang:get({Target_N67591, '$class'})):toString(Target_N67591) end)(erlang:get({local, ?MODULE, 'N66596', stringBuffer})).

