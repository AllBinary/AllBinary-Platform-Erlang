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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, transformInfoInterface, undefined),
    allbinary_java:init_field(This, transformDocumentInterface, undefined),
    put({This, 'NO_TYPE'}, 0),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
    init_fields(This),
        case (fun(Target_N66310) -> (get({Target_N66310, '$class'})):contains(Target_N66310, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["View Name: ", (get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end,
        (get({This, '$class'})):setTransformInfoInterface(This, TransformInfoInterface),
        (get({This, '$class'})):setTransformDocumentInterface(This, 'TransformDocumentFactory':getInstance()).

getTypeId(This) ->
        get({This, 'NO_TYPE'}).

getTransformInfoInterface(This) ->
        get({This, transformInfoInterface}).

setTransformInfoInterface(This, TransformInfoInterface) ->
        put({This, transformInfoInterface}, TransformInfoInterface).

getTransformDocumentInterface(This) ->
        get({This, transformDocumentInterface}).

setTransformDocumentInterface(This, TransformDocumentInterface) ->
        put({This, transformDocumentInterface}, TransformDocumentInterface).

toXmlDoc(This) ->
        (get({get({This, transformDocumentInterface}), '$class'})):getDoc(get({This, transformDocumentInterface})).

% throws Exception
getDoc(This) ->
        Document = (fun(Target_N66926) -> (get({Target_N66926, '$class'})):getDataDocument(Target_N66926) end)((get({This, '$class'})):getTransformInfoInterface(This)),
        DataNode = (fun(Target_N66972) -> (get({Target_N66972, '$class'})):importNode(Target_N66972, (get({Document, '$class'})):getFirstChild(Document), true) end)((fun(Target_N66979) -> (get({Target_N66979, '$class'})):getDoc(Target_N66979) end)((get({This, '$class'})):getTransformDocumentInterface(This))),
        case (DataNode =/= undefined) of
            true ->
            (fun(Target_N67065) -> (get({Target_N67065, '$class'})):appendChild(Target_N67065, DataNode) end)((fun(Target_N67072) -> (get({Target_N67072, '$class'})):getBaseNode(Target_N67072) end)((get({This, '$class'})):getTransformDocumentInterface(This)));
            false -> ok
        end,
        (fun(Target_N67110) -> (get({Target_N67110, '$class'})):getDoc(Target_N67110) end)((get({This, '$class'})):getTransformDocumentInterface(This)).

% throws Exception
view(This) ->
        try
        try
            Success = 'XmlDocumentHelper':toString((get({This, '$class'})):getDoc(This)),
            Result = (fun(Target_N67247) -> (get({Target_N67247, '$class'})):translate(Target_N67247, Success) end)('TransformInfoCustomUriTransformer':new(get({This, abeClientInformation}), (get({This, '$class'})):getTransformInfoInterface(This))),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67346) -> (get({Target_N67346, '$class'})):contains(Target_N67346, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

