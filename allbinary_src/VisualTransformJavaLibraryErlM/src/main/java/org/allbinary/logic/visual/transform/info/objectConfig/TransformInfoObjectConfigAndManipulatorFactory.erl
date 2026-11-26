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
% package org.allbinary.logic.visual.transform.info.objectConfig
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.crypt.file.CryptFileReader
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoObjectConfigAndManipulatorFactory').
-allbinary_package('org.allbinary.logic.visual.transform.info.objectConfig').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformInfoObjectConfigAndManipulatorFactoryBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformInfoObjectConfigAndManipulatorFactoryBase', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'TransformInfoObjectConfigAndManipulatorFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TransformInfoObjectConfigAndManipulatorFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'TransformInfoObjectConfigAndManipulatorFactoryBase':'$init'(This),
    init_fields(This),
        ok.

% throws Exception
getInstance(This, AbeClientInformation, TransformInfoInterface, ObjectConfigFileAbPath) ->
        try
        try
            Data = (fun(Target_N66187) -> (erlang:get({Target_N66187, '$class'})):get(Target_N66187, ObjectConfigFileAbPath) end)('CryptFileReader':new(erlang:get({'TransformInfoObjectConfigData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'TransformInfoObjectConfigData':getInstance(), 'ENCRYPTED_EXTENSION'}))),
            throw({'$return', (erlang:get({This, '$class'})):getInstance(This, AbeClientInformation, TransformInfoInterface, 'DomDocumentHelper':create(Data))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66361) -> (erlang:get({Target_N66361, '$class'})):contains(Target_N66361, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66420) -> (erlang:get({Target_N66420, '$class'})):put(Target_N66420, "Could Not Load Object Config", getInstance(), erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload getInstance(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, Document document) has the same guards as an earlier clause
.

% throws Exception
getInstance__LAbeClientInformationInterface_2LTransformInfoInterface_2LAbPath_2(This, AbeClientInformation, TransformInfoInterface, ObjectConfigFileAbPath) ->
        try
        try
            Data = (fun(Target_N66187) -> (erlang:get({Target_N66187, '$class'})):get(Target_N66187, ObjectConfigFileAbPath) end)('CryptFileReader':new(erlang:get({'TransformInfoObjectConfigData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'TransformInfoObjectConfigData':getInstance(), 'ENCRYPTED_EXTENSION'}))),
            throw({'$return', (erlang:get({This, '$class'})):getInstance(This, AbeClientInformation, TransformInfoInterface, 'DomDocumentHelper':create(Data))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66361) -> (erlang:get({Target_N66361, '$class'})):contains(Target_N66361, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66420) -> (erlang:get({Target_N66420, '$class'})):put(Target_N66420, "Could Not Load Object Config", getInstance(), erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getInstance__LAbeClientInformationInterface_2LTransformInfoInterface_2LDocument_2(This, AbeClientInformation, TransformInfoInterface, Document) ->
        try
        try
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            case ((TransformInfoInterface =/= undefined) andalso (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (erlang:get({TransformInfoInterface, '$class'})):getStoreName(TransformInfoInterface)))) of
                true ->
                throw({'$return', 'GenericStoreTransformInfoObjectConfig':new(AbeClientInformation, TransformInfoInterface, Document)});
                false ->
                throw({'$return', 'TransformInfoObjectConfig':new(TransformInfoInterface, Document)})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N67222', error}, "Failed To Get Instance: "),
            case (TransformInfoInterface =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N67222', error}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67222', error}), (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]));
                false -> ok
            end,
            case (fun(Target_N67585) -> (erlang:get({Target_N67585, '$class'})):contains(Target_N67585, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67644) -> (erlang:get({Target_N67644, '$class'})):put(Target_N67644, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), getInstance(), "getInstance(document)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getInstance(This, AbeClientInformation, TransformInfoInterface) ->
        try
        try
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            case ((TransformInfoInterface =/= undefined) andalso (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (erlang:get({TransformInfoInterface, '$class'})):getStoreName(TransformInfoInterface)))) of
                true ->
                throw({'$return', 'GenericStoreTransformInfoObjectConfig':new(AbeClientInformation, TransformInfoInterface)});
                false ->
                throw({'$return', 'TransformInfoObjectConfig':new(TransformInfoInterface)})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N66627', error}, "Failed To Get Instance: "),
            case (TransformInfoInterface =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66627', error}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66627', error}), (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]));
                false -> ok
            end,
            case (fun(Target_N66978) -> (erlang:get({Target_N66978, '$class'})):contains(Target_N66978, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67037) -> (erlang:get({Target_N67037, '$class'})):put(Target_N67037, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), getInstance(), erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


