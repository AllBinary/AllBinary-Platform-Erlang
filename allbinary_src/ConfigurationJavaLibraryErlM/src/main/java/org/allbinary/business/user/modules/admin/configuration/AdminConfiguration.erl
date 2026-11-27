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
% package org.allbinary.business.user.modules.admin.configuration
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.context.configuration.ContextConfiguration
% import org.allbinary.business.context.configuration.ContextConfigurationData
% import org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping
% import org.allbinary.business.context.configuration.ContextConfigurationInterface
% import org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory
% import org.allbinary.business.context.configuration.ContextConfigurationPathUtil
% import org.allbinary.logic.communication.http.request.RequestParams
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.crypt.file.CryptFileWriter
% import org.allbinary.string.CommonStrings

-module('AdminConfiguration').
-allbinary_package('org.allbinary.business.user.modules.admin.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AdminConfigurationInterface
-allbinary_implements(['AdminConfigurationInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, contextConfigurationInterface, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (fun(Target_N66145) -> (erlang:get({Target_N66145, '$class'})):putF(Target_N66145, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, contextConfigurationInterface}, (fun(Target_N66227) -> (erlang:get({Target_N66227, '$class'})):getInstance(Target_N66227, erlang:get(allbinary_java:static_key('AdminConfigurationData', 'CONTEXTNAME'))) end)('ContextConfigurationInterfaceFactory':getInstance())).

new(Request) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Request),
    This.

'$init'(This, Request) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Request, 'HashMap')), '$ctor_N66466'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66297} -> apply(?MODULE, AllBinaryCtor_N66297, [This, Request]);
        false ->
    init_fields(This),
        (fun(Target_N66308) -> (erlang:get({Target_N66308, '$class'})):putF(Target_N66308, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):getFormData(This, (fun(Target_N66387) -> (erlang:get({Target_N66387, '$class'})):toHashMap(Target_N66387) end)('RequestParams':new(Request)))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66466'(This, StoreHashMap) ->
    init_fields(This),
        (fun(Target_N66477) -> (erlang:get({Target_N66477, '$class'})):putF(Target_N66477, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):getFormData(This, StoreHashMap).


% throws Exception
getFormData(This, StoreHashMap) ->
        (fun(Target_N66623) -> (erlang:get({Target_N66623, '$class'})):putF(Target_N66623, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "getFormData") end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):setContextConfigurationInterface(This, 'ContextConfiguration':new(StoreHashMap)).

% throws Exception
write(This) ->
        ContextConfigurationDomDocumentMapping = 'ContextConfigurationDomDocumentMapping':new((erlang:get({This, '$class'})):getContextConfigurationInterface(This)),
        CryptFileWriter = 'CryptFileWriter':new(erlang:get({'ContextConfigurationData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'ContextConfigurationData':getInstance(), 'ENCRYPTED_EXTENSION'})),
        (erlang:get({CryptFileWriter, '$class'})):write(CryptFileWriter, 'ContextConfigurationPathUtil':getAbPath(erlang:get(allbinary_java:static_key('AdminConfigurationData', 'CONTEXTNAME'))), (erlang:get({ContextConfigurationDomDocumentMapping, '$class'})):toXmlDoc(ContextConfigurationDomDocumentMapping)).

getContextConfigurationInterface(This) ->
        erlang:get({This, contextConfigurationInterface}).

setContextConfigurationInterface(This, ContextConfigurationInterface) ->
        erlang:put({This, contextConfigurationInterface}, ContextConfigurationInterface).

