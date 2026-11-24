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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, 'VIEWALLORDERS'}, "View All"),
    put({This, 'VIEWORDERSINLASTHOUR'}, "Last Hour"),
    put({This, 'VIEWORDERSINLASTDAY'}, "Last Day"),
    put({This, 'VIEWORDERSINLASTWEEK'}, "Last Week"),
    put({This, 'VIEWORDERSINLAST30DAYS'}, "30 Days"),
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
    put({This, 'ON'}, "on"),
    put({This, 'MAXLEN'}, 15),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        put({This, request}, (fun(Target_N67288) -> (get({Target_N67288, '$class'})):getRequest(Target_N67288) end)((get({This, '$class'})):getPageContext(This))),
        (get({This, '$class'})):getFormData(This).

getFormData(This) ->
        put({This, dateType}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'DATETYPE')))),
        put({This, preprocessing}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSINGNAME')))),
        put({This, shipped}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDNAME')))),
        put({This, partiallyShipped}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPEDNAME')))),
        put({This, processing}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'PROCESSINGNAME')))),
        put({This, cancelled}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'CANCELLEDNAME')))),
        put({This, fromYear}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'FROMYEAR')))),
        put({This, fromMonth}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'FROMMONTH')))),
        put({This, fromDay}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'FROMDAY')))),
        put({This, fromHour}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'FROMHOUR')))),
        put({This, toYear}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'TOYEAR')))),
        put({This, toMonth}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'TOMONTH')))),
        put({This, toDay}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'TODAY')))),
        put({This, toHour}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('OrderHistoryData', 'TOHOUR')))),
        put({This, command}, (get({get({This, request}), '$class'})):getParameter(get({This, request}), get(allbinary_java:static_key('GLOBALS2', 'ADMINCOMMAND')))).

addDomNodeInterfaces(This) ->
        (get({This, '$class'})):addDomNodeInterface(This, This).

% throws Exception
view(This) ->
        try
        try
            (get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68392) -> (get({Target_N68392, '$class'})):contains(Target_N68392, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toXmlNode(This, Document) ->
        try
        try
            case (fun(Target_N68597) -> (get({Target_N68597, '$class'})):contains(Target_N68597, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (get({StringBuffer, '$class'})):append(StringBuffer, "Attempt to View orders in (fromDate="),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({This, fromDate})),
                (get({StringBuffer, '$class'})):append(StringBuffer, ",toDate="),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({This, toDate})),
                (get({StringBuffer, '$class'})):append(StringBuffer, ") and status"),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, "view");
                false -> ok
            end,
            Node = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('OrderData', 'ORDERS'))),
            case ((get({This, preprocessing}) =/= undefined) andalso ((get({get({This, preprocessing}), '$class'})):compareTo(get({This, preprocessing}), get({This, 'ON'})) =:= 0)) of
                true ->
                case (fun(Target_N69032) -> (get({Target_N69032, '$class'})):contains(Target_N69032, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Adding Preprocessing Orders", This, "toXmlNode");
                    false -> ok
                end,
                put({local, orderHistoryVector}, (fun(Target_N69139) -> (get({Target_N69139, '$class'})):getOrders(Target_N69139, get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSING')), get({This, fromDate}), get({This, toDate})) end)('OrderHistoryEntityFactory':getInstance())),
                put({local, size}, (get({get({local, orderHistoryVector}), '$class'})):size(get({local, orderHistoryVector}))),
                lists:foreach(fun(Index) ->
                    put({local, orderHistory}, (get({get({local, orderHistoryVector}), '$class'})):get(get({local, orderHistoryVector}), Index)),
                    (get({Node, '$class'})):appendChild(Node, (get({get({local, orderHistory}), '$class'})):toXmlNode(get({local, orderHistory}), Document))
                end, lists:seq(0, get({local, size}) - 1));
                false -> ok
            end,
            case ((get({This, shipped}) =/= undefined) andalso ((get({get({This, shipped}), '$class'})):compareTo(get({This, shipped}), get({This, 'ON'})) =:= 0)) of
                true ->
                case (fun(Target_N69534) -> (get({Target_N69534, '$class'})):contains(Target_N69534, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Adding Shipped Orders", This, "toXmlNode");
                    false -> ok
                end,
                put({local, orderHistoryVector}, (fun(Target_N69641) -> (get({Target_N69641, '$class'})):getOrders(Target_N69641, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED')), get({This, fromDate}), get({This, toDate})) end)('OrderHistoryEntityFactory':getInstance())),
                put({local, size}, (get({get({local, orderHistoryVector}), '$class'})):size(get({local, orderHistoryVector}))),
                lists:foreach(fun(Index) ->
                    put({local, orderHistory}, (get({get({local, orderHistoryVector}), '$class'})):get(get({local, orderHistoryVector}), Index)),
                    (get({Node, '$class'})):appendChild(Node, (get({get({local, orderHistory}), '$class'})):toXmlNode(get({local, orderHistory}), Document))
                end, lists:seq(0, get({local, size}) - 1));
                false -> ok
            end,
            case ((get({This, partiallyShipped}) =/= undefined) andalso ((get({get({This, partiallyShipped}), '$class'})):compareTo(get({This, partiallyShipped}), get({This, 'ON'})) =:= 0)) of
                true ->
                case (fun(Target_N70032) -> (get({Target_N70032, '$class'})):contains(Target_N70032, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Adding Partially Shipped Orders", This, "toDomNode");
                    false -> ok
                end,
                put({local, orderHistoryVector}, (fun(Target_N70139) -> (get({Target_N70139, '$class'})):getOrders(Target_N70139, get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPED')), get({This, fromDate}), get({This, toDate})) end)('OrderHistoryEntityFactory':getInstance())),
                put({local, size}, (get({get({local, orderHistoryVector}), '$class'})):size(get({local, orderHistoryVector}))),
                lists:foreach(fun(Index) ->
                    put({local, orderHistory}, (get({get({local, orderHistoryVector}), '$class'})):get(get({local, orderHistoryVector}), Index)),
                    (get({Node, '$class'})):appendChild(Node, (get({get({local, orderHistory}), '$class'})):toXmlNode(get({local, orderHistory}), Document))
                end, lists:seq(0, get({local, size}) - 1));
                false -> ok
            end,
            case ((get({This, processing}) =/= undefined) andalso ((get({get({This, processing}), '$class'})):compareTo(get({This, processing}), get({This, 'ON'})) =:= 0)) of
                true ->
                case (fun(Target_N70530) -> (get({Target_N70530, '$class'})):contains(Target_N70530, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Adding Processing Orders", This, "toXmlNode");
                    false -> ok
                end,
                put({local, orderHistoryVector}, (fun(Target_N70637) -> (get({Target_N70637, '$class'})):getOrders(Target_N70637, get(allbinary_java:static_key('OrderHistoryData', 'PROCESSING')), get({This, fromDate}), get({This, toDate})) end)('OrderHistoryEntityFactory':getInstance())),
                put({local, size}, (get({get({local, orderHistoryVector}), '$class'})):size(get({local, orderHistoryVector}))),
                lists:foreach(fun(Index) ->
                    put({local, orderHistory}, (get({get({local, orderHistoryVector}), '$class'})):get(get({local, orderHistoryVector}), Index)),
                    (get({Node, '$class'})):appendChild(Node, (get({get({local, orderHistory}), '$class'})):toXmlNode(get({local, orderHistory}), Document))
                end, lists:seq(0, get({local, size}) - 1));
                false -> ok
            end,
            case ((get({This, cancelled}) =/= undefined) andalso ((get({get({This, cancelled}), '$class'})):compareTo(get({This, cancelled}), get({This, 'ON'})) =:= 0)) of
                true ->
                case (fun(Target_N71028) -> (get({Target_N71028, '$class'})):contains(Target_N71028, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Adding Cancelled Orders", This, "view");
                    false -> ok
                end,
                put({local, orderHistoryVector}, (fun(Target_N71135) -> (get({Target_N71135, '$class'})):getOrders(Target_N71135, get(allbinary_java:static_key('OrderHistoryData', 'CANCELLED')), get({This, fromDate}), get({This, toDate})) end)('OrderHistoryEntityFactory':getInstance())),
                put({local, size}, (get({get({local, orderHistoryVector}), '$class'})):size(get({local, orderHistoryVector}))),
                lists:foreach(fun(Index) ->
                    put({local, orderHistory}, (get({get({local, orderHistoryVector}), '$class'})):get(get({local, orderHistoryVector}), Index)),
                    (get({Node, '$class'})):appendChild(Node, (get({get({local, orderHistory}), '$class'})):toXmlNode(get({local, orderHistory}), Document))
                end, lists:seq(0, get({local, size}) - 1));
                false -> ok
            end,
            (get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSINGNAME')), get(allbinary_java:static_key('OrderHistoryData', 'PREPROCESSING')))),
            (get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('OrderHistoryData', 'PROCESSINGNAME')), get(allbinary_java:static_key('OrderHistoryData', 'PROCESSING')))),
            (get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('OrderHistoryData', 'CANCELLEDNAME')), get(allbinary_java:static_key('OrderHistoryData', 'CANCELLED')))),
            (get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPEDNAME')), get(allbinary_java:static_key('OrderHistoryData', 'PARTIALLYSHIPPED')))),
            (get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('OrderHistoryData', 'SHIPPEDNAME')), get(allbinary_java:static_key('OrderHistoryData', 'SHIPPED')))),
            (get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('GLOBALS2', 'VIEWNAME')), get(allbinary_java:static_key('GLOBALS2', 'VIEW')))),
            throw({'$return', Node})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71968) -> (get({Target_N71968, '$class'})):contains(Target_N71968, get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValid(This) ->
        try
        try
            put({local, isValid}, true),
            case ((get({This, dateType}) =:= undefined) orelse ((((get({get({This, dateType}), '$class'})):compareTo(get({This, dateType}), get(allbinary_java:static_key('OrderHistoryData', 'TYPELONG'))) =/= 0) andalso ((get({get({This, dateType}), '$class'})):compareTo(get({This, dateType}), get(allbinary_java:static_key('OrderHistoryData', 'TYPECAESAR'))) =/= 0)))) of
                true ->
                put({local, isValid}, false);
                false -> ok
            end,
            case (get({This, dateType}) =/= undefined) of
                true ->
                case ((get({get({This, dateType}), '$class'})):compareTo(get({This, dateType}), get(allbinary_java:static_key('OrderHistoryData', 'TYPELONG'))) =:= 0) of
                    true ->
                    put({local, calendar}, 'JavaCalendar':getInstance()),
                    CurrentTime = (get({get({local, calendar}), '$class'})):getTimeInMillis(get({local, calendar})),
                    put({local, rangeDate}, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
                    case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get({This, 'VIEWORDERSINLASTHOUR'})) =:= 0) of
                        true ->
                        OneHour = ((60 * 60) * 1000),
                        put({local, rangeDate}, (get({OneHour, '$class'})):toString(OneHour));
                        false ->
                        case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get({This, 'VIEWORDERSINLASTDAY'})) =:= 0) of
                        true ->
                        OneDay = (((24 * 60) * 60) * 1000),
                        put({local, rangeDate}, (get({OneDay, '$class'})):toString(OneDay));
                        false ->
                        case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get({This, 'VIEWORDERSINLASTWEEK'})) =:= 0) of
                        true ->
                        OneWeek = ((((7 * 24) * 60) * 60) * 1000),
                        put({local, rangeDate}, (get({OneWeek, '$class'})):toString(OneWeek));
                        false ->
                        case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get({This, 'VIEWORDERSINLAST30DAYS'})) =:= 0) of
                        true ->
                        ThirtyDays = ((((30 * 24) * 60) * 60) * 1000),
                        put({local, rangeDate}, (get({ThirtyDays, '$class'})):toString(ThirtyDays));
                        false ->
                        case ((get({get({This, command}), '$class'})):compareTo(get({This, command}), get({This, 'VIEWALLORDERS'})) =:= 0) of
                        true ->
                        put({local, rangeDate}, (get({CurrentTime, '$class'})):toString(CurrentTime));
                        false -> ok
                    end
                    end
                    end
                    end
                    end,
                    RangeDateLong = (get({get({local, rangeDate}), '$class'})):longValue(get({local, rangeDate})),
                    put({This, fromDate}, (get({(CurrentTime - RangeDateLong), '$class'})):toString((CurrentTime - RangeDateLong))),
                    Time = allbinary_java:to_string((get({CurrentTime, '$class'})):toString(CurrentTime)),
                    put({This, toDate}, Time);
                    false ->
                    case ((get({get({This, dateType}), '$class'})):compareTo(get({This, dateType}), get(allbinary_java:static_key('OrderHistoryData', 'TYPECAESAR'))) =:= 0) of
                    true ->
                    put({local, calendar}, 'JavaCalendar':getInstance()),
                    (fun(Target_N72566) -> (get({Target_N72566, '$class'})):setCalendar(Target_N72566, get({local, calendar}), get({This, fromYear}), get({This, fromMonth}), get({This, fromDay}), get({This, fromHour})) end)('TimeUtil':getInstance()),
                    put({This, fromDate}, (fun(Target_N72664) -> (get({Target_N72664, '$class'})):toString(Target_N72664) end)((get({get({local, calendar}), '$class'})):getTimeInMillis(get({local, calendar})))),
                    (fun(Target_N72708) -> (get({Target_N72708, '$class'})):setCalendar(Target_N72708, get({local, calendar}), get({This, toYear}), get({This, toMonth}), get({This, toDay}), get({This, toHour})) end)('TimeUtil':getInstance()),
                    put({This, toDate}, (fun(Target_N72806) -> (get({Target_N72806, '$class'})):toString(Target_N72806) end)((get({get({local, calendar}), '$class'})):getTimeInMillis(get({local, calendar}))));
                    false -> ok
                end
                end,
                case ((fun(Target_N73983) -> (get({Target_N73983, '$class'})):isEmpty(Target_N73983, get({This, toDate})) end)('StringValidationUtil':getInstance()) orelse (string:length(get({This, toDate})) > get({This, 'MAXLEN'}))) of
                    true ->
                    put({local, isValid}, false);
                    false -> ok
                end,
                case ((fun(Target_N74105) -> (get({Target_N74105, '$class'})):isEmpty(Target_N74105, get({This, fromDate})) end)('StringValidationUtil':getInstance()) orelse (string:length(get({This, fromDate})) > get({This, 'MAXLEN'}))) of
                    true ->
                    put({local, isValid}, false);
                    false -> ok
                end;
                false -> ok
            end,
            case (fun(Target_N74226) -> (get({Target_N74226, '$class'})):contains(Target_N74226, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (get({StringBuffer, '$class'})):append(StringBuffer, "Attempt to View orders in (fromDate="),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({This, fromDate})),
                (get({StringBuffer, '$class'})):append(StringBuffer, ",toDate="),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({This, toDate})),
                (get({StringBuffer, '$class'})):append(StringBuffer, ")"),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, get({get({This, commonStrings}), 'IS_VALID'}));
                false -> ok
            end,
            throw({'$return', get({local, isValid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N74564) -> (get({Target_N74564, '$class'})):contains(Target_N74564, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Exception in validation", This, get({get({This, commonStrings}), 'IS_VALID'}), E);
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
            case ((get({This, dateType}) =:= undefined) orelse ((((get({get({This, dateType}), '$class'})):compareTo(get({This, dateType}), get(allbinary_java:static_key('OrderHistoryData', 'TYPELONG'))) =/= 0) andalso ((get({get({This, dateType}), '$class'})):compareTo(get({This, dateType}), get(allbinary_java:static_key('OrderHistoryData', 'TYPECAESAR'))) =/= 0)))) of
                true ->
                (get({Result, '$class'})):append(Result, "DATETYPE not recognized");
                false -> ok
            end,
            case ((fun(Target_N75068) -> (get({Target_N75068, '$class'})):isEmpty(Target_N75068, get({This, toDate})) end)('StringValidationUtil':getInstance()) orelse (string:length(get({This, toDate})) > get({This, 'MAXLEN'}))) of
                true ->
                (get({Result, '$class'})):append(Result, "Invalid To Date");
                false -> ok
            end,
            case ((fun(Target_N75184) -> (get({Target_N75184, '$class'})):isEmpty(Target_N75184, get({This, fromDate})) end)('StringValidationUtil':getInstance()) orelse (string:length(get({This, fromDate})) > get({This, 'MAXLEN'}))) of
                true ->
                (get({Result, '$class'})):append(Result, "Invalid From Date");
                false -> ok
            end,
            throw({'$return', (get({Result, '$class'})):toString(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N75332) -> (get({Target_N75332, '$class'})):contains(Target_N75332, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation error info", This, "validationInfo()", E);
                false -> ok
            end,
            throw({'$return', "Error Getting Validation Info"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getTransformInfoInterface(This) ->
        'HttpStoreComponentView':getTransformInfoInterface(This).

