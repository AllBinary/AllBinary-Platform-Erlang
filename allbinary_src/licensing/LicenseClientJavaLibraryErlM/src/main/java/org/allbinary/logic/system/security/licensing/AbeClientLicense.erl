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
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('AbeClientLicense').
-allbinary_package('org.allbinary.logic.system.security.licensing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AbeLicenseInterface
-allbinary_implements(['AbeLicenseInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, hashtable, undefined),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, servers, undefined),
    allbinary_java:init_field(This, special, undefined),
    allbinary_java:init_field(This, licenseType, undefined),
    ok.


new(Hashtable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Hashtable),
    This.

'$init'(This, Hashtable) ->
    init_fields(This),
        erlang:put({This, hashtable}, (fun(Target_N65989) -> (erlang:get({Target_N65989, '$class'})):createHashtable(Target_N65989) end)('StdUtil':getInstance())),
        AbeClientInformationData = 'AbeClientInformationData':getInstance(),
        KeyValue = (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get({AbeClientInformationData, 'KEY'})),
        case (KeyValue =/= undefined) of
            true ->
            case allbinary_java:instance_of(KeyValue, 'String') of
                true ->
                (fun(Target_N66175) -> (erlang:get({Target_N66175, '$class'})):put(Target_N66175, erlang:get({AbeClientInformationData, 'KEY'}), KeyValue) end)(erlang:get({This, hashtable}));
                false -> ok
            end;
            false -> ok
        end,
        erlang:put({This, id}, (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get({AbeClientInformationData, 'LICENSEID'}))),
        Vector = (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get({AbeClientInformationData, 'LICENSESERVERS'})),
        erlang:put({This, servers}, 'BasicArrayListD':new()),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            (fun(Target_N66455) -> (erlang:get({Target_N66455, '$class'})):add(Target_N66455, (erlang:get({Vector, '$class'})):get(Vector, Index)) end)(erlang:get({This, servers}))
        end, lists:seq(0, Size - 1)),
        StringUtil = 'StringUtil':getInstance(),
        (erlang:get({This, '$class'})):setSpecial(This, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get({AbeClientInformationData, 'SPECIAL'})))),
        LicenseTypeString = (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get({AbeClientInformationData, 'LICENSE_TYPE'}))),
        erlang:put({This, licenseType}, (fun(Target_N66816) -> (erlang:get({Target_N66816, '$class'})):getInstance(Target_N66816, LicenseTypeString) end)('LicenseTypeFactory':getInstance())).

hasRequiredKeys(ResultHashtable) ->
        try
        AbeClientInformationData = 'AbeClientInformationData':getInstance(),
        case ((((erlang:get({ResultHashtable, '$class'})):containsKey(ResultHashtable, erlang:get({AbeClientInformationData, 'LICENSEID'})) andalso (erlang:get({ResultHashtable, '$class'})):containsKey(ResultHashtable, erlang:get({AbeClientInformationData, 'LICENSESERVERS'}))) andalso (erlang:get({ResultHashtable, '$class'})):containsKey(ResultHashtable, erlang:get({AbeClientInformationData, 'KEY'}))) andalso (erlang:get({ResultHashtable, '$class'})):containsKey(ResultHashtable, erlang:get({AbeClientInformationData, 'LICENSE_TYPE'}))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

hasKey(This) ->
        (erlang:get({This, '$class'})):isValid(This).

getKey(This, KeyName) when (is_list(KeyName) orelse KeyName =:= undefined) ->
        (fun(Target_N67273) -> (erlang:get({Target_N67273, '$class'})):get(Target_N67273, KeyName) end)(erlang:get({This, hashtable})).

getLicenseId(This) ->
        erlang:get({This, id}).

getServers(This) ->
        erlang:get({This, servers}).

isValid(This) ->
        try
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, (erlang:get({This, '$class'})):getKey(This, erlang:get({'AbeClientInformationData':getInstance(), 'KEY'})))) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        BREAK = "<br/>",
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "License Id: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getLicenseId(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, BREAK),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Is Valid: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isValid(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, BREAK),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Keys: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67930) -> (erlang:get({Target_N67930, '$class'})):toString(Target_N67930) end)(erlang:get({This, hashtable}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, BREAK),
        ServerVector = (erlang:get({This, '$class'})):getServers(This),
        Size = (erlang:get({ServerVector, '$class'})):size(ServerVector),
        lists:foreach(fun(Index) ->
            NextServerString = (erlang:get({ServerVector, '$class'})):get(ServerVector, Index),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Server: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, NextServerString),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, BREAK)
        end, lists:seq(0, Size - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

setSpecial(This, Special) when (is_list(Special) orelse Special =:= undefined) ->
        erlang:put({This, special}, Special).

getSpecial(This) ->
        erlang:get({This, special}).

getLicenseType(This) ->
        erlang:get({This, licenseType}).

