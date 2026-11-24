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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, output, undefined),
    allbinary_java:init_field(This, fileAbPath, undefined),
    allbinary_java:init_field(This, file, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
    'TransformInfoObjectConfigGenerator':'$init'(This),
    init_fields(This),
        HttpTransformInfoInterface = TransformInfoInterface,
        WeblisketSession = 'WeblisketSession':new((get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface), (get({HttpTransformInfoInterface, '$class'})):getPageContext(HttpTransformInfoInterface)),
        put({local, stringBuffer}, 'StringMaker':new()),
        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), 'URLGLOBALS':getWebappPath()),
        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), (get({WeblisketSession, '$class'})):getStoreName(WeblisketSession)),
        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({'AbPathData':getInstance(), 'SEPARATOR'})),
        put({local, abPath}, 'AbPath':new((get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})), get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        put({local, fileName}, (fun(Target_N66999) -> (get({Target_N66999, '$class'})):get(Target_N66999, get({'InputOutputTypeData':getInstance(), 'FILE'})) end)((get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface))),
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, get({local, fileName})) of
            true ->
            TransformInfoHttpStoreInterface = TransformInfoInterface,
            put({local, fileName}, (fun(Target_N67223) -> (get({Target_N67223, '$class'})):substring(Target_N67223, ((fun(Target_N67252) -> (get({Target_N67252, '$class'})):length(Target_N67252) end)((get({TransformInfoHttpStoreInterface, '$class'})):getStoreName(TransformInfoHttpStoreInterface)) + 1)) end)((get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface))),
            OutputMappingHashMap = (fun(Target_N67300) -> (get({Target_N67300, '$class'})):createHashMap(Target_N67300) end)('StdUtil':getInstance()),
            (get({OutputMappingHashMap, '$class'})):put(OutputMappingHashMap, get({'TransformInfosData':getInstance(), 'PREVIEW'}), "Preview"),
            (get({OutputMappingHashMap, '$class'})):put(OutputMappingHashMap, get({'TransformInfosData':getInstance(), 'SMALL_PREVIEW'}), "SmallPreview"),
            (get({OutputMappingHashMap, '$class'})):put(OutputMappingHashMap, get({'CommonSeps':getInstance(), 'SPACE'}), get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            Replace = 'Replace':new(OutputMappingHashMap),
            put({local, fileName}, (get({Replace, '$class'})):all(Replace, get({local, fileName})));
            false -> ok
        end,
        case (get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, get({local, fileName})) of
            true ->
            erlang:error({'Exception', "TransformInfoObjectConfigGenerator FileName Not Specified"});
            false -> ok
        end,
        put({local, tempOutput}, (fun(Target_N67689) -> (get({Target_N67689, '$class'})):get(Target_N67689, get({'InputOutputTypeData':getInstance(), 'NAME'})) end)((get({HttpTransformInfoInterface, '$class'})):getPropertiesHashMap(HttpTransformInfoInterface))),
        case (get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, get({local, tempOutput})) of
            true ->
            put({local, tempOutput}, get({'InputOutputTypeData':getInstance(), 'DEFAULT'}));
            false -> ok
        end,
        put({This, output}, get({local, tempOutput})),
        case (get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, get({This, output})) of
            true ->
            erlang:error({'Exception', "TransformInfoObjectConfigGenerator Output=extension Not Specified"});
            false -> ok
        end,
        put({local, stringBuffer}, 'StringMaker':new()),
        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({local, fileName})),
        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({'AbPathData':getInstance(), 'EXTENSION_SEP'})),
        (get({get({local, stringBuffer}), '$class'})):append(get({local, stringBuffer}), get({This, output})),
        put({local, abPath}, 'AbPath':new((get({get({local, abPath}), '$class'})):toString(get({local, abPath})), (get({get({local, stringBuffer}), '$class'})):toString(get({local, stringBuffer})))),
        put({This, fileAbPath}, get({local, abPath})),
        put({This, file}, 'AbFile':createAbFileFromAbPath(get({This, fileAbPath}))),
        case (fun(Target_N68226) -> (get({Target_N68226, '$class'})):contains(Target_N68226, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["File: ", (get({get({This, fileAbPath}), '$class'})):toString(get({This, fileAbPath}))]), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end.

% throws Exception
process(This, Input) when (is_list(Input) orelse Input =:= undefined) ->
        case (fun(Target_N68417) -> (get({Target_N68417, '$class'})):contains(Target_N68417, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Processing", This, get({get({This, commonStrings}), 'PROCESS'}));
            false -> ok
        end,
        case (not (get({get({This, file}), '$class'})):exists(get({This, file}))) of
            true ->
            (get({get({This, file}), '$class'})):createNewFile(get({This, file}));
            false -> ok
        end,
        case (get({get({This, file}), '$class'})):exists(get({This, file})) of
            true ->
            InputStream = 'ByteArrayInputStream':new((get({Input, '$class'})):getBytes(Input)),
            (fun(Target_N68728) -> (get({Target_N68728, '$class'})):write(Target_N68728, InputStream, get({This, file})) end)('FileUtil':getInstance());
            false ->
            erlang:error({'Exception', allbinary_java:string_concat(["Could Not Create: ", (get({get({This, fileAbPath}), '$class'})):toString(get({This, fileAbPath}))])})
        end,
        case (fun(Target_N68781) -> (get({Target_N68781, '$class'})):contains(Target_N68781, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Processed", This, get({get({This, commonStrings}), 'PROCESS'}));
            false -> ok
        end,
        get({'StringUtil':getInstance(), 'EMPTY_STRING'});
process(This, Argument1) ->
    'TransformInfoObjectConfigGenerator':process(This, Argument1).

