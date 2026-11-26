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
% package views.admin.orderhistory
% import java.util.Calendar
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.user.commerce.inventory.order.OrderData
% import org.allbinary.business.user.commerce.inventory.order.OrderHistory
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.time.TimeUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('DateRangeOrderHistoryView').
-allbinary_package('views.admin.orderhistory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
% implements DomNodeInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['ValidationComponentInterface', 'DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'VIEWALLORDERS'}, "View All"),
    erlang:put({This, 'VIEWORDERSINLASTHOUR'}, "Last Hour"),
    erlang:put({This, 'VIEWORDERSINLASTDAY'}, "Last Day"),
    erlang:put({This, 'VIEWORDERSINLASTWEEK'}, "Last Week"),
    erlang:put({This, 'VIEWORDERSINLAST30DAYS'}, "30 Days"),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, shipped, undefined),
    allbinary_java:init_field(This, partiallyShipped, undefined),
    allbinary_java:init_field(This, processing, undefined),
    allbinary_java:init_field(This, preprocessing, undefined),
    allbinary_java:init_field(This, cancelled, undefined),
    allbinary_java:init_field(This, dateType, undefined),
    allbinary_java:init_field(This, toDate, undefined),
    allbinary_java:init_field(This, fromDate, undefined),
    allbinary_java:init_field(This, fromYear, undefined),
    allbinary_java:init_field(This, fromMonth, undefined),
    allbinary_java:init_field(This, fromDay, undefined),
    allbinary_java:init_field(This, fromHour, undefined),
    allbinary_java:init_field(This, toYear, undefined),
    allbinary_java:init_field(This, toMonth, undefined),
    allbinary_java:init_field(This, toDay, undefined),
    allbinary_java:init_field(This, toHour, undefined),
    allbinary_java:init_field(This, command, undefined),
    erlang:put({This, 'ON'}, "on"),
    erlang:put({This, 'MAXLEN'}, 15),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        erlang:put({This, request}, (fun(Target_N67288) -> (erlang:get({Target_N67288, '$class'})):getRequest(Target_N67288) end)((erlang:get({This, '$class'})):getPageContext(This))),
        (erlang:get({This, '$class'})):getFormData(This).

getFormData(This) ->
        erlang:put({This, dateType}, (fun(Target_N67404) -> (erlang:get({Target_N67404, '$class'})):getParameter(Target_N67404, erlang:get(allbinary_java:static_key('OrderHistoryData', 'DATETYPE'))) end)(erlang:get({This, request}))),
        erlang:put({This, preprocessing}, (fun(Target_N67462) -> (erlang:get({Target_N67462, '$class'})):getParameter(Target_N67462, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSINGNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, shipped}, (fun(Target_N67520) -> (erlang:get({Target_N67520, '$class'})):getParameter(Target_N67520, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, partiallyShipped}, (fun(Target_N67578) -> (erlang:get({Target_N67578, '$class'})):getParameter(Target_N67578, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPEDNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, processing}, (fun(Target_N67636) -> (erlang:get({Target_N67636, '$class'})):getParameter(Target_N67636, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PROCESSINGNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, cancelled}, (fun(Target_N67694) -> (erlang:get({Target_N67694, '$class'})):getParameter(Target_N67694, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELLEDNAME'))) end)(erlang:get({This, request}))),
        erlang:put({This, fromYear}, (fun(Target_N67752) -> (erlang:get({Target_N67752, '$class'})):getParameter(Target_N67752, erlang:get(allbinary_java:static_key('OrderHistoryData', 'FROMYEAR'))) end)(erlang:get({This, request}))),
        erlang:put({This, fromMonth}, (fun(Target_N67810) -> (erlang:get({Target_N67810, '$class'})):getParameter(Target_N67810, erlang:get(allbinary_java:static_key('OrderHistoryData', 'FROMMONTH'))) end)(erlang:get({This, request}))),
        erlang:put({This, fromDay}, (fun(Target_N67868) -> (erlang:get({Target_N67868, '$class'})):getParameter(Target_N67868, erlang:get(allbinary_java:static_key('OrderHistoryData', 'FROMDAY'))) end)(erlang:get({This, request}))),
        erlang:put({This, fromHour}, (fun(Target_N67926) -> (erlang:get({Target_N67926, '$class'})):getParameter(Target_N67926, erlang:get(allbinary_java:static_key('OrderHistoryData', 'FROMHOUR'))) end)(erlang:get({This, request}))),
        erlang:put({This, toYear}, (fun(Target_N67984) -> (erlang:get({Target_N67984, '$class'})):getParameter(Target_N67984, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TOYEAR'))) end)(erlang:get({This, request}))),
        erlang:put({This, toMonth}, (fun(Target_N68042) -> (erlang:get({Target_N68042, '$class'})):getParameter(Target_N68042, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TOMONTH'))) end)(erlang:get({This, request}))),
        erlang:put({This, toDay}, (fun(Target_N68100) -> (erlang:get({Target_N68100, '$class'})):getParameter(Target_N68100, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TODAY'))) end)(erlang:get({This, request}))),
        erlang:put({This, toHour}, (fun(Target_N68158) -> (erlang:get({Target_N68158, '$class'})):getParameter(Target_N68158, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TOHOUR'))) end)(erlang:get({This, request}))),
        erlang:put({This, command}, (fun(Target_N68216) -> (erlang:get({Target_N68216, '$class'})):getParameter(Target_N68216, erlang:get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND'))) end)(erlang:get({This, request}))).

addDomNodeInterfaces(This) ->
        (erlang:get({This, '$class'})):addDomNodeInterface(This, This).

% throws Exception
view(This) ->
        try
        try
            (erlang:get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68392) -> (erlang:get({Target_N68392, '$class'})):contains(Target_N68392, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68451) -> (erlang:get({Target_N68451, '$class'})):put(Target_N68451, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toXmlNode(This, Document) ->
        try
        try
            case (fun(Target_N68597) -> (erlang:get({Target_N68597, '$class'})):contains(Target_N68597, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Attempt to View orders in (fromDate="),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, fromDate})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ",toDate="),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, toDate})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ") and status"),
                (fun(Target_N68844) -> (erlang:get({Target_N68844, '$class'})):putF(Target_N68844, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "view") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('OrderData', 'ORDERS'))),
            case ((erlang:get({This, preprocessing}) =/= undefined) andalso ((fun(Target_N68985) -> (erlang:get({Target_N68985, '$class'})):compareTo(Target_N68985, erlang:get({This, 'ON'})) end)(erlang:get({This, preprocessing})) =:= 0)) of
                true ->
                case (fun(Target_N69032) -> (erlang:get({Target_N69032, '$class'})):contains(Target_N69032, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N69091) -> (erlang:get({Target_N69091, '$class'})):putF(Target_N69091, "Adding Preprocessing Orders", This, "toXmlNode") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N68578', orderHistoryVector}, (fun(Target_N69139) -> (erlang:get({Target_N69139, '$class'})):getOrders(Target_N69139, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSING')), erlang:get({This, fromDate}), erlang:get({This, toDate})) end)('OrderHistoryEntityFactory':getInstance())),
                erlang:put({local, ?MODULE, 'N68578', size}, (fun(Target_N69232) -> (erlang:get({Target_N69232, '$class'})):size(Target_N69232) end)(erlang:get({local, ?MODULE, 'N68578', orderHistoryVector}))),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N68578', orderHistory}, (fun(Target_N69282) -> (erlang:get({Target_N69282, '$class'})):get(Target_N69282, Index) end)(erlang:get({local, ?MODULE, 'N68578', orderHistoryVector}))),
                    (erlang:get({Node, '$class'})):appendChild(Node, (fun(Target_N69354) -> (erlang:get({Target_N69354, '$class'})):toXmlNode(Target_N69354, Document) end)(erlang:get({local, ?MODULE, 'N68578', orderHistory})))
                end, lists:seq(0, erlang:get({local, ?MODULE, 'N68578', size}) - 1));
                false -> ok
            end,
            case ((erlang:get({This, shipped}) =/= undefined) andalso ((fun(Target_N69487) -> (erlang:get({Target_N69487, '$class'})):compareTo(Target_N69487, erlang:get({This, 'ON'})) end)(erlang:get({This, shipped})) =:= 0)) of
                true ->
                case (fun(Target_N69534) -> (erlang:get({Target_N69534, '$class'})):contains(Target_N69534, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N69593) -> (erlang:get({Target_N69593, '$class'})):putF(Target_N69593, "Adding Shipped Orders", This, "toXmlNode") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N68578', orderHistoryVector}, (fun(Target_N69641) -> (erlang:get({Target_N69641, '$class'})):getOrders(Target_N69641, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED')), erlang:get({This, fromDate}), erlang:get({This, toDate})) end)('OrderHistoryEntityFactory':getInstance())),
                erlang:put({local, ?MODULE, 'N68578', size}, (fun(Target_N69734) -> (erlang:get({Target_N69734, '$class'})):size(Target_N69734) end)(erlang:get({local, ?MODULE, 'N68578', orderHistoryVector}))),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N68578', orderHistory}, (fun(Target_N69784) -> (erlang:get({Target_N69784, '$class'})):get(Target_N69784, Index) end)(erlang:get({local, ?MODULE, 'N68578', orderHistoryVector}))),
                    (erlang:get({Node, '$class'})):appendChild(Node, (fun(Target_N69856) -> (erlang:get({Target_N69856, '$class'})):toXmlNode(Target_N69856, Document) end)(erlang:get({local, ?MODULE, 'N68578', orderHistory})))
                end, lists:seq(0, erlang:get({local, ?MODULE, 'N68578', size}) - 1));
                false -> ok
            end,
            case ((erlang:get({This, partiallyShipped}) =/= undefined) andalso ((fun(Target_N69985) -> (erlang:get({Target_N69985, '$class'})):compareTo(Target_N69985, erlang:get({This, 'ON'})) end)(erlang:get({This, partiallyShipped})) =:= 0)) of
                true ->
                case (fun(Target_N70032) -> (erlang:get({Target_N70032, '$class'})):contains(Target_N70032, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70091) -> (erlang:get({Target_N70091, '$class'})):putF(Target_N70091, "Adding Partially Shipped Orders", This, "toDomNode") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N68578', orderHistoryVector}, (fun(Target_N70139) -> (erlang:get({Target_N70139, '$class'})):getOrders(Target_N70139, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPED')), erlang:get({This, fromDate}), erlang:get({This, toDate})) end)('OrderHistoryEntityFactory':getInstance())),
                erlang:put({local, ?MODULE, 'N68578', size}, (fun(Target_N70232) -> (erlang:get({Target_N70232, '$class'})):size(Target_N70232) end)(erlang:get({local, ?MODULE, 'N68578', orderHistoryVector}))),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N68578', orderHistory}, (fun(Target_N70282) -> (erlang:get({Target_N70282, '$class'})):get(Target_N70282, Index) end)(erlang:get({local, ?MODULE, 'N68578', orderHistoryVector}))),
                    (erlang:get({Node, '$class'})):appendChild(Node, (fun(Target_N70354) -> (erlang:get({Target_N70354, '$class'})):toXmlNode(Target_N70354, Document) end)(erlang:get({local, ?MODULE, 'N68578', orderHistory})))
                end, lists:seq(0, erlang:get({local, ?MODULE, 'N68578', size}) - 1));
                false -> ok
            end,
            case ((erlang:get({This, processing}) =/= undefined) andalso ((fun(Target_N70483) -> (erlang:get({Target_N70483, '$class'})):compareTo(Target_N70483, erlang:get({This, 'ON'})) end)(erlang:get({This, processing})) =:= 0)) of
                true ->
                case (fun(Target_N70530) -> (erlang:get({Target_N70530, '$class'})):contains(Target_N70530, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70589) -> (erlang:get({Target_N70589, '$class'})):putF(Target_N70589, "Adding Processing Orders", This, "toXmlNode") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N68578', orderHistoryVector}, (fun(Target_N70637) -> (erlang:get({Target_N70637, '$class'})):getOrders(Target_N70637, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PROCESSING')), erlang:get({This, fromDate}), erlang:get({This, toDate})) end)('OrderHistoryEntityFactory':getInstance())),
                erlang:put({local, ?MODULE, 'N68578', size}, (fun(Target_N70730) -> (erlang:get({Target_N70730, '$class'})):size(Target_N70730) end)(erlang:get({local, ?MODULE, 'N68578', orderHistoryVector}))),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N68578', orderHistory}, (fun(Target_N70780) -> (erlang:get({Target_N70780, '$class'})):get(Target_N70780, Index) end)(erlang:get({local, ?MODULE, 'N68578', orderHistoryVector}))),
                    (erlang:get({Node, '$class'})):appendChild(Node, (fun(Target_N70852) -> (erlang:get({Target_N70852, '$class'})):toXmlNode(Target_N70852, Document) end)(erlang:get({local, ?MODULE, 'N68578', orderHistory})))
                end, lists:seq(0, erlang:get({local, ?MODULE, 'N68578', size}) - 1));
                false -> ok
            end,
            case ((erlang:get({This, cancelled}) =/= undefined) andalso ((fun(Target_N70981) -> (erlang:get({Target_N70981, '$class'})):compareTo(Target_N70981, erlang:get({This, 'ON'})) end)(erlang:get({This, cancelled})) =:= 0)) of
                true ->
                case (fun(Target_N71028) -> (erlang:get({Target_N71028, '$class'})):contains(Target_N71028, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N71087) -> (erlang:get({Target_N71087, '$class'})):putF(Target_N71087, "Adding Cancelled Orders", This, "view") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N68578', orderHistoryVector}, (fun(Target_N71135) -> (erlang:get({Target_N71135, '$class'})):getOrders(Target_N71135, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELLED')), erlang:get({This, fromDate}), erlang:get({This, toDate})) end)('OrderHistoryEntityFactory':getInstance())),
                erlang:put({local, ?MODULE, 'N68578', size}, (fun(Target_N71228) -> (erlang:get({Target_N71228, '$class'})):size(Target_N71228) end)(erlang:get({local, ?MODULE, 'N68578', orderHistoryVector}))),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N68578', orderHistory}, (fun(Target_N71278) -> (erlang:get({Target_N71278, '$class'})):get(Target_N71278, Index) end)(erlang:get({local, ?MODULE, 'N68578', orderHistoryVector}))),
                    (erlang:get({Node, '$class'})):appendChild(Node, (fun(Target_N71350) -> (erlang:get({Target_N71350, '$class'})):toXmlNode(Target_N71350, Document) end)(erlang:get({local, ?MODULE, 'N68578', orderHistory})))
                end, lists:seq(0, erlang:get({local, ?MODULE, 'N68578', size}) - 1));
                false -> ok
            end,
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSINGNAME')), erlang:get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSING')))),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PROCESSINGNAME')), erlang:get(allbinary_java:static_key('OrderHistoryData', 'PROCESSING')))),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELLEDNAME')), erlang:get(allbinary_java:static_key('OrderHistoryData', 'CANCELLED')))),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPEDNAME')), erlang:get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPED')))),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDNAME')), erlang:get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED')))),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('GLOBALS2', 'VIEWNAME')), erlang:get(allbinary_java:static_key('GLOBALS2', 'VIEW')))),
            throw({'$return', Node})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71968) -> (erlang:get({Target_N71968, '$class'})):contains(Target_N71968, erlang:get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72027) -> (erlang:get({Target_N72027, '$class'})):put(Target_N72027, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N72158', isValid}, true),
            case ((erlang:get({This, dateType}) =:= undefined) orelse ((((fun(Target_N72254) -> (erlang:get({Target_N72254, '$class'})):compareTo(Target_N72254, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TYPELONG'))) end)(erlang:get({This, dateType})) =/= 0) andalso ((fun(Target_N72301) -> (erlang:get({Target_N72301, '$class'})):compareTo(Target_N72301, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TYPECAESAR'))) end)(erlang:get({This, dateType})) =/= 0)))) of
                true ->
                erlang:put({local, ?MODULE, 'N72158', isValid}, false);
                false -> ok
            end,
            case (erlang:get({This, dateType}) =/= undefined) of
                true ->
                case ((fun(Target_N72422) -> (erlang:get({Target_N72422, '$class'})):compareTo(Target_N72422, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TYPELONG'))) end)(erlang:get({This, dateType})) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72158', calendar}, 'JavaCalendar':getInstance()),
                    CurrentTime = (fun(Target_N72909) -> (erlang:get({Target_N72909, '$class'})):getTimeInMillis(Target_N72909) end)(erlang:get({local, ?MODULE, 'N72158', calendar})),
                    erlang:put({local, ?MODULE, 'N72158', rangeDate}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                    case ((fun(Target_N72999) -> (erlang:get({Target_N72999, '$class'})):compareTo(Target_N72999, erlang:get({This, 'VIEWORDERSINLASTHOUR'})) end)(erlang:get({This, command})) =:= 0) of
                        true ->
                        OneHour = ((60 * 60) * 1000),
                        erlang:put({local, ?MODULE, 'N72158', rangeDate}, (erlang:get({OneHour, '$class'})):toString(OneHour));
                        false ->
                        case ((fun(Target_N73044) -> (erlang:get({Target_N73044, '$class'})):compareTo(Target_N73044, erlang:get({This, 'VIEWORDERSINLASTDAY'})) end)(erlang:get({This, command})) =:= 0) of
                        true ->
                        OneDay = (((24 * 60) * 60) * 1000),
                        erlang:put({local, ?MODULE, 'N72158', rangeDate}, (erlang:get({OneDay, '$class'})):toString(OneDay));
                        false ->
                        case ((fun(Target_N73089) -> (erlang:get({Target_N73089, '$class'})):compareTo(Target_N73089, erlang:get({This, 'VIEWORDERSINLASTWEEK'})) end)(erlang:get({This, command})) =:= 0) of
                        true ->
                        OneWeek = ((((7 * 24) * 60) * 60) * 1000),
                        erlang:put({local, ?MODULE, 'N72158', rangeDate}, (erlang:get({OneWeek, '$class'})):toString(OneWeek));
                        false ->
                        case ((fun(Target_N73134) -> (erlang:get({Target_N73134, '$class'})):compareTo(Target_N73134, erlang:get({This, 'VIEWORDERSINLAST30DAYS'})) end)(erlang:get({This, command})) =:= 0) of
                        true ->
                        ThirtyDays = ((((30 * 24) * 60) * 60) * 1000),
                        erlang:put({local, ?MODULE, 'N72158', rangeDate}, (erlang:get({ThirtyDays, '$class'})):toString(ThirtyDays));
                        false ->
                        case ((fun(Target_N73179) -> (erlang:get({Target_N73179, '$class'})):compareTo(Target_N73179, erlang:get({This, 'VIEWALLORDERS'})) end)(erlang:get({This, command})) =:= 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N72158', rangeDate}, (erlang:get({CurrentTime, '$class'})):toString(CurrentTime));
                        false -> ok
                    end
                    end
                    end
                    end
                    end,
                    RangeDateLong = (fun(Target_N73765) -> (erlang:get({Target_N73765, '$class'})):longValue(Target_N73765) end)(erlang:get({local, ?MODULE, 'N72158', rangeDate})),
                    erlang:put({This, fromDate}, (erlang:get({(CurrentTime - RangeDateLong), '$class'})):toString((CurrentTime - RangeDateLong))),
                    Time = allbinary_java:to_string((erlang:get({CurrentTime, '$class'})):toString(CurrentTime)),
                    erlang:put({This, toDate}, Time);
                    false ->
                    case ((fun(Target_N72472) -> (erlang:get({Target_N72472, '$class'})):compareTo(Target_N72472, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TYPECAESAR'))) end)(erlang:get({This, dateType})) =:= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72158', calendar}, 'JavaCalendar':getInstance()),
                    (fun(Target_N72566) -> (erlang:get({Target_N72566, '$class'})):setCalendar(Target_N72566, erlang:get({local, ?MODULE, 'N72158', calendar}), erlang:get({This, fromYear}), erlang:get({This, fromMonth}), erlang:get({This, fromDay}), erlang:get({This, fromHour})) end)('TimeUtil':getInstance()),
                    erlang:put({This, fromDate}, (fun(Target_N72664) -> (erlang:get({Target_N72664, '$class'})):toString(Target_N72664) end)((fun(Target_N72684) -> (erlang:get({Target_N72684, '$class'})):getTimeInMillis(Target_N72684) end)(erlang:get({local, ?MODULE, 'N72158', calendar})))),
                    (fun(Target_N72708) -> (erlang:get({Target_N72708, '$class'})):setCalendar(Target_N72708, erlang:get({local, ?MODULE, 'N72158', calendar}), erlang:get({This, toYear}), erlang:get({This, toMonth}), erlang:get({This, toDay}), erlang:get({This, toHour})) end)('TimeUtil':getInstance()),
                    erlang:put({This, toDate}, (fun(Target_N72806) -> (erlang:get({Target_N72806, '$class'})):toString(Target_N72806) end)((fun(Target_N72826) -> (erlang:get({Target_N72826, '$class'})):getTimeInMillis(Target_N72826) end)(erlang:get({local, ?MODULE, 'N72158', calendar}))));
                    false -> ok
                end
                end,
                case ((fun(Target_N73983) -> (erlang:get({Target_N73983, '$class'})):isEmpty(Target_N73983, erlang:get({This, toDate})) end)('StringValidationUtil':getInstance()) orelse (string:length(erlang:get({This, toDate})) > erlang:get({This, 'MAXLEN'}))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72158', isValid}, false);
                    false -> ok
                end,
                case ((fun(Target_N74105) -> (erlang:get({Target_N74105, '$class'})):isEmpty(Target_N74105, erlang:get({This, fromDate})) end)('StringValidationUtil':getInstance()) orelse (string:length(erlang:get({This, fromDate})) > erlang:get({This, 'MAXLEN'}))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N72158', isValid}, false);
                    false -> ok
                end;
                false -> ok
            end,
            case (fun(Target_N74226) -> (erlang:get({Target_N74226, '$class'})):contains(Target_N74226, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Attempt to View orders in (fromDate="),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, fromDate})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ",toDate="),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, toDate})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ")"),
                (fun(Target_N74473) -> (erlang:get({Target_N74473, '$class'})):putF(Target_N74473, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N72158', isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N74564) -> (erlang:get({Target_N74564, '$class'})):contains(Target_N74564, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N74623) -> (erlang:get({Target_N74623, '$class'})):put(Target_N74623, "Exception in validation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
validationInfo(This) ->
        try
        try
            Result = 'StringMaker':new(),
            case ((erlang:get({This, dateType}) =:= undefined) orelse ((((fun(Target_N74933) -> (erlang:get({Target_N74933, '$class'})):compareTo(Target_N74933, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TYPELONG'))) end)(erlang:get({This, dateType})) =/= 0) andalso ((fun(Target_N74980) -> (erlang:get({Target_N74980, '$class'})):compareTo(Target_N74980, erlang:get(allbinary_java:static_key('OrderHistoryData', 'TYPECAESAR'))) end)(erlang:get({This, dateType})) =/= 0)))) of
                true ->
                (erlang:get({Result, '$class'})):append(Result, "DATETYPE not recognized");
                false -> ok
            end,
            case ((fun(Target_N75068) -> (erlang:get({Target_N75068, '$class'})):isEmpty(Target_N75068, erlang:get({This, toDate})) end)('StringValidationUtil':getInstance()) orelse (string:length(erlang:get({This, toDate})) > erlang:get({This, 'MAXLEN'}))) of
                true ->
                (erlang:get({Result, '$class'})):append(Result, "Invalid To Date");
                false -> ok
            end,
            case ((fun(Target_N75184) -> (erlang:get({Target_N75184, '$class'})):isEmpty(Target_N75184, erlang:get({This, fromDate})) end)('StringValidationUtil':getInstance()) orelse (string:length(erlang:get({This, fromDate})) > erlang:get({This, 'MAXLEN'}))) of
                true ->
                (erlang:get({Result, '$class'})):append(Result, "Invalid From Date");
                false -> ok
            end,
            throw({'$return', (erlang:get({Result, '$class'})):toString(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N75332) -> (erlang:get({Target_N75332, '$class'})):contains(Target_N75332, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N75391) -> (erlang:get({Target_N75391, '$class'})):put(Target_N75391, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Getting Validation Info"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getTransformInfoInterface(This) ->
        'HttpStoreComponentView':getTransformInfoInterface(This).

