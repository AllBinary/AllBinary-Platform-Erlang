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
% package org.allbinary.logic.visual.dhtml.style.color
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonPhoneStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('ColorsView').
-allbinary_package('org.allbinary.logic.visual.dhtml.style.color').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    erlang:put({This, commonPhoneStrings}, 'CommonPhoneStrings':getInstance()),
    erlang:put({This, 'HEXRADIX'}, 16),
    erlang:put({This, 'MAX'}, 255),
    erlang:put({This, delta}, 20),
    ok.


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
getColorNode(This, Document, RedIndex, GreenIndex, BlueIndex) when is_integer(RedIndex), is_integer(GreenIndex), is_integer(BlueIndex) ->
        HexColorStringBuffer = 'StringMaker':new(),
        case (RedIndex < erlang:get({This, 'HEXRADIX'})) of
            true ->
            (erlang:get({HexColorStringBuffer, '$class'})):append(HexColorStringBuffer, erlang:get({erlang:get({This, commonPhoneStrings}), 'ZERO'}));
            false -> ok
        end,
        (erlang:get({HexColorStringBuffer, '$class'})):append(HexColorStringBuffer, 'Integer':toString(RedIndex, erlang:get({This, 'HEXRADIX'}))),
        case (GreenIndex < erlang:get({This, 'HEXRADIX'})) of
            true ->
            (erlang:get({HexColorStringBuffer, '$class'})):append(HexColorStringBuffer, erlang:get({erlang:get({This, commonPhoneStrings}), 'ZERO'}));
            false -> ok
        end,
        (erlang:get({HexColorStringBuffer, '$class'})):append(HexColorStringBuffer, 'Integer':toString(GreenIndex, erlang:get({This, 'HEXRADIX'}))),
        case (BlueIndex < erlang:get({This, 'HEXRADIX'})) of
            true ->
            (erlang:get({HexColorStringBuffer, '$class'})):append(HexColorStringBuffer, erlang:get({erlang:get({This, commonPhoneStrings}), 'ZERO'}));
            false -> ok
        end,
        (erlang:get({HexColorStringBuffer, '$class'})):append(HexColorStringBuffer, 'Integer':toString(BlueIndex, erlang:get({This, 'HEXRADIX'}))),
        ColorNode = 'ModDomHelper':createNameValueNodes(Document, erlang:get({'ColorData':getInstance(), 'NAME'}), (erlang:get({HexColorStringBuffer, '$class'})):toString(HexColorStringBuffer)),
        ColorNode.

% throws Exception
toXmlNode(This, Document) ->
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get({'ColorsData':getInstance(), 'NAME'}), "RGB Colors In Hex"),
        BlackNode = 'ModDomHelper':createNameValueNodes(Document, erlang:get({'ColorData':getInstance(), 'NAME'}), "000000"),
        (erlang:get({Node, '$class'})):appendChild(Node, BlackNode),
        lists:foreach(fun(Index) ->
            HexColorStringBuffer = 'StringMaker':new(),
            case (Index < erlang:get({This, 'HEXRADIX'})) of
                true ->
                (erlang:get({HexColorStringBuffer, '$class'})):append(HexColorStringBuffer, erlang:get({erlang:get({This, commonPhoneStrings}), 'ZERO'}));
                false -> ok
            end,
            (erlang:get({HexColorStringBuffer, '$class'})):append(HexColorStringBuffer, 'Integer':toString(Index, erlang:get({This, 'HEXRADIX'}))),
            case (Index < erlang:get({This, 'HEXRADIX'})) of
                true ->
                (erlang:get({HexColorStringBuffer, '$class'})):append(HexColorStringBuffer, erlang:get({erlang:get({This, commonPhoneStrings}), 'ZERO'}));
                false -> ok
            end,
            (erlang:get({HexColorStringBuffer, '$class'})):append(HexColorStringBuffer, 'Integer':toString(Index, erlang:get({This, 'HEXRADIX'}))),
            case (Index < erlang:get({This, 'HEXRADIX'})) of
                true ->
                (erlang:get({HexColorStringBuffer, '$class'})):append(HexColorStringBuffer, erlang:get({erlang:get({This, commonPhoneStrings}), 'ZERO'}));
                false -> ok
            end,
            (erlang:get({HexColorStringBuffer, '$class'})):append(HexColorStringBuffer, 'Integer':toString(Index, erlang:get({This, 'HEXRADIX'}))),
            ColorNode = 'ModDomHelper':createNameValueNodes(Document, erlang:get({'ColorData':getInstance(), 'NAME'}), (erlang:get({HexColorStringBuffer, '$class'})):toString(HexColorStringBuffer)),
            (erlang:get({Node, '$class'})):appendChild(Node, ColorNode)
        end, lists:seq(0, erlang:get({This, 'MAX'}) - 1, erlang:get({This, delta}))),
        WhiteNode = 'ModDomHelper':createNameValueNodes(Document, erlang:get({'ColorData':getInstance(), 'NAME'}), "FFFFFF"),
        (erlang:get({Node, '$class'})):appendChild(Node, WhiteNode),
        lists:foreach(fun(BlueIndex) ->
            lists:foreach(fun(GreenIndex) ->
                lists:foreach(fun(RedIndex) ->
                    (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({This, '$class'})):getColorNode(This, Document, RedIndex, GreenIndex, BlueIndex))
                end, lists:seq(0, (erlang:get({This, 'MAX'}) div 2) - 1, erlang:get({This, delta})))
            end, lists:seq(0, (erlang:get({This, 'MAX'}) div 2) - 1, erlang:get({This, delta})))
        end, lists:seq((erlang:get({This, 'MAX'}) div 2), erlang:get({This, 'MAX'}) - 1, erlang:get({This, delta}))),
        lists:foreach(fun(RedIndex) ->
            lists:foreach(fun(GreenIndex) ->
                lists:foreach(fun(BlueIndex) ->
                    (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({This, '$class'})):getColorNode(This, Document, RedIndex, GreenIndex, BlueIndex))
                end, lists:seq(0, (erlang:get({This, 'MAX'}) div 2) - 1, erlang:get({This, delta})))
            end, lists:seq(0, (erlang:get({This, 'MAX'}) div 2) - 1, erlang:get({This, delta})))
        end, lists:seq((erlang:get({This, 'MAX'}) div 2), erlang:get({This, 'MAX'}) - 1, erlang:get({This, delta}))),
        lists:foreach(fun(GreenIndex) ->
            lists:foreach(fun(RedIndex) ->
                lists:foreach(fun(BlueIndex) ->
                    (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({This, '$class'})):getColorNode(This, Document, RedIndex, GreenIndex, BlueIndex))
                end, lists:seq(0, (erlang:get({This, 'MAX'}) div 2) - 1, erlang:get({This, delta})))
            end, lists:seq(0, (erlang:get({This, 'MAX'}) div 2) - 1, erlang:get({This, delta})))
        end, lists:seq((erlang:get({This, 'MAX'}) div 2), erlang:get({This, 'MAX'}) - 1, erlang:get({This, delta}))),
        lists:foreach(fun(GreenIndex) ->
            lists:foreach(fun(RedIndex) ->
                lists:foreach(fun(BlueIndex) ->
                    (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({This, '$class'})):getColorNode(This, Document, RedIndex, GreenIndex, BlueIndex))
                end, lists:seq(0, erlang:get({This, 'MAX'}) - 1, (2 * erlang:get({This, delta}))))
            end, lists:seq(0, erlang:get({This, 'MAX'}) - 1, (2 * erlang:get({This, delta}))))
        end, lists:seq(0, erlang:get({This, 'MAX'}) - 1, (2 * erlang:get({This, delta})))),
        Node.

