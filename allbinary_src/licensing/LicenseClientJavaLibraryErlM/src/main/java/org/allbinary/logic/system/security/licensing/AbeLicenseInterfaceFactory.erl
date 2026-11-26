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
% package org.allbinary.logic.system.security.licensing
% import java.io.IOException
% import java.util.Calendar
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.client.AbeLicenseClient
% import org.allbinary.string.CommonStrings

-module('AbeLicenseInterfaceFactory').
-allbinary_package('org.allbinary.logic.system.security.licensing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'AbeLicenseInterfaceFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, time}, 0),
    erlang:put({This, check}, false),
    erlang:put({This, checkPeriod}, 36000000),
    erlang:put({This, abeLicenseInterface}, undefined),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AbeLicenseInterfaceFactory', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws LicensingException
getLicenseInstance(This, AbeClientInformation) ->
        try
        case (erlang:get({This, '$class'})):isTimeToGetKey(This) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):get(This, AbeClientInformation)});
            false ->
            throw({'$return', erlang:get({This, abeLicenseInterface})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws LicensingException
get(This, AbeClientInformation) ->
        try
        try
            (fun(Target_N66245) -> (erlang:get({Target_N66245, '$class'})):putF(Target_N66245, "Getting Keys", This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, abeLicenseInterface}, 'AbeNoLicense':getInstance()),
            LicenseClient = 'AbeLicenseClient':new(),
            erlang:put({This, abeLicenseInterface}, (erlang:get({LicenseClient, '$class'})):get(LicenseClient, AbeClientInformation)),
            case (erlang:get({This, abeLicenseInterface}) =/= undefined) of
                true ->
                (fun(Target_N66454) -> (erlang:get({Target_N66454, '$class'})):putF(Target_N66454, allbinary_java:string_concat(["Default Key: ", (fun(Target_N66482) -> (erlang:get({Target_N66482, '$class'})):getKey(Target_N66482, erlang:get({'AbeClientInformationData':getInstance(), 'KEY'})) end)(erlang:get({This, abeLicenseInterface}))]), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({This, abeLicenseInterface})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66595) -> (erlang:get({Target_N66595, '$class'})):put(Target_N66595, "Licensing IO Error", This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil})),
            erlang:error({'LicensingException', "License Server Connection Error"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isTimeToGetKey(This) ->
        try
        Calendar = 'JavaCalendar':getInstance(),
        CurrentTime = (erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar),
        case (((((erlang:get({This, abeLicenseInterface}) =:= undefined) orelse (erlang:get({This, abeLicenseInterface}) =:= 'AbeNoLicense':getInstance())) orelse (not (fun(Target_N67077) -> (erlang:get({Target_N67077, '$class'})):hasKey(Target_N67077) end)(erlang:get({This, abeLicenseInterface})))) orelse (erlang:get({This, '$class'})):isCheck(This)) orelse ((CurrentTime - erlang:get({This, checkPeriod})) > erlang:get({This, time}))) of
            true ->
            erlang:put({This, abeLicenseInterface}, undefined),
            erlang:put({This, time}, CurrentTime),
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setCheck(This, Check) when is_boolean(Check) ->
        erlang:put({This, check}, Check).

isCheck(This) ->
        erlang:get({This, check}).

