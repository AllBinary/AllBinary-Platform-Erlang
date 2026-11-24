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
% package org.allbinary.logic.communication.smtp
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.BasicErrorNodeUtil
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('EmailsNotUsed').
-allbinary_package('org.allbinary.logic.communication.smtp').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, emailInfoVector, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        put({This, emailInfoVector}, 'BasicArrayListD':new()).

% throws Exception
toXmlNode(This, Document) ->
        try
        try
            case (fun(Target_N66158) -> (get({Target_N66158, '$class'})):contains(Target_N66158, get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "toXmlNode");
                false -> ok
            end,
            Node = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('EmailData', 'NAME'))),
            Size = (get({get({This, emailInfoVector}), '$class'})):size(get({This, emailInfoVector})),
            lists:foreach(fun(Index) ->
                Email = (get({get({This, emailInfoVector}), '$class'})):get(get({This, emailInfoVector}), Index),
                EmailNode = (get({Email, '$class'})):toXmlNode(Email, Document),
                case (EmailNode =/= undefined) of
                    true ->
                    (get({Node, '$class'})):appendChild(Node, EmailNode);
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            case (fun(Target_N66638) -> (get({Target_N66638, '$class'})):contains(Target_N66638, get({'LogConfigTypeFactory':getInstance(), 'PAYMENT'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'END'}), This, "toXmlNode()");
                false -> ok
            end,
            throw({'$return', Node})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66776) -> (get({Target_N66776, '$class'})):contains(Target_N66776, get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "toXmlNode()", E);
                false -> ok
            end,
            Error = "Error Processing Order.  Please contact us if error persists.<p/>",
            throw({'$return', 'BasicErrorNodeUtil':get(Document, Error)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

