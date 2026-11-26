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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, nameSpaceVector, undefined),
    allbinary_java:init_field(This, nameSpacePropertiesHashMap, undefined),
    allbinary_java:init_field(This, value, undefined),
    ok.


new(NameSpace, Value) when (is_list(NameSpace) orelse NameSpace =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, NameSpace, Value),
    This.

'$init'(This, NameSpace, Value) when (is_list(NameSpace) orelse NameSpace =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
    init_fields(This),
        erlang:put({This, nameSpaceVector}, 'BasicArrayListD':new()),
        erlang:put({This, nameSpacePropertiesHashMap}, (fun(Target_N66125) -> (erlang:get({Target_N66125, '$class'})):createHashMap(Target_N66125) end)('StdUtil':getInstance())),
        erlang:put({This, value}, Value),
        BeginIndex = allbinary_java:index_of(NameSpace, erlang:get(allbinary_java:static_key('NameSpaceRequestParamData', 'NAME'))),
        case (BeginIndex < 0) of
            true ->
            erlang:error({'Exception', "Not a NameSpaceRequest"});
            false -> ok
        end,
        Packages = string:slice(NameSpace, ((BeginIndex + (fun(Target_N66332) -> (erlang:get({Target_N66332, '$class'})):length(Target_N66332) end)(erlang:get(allbinary_java:static_key('NameSpaceRequestParamData', 'NAME')))) + (fun(Target_N66357) -> (erlang:get({Target_N66357, '$class'})):length(Target_N66357) end)(erlang:get(allbinary_java:static_key('NameSpaceRequestParamData', 'SEP'))))),
        SepTokenizer = 'Tokenizer':new(erlang:get(allbinary_java:static_key('NameSpaceRequestParamData', 'SEP'))),
        NameSpaceWithPropertiesVector = (erlang:get({SepTokenizer, '$class'})):getTokensFromString(SepTokenizer, Packages, 'BasicArrayListD':new()),
        case (fun(Target_N66527) -> (erlang:get({Target_N66527, '$class'})):contains(Target_N66527, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):putF(Target_N66586, allbinary_java:string_concat(["\nSep Tokens: ", (erlang:get({NameSpaceWithPropertiesVector, '$class'})):toString(NameSpaceWithPropertiesVector)]), This, "NameSpaceRequestParam()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        NameSpaceAndPropertiesTokenizer = 'Tokenizer':new(erlang:get(allbinary_java:static_key('NameSpaceRequestParamData', 'PROPERTIES'))),
        erlang:put({local, ?MODULE, 'N66067', packageIndex}, 0),
        List = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N66067', index}, 0),
        Size = (erlang:get({NameSpaceWithPropertiesVector, '$class'})):size(NameSpaceWithPropertiesVector),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66067', index}) < Size) of true ->
            NameSpaceWithProperties = (erlang:get({NameSpaceWithPropertiesVector, '$class'})):get(NameSpaceWithPropertiesVector, allbinary_java:first(erlang:get({local, ?MODULE, 'N66067', index}), erlang:put({local, ?MODULE, 'N66067', index}, erlang:get({local, ?MODULE, 'N66067', index}) + 1))),
            (erlang:get({List, '$class'})):clear(List),
            NameSpaceAndPropertiesVector = (erlang:get({NameSpaceAndPropertiesTokenizer, '$class'})):getTokensFromString(NameSpaceAndPropertiesTokenizer, NameSpaceWithProperties, List),
            case (fun(Target_N67009) -> (erlang:get({Target_N67009, '$class'})):contains(Target_N67009, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67068) -> (erlang:get({Target_N67068, '$class'})):putF(Target_N67068, allbinary_java:string_concat(["\nPackageName and PackageName Properties Tokens: ", (erlang:get({NameSpaceAndPropertiesVector, '$class'})):toString(NameSpaceAndPropertiesVector)]), This, "NameSpaceRequestParam()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case ((erlang:get({NameSpaceAndPropertiesVector, '$class'})):size(NameSpaceAndPropertiesVector) > 0) of
                true ->
                PackageName = (erlang:get({NameSpaceAndPropertiesVector, '$class'})):get(NameSpaceAndPropertiesVector, 0),
                case (PackageName =:= undefined) of
                    true ->
                    erlang:error({'Exception', "Package Name Is Null"});
                    false -> ok
                end,
                (fun(Target_N67278) -> (erlang:get({Target_N67278, '$class'})):add(Target_N67278, PackageName) end)(erlang:get({This, nameSpaceVector})),
                case ((erlang:get({NameSpaceAndPropertiesVector, '$class'})):size(NameSpaceAndPropertiesVector) > 1) of
                    true ->
                    Properties = (erlang:get({NameSpaceAndPropertiesVector, '$class'})):get(NameSpaceAndPropertiesVector, 1),
                    PackagePropertiesHashMap = (erlang:get({This, '$class'})):generatePackagePropertiesHashMap(This, Properties),
                    (fun(Target_N67456) -> (erlang:get({Target_N67456, '$class'})):put(Target_N67456, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66067', packageIndex})), PackagePropertiesHashMap) end)(erlang:get({This, nameSpacePropertiesHashMap}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N66067', packageIndex}, erlang:get({local, ?MODULE, 'N66067', packageIndex}) + 1);
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        case (fun(Target_N67572) -> (erlang:get({Target_N67572, '$class'})):contains(Target_N67572, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67631) -> (erlang:get({Target_N67631, '$class'})):putF(Target_N67631, allbinary_java:string_concat(["NameSpace: ", (fun(Target_N67659) -> (erlang:get({Target_N67659, '$class'})):toString(Target_N67659) end)(erlang:get({This, nameSpaceVector}))]), This, "NameSpaceRequestParam()") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

getPackages(This) ->
        case (fun(Target_N67765) -> (erlang:get({Target_N67765, '$class'})):contains(Target_N67765, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67824) -> (erlang:get({Target_N67824, '$class'})):putF(Target_N67824, allbinary_java:string_concat(["NameSpace: ", (fun(Target_N67852) -> (erlang:get({Target_N67852, '$class'})):toString(Target_N67852) end)(erlang:get({This, nameSpaceVector}))]), This, "getPackages()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:get({This, nameSpaceVector}).

getPackageProperties(This, PackageIndex) when is_integer(PackageIndex) ->
        erlang:put({local, ?MODULE, 'N67922', packagePropertiesHashMap}, (fun(Target_N67944) -> (erlang:get({Target_N67944, '$class'})):get(Target_N67944, allbinary_java:to_string(PackageIndex)) end)(erlang:get({This, nameSpacePropertiesHashMap}))),
        case (erlang:get({local, ?MODULE, 'N67922', packagePropertiesHashMap}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N67922', packagePropertiesHashMap}, (fun(Target_N68057) -> (erlang:get({Target_N68057, '$class'})):createHashMap(Target_N68057) end)('StdUtil':getInstance()));
            false -> ok
        end,
        case (fun(Target_N68089) -> (erlang:get({Target_N68089, '$class'})):contains(Target_N68089, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68148) -> (erlang:get({Target_N68148, '$class'})):putF(Target_N68148, allbinary_java:string_concat(["Package Properties: ", (fun(Target_N68176) -> (erlang:get({Target_N68176, '$class'})):toString(Target_N68176) end)(erlang:get({local, ?MODULE, 'N67922', packagePropertiesHashMap}))]), This, "getPackagesProperties()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67922', packagePropertiesHashMap}).

getValue(This) ->
        case (fun(Target_N68267) -> (erlang:get({Target_N68267, '$class'})):contains(Target_N68267, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68326) -> (erlang:get({Target_N68326, '$class'})):putF(Target_N68326, allbinary_java:string_concat(["\nValue: ", erlang:get({This, value})]), This, "getValue()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:get({This, value}).

% throws Exception
generatePackagePropertiesHashMap(This, Properties) when (is_list(Properties) orelse Properties =:= undefined) ->
        PropertiesTokenizer = 'Tokenizer':new(erlang:get(allbinary_java:static_key('NameSpaceRequestParamData', 'PROPERTIESSEPARATOR'))),
        PackagePropertiesHashMap = (fun(Target_N68493) -> (erlang:get({Target_N68493, '$class'})):createHashMap(Target_N68493) end)('StdUtil':getInstance()),
        PropertyVector = (erlang:get({PropertiesTokenizer, '$class'})):getTokensFromString(PropertiesTokenizer, Properties, 'BasicArrayListD':new()),
        List = 'BasicArrayListD':new(),
        PropertyTokenizer = 'Tokenizer':new(erlang:get({'HtmlNameMathData':getInstance(), 'EQUALS'})),
        Index = 0,
        Size = (erlang:get({PropertyVector, '$class'})):size(PropertyVector),
        (fun Loop() -> case (Index < Size) of true ->
            Property = (erlang:get({PropertyVector, '$class'})):get(PropertyVector, Index),
            (erlang:get({List, '$class'})):clear(List),
            PropertyNameValueVector = (erlang:get({PropertyTokenizer, '$class'})):getTokensFromString(PropertyTokenizer, Property, List),
            erlang:put({local, ?MODULE, 'N68416', index2}, 0),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N68416', index2}) < (erlang:get({PropertyNameValueVector, '$class'})):size(PropertyNameValueVector)) of true ->
                PropertyName = (erlang:get({PropertyNameValueVector, '$class'})):get(PropertyNameValueVector, allbinary_java:first(erlang:get({local, ?MODULE, 'N68416', index2}), erlang:put({local, ?MODULE, 'N68416', index2}, erlang:get({local, ?MODULE, 'N68416', index2}) + 1))),
                case ((erlang:get({PropertyNameValueVector, '$class'})):size(PropertyNameValueVector) > 1) of
                    true ->
                    PropertyValue = (erlang:get({PropertyNameValueVector, '$class'})):get(PropertyNameValueVector, allbinary_java:first(erlang:get({local, ?MODULE, 'N68416', index2}), erlang:put({local, ?MODULE, 'N68416', index2}, erlang:get({local, ?MODULE, 'N68416', index2}) + 1))),
                    case (fun(Target_N69219) -> (erlang:get({Target_N69219, '$class'})):contains(Target_N69219, erlang:get({'LogConfigTypeFactory':getInstance(), 'HTTPREQUEST'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N69278) -> (erlang:get({Target_N69278, '$class'})):putF(Target_N69278, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["\nProperty Name: ", PropertyName]), "\nProperty Value: "]), PropertyValue]), This, "generatePackagePropertiesHashMap()") end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    (erlang:get({PackagePropertiesHashMap, '$class'})):put(PackagePropertiesHashMap, PropertyName, PropertyValue);
                    false ->
                    (erlang:get({PackagePropertiesHashMap, '$class'})):put(PackagePropertiesHashMap, PropertyName, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
                end,
                Loop();
            false -> ok end end)(),
            Loop();
        false -> ok end end)(),
        PackagePropertiesHashMap.

