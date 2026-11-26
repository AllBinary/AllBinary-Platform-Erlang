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
% package org.allbinary.business.user.commerce.money.payment.gateway
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.commerce.money.payment.PaymentData
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.control.crypt.SuperCrypt
% import org.allbinary.logic.string.StringUtil

-module('PaymentGateway').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PaymentGatewayInterface
-allbinary_implements(['PaymentGatewayInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, storeName, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, enable, undefined),
    allbinary_java:init_field(This, paymentMethod, undefined),
    allbinary_java:init_field(This, mode, undefined),
    allbinary_java:init_field(This, testProtocol, undefined),
    allbinary_java:init_field(This, testServer, undefined),
    allbinary_java:init_field(This, testPort, undefined),
    allbinary_java:init_field(This, testPath, undefined),
    allbinary_java:init_field(This, serverProtocol, undefined),
    allbinary_java:init_field(This, server, undefined),
    allbinary_java:init_field(This, serverPort, undefined),
    allbinary_java:init_field(This, serverPath, undefined),
    allbinary_java:init_field(This, timeout, undefined),
    allbinary_java:init_field(This, userName, undefined),
    allbinary_java:init_field(This, password, undefined),
    allbinary_java:init_field(This, proxyProtocol, undefined),
    allbinary_java:init_field(This, proxyServer, undefined),
    allbinary_java:init_field(This, proxyPort, undefined),
    allbinary_java:init_field(This, proxyPath, undefined),
    allbinary_java:init_field(This, proxyUserName, undefined),
    allbinary_java:init_field(This, proxyPassword, undefined),
    allbinary_java:init_field(This, proxyTimeout, undefined),
    allbinary_java:init_field(This, special1, undefined),
    allbinary_java:init_field(This, special2, undefined),
    allbinary_java:init_field(This, special3, undefined),
    allbinary_java:init_field(This, special4, undefined),
    allbinary_java:init_field(This, special5, undefined),
    allbinary_java:init_field(This, special6, undefined),
    allbinary_java:init_field(This, special7, undefined),
    allbinary_java:init_field(This, special8, undefined),
    allbinary_java:init_field(This, special9, undefined),
    allbinary_java:init_field(This, lastModified, undefined),
    allbinary_java:init_field(This, timeEntered, undefined),
    ok.


new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        (erlang:get({This, '$class'})):getFormData(This, HashMap).

getFormData(This, HashMap) ->
        StringUtil = 'StringUtil':getInstance(),
        Empty = erlang:get({StringUtil, 'EMPTY_STRING'}),
        erlang:put({This, storeName}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N67150) -> (erlang:get({Target_N67150, '$class'})):toString(Target_N67150) end)(erlang:get({'StoreFrontData':getInstance(), 'NAME'})))),
        erlang:put({This, name}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N67237) -> (erlang:get({Target_N67237, '$class'})):toString(Target_N67237) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME'))))),
        erlang:put({This, enable}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N67333) -> (erlang:get({Target_N67333, '$class'})):toString(Target_N67333) end)(erlang:get({'EntryData':getInstance(), 'ENABLE'}))))),
        erlang:put({This, paymentMethod}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N67439) -> (erlang:get({Target_N67439, '$class'})):toString(Target_N67439) end)(erlang:get(allbinary_java:static_key('PaymentData', 'METHOD')))))),
        erlang:put({This, mode}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N67533) -> (erlang:get({Target_N67533, '$class'})):toString(Target_N67533) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'MODE')))))),
        erlang:put({This, testProtocol}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N67627) -> (erlang:get({Target_N67627, '$class'})):toString(Target_N67627) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TESTPROTOCOL')))))),
        erlang:put({This, testServer}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N67721) -> (erlang:get({Target_N67721, '$class'})):toString(Target_N67721) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TESTSERVER')))))),
        erlang:put({This, testPort}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N67815) -> (erlang:get({Target_N67815, '$class'})):toString(Target_N67815) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TESTPORT')))))),
        erlang:put({This, testPath}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N67892) -> (erlang:get({Target_N67892, '$class'})):toString(Target_N67892) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TESTPATH'))))),
        case (erlang:get({This, testPath}) =:= undefined) of
            true ->
            erlang:put({This, testPath}, Empty);
            false -> ok
        end,
        erlang:put({This, serverProtocol}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N68018) -> (erlang:get({Target_N68018, '$class'})):toString(Target_N68018) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SERVERPROTOCOL'))))),
        case (erlang:get({This, serverProtocol}) =:= undefined) of
            true ->
            erlang:put({This, serverProtocol}, Empty);
            false -> ok
        end,
        erlang:put({This, server}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N68144) -> (erlang:get({Target_N68144, '$class'})):toString(Target_N68144) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SERVER'))))),
        case (erlang:get({This, server}) =:= undefined) of
            true ->
            erlang:put({This, server}, Empty);
            false -> ok
        end,
        erlang:put({This, serverPort}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N68270) -> (erlang:get({Target_N68270, '$class'})):toString(Target_N68270) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SERVERPORT'))))),
        case (erlang:get({This, serverPort}) =:= undefined) of
            true ->
            erlang:put({This, serverPort}, Empty);
            false -> ok
        end,
        erlang:put({This, serverPath}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N68396) -> (erlang:get({Target_N68396, '$class'})):toString(Target_N68396) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SERVERPATH'))))),
        case (erlang:get({This, serverPath}) =:= undefined) of
            true ->
            erlang:put({This, serverPath}, Empty);
            false -> ok
        end,
        erlang:put({This, userName}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N68522) -> (erlang:get({Target_N68522, '$class'})):toString(Target_N68522) end)(erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))))),
        case (erlang:get({This, userName}) =:= undefined) of
            true ->
            erlang:put({This, userName}, Empty);
            false -> ok
        end,
        erlang:put({This, password}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N68648) -> (erlang:get({Target_N68648, '$class'})):toString(Target_N68648) end)(erlang:get(allbinary_java:static_key('UserData', 'PASSWORD'))))),
        case (erlang:get({This, password}) =:= undefined) of
            true ->
            erlang:put({This, password}, Empty);
            false -> ok
        end,
        erlang:put({This, timeout}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N68774) -> (erlang:get({Target_N68774, '$class'})):toString(Target_N68774) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TIMEOUT'))))),
        case (erlang:get({This, timeout}) =:= undefined) of
            true ->
            erlang:put({This, timeout}, Empty);
            false -> ok
        end,
        erlang:put({This, proxyProtocol}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N68900) -> (erlang:get({Target_N68900, '$class'})):toString(Target_N68900) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYPROTOCOL'))))),
        case (erlang:get({This, proxyProtocol}) =:= undefined) of
            true ->
            erlang:put({This, proxyProtocol}, Empty);
            false -> ok
        end,
        erlang:put({This, proxyServer}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N69026) -> (erlang:get({Target_N69026, '$class'})):toString(Target_N69026) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYSERVER'))))),
        case (erlang:get({This, proxyServer}) =:= undefined) of
            true ->
            erlang:put({This, proxyServer}, Empty);
            false -> ok
        end,
        erlang:put({This, proxyPort}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N69152) -> (erlang:get({Target_N69152, '$class'})):toString(Target_N69152) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYPORT'))))),
        case (erlang:get({This, proxyPort}) =:= undefined) of
            true ->
            erlang:put({This, proxyPort}, Empty);
            false -> ok
        end,
        erlang:put({This, proxyPath}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N69278) -> (erlang:get({Target_N69278, '$class'})):toString(Target_N69278) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYPATH'))))),
        case (erlang:get({This, proxyPath}) =:= undefined) of
            true ->
            erlang:put({This, proxyPath}, Empty);
            false -> ok
        end,
        erlang:put({This, proxyUserName}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N69404) -> (erlang:get({Target_N69404, '$class'})):toString(Target_N69404) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYUSERNAME'))))),
        case (erlang:get({This, proxyUserName}) =:= undefined) of
            true ->
            erlang:put({This, proxyUserName}, Empty);
            false -> ok
        end,
        erlang:put({This, proxyPassword}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N69530) -> (erlang:get({Target_N69530, '$class'})):toString(Target_N69530) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYPASSWORD'))))),
        case (erlang:get({This, proxyPassword}) =:= undefined) of
            true ->
            erlang:put({This, proxyPassword}, Empty);
            false -> ok
        end,
        erlang:put({This, proxyTimeout}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N69656) -> (erlang:get({Target_N69656, '$class'})):toString(Target_N69656) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYTIMEOUT'))))),
        case (erlang:get({This, proxyTimeout}) =:= undefined) of
            true ->
            erlang:put({This, proxyTimeout}, Empty);
            false -> ok
        end,
        erlang:put({This, special1}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N69782) -> (erlang:get({Target_N69782, '$class'})):toString(Target_N69782) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL1'))))),
        case (erlang:get({This, special1}) =:= undefined) of
            true ->
            erlang:put({This, special1}, Empty);
            false -> ok
        end,
        erlang:put({This, special2}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N69908) -> (erlang:get({Target_N69908, '$class'})):toString(Target_N69908) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL2'))))),
        case (erlang:get({This, special2}) =:= undefined) of
            true ->
            erlang:put({This, special2}, Empty);
            false -> ok
        end,
        erlang:put({This, special3}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N70034) -> (erlang:get({Target_N70034, '$class'})):toString(Target_N70034) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL3'))))),
        case (erlang:get({This, special3}) =:= undefined) of
            true ->
            erlang:put({This, special3}, Empty);
            false -> ok
        end,
        erlang:put({This, special4}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N70160) -> (erlang:get({Target_N70160, '$class'})):toString(Target_N70160) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL4'))))),
        case (erlang:get({This, special4}) =:= undefined) of
            true ->
            erlang:put({This, special4}, Empty);
            false -> ok
        end,
        erlang:put({This, special5}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N70286) -> (erlang:get({Target_N70286, '$class'})):toString(Target_N70286) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL5'))))),
        case (erlang:get({This, special5}) =:= undefined) of
            true ->
            erlang:put({This, special5}, Empty);
            false -> ok
        end,
        erlang:put({This, special6}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N70412) -> (erlang:get({Target_N70412, '$class'})):toString(Target_N70412) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL6'))))),
        case (erlang:get({This, special6}) =:= undefined) of
            true ->
            erlang:put({This, special6}, Empty);
            false -> ok
        end,
        erlang:put({This, special7}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N70538) -> (erlang:get({Target_N70538, '$class'})):toString(Target_N70538) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL7'))))),
        case (erlang:get({This, special7}) =:= undefined) of
            true ->
            erlang:put({This, special7}, Empty);
            false -> ok
        end,
        erlang:put({This, special8}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N70664) -> (erlang:get({Target_N70664, '$class'})):toString(Target_N70664) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL8'))))),
        case (erlang:get({This, special8}) =:= undefined) of
            true ->
            erlang:put({This, special8}, Empty);
            false -> ok
        end,
        erlang:put({This, special9}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N70790) -> (erlang:get({Target_N70790, '$class'})):toString(Target_N70790) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL9'))))),
        case (erlang:get({This, special9}) =:= undefined) of
            true ->
            erlang:put({This, special9}, Empty);
            false -> ok
        end,
        erlang:put({This, lastModified}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N70916) -> (erlang:get({Target_N70916, '$class'})):toString(Target_N70916) end)(erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})))),
        case (erlang:get({This, lastModified}) =:= undefined) of
            true ->
            erlang:put({This, lastModified}, Empty);
            false -> ok
        end,
        erlang:put({This, timeEntered}, (erlang:get({HashMap, '$class'})):get(HashMap, (fun(Target_N71050) -> (erlang:get({Target_N71050, '$class'})):toString(Target_N71050) end)(erlang:get({'EntryData':getInstance(), 'TIMECREATED'})))),
        case (erlang:get({This, timeEntered}) =:= undefined) of
            true ->
            erlang:put({This, timeEntered}, Empty);
            false -> ok
        end.

getStoreName(This) ->
        erlang:get({This, storeName}).

getName(This) ->
        erlang:get({This, name}).

getEnable(This) ->
        erlang:get({This, enable}).

getPaymentMethod(This) ->
        erlang:get({This, paymentMethod}).

getMode(This) ->
        erlang:get({This, mode}).

getTestProtocol(This) ->
        erlang:get({This, testProtocol}).

getTestServer(This) ->
        erlang:get({This, testServer}).

getTestPort(This) ->
        erlang:get({This, testPort}).

getTestPath(This) ->
        erlang:get({This, testPath}).

getServerProtocol(This) ->
        erlang:get({This, serverProtocol}).

getServer(This) ->
        erlang:get({This, server}).

getServerPort(This) ->
        erlang:get({This, serverPort}).

getServerPath(This) ->
        erlang:get({This, serverPath}).

getUserName(This) ->
        erlang:get({This, userName}).

getPassword(This) ->
        erlang:get({This, password}).

getProxyProtocol(This) ->
        erlang:get({This, proxyProtocol}).

getProxyServer(This) ->
        erlang:get({This, proxyServer}).

getProxyPath(This) ->
        erlang:get({This, proxyPath}).

getProxyPort(This) ->
        erlang:get({This, proxyPort}).

getProxyUserName(This) ->
        erlang:get({This, proxyUserName}).

getProxyPassword(This) ->
        erlang:get({This, proxyPassword}).

getTimeout(This) ->
        erlang:get({This, timeout}).

getProxyTimeout(This) ->
        erlang:get({This, proxyTimeout}).

getSpecial1(This) ->
        erlang:get({This, special1}).

getSpecial2(This) ->
        erlang:get({This, special2}).

getSpecial3(This) ->
        erlang:get({This, special3}).

getSpecial4(This) ->
        erlang:get({This, special4}).

getSpecial5(This) ->
        erlang:get({This, special5}).

getSpecial6(This) ->
        erlang:get({This, special6}).

getSpecial7(This) ->
        erlang:get({This, special7}).

getSpecial8(This) ->
        erlang:get({This, special8}).

getSpecial9(This) ->
        erlang:get({This, special9}).

getLastModified(This) ->
        erlang:get({This, lastModified}).

getTimeEntered(This) ->
        erlang:get({This, timeEntered}).

setEnable(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, enable}, Value).

setStoreName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, storeName}, Value).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, name}, Value).

setPaymentMethod(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, paymentMethod}, Value).

setMode(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, mode}, Value).

setTestProtocol(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, testProtocol}, Value).

setTestServer(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, testServer}, Value).

setTestPort(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, testPort}, Value).

setTestPath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, testPath}, Value).

setServerProtocol(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, serverProtocol}, Value).

setServer(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, server}, Value).

setServerPort(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, serverPort}, Value).

setServerPath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, serverPath}, Value).

setTimeout(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, timeout}, Value).

setUserName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, userName}, Value).

setPassword(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, password}, Value).

setProxyProtocol(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, proxyProtocol}, Value).

setProxyServer(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, proxyServer}, Value).

setProxyPort(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, proxyPort}, Value).

setProxyPath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, proxyPath}, Value).

setProxyUserName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, proxyUserName}, Value).

setProxyPassword(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, proxyPassword}, Value).

setProxyTimeout(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, proxyTimeout}, Value).

setSpecial1(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, special1}, Value).

setSpecial2(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, special2}, Value).

setSpecial3(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, special3}, Value).

setSpecial4(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, special4}, Value).

setSpecial5(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, special5}, Value).

setSpecial6(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, special6}, Value).

setSpecial7(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, special7}, Value).

setSpecial8(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, special8}, Value).

setSpecial9(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, special9}, Value).

setLastModified(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, lastModified}, Value).

setTimeEntered(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, timeEntered}, Value).

% throws Exception
toHashMap(This) ->
        (erlang:get({This, '$class'})):toHashMap(This, true).

% throws Exception
toHashMap(This, IsEncrypted) when is_boolean(IsEncrypted) ->
        PaymentGatewayHashMap = (fun(Target_N75285) -> (erlang:get({Target_N75285, '$class'})):createHashMap(Target_N75285) end)('StdUtil':getInstance()),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, erlang:get({'EntryData':getInstance(), 'ENABLE'}), erlang:get({This, enable})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N75403) -> (erlang:get({Target_N75403, '$class'})):toString(Target_N75403) end)(erlang:get({'StoreFrontData':getInstance(), 'NAME'})), erlang:get({This, storeName})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N75469) -> (erlang:get({Target_N75469, '$class'})):toString(Target_N75469) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'NAME'))), (erlang:get({This, '$class'})):getName(This)),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N75531) -> (erlang:get({Target_N75531, '$class'})):toString(Target_N75531) end)(erlang:get(allbinary_java:static_key('PaymentData', 'METHOD'))), erlang:get({This, paymentMethod})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N75589) -> (erlang:get({Target_N75589, '$class'})):toString(Target_N75589) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'MODE'))), erlang:get({This, mode})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N75647) -> (erlang:get({Target_N75647, '$class'})):toString(Target_N75647) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TESTPROTOCOL'))), erlang:get({This, testProtocol})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N75705) -> (erlang:get({Target_N75705, '$class'})):toString(Target_N75705) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TESTSERVER'))), erlang:get({This, testServer})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N75763) -> (erlang:get({Target_N75763, '$class'})):toString(Target_N75763) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TESTPORT'))), erlang:get({This, testPort})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N75821) -> (erlang:get({Target_N75821, '$class'})):toString(Target_N75821) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TESTPATH'))), erlang:get({This, testPath})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N75879) -> (erlang:get({Target_N75879, '$class'})):toString(Target_N75879) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SERVERPROTOCOL'))), erlang:get({This, serverProtocol})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N75937) -> (erlang:get({Target_N75937, '$class'})):toString(Target_N75937) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SERVER'))), erlang:get({This, server})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N75995) -> (erlang:get({Target_N75995, '$class'})):toString(Target_N75995) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SERVERPORT'))), erlang:get({This, serverPort})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76053) -> (erlang:get({Target_N76053, '$class'})):toString(Target_N76053) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SERVERPATH'))), erlang:get({This, serverPath})),
        case IsEncrypted of
            true ->
            erlang:put({local, ?MODULE, 'N75266', superCrypt}, 'SuperCrypt':new(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'CRYPTNUM')))),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76308) -> (erlang:get({Target_N76308, '$class'})):toString(Target_N76308) end)(erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))), (fun(Target_N76332) -> (erlang:get({Target_N76332, '$class'})):encrypt(Target_N76332, erlang:get({This, userName})) end)(erlang:get({local, ?MODULE, 'N75266', superCrypt}))),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76385) -> (erlang:get({Target_N76385, '$class'})):toString(Target_N76385) end)(erlang:get(allbinary_java:static_key('UserData', 'PASSWORD'))), (fun(Target_N76409) -> (erlang:get({Target_N76409, '$class'})):encrypt(Target_N76409, erlang:get({This, password})) end)(erlang:get({local, ?MODULE, 'N75266', superCrypt})));
            false ->
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76127) -> (erlang:get({Target_N76127, '$class'})):toString(Target_N76127) end)(erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))), erlang:get({This, userName})),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76185) -> (erlang:get({Target_N76185, '$class'})):toString(Target_N76185) end)(erlang:get(allbinary_java:static_key('UserData', 'PASSWORD'))), erlang:get({This, password}))
        end,
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76465) -> (erlang:get({Target_N76465, '$class'})):toString(Target_N76465) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'TIMEOUT'))), erlang:get({This, timeout})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76523) -> (erlang:get({Target_N76523, '$class'})):toString(Target_N76523) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYPROTOCOL'))), erlang:get({This, proxyProtocol})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76581) -> (erlang:get({Target_N76581, '$class'})):toString(Target_N76581) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYSERVER'))), erlang:get({This, proxyServer})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76639) -> (erlang:get({Target_N76639, '$class'})):toString(Target_N76639) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYPORT'))), erlang:get({This, proxyPort})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76697) -> (erlang:get({Target_N76697, '$class'})):toString(Target_N76697) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYPATH'))), erlang:get({This, proxyPath})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76755) -> (erlang:get({Target_N76755, '$class'})):toString(Target_N76755) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYUSERNAME'))), erlang:get({This, proxyUserName})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76813) -> (erlang:get({Target_N76813, '$class'})):toString(Target_N76813) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYPASSWORD'))), erlang:get({This, proxyPassword})),
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76871) -> (erlang:get({Target_N76871, '$class'})):toString(Target_N76871) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'PROXYTIMEOUT'))), erlang:get({This, proxyTimeout})),
        case IsEncrypted of
            true ->
            erlang:put({local, ?MODULE, 'N75266', superCrypt}, 'SuperCrypt':new(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'CRYPTNUM')))),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77532) -> (erlang:get({Target_N77532, '$class'})):toString(Target_N77532) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL1'))), (fun(Target_N77556) -> (erlang:get({Target_N77556, '$class'})):encrypt(Target_N77556, erlang:get({This, special1})) end)(erlang:get({local, ?MODULE, 'N75266', superCrypt}))),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77609) -> (erlang:get({Target_N77609, '$class'})):toString(Target_N77609) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL2'))), (fun(Target_N77633) -> (erlang:get({Target_N77633, '$class'})):encrypt(Target_N77633, erlang:get({This, special2})) end)(erlang:get({local, ?MODULE, 'N75266', superCrypt}))),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77686) -> (erlang:get({Target_N77686, '$class'})):toString(Target_N77686) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL3'))), (fun(Target_N77710) -> (erlang:get({Target_N77710, '$class'})):encrypt(Target_N77710, erlang:get({This, special3})) end)(erlang:get({local, ?MODULE, 'N75266', superCrypt}))),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77763) -> (erlang:get({Target_N77763, '$class'})):toString(Target_N77763) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL4'))), (fun(Target_N77787) -> (erlang:get({Target_N77787, '$class'})):encrypt(Target_N77787, erlang:get({This, special4})) end)(erlang:get({local, ?MODULE, 'N75266', superCrypt}))),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77840) -> (erlang:get({Target_N77840, '$class'})):toString(Target_N77840) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL5'))), (fun(Target_N77864) -> (erlang:get({Target_N77864, '$class'})):encrypt(Target_N77864, erlang:get({This, special5})) end)(erlang:get({local, ?MODULE, 'N75266', superCrypt}))),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77917) -> (erlang:get({Target_N77917, '$class'})):toString(Target_N77917) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL6'))), (fun(Target_N77941) -> (erlang:get({Target_N77941, '$class'})):encrypt(Target_N77941, erlang:get({This, special6})) end)(erlang:get({local, ?MODULE, 'N75266', superCrypt}))),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77994) -> (erlang:get({Target_N77994, '$class'})):toString(Target_N77994) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL7'))), (fun(Target_N78018) -> (erlang:get({Target_N78018, '$class'})):encrypt(Target_N78018, erlang:get({This, special7})) end)(erlang:get({local, ?MODULE, 'N75266', superCrypt}))),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N78071) -> (erlang:get({Target_N78071, '$class'})):toString(Target_N78071) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL8'))), (fun(Target_N78095) -> (erlang:get({Target_N78095, '$class'})):encrypt(Target_N78095, erlang:get({This, special8})) end)(erlang:get({local, ?MODULE, 'N75266', superCrypt})));
            false ->
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N76945) -> (erlang:get({Target_N76945, '$class'})):toString(Target_N76945) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL1'))), erlang:get({This, special1})),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77003) -> (erlang:get({Target_N77003, '$class'})):toString(Target_N77003) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL2'))), erlang:get({This, special2})),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77061) -> (erlang:get({Target_N77061, '$class'})):toString(Target_N77061) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL3'))), erlang:get({This, special3})),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77119) -> (erlang:get({Target_N77119, '$class'})):toString(Target_N77119) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL4'))), erlang:get({This, special4})),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77177) -> (erlang:get({Target_N77177, '$class'})):toString(Target_N77177) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL5'))), erlang:get({This, special5})),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77235) -> (erlang:get({Target_N77235, '$class'})):toString(Target_N77235) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL6'))), erlang:get({This, special6})),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77293) -> (erlang:get({Target_N77293, '$class'})):toString(Target_N77293) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL7'))), erlang:get({This, special7})),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77351) -> (erlang:get({Target_N77351, '$class'})):toString(Target_N77351) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL8'))), erlang:get({This, special8})),
            (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N77409) -> (erlang:get({Target_N77409, '$class'})):toString(Target_N77409) end)(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'SPECIAL9'))), erlang:get({This, special9}))
        end,
        (erlang:get({PaymentGatewayHashMap, '$class'})):put(PaymentGatewayHashMap, (fun(Target_N78151) -> (erlang:get({Target_N78151, '$class'})):toString(Target_N78151) end)(erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})), erlang:get({This, lastModified})),
        PaymentGatewayHashMap.

toVector(This) ->
        (erlang:get({This, '$class'})):toVector(This, true).

toVector(This, IsEncrypted) when is_boolean(IsEncrypted) ->
        UpdateVector = 'BasicArrayListD':new(),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, enable})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, storeName})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, (erlang:get({This, '$class'})):getName(This)),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, paymentMethod})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, mode})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, testProtocol})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, testServer})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, testPort})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, testPath})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, serverProtocol})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, server})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, serverPort})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, serverPath})),
        case IsEncrypted of
            true ->
            erlang:put({local, ?MODULE, 'N78314', superCrypt}, 'SuperCrypt':new(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'CRYPTNUM')))),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, (fun(Target_N78976) -> (erlang:get({Target_N78976, '$class'})):encrypt(Target_N78976, erlang:get({This, userName})) end)(erlang:get({local, ?MODULE, 'N78314', superCrypt}))),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, (fun(Target_N79029) -> (erlang:get({Target_N79029, '$class'})):encrypt(Target_N79029, erlang:get({This, password})) end)(erlang:get({local, ?MODULE, 'N78314', superCrypt})));
            false ->
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, userName})),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, password}))
        end,
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, timeout})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, proxyProtocol})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, proxyServer})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, proxyPort})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, proxyPath})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, proxyUserName})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, proxyPassword})),
        (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, proxyTimeout})),
        case IsEncrypted of
            true ->
            erlang:put({local, ?MODULE, 'N78314', superCrypt}, 'SuperCrypt':new(erlang:get(allbinary_java:static_key('PaymentGatewayData', 'CRYPTNUM')))),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, (fun(Target_N79744) -> (erlang:get({Target_N79744, '$class'})):encrypt(Target_N79744, erlang:get({This, special1})) end)(erlang:get({local, ?MODULE, 'N78314', superCrypt}))),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, (fun(Target_N79797) -> (erlang:get({Target_N79797, '$class'})):encrypt(Target_N79797, erlang:get({This, special2})) end)(erlang:get({local, ?MODULE, 'N78314', superCrypt}))),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, (fun(Target_N79850) -> (erlang:get({Target_N79850, '$class'})):encrypt(Target_N79850, erlang:get({This, special3})) end)(erlang:get({local, ?MODULE, 'N78314', superCrypt}))),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, (fun(Target_N79903) -> (erlang:get({Target_N79903, '$class'})):encrypt(Target_N79903, erlang:get({This, special4})) end)(erlang:get({local, ?MODULE, 'N78314', superCrypt}))),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, (fun(Target_N79956) -> (erlang:get({Target_N79956, '$class'})):encrypt(Target_N79956, erlang:get({This, special5})) end)(erlang:get({local, ?MODULE, 'N78314', superCrypt}))),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, (fun(Target_N80009) -> (erlang:get({Target_N80009, '$class'})):encrypt(Target_N80009, erlang:get({This, special6})) end)(erlang:get({local, ?MODULE, 'N78314', superCrypt}))),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, (fun(Target_N80062) -> (erlang:get({Target_N80062, '$class'})):encrypt(Target_N80062, erlang:get({This, special7})) end)(erlang:get({local, ?MODULE, 'N78314', superCrypt}))),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, (fun(Target_N80115) -> (erlang:get({Target_N80115, '$class'})):encrypt(Target_N80115, erlang:get({This, special8})) end)(erlang:get({local, ?MODULE, 'N78314', superCrypt}))),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, (fun(Target_N80168) -> (erlang:get({Target_N80168, '$class'})):encrypt(Target_N80168, erlang:get({This, special9})) end)(erlang:get({local, ?MODULE, 'N78314', superCrypt})));
            false ->
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, special1})),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, special2})),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, special3})),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, special4})),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, special5})),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, special6})),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, special7})),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, special8})),
            (erlang:get({UpdateVector, '$class'})):add(UpdateVector, erlang:get({This, special9}))
        end,
        UpdateVector.

% throws Exception
getKey(This) ->
        'PaymentGatewayPrimaryKey':new((erlang:get({This, '$class'})):getStoreName(This), (erlang:get({This, '$class'})):getName(This)).

