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
% package org.allbinary.logic.communication.http.request
% import java.util.Enumeration
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps

-module('AbeHttpRequestInfo').
-allbinary_package('org.allbinary.logic.communication.http.request').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, 'NAME'}, "AbeHttpRequestInfo"),
    erlang:put({This, abeHttpRequestInfoData}, 'AbeHttpRequestInfoData':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    allbinary_java:init_field(This, httpUserAgent, undefined),
    allbinary_java:init_field(This, remoteAddress, undefined),
    allbinary_java:init_field(This, remoteHost, undefined),
    allbinary_java:init_field(This, remoteHostByAddr, undefined),
    allbinary_java:init_field(This, remotePort, undefined),
    allbinary_java:init_field(This, requestedFilePath, undefined),
    ok.


new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({This, httpUserAgent}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'HTTP_USER_AGENT'})))),
        erlang:put({This, remoteAddress}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REMOTE_ADDRESS'})))),
        erlang:put({This, remoteHost}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REMOTE_HOST'})))),
        erlang:put({This, remoteHostByAddr}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REMOTE_HOST_BY_ADDRESS'})))),
        erlang:put({This, remotePort}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REMOTE_PORT'})))),
        erlang:put({This, requestedFilePath}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REQUEST_FILE_PATH'}))))
% unreachable Java constructor overload with the same guards as an earlier clause
.


toHashMap(This) ->
        HashMap = (fun(Target_N67383) -> (erlang:get({Target_N67383, '$class'})):createHashMap(Target_N67383) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'HTTP_USER_AGENT'}), erlang:get({This, httpUserAgent})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REMOTE_ADDRESS'}), erlang:get({This, remoteAddress})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REMOTE_HOST'}), erlang:get({This, remoteHost})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REMOTE_HOST_BY_ADDRESS'}), erlang:get({This, remoteHostByAddr})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REMOTE_PORT'}), erlang:get({This, remotePort})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REQUEST_FILE_PATH'}), erlang:get({This, requestedFilePath})),
        HashMap.

toVector(This) ->
        Vector = 'BasicArrayListD':new(),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, httpUserAgent})),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, remoteAddress})),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, remoteHost})),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, remoteHostByAddr})),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, remotePort})),
        (erlang:get({Vector, '$class'})):add(Vector, erlang:get({This, requestedFilePath})),
        Vector.

toString(This) ->
        (fun(Target_N68053) -> (erlang:get({Target_N68053, '$class'})):toString(Target_N68053) end)((fun(Target_N68060) -> (erlang:get({Target_N68060, '$class'})):append(Target_N68060, erlang:get({This, requestedFilePath})) end)((fun(Target_N68067) -> (erlang:get({Target_N68067, '$class'})):append(Target_N68067, erlang:get({erlang:get({This, commonSeps}), 'COLON_SEP'})) end)((fun(Target_N68074) -> (erlang:get({Target_N68074, '$class'})):append(Target_N68074, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REQUEST_FILE_PATH'})) end)((fun(Target_N68081) -> (erlang:get({Target_N68081, '$class'})):append(Target_N68081, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})) end)((fun(Target_N68088) -> (erlang:get({Target_N68088, '$class'})):append(Target_N68088, erlang:get({This, remotePort})) end)((fun(Target_N68095) -> (erlang:get({Target_N68095, '$class'})):append(Target_N68095, erlang:get({erlang:get({This, commonSeps}), 'COLON_SEP'})) end)((fun(Target_N68102) -> (erlang:get({Target_N68102, '$class'})):append(Target_N68102, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REMOTE_PORT'})) end)((fun(Target_N68109) -> (erlang:get({Target_N68109, '$class'})):append(Target_N68109, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})) end)((fun(Target_N68116) -> (erlang:get({Target_N68116, '$class'})):append(Target_N68116, erlang:get({This, remoteHostByAddr})) end)((fun(Target_N68123) -> (erlang:get({Target_N68123, '$class'})):append(Target_N68123, erlang:get({erlang:get({This, commonSeps}), 'COLON_SEP'})) end)((fun(Target_N68130) -> (erlang:get({Target_N68130, '$class'})):append(Target_N68130, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REMOTE_HOST_BY_ADDRESS'})) end)((fun(Target_N68137) -> (erlang:get({Target_N68137, '$class'})):append(Target_N68137, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})) end)((fun(Target_N68144) -> (erlang:get({Target_N68144, '$class'})):append(Target_N68144, erlang:get({This, remoteHost})) end)((fun(Target_N68151) -> (erlang:get({Target_N68151, '$class'})):append(Target_N68151, erlang:get({erlang:get({This, commonSeps}), 'COLON_SEP'})) end)((fun(Target_N68158) -> (erlang:get({Target_N68158, '$class'})):append(Target_N68158, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REMOTE_HOST'})) end)((fun(Target_N68165) -> (erlang:get({Target_N68165, '$class'})):append(Target_N68165, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})) end)((fun(Target_N68172) -> (erlang:get({Target_N68172, '$class'})):append(Target_N68172, erlang:get({This, remoteAddress})) end)((fun(Target_N68179) -> (erlang:get({Target_N68179, '$class'})):append(Target_N68179, erlang:get({erlang:get({This, commonSeps}), 'COLON_SEP'})) end)((fun(Target_N68186) -> (erlang:get({Target_N68186, '$class'})):append(Target_N68186, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'REMOTE_ADDRESS'})) end)((fun(Target_N68193) -> (erlang:get({Target_N68193, '$class'})):append(Target_N68193, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})) end)((fun(Target_N68200) -> (erlang:get({Target_N68200, '$class'})):append(Target_N68200, erlang:get({This, httpUserAgent})) end)((fun(Target_N68207) -> (erlang:get({Target_N68207, '$class'})):append(Target_N68207, erlang:get({erlang:get({This, commonSeps}), 'COLON_SEP'})) end)((fun(Target_N68214) -> (erlang:get({Target_N68214, '$class'})):append(Target_N68214, erlang:get({erlang:get({This, abeHttpRequestInfoData}), 'HTTP_USER_AGENT'})) end)((fun(Target_N68221) -> (erlang:get({Target_N68221, '$class'})):append(Target_N68221, erlang:get({erlang:get({This, commonSeps}), 'COLON_SEP'})) end)((fun(Target_N68228) -> (erlang:get({Target_N68228, '$class'})):append(Target_N68228, erlang:get({This, 'NAME'})) end)('StringMaker':new())))))))))))))))))))))))))).

