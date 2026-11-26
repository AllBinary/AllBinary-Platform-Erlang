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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.visual.transform.BasicTransformer
% import org.allbinary.logic.visual.transform.TransformInterface
% import org.allbinary.logic.visual.transform.data.TransformDocumentInterface
% import org.allbinary.logic.visual.transform.data.TransformHttpRequestDocumentFactory
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('HttpComponentView').
-allbinary_package('views').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransformInterface
-allbinary_super(['TransformInfoHttpComposite']).
-allbinary_implements(['TransformInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformInfoHttpComposite', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, domNodeInterfaceVector, undefined),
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
        'TransformInfoHttpComposite':'$init'(This, TransformInfoInterface),
        init_fields(This),
        case (fun(Target_N66422) -> (erlang:get({Target_N66422, '$class'})):contains(Target_N66422, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66481) -> (erlang:get({Target_N66481, '$class'})):putF(Target_N66481, allbinary_java:string_concat(["View Name: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, domNodeInterfaceVector}, 'BasicArrayListD':new()),
        (erlang:get({This, '$class'})):setTransformDocumentInterface(This, 'TransformHttpRequestDocumentFactory':getInstance((erlang:get({This, '$class'})):getPageContext(This), (erlang:get({This, '$class'})):getWeblisketSession(This))).

getTypeId(This) ->
        erlang:get({This, 'NO_TYPE'}).

getTransformDocumentInterface(This) ->
        erlang:get({This, transformDocumentInterface}).

setTransformDocumentInterface(This, TransformDocumentInterface) ->
        erlang:put({This, transformDocumentInterface}, TransformDocumentInterface).

addDomNodeInterface(This, DomNodeInterface) ->
        (fun(Target_N66890) -> (erlang:get({Target_N66890, '$class'})):add(Target_N66890, DomNodeInterface) end)(erlang:get({This, domNodeInterfaceVector})).

% throws Exception
toXmlDoc(This) ->
        try
        try
            Size = (fun(Target_N66992) -> (erlang:get({Target_N66992, '$class'})):size(Target_N66992) end)(erlang:get({This, domNodeInterfaceVector})),
            lists:foreach(fun(Index) ->
                DomNodeInterface = (fun(Target_N67045) -> (erlang:get({Target_N67045, '$class'})):get(Target_N67045, Index) end)(erlang:get({This, domNodeInterfaceVector})),
                (fun(Target_N67103) -> (erlang:get({Target_N67103, '$class'})):appendChild(Target_N67103, (erlang:get({DomNodeInterface, '$class'})):toXmlNode(DomNodeInterface, (fun(Target_N67148) -> (erlang:get({Target_N67148, '$class'})):getDoc(Target_N67148) end)(erlang:get({This, transformDocumentInterface})))) end)((fun(Target_N67110) -> (erlang:get({Target_N67110, '$class'})):getBaseNode(Target_N67110) end)(erlang:get({This, transformDocumentInterface})))
            end, lists:seq(0, Size - 1)),
            throw({'$return', (fun(Target_N67241) -> (erlang:get({Target_N67241, '$class'})):getDoc(Target_N67241) end)((erlang:get({This, '$class'})):getTransformDocumentInterface(This))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67276) -> (erlang:get({Target_N67276, '$class'})):contains(Target_N67276, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67335) -> (erlang:get({Target_N67335, '$class'})):put(Target_N67335, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "toXmlDoc()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getDoc(This) ->
        Document = (fun(Target_N67481) -> (erlang:get({Target_N67481, '$class'})):getDataDocument(Target_N67481) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)),
        Node = 'DomNodeHelper':getFirstChildElement(Document),
        case (Node =/= undefined) of
            true ->
            DataNode = (fun(Target_N67605) -> (erlang:get({Target_N67605, '$class'})):importNode(Target_N67605, Node, true) end)((fun(Target_N67612) -> (erlang:get({Target_N67612, '$class'})):getDoc(Target_N67612) end)((erlang:get({This, '$class'})):getTransformDocumentInterface(This))),
            case (DataNode =/= undefined) of
                true ->
                (fun(Target_N67690) -> (erlang:get({Target_N67690, '$class'})):appendChild(Target_N67690, DataNode) end)((fun(Target_N67697) -> (erlang:get({Target_N67697, '$class'})):getBaseNode(Target_N67697) end)((erlang:get({This, '$class'})):getTransformDocumentInterface(This)));
                false -> ok
            end;
            false -> ok
        end,
        (fun(Target_N67738) -> (erlang:get({Target_N67738, '$class'})):getDoc(Target_N67738) end)((erlang:get({This, '$class'})):getTransformDocumentInterface(This)).

% throws Exception
view(This) ->
        try
        try
            (erlang:get({This, '$class'})):toXmlDoc(This),
            Success = 'XmlDocumentHelper':toString((erlang:get({This, '$class'})):getDoc(This)),
            Result = (fun(Target_N67890) -> (erlang:get({Target_N67890, '$class'})):translate(Target_N67890, Success) end)('BasicTransformer':new(erlang:get({This, abeClientInformation}), (erlang:get({This, '$class'})):getTransformInfoInterface(This))),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67989) -> (erlang:get({Target_N67989, '$class'})):contains(Target_N67989, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68048) -> (erlang:get({Target_N68048, '$class'})):put(Target_N68048, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getTransformInfoInterface(This) ->
        'TransformInfoHttpComposite':getTransformInfoInterface(This).

