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
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoObjectConfigNoManipulationFactory').
-allbinary_package('org.allbinary.logic.visual.transform.info.objectConfig').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TransformInfoObjectConfigNoManipulationFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TransformInfoObjectConfigNoManipulationFactory', instance)).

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
getInstance(This, TransformInfoInterface, ObjectConfigFileAbPath) ->
        try
        try
            TransformInfoObjectConfigData = 'TransformInfoObjectConfigData':getInstance(),
            Data = (fun(Target_N66152) -> (erlang:get({Target_N66152, '$class'})):get(Target_N66152, ObjectConfigFileAbPath) end)('CryptFileReader':new(erlang:get({TransformInfoObjectConfigData, 'UNCRYPTED_EXTENSION'}), erlang:get({(erlang:get({TransformInfoObjectConfigData, '$class'})):getInstance(TransformInfoObjectConfigData), 'ENCRYPTED_EXTENSION'}))),
            throw({'$return', 'TransformInfoObjectConfig':new(TransformInfoInterface, 'DomDocumentHelper':create(Data))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            case (fun(Target_N66361) -> (erlang:get({Target_N66361, '$class'})):contains(Target_N66361, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66420) -> (erlang:get({Target_N66420, '$class'})):put(Target_N66420, "Could Not Load Object Config", This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

