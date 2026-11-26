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
% package views
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.visual.transform.TransformInfoCustomUriTransformer
% import org.allbinary.logic.visual.transform.TransformInterface
% import org.allbinary.logic.visual.transform.data.TransformDocumentFactory
% import org.allbinary.logic.visual.transform.data.TransformDocumentInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CustomUriTransformView').
-allbinary_package('views').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransformInterface
-allbinary_implements(['TransformInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, transformInfoInterface, undefined),
    allbinary_java:init_field(This, transformDocumentInterface, undefined),
    erlang:put({This, 'NO_TYPE'}, 0),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
    init_fields(This),
        case (fun(Target_N66310) -> (erlang:get({Target_N66310, '$class'})):contains(Target_N66310, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66369) -> (erlang:get({Target_N66369, '$class'})):putF(Target_N66369, allbinary_java:string_concat(["View Name: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):setTransformInfoInterface(This, TransformInfoInterface),
        (erlang:get({This, '$class'})):setTransformDocumentInterface(This, 'TransformDocumentFactory':getInstance()).

getTypeId(This) ->
        erlang:get({This, 'NO_TYPE'}).

getTransformInfoInterface(This) ->
        erlang:get({This, transformInfoInterface}).

setTransformInfoInterface(This, TransformInfoInterface) ->
        erlang:put({This, transformInfoInterface}, TransformInfoInterface).

getTransformDocumentInterface(This) ->
        erlang:get({This, transformDocumentInterface}).

setTransformDocumentInterface(This, TransformDocumentInterface) ->
        erlang:put({This, transformDocumentInterface}, TransformDocumentInterface).

toXmlDoc(This) ->
        (fun(Target_N66865) -> (erlang:get({Target_N66865, '$class'})):getDoc(Target_N66865) end)(erlang:get({This, transformDocumentInterface})).

% throws Exception
getDoc(This) ->
        Document = (fun(Target_N66926) -> (erlang:get({Target_N66926, '$class'})):getDataDocument(Target_N66926) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)),
        DataNode = (fun(Target_N66972) -> (erlang:get({Target_N66972, '$class'})):importNode(Target_N66972, (erlang:get({Document, '$class'})):getFirstChild(Document), true) end)((fun(Target_N66979) -> (erlang:get({Target_N66979, '$class'})):getDoc(Target_N66979) end)((erlang:get({This, '$class'})):getTransformDocumentInterface(This))),
        case (DataNode =/= undefined) of
            true ->
            (fun(Target_N67065) -> (erlang:get({Target_N67065, '$class'})):appendChild(Target_N67065, DataNode) end)((fun(Target_N67072) -> (erlang:get({Target_N67072, '$class'})):getBaseNode(Target_N67072) end)((erlang:get({This, '$class'})):getTransformDocumentInterface(This)));
            false -> ok
        end,
        (fun(Target_N67110) -> (erlang:get({Target_N67110, '$class'})):getDoc(Target_N67110) end)((erlang:get({This, '$class'})):getTransformDocumentInterface(This)).

% throws Exception
view(This) ->
        try
        try
            Success = 'XmlDocumentHelper':toString((erlang:get({This, '$class'})):getDoc(This)),
            Result = (fun(Target_N67247) -> (erlang:get({Target_N67247, '$class'})):translate(Target_N67247, Success) end)('TransformInfoCustomUriTransformer':new(erlang:get({This, abeClientInformation}), (erlang:get({This, '$class'})):getTransformInfoInterface(This))),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67346) -> (erlang:get({Target_N67346, '$class'})):contains(Target_N67346, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67405) -> (erlang:get({Target_N67405, '$class'})):put(Target_N67405, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

