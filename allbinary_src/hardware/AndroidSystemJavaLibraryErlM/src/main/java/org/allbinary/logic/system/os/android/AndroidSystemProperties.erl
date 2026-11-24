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
% package org.allbinary.logic.system.os.android
% import android.content.Context
% import android.os.Build
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings

-module('AndroidSystemProperties').
-allbinary_package('org.allbinary.logic.system.os.android').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, 'SINGLETON'}, 'AndroidSystemProperties':new((fun(Target_N65762) -> (get({Target_N65762, '$class'})):getContext(Target_N65762) end)('ResourceUtil':getInstance()))),
    ok.

init_fields(This) ->
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


getInstance() ->
        get(allbinary_java:static_key('AndroidSystemProperties', 'SINGLETON')).

new(Context) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Context),
    This.

'$init'(This, Context) ->
    init_fields(This),
        ok.

getDeviceId(This) ->
        get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

getDeviceSoftwareVersion(This) ->
        get({get({This, commonStrings}), 'DISABLE'}).

getLine1Number(This) ->
        get({get({This, commonStrings}), 'DISABLE'}).

getNetworkCountryIso(This) ->
        get({get({This, commonStrings}), 'DISABLE'}).

getNetworkOperator(This) ->
        get({get({This, commonStrings}), 'DISABLE'}).

getNetworkOperatorName(This) ->
        get({get({This, commonStrings}), 'DISABLE'}).

getSimCountryIso(This) ->
        get({get({This, commonStrings}), 'DISABLE'}).

getSimOperator(This) ->
        get({get({This, commonStrings}), 'DISABLE'}).

getSimOperatorName(This) ->
        get({get({This, commonStrings}), 'DISABLE'}).

getSimSerialNumber(This) ->
        get({get({This, commonStrings}), 'DISABLE'}).

getSubscriberId(This) ->
        get({get({This, commonStrings}), 'DISABLE'}).

getVoiceMailAlphaTag(This) ->
        get({get({This, commonStrings}), 'DISABLE'}).

getVoiceMailNumber(This) ->
        get({get({This, commonStrings}), 'DISABLE'}).

getNetworkType(This) ->
        (-1).

getPhoneType(This) ->
        (-1).

getBoard(This) ->
        get(allbinary_java:static_key('Build', 'BOARD')).

getBrand(This) ->
        get(allbinary_java:static_key('Build', 'BRAND')).

getDevice(This) ->
        get(allbinary_java:static_key('Build', 'DEVICE')).

getFingerprint(This) ->
        get(allbinary_java:static_key('Build', 'FINGERPRINT')).

getHost(This) ->
        get(allbinary_java:static_key('Build', 'HOST')).

getId(This) ->
        get(allbinary_java:static_key('Build', 'ID')).

getModel(This) ->
        get(allbinary_java:static_key('Build', 'MODEL')).

getProduct(This) ->
        get(allbinary_java:static_key('Build', 'PRODUCT')).

getTags(This) ->
        get(allbinary_java:static_key('Build', 'TAGS')).

getTime(This) ->
        get(allbinary_java:static_key('Build', 'TIME')).

getType(This) ->
        get(allbinary_java:static_key('Build', 'TYPE')).

getUser(This) ->
        get(allbinary_java:static_key('Build', 'USER')).

