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
% import java.util.HashMap
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.tokens.Tokenizer
% import org.allbinary.logic.visual.dhtml.html.name.HtmlNameMathData
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('NameSpaceRequestParam').
-allbinary_package('org.allbinary.logic.communication.http.request').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, nameSpaceVector, undefined),
    allbinary_java:init_field(This, nameSpacePropertiesHashMap, undefined),
    allbinary_java:init_field(This, value, undefined),
    ok.


new(NameSpace, Value) when (is_list(NameSpace) orelse NameSpace =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, NameSpace, Value),
    This.

'$init'(This, NameSpace, Value) when (is_list(NameSpace) orelse NameSpace =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
    init_fields(This),
        put({This, nameSpaceVector}, 'BasicArrayListD':new()),
        put({This, nameSpacePropertiesHashMap}, (fun(Target_N66125) -> (get({Target_N66125, '$class'})):createHashMap(Target_N66125) end)('StdUtil':getInstance())),
        put({This, value}, Value),
        BeginIndex = allbinary_java:index_of(NameSpace, get(allbinary_java:static_key('NameSpaceRequestParamData', 'NAME'))),
        case (BeginIndex < 0) of
            true ->
            erlang:error({'Exception', "Not a NameSpaceRequest"});
            false -> ok
        end,
        Packages = string:slice(NameSpace, ((BeginIndex + (fun(Target_N66332) -> (get({Target_N66332, '$class'})):length(Target_N66332) end)(get(allbinary_java:static_key('NameSpaceRequestParamData', 'NAME')))) + (fun(Target_N66357) -> (get({Target_N66357, '$class'})):length(Target_N66357) end)(get(allbinary_java:static_key('NameSpaceRequestParamData', 'SEP'))))),
        SepTokenizer = 'Tokenizer':new(get(allbinary_java:static_key('NameSpaceRequestParamData', 'SEP'))),
        NameSpaceWithPropertiesVector = (get({SepTokenizer, '$class'})):getTokensFromString(SepTokenizer, Packages, 'BasicArrayListD':new()),
        case (fun(Target_N66527) -> (get({Target_N66527, '$class'})):contains(Target_N66527, get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["\nSep Tokens: ", (get({NameSpaceWithPropertiesVector, '$class'})):toString(NameSpaceWithPropertiesVector)]), This, "NameSpaceRequestParam()");
            false -> ok
        end,
        NameSpaceAndPropertiesTokenizer = 'Tokenizer':new(get(allbinary_java:static_key('NameSpaceRequestParamData', 'PROPERTIES'))),
        put({local, packageIndex}, 0),
        List = 'BasicArrayListD':new(),
        put({local, index}, 0),
        Size = (get({NameSpaceWithPropertiesVector, '$class'})):size(NameSpaceWithPropertiesVector),
        (fun Loop() -> case (get({local, index}) < Size) of true ->
            NameSpaceWithProperties = (get({NameSpaceWithPropertiesVector, '$class'})):get(NameSpaceWithPropertiesVector, allbinary_java:first(get({local, index}), put({local, index}, get({local, index}) + 1))),
            (get({List, '$class'})):clear(List),
            NameSpaceAndPropertiesVector = (get({NameSpaceAndPropertiesTokenizer, '$class'})):getTokensFromString(NameSpaceAndPropertiesTokenizer, NameSpaceWithProperties, List),
            case (fun(Target_N67009) -> (get({Target_N67009, '$class'})):contains(Target_N67009, get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["\nPackageName and PackageName Properties Tokens: ", (get({NameSpaceAndPropertiesVector, '$class'})):toString(NameSpaceAndPropertiesVector)]), This, "NameSpaceRequestParam()");
                false -> ok
            end,
            case ((get({NameSpaceAndPropertiesVector, '$class'})):size(NameSpaceAndPropertiesVector) > 0) of
                true ->
                PackageName = (get({NameSpaceAndPropertiesVector, '$class'})):get(NameSpaceAndPropertiesVector, 0),
                case (PackageName =:= undefined) of
                    true ->
                    erlang:error({'Exception', "Package Name Is Null"});
                    false -> ok
                end,
                (get({get({This, nameSpaceVector}), '$class'})):add(get({This, nameSpaceVector}), PackageName),
                case ((get({NameSpaceAndPropertiesVector, '$class'})):size(NameSpaceAndPropertiesVector) > 1) of
                    true ->
                    Properties = (get({NameSpaceAndPropertiesVector, '$class'})):get(NameSpaceAndPropertiesVector, 1),
                    PackagePropertiesHashMap = (get({This, '$class'})):generatePackagePropertiesHashMap(This, Properties),
                    (get({get({This, nameSpacePropertiesHashMap}), '$class'})):put(get({This, nameSpacePropertiesHashMap}), allbinary_java:to_string(get({local, packageIndex})), PackagePropertiesHashMap);
                    false -> ok
                end,
                put({local, packageIndex}, get({local, packageIndex}) + 1);
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        case (fun(Target_N67572) -> (get({Target_N67572, '$class'})):contains(Target_N67572, get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["NameSpace: ", (get({get({This, nameSpaceVector}), '$class'})):toString(get({This, nameSpaceVector}))]), This, "NameSpaceRequestParam()");
            false -> ok
        end.

getPackages(This) ->
        case (fun(Target_N67765) -> (get({Target_N67765, '$class'})):contains(Target_N67765, get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["NameSpace: ", (get({get({This, nameSpaceVector}), '$class'})):toString(get({This, nameSpaceVector}))]), This, "getPackages()");
            false -> ok
        end,
        get({This, nameSpaceVector}).

getPackageProperties(This, PackageIndex) when is_integer(PackageIndex) ->
        put({local, packagePropertiesHashMap}, (get({get({This, nameSpacePropertiesHashMap}), '$class'})):get(get({This, nameSpacePropertiesHashMap}), allbinary_java:to_string(PackageIndex))),
        case (get({local, packagePropertiesHashMap}) =:= undefined) of
            true ->
            put({local, packagePropertiesHashMap}, (fun(Target_N68057) -> (get({Target_N68057, '$class'})):createHashMap(Target_N68057) end)('StdUtil':getInstance()));
            false -> ok
        end,
        case (fun(Target_N68089) -> (get({Target_N68089, '$class'})):contains(Target_N68089, get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Package Properties: ", (get({get({local, packagePropertiesHashMap}), '$class'})):toString(get({local, packagePropertiesHashMap}))]), This, "getPackagesProperties()");
            false -> ok
        end,
        get({local, packagePropertiesHashMap}).

getValue(This) ->
        case (fun(Target_N68267) -> (get({Target_N68267, '$class'})):contains(Target_N68267, get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["\nValue: ", get({This, value})]), This, "getValue()");
            false -> ok
        end,
        get({This, value}).

% throws Exception
generatePackagePropertiesHashMap(This, Properties) when (is_list(Properties) orelse Properties =:= undefined) ->
        PropertiesTokenizer = 'Tokenizer':new(get(allbinary_java:static_key('NameSpaceRequestParamData', 'PROPERTIESSEPARATOR'))),
        PackagePropertiesHashMap = (fun(Target_N68493) -> (get({Target_N68493, '$class'})):createHashMap(Target_N68493) end)('StdUtil':getInstance()),
        PropertyVector = (get({PropertiesTokenizer, '$class'})):getTokensFromString(PropertiesTokenizer, Properties, 'BasicArrayListD':new()),
        List = 'BasicArrayListD':new(),
        PropertyTokenizer = 'Tokenizer':new(get({'HtmlNameMathData':getInstance(), 'EQUALS'})),
        Index = 0,
        Size = (get({PropertyVector, '$class'})):size(PropertyVector),
        (fun Loop() -> case (Index < Size) of true ->
            Property = (get({PropertyVector, '$class'})):get(PropertyVector, Index),
            (get({List, '$class'})):clear(List),
            PropertyNameValueVector = (get({PropertyTokenizer, '$class'})):getTokensFromString(PropertyTokenizer, Property, List),
            put({local, index2}, 0),
            (fun Loop() -> case (get({local, index2}) < (get({PropertyNameValueVector, '$class'})):size(PropertyNameValueVector)) of true ->
                PropertyName = (get({PropertyNameValueVector, '$class'})):get(PropertyNameValueVector, allbinary_java:first(get({local, index2}), put({local, index2}, get({local, index2}) + 1))),
                case ((get({PropertyNameValueVector, '$class'})):size(PropertyNameValueVector) > 1) of
                    true ->
                    PropertyValue = (get({PropertyNameValueVector, '$class'})):get(PropertyNameValueVector, allbinary_java:first(get({local, index2}), put({local, index2}, get({local, index2}) + 1))),
                    case (fun(Target_N69219) -> (get({Target_N69219, '$class'})):contains(Target_N69219, get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["\nProperty Name: ", PropertyName]), "\nProperty Value: "]), PropertyValue]), This, "generatePackagePropertiesHashMap()");
                        false -> ok
                    end,
                    (get({PackagePropertiesHashMap, '$class'})):put(PackagePropertiesHashMap, PropertyName, PropertyValue);
                    false ->
                    (get({PackagePropertiesHashMap, '$class'})):put(PackagePropertiesHashMap, PropertyName, get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
                end,
                Loop();
            false -> ok end end)(),
            Loop();
        false -> ok end end)(),
        PackagePropertiesHashMap.

