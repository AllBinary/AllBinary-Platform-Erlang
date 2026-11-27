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
% package taghelpers
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.visual.transform.TransformFactory
% import org.allbinary.logic.visual.transform.TransformInterface
% import org.allbinary.logic.visual.transform.data.TransformDocumentInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('ViewHelper').
-allbinary_package('taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransformInterface
-allbinary_implements(['TransformInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, componentInterface, undefined),
    erlang:put({This, 'NO_TYPE'}, 0),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    init_fields(This),
        erlang:put({This, componentInterface}, (fun(Target_N66235) -> (erlang:get({Target_N66235, '$class'})):getInstance(Target_N66235, erlang:get({This, abeClientInformation}), HashMap, PageContext) end)('TransformFactory':getInstance())).

getTypeId(This) ->
        erlang:get({This, 'NO_TYPE'}).

% throws Exception
view(This) ->
        try
        try
            throw({'$return', (fun(Target_N66443) -> (erlang:get({Target_N66443, '$class'})):view(Target_N66443) end)(erlang:get({This, componentInterface}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N66424', error}, "Failed to View: "),
            case (erlang:get({This, componentInterface}) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66424', error}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66424', error}), 'Class':getName(erlang:get({erlang:get({This, componentInterface}), '$class'}))]));
                false ->
                erlang:put({local, ?MODULE, 'N66424', error}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66424', error}), "Unknown"]))
            end,
            case (fun(Target_N66597) -> (erlang:get({Target_N66597, '$class'})):contains(Target_N66597, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66656) -> (erlang:get({Target_N66656, '$class'})):put(Target_N66656, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
toXmlDoc(This) ->
        try
            erlang:error({'Exception', allbinary_java:string_concat(["Hmm: ", (fun(Target_N66823) -> (erlang:get({Target_N66823, '$class'})):getDoc(Target_N66823) end)((fun(Target_N66830) -> (erlang:get({Target_N66830, '$class'})):getTransformDocumentInterface(Target_N66830) end)(erlang:get({This, componentInterface})))])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N66783', error}, "Failed to View: "),
            case (erlang:get({This, componentInterface}) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66783', error}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66783', error}), 'Class':getName(erlang:get({erlang:get({This, componentInterface}), '$class'}))]));
                false ->
                erlang:put({local, ?MODULE, 'N66783', error}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66783', error}), "Unknown"]))
            end,
            case (fun(Target_N66988) -> (erlang:get({Target_N66988, '$class'})):contains(Target_N66988, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67047) -> (erlang:get({Target_N67047, '$class'})):put(Target_N67047, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

getViewObject(This) ->
        erlang:get({This, componentInterface}).

% throws Exception
getTransformInfoInterface(This) ->
        (fun(Target_N67234) -> (erlang:get({Target_N67234, '$class'})):getTransformInfoInterface(Target_N67234) end)(erlang:get({This, componentInterface})).

getTransformDocumentInterface(This) ->
        undefined.

setTransformDocumentInterface(This, ViewDocumentInterface) ->
        ok.

