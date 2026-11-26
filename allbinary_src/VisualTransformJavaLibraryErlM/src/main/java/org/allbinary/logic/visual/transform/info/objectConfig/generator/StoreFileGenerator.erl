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
% package org.allbinary.logic.visual.transform.info.objectConfig.generator
% import java.io.ByteArrayInputStream
% import java.io.InputStream
% import java.util.HashMap
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.InputOutputTypeData
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FileUtil
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.string.regex.replace.Replace
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.TransformInfosData
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreFileGenerator').
-allbinary_package('org.allbinary.logic.visual.transform.info.objectConfig.generator').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformInfoObjectConfigGenerator']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformInfoObjectConfigGenerator', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, output, undefined),
    allbinary_java:init_field(This, fileAbPath, undefined),
    allbinary_java:init_field(This, file, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
    'TransformInfoObjectConfigGenerator':'$init'(This),
    init_fields(This),
        HttpTransformInfoInterface = TransformInfoInterface,
        WeblisketSession = 'WeblisketSession':new((erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface), (erlang:get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface)),
        erlang:put({local, ?MODULE, 'N66606', stringBuffer}, 'StringMaker':new()),
        (fun(Target_N66781) -> (erlang:get({Target_N66781, '$class'})):append(Target_N66781, 'URLGLOBALS':getWebappPath()) end)(erlang:get({local, ?MODULE, 'N66606', stringBuffer})),
        (fun(Target_N66820) -> (erlang:get({Target_N66820, '$class'})):append(Target_N66820, (erlang:get({WeblisketSession, '$class'})):getStoreName(WeblisketSession)) end)(erlang:get({local, ?MODULE, 'N66606', stringBuffer})),
        (fun(Target_N66859) -> (erlang:get({Target_N66859, '$class'})):append(Target_N66859, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})) end)(erlang:get({local, ?MODULE, 'N66606', stringBuffer})),
        erlang:put({local, ?MODULE, 'N66606', abPath}, 'AbPath':new((fun(Target_N66927) -> (erlang:get({Target_N66927, '$class'})):toString(Target_N66927) end)(erlang:get({local, ?MODULE, 'N66606', stringBuffer})), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        erlang:put({local, ?MODULE, 'N66606', fileName}, (fun(Target_N66999) -> (erlang:get({Target_N66999, '$class'})):get(Target_N66999, erlang:get({'InputOutputTypeData':getInstance(), 'FILE'})) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface))),
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({local, ?MODULE, 'N66606', fileName})) of
            true ->
            TransformInfoHttpStoreInterface = TransformInfoInterface,
            erlang:put({local, ?MODULE, 'N66606', fileName}, (fun(Target_N67223) -> (erlang:get({Target_N67223, '$class'})):substring(Target_N67223, ((fun(Target_N67252) -> (erlang:get({Target_N67252, '$class'})):length(Target_N67252) end)((erlang:get({TransformInfoHttpStoreInterface, '$class'})):getStoreName(TransformInfoHttpStoreInterface)) + 1)) end)((erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface))),
            OutputMappingHashMap = (fun(Target_N67300) -> (erlang:get({Target_N67300, '$class'})):createHashMap(Target_N67300) end)('StdUtil':getInstance()),
            (erlang:get({OutputMappingHashMap, '$class'})):put(OutputMappingHashMap, erlang:get({'TransformInfosData':getInstance(), 'PREVIEW'}), "Preview"),
            (erlang:get({OutputMappingHashMap, '$class'})):put(OutputMappingHashMap, erlang:get({'TransformInfosData':getInstance(), 'SMALL_PREVIEW'}), "SmallPreview"),
            (erlang:get({OutputMappingHashMap, '$class'})):put(OutputMappingHashMap, erlang:get({'CommonSeps':getInstance(), 'SPACE'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            Replace = 'Replace':new(OutputMappingHashMap),
            erlang:put({local, ?MODULE, 'N66606', fileName}, (erlang:get({Replace, '$class'})):all(Replace, erlang:get({local, ?MODULE, 'N66606', fileName})));
            false -> ok
        end,
        case (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({local, ?MODULE, 'N66606', fileName})) of
            true ->
            erlang:error({'Exception', "TransformInfoObjectConfigGenerator FileName Not Specified"});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66606', tempOutput}, (fun(Target_N67689) -> (erlang:get({Target_N67689, '$class'})):get(Target_N67689, erlang:get({'InputOutputTypeData':getInstance(), 'NAME'})) end)((erlang:get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface))),
        case (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({local, ?MODULE, 'N66606', tempOutput})) of
            true ->
            erlang:put({local, ?MODULE, 'N66606', tempOutput}, erlang:get({'InputOutputTypeData':getInstance(), 'DEFAULT'}));
            false -> ok
        end,
        erlang:put({This, output}, erlang:get({local, ?MODULE, 'N66606', tempOutput})),
        case (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({This, output})) of
            true ->
            erlang:error({'Exception', "TransformInfoObjectConfigGenerator Output=extension Not Specified"});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66606', stringBuffer}, 'StringMaker':new()),
        (fun(Target_N67972) -> (erlang:get({Target_N67972, '$class'})):append(Target_N67972, erlang:get({local, ?MODULE, 'N66606', fileName})) end)(erlang:get({local, ?MODULE, 'N66606', stringBuffer})),
        (fun(Target_N68003) -> (erlang:get({Target_N68003, '$class'})):append(Target_N68003, erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})) end)(erlang:get({local, ?MODULE, 'N66606', stringBuffer})),
        (fun(Target_N68050) -> (erlang:get({Target_N68050, '$class'})):append(Target_N68050, erlang:get({This, output})) end)(erlang:get({local, ?MODULE, 'N66606', stringBuffer})),
        erlang:put({local, ?MODULE, 'N66606', abPath}, 'AbPath':new((fun(Target_N68109) -> (erlang:get({Target_N68109, '$class'})):toString(Target_N68109) end)(erlang:get({local, ?MODULE, 'N66606', abPath})), (fun(Target_N68125) -> (erlang:get({Target_N68125, '$class'})):toString(Target_N68125) end)(erlang:get({local, ?MODULE, 'N66606', stringBuffer})))),
        erlang:put({This, fileAbPath}, erlang:get({local, ?MODULE, 'N66606', abPath})),
        erlang:put({This, file}, 'AbFile':createAbFileFromAbPath(erlang:get({This, fileAbPath}))),
        case (fun(Target_N68226) -> (erlang:get({Target_N68226, '$class'})):contains(Target_N68226, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68285) -> (erlang:get({Target_N68285, '$class'})):putF(Target_N68285, allbinary_java:string_concat(["File: ", (fun(Target_N68313) -> (erlang:get({Target_N68313, '$class'})):toString(Target_N68313) end)(erlang:get({This, fileAbPath}))]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

% throws Exception
process(This, Input) when (is_list(Input) orelse Input =:= undefined) ->
        case (fun(Target_N68417) -> (erlang:get({Target_N68417, '$class'})):contains(Target_N68417, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68476) -> (erlang:get({Target_N68476, '$class'})):putF(Target_N68476, "Processing", This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        case (not (fun(Target_N68535) -> (erlang:get({Target_N68535, '$class'})):exists(Target_N68535) end)(erlang:get({This, file}))) of
            true ->
            (fun(Target_N68563) -> (erlang:get({Target_N68563, '$class'})):createNewFile(Target_N68563) end)(erlang:get({This, file}));
            false -> ok
        end,
        case (fun(Target_N68589) -> (erlang:get({Target_N68589, '$class'})):exists(Target_N68589) end)(erlang:get({This, file})) of
            true ->
            InputStream = 'ByteArrayInputStream':new((erlang:get({Input, '$class'})):getBytes(Input)),
            (fun(Target_N68728) -> (erlang:get({Target_N68728, '$class'})):write(Target_N68728, InputStream, erlang:get({This, file})) end)('FileUtil':getInstance());
            false ->
            erlang:error({'Exception', allbinary_java:string_concat(["Could Not Create: ", (fun(Target_N68637) -> (erlang:get({Target_N68637, '$class'})):toString(Target_N68637) end)(erlang:get({This, fileAbPath}))])})
        end,
        case (fun(Target_N68781) -> (erlang:get({Target_N68781, '$class'})):contains(Target_N68781, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68840) -> (erlang:get({Target_N68840, '$class'})):putF(Target_N68840, "Processed", This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'});
process(This, Argument1) ->
    'TransformInfoObjectConfigGenerator':process(This, Argument1).

