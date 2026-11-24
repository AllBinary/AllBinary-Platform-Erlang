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
% package org.allbinary.business.user.address
% import java.util.HashMap
% import java.util.Set
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StreetAddress').
-allbinary_package('org.allbinary.business.user.address').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, street, undefined),
    allbinary_java:init_field(This, city, undefined),
    allbinary_java:init_field(This, state, undefined),
    allbinary_java:init_field(This, code, undefined),
    allbinary_java:init_field(This, country, undefined),
    put({This, isDefault}, false),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    init_fields(This),
        NameNode = 'DomSearchHelper':getNode(get(allbinary_java:static_key('StreetAddressData', 'NAME')), (get({Node, '$class'})):getChildNodes(Node)),
        put({This, name}, 'DomNodeHelper':getTextNodeValue(NameNode)),
        StreetNode = 'DomSearchHelper':getNode(get(allbinary_java:static_key('StreetAddressData', 'STREET')), (get({Node, '$class'})):getChildNodes(Node)),
        put({This, street}, 'DomNodeHelper':getTextNodeValue(StreetNode)),
        CityNode = 'DomSearchHelper':getNode(get(allbinary_java:static_key('StreetAddressData', 'CITY')), (get({Node, '$class'})):getChildNodes(Node)),
        put({This, city}, 'DomNodeHelper':getTextNodeValue(CityNode)),
        StateNode = 'DomSearchHelper':getNode(get(allbinary_java:static_key('StreetAddressData', 'STATE')), (get({Node, '$class'})):getChildNodes(Node)),
        put({This, state}, 'DomNodeHelper':getTextNodeValue(StateNode)),
        CodeNode = 'DomSearchHelper':getNode(get(allbinary_java:static_key('StreetAddressData', 'CODE')), (get({Node, '$class'})):getChildNodes(Node)),
        put({This, code}, 'DomNodeHelper':getTextNodeValue(CodeNode)),
        CountryNode = 'DomSearchHelper':getNode(get(allbinary_java:static_key('StreetAddressData', 'COUNTRY')), (get({Node, '$class'})):getChildNodes(Node)),
        put({This, country}, 'DomNodeHelper':getTextNodeValue(CountryNode)),
        (get({This, '$class'})):log(This)
% unreachable Java constructor overload with the same guards as an earlier clause

% unreachable Java constructor overload with the same guards as an earlier clause

% unreachable Java constructor overload with the same guards as an earlier clause
.



new(Name, Street, City, State, Code, Country) when (is_list(Name) orelse Name =:= undefined), (is_list(Street) orelse Street =:= undefined), (is_list(City) orelse City =:= undefined), (is_list(State) orelse State =:= undefined), (is_list(Code) orelse Code =:= undefined), (is_list(Country) orelse Country =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Street, City, State, Code, Country),
    This.

'$init'(This, Name, Street, City, State, Code, Country) when (is_list(Name) orelse Name =:= undefined), (is_list(Street) orelse Street =:= undefined), (is_list(City) orelse City =:= undefined), (is_list(State) orelse State =:= undefined), (is_list(Code) orelse Code =:= undefined), (is_list(Country) orelse Country =:= undefined) ->
    init_fields(This),
        put({This, name}, Name),
        put({This, street}, Street),
        put({This, city}, City),
        put({This, state}, State),
        put({This, code}, Code),
        put({This, country}, Country),
        (get({This, '$class'})):log(This).


log(This) ->
        case (fun(Target_N69129) -> (get({Target_N69129, '$class'})):contains(Target_N69129, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Created Address: \n", (get({This, '$class'})):toHashMap(This)]), This, "log");
            false -> ok
        end.

setId(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        put({This, id}, Id).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        put({This, name}, Name).

setStreet(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, street}, Value).

setCity(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, city}, Value).

setState(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, state}, Value).

setCode(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, code}, Value).

setCountry(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, country}, Value).

getName(This) ->
        get({This, name}).

getStreet(This) ->
        get({This, street}).

getCity(This) ->
        get({This, city}).

getState(This) ->
        get({This, state}).

getCode(This) ->
        get({This, code}).

getCountry(This) ->
        get({This, country}).

getId(This) ->
        get({This, id}).

isDefault(This) ->
        get({This, isDefault}).

isEmpty(This) ->
        try
        EMPTY_STRING = get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
        case (((((((((((((get({This, '$class'})):getName(This) =:= undefined) andalso ((fun(Target_N70272) -> (get({Target_N70272, '$class'})):compareTo(Target_N70272, EMPTY_STRING) end)((get({This, '$class'})):getName(This)) =:= 0)) andalso ((get({This, '$class'})):getStreet(This) =:= undefined)) andalso ((fun(Target_N70332) -> (get({Target_N70332, '$class'})):compareTo(Target_N70332, EMPTY_STRING) end)((get({This, '$class'})):getStreet(This)) =:= 0)) andalso ((get({This, '$class'})):getCity(This) =:= undefined)) andalso ((fun(Target_N70392) -> (get({Target_N70392, '$class'})):compareTo(Target_N70392, EMPTY_STRING) end)((get({This, '$class'})):getCity(This)) =:= 0)) andalso ((get({This, '$class'})):getState(This) =:= undefined)) andalso ((fun(Target_N70452) -> (get({Target_N70452, '$class'})):compareTo(Target_N70452, EMPTY_STRING) end)((get({This, '$class'})):getState(This)) =:= 0)) andalso ((get({This, '$class'})):getCode(This) =:= undefined)) andalso ((fun(Target_N70512) -> (get({Target_N70512, '$class'})):compareTo(Target_N70512, EMPTY_STRING) end)((get({This, '$class'})):getCode(This)) =:= 0)) andalso ((get({This, '$class'})):getCountry(This) =:= undefined)) andalso ((fun(Target_N70572) -> (get({Target_N70572, '$class'})):compareTo(Target_N70572, EMPTY_STRING) end)((get({This, '$class'})):getCountry(This)) =:= 0)) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValid(This) ->
        try
        EMPTY_STRING = get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
        case (((((((((((((get({This, '$class'})):getName(This) =:= undefined) orelse ((fun(Target_N70814) -> (get({Target_N70814, '$class'})):compareTo(Target_N70814, EMPTY_STRING) end)((get({This, '$class'})):getName(This)) =:= 0)) orelse ((get({This, '$class'})):getStreet(This) =:= undefined)) orelse ((fun(Target_N70874) -> (get({Target_N70874, '$class'})):compareTo(Target_N70874, EMPTY_STRING) end)((get({This, '$class'})):getStreet(This)) =:= 0)) orelse ((get({This, '$class'})):getCity(This) =:= undefined)) orelse ((fun(Target_N70934) -> (get({Target_N70934, '$class'})):compareTo(Target_N70934, EMPTY_STRING) end)((get({This, '$class'})):getCity(This)) =:= 0)) orelse ((get({This, '$class'})):getState(This) =:= undefined)) orelse ((fun(Target_N70994) -> (get({Target_N70994, '$class'})):compareTo(Target_N70994, EMPTY_STRING) end)((get({This, '$class'})):getState(This)) =:= 0)) orelse ((get({This, '$class'})):getCode(This) =:= undefined)) orelse ((fun(Target_N71054) -> (get({Target_N71054, '$class'})):compareTo(Target_N71054, EMPTY_STRING) end)((get({This, '$class'})):getCode(This)) =:= 0)) orelse ((get({This, '$class'})):getCountry(This) =:= undefined)) orelse ((fun(Target_N71114) -> (get({Target_N71114, '$class'})):compareTo(Target_N71114, EMPTY_STRING) end)((get({This, '$class'})):getCountry(This)) =:= 0)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, "Address Failed To Validate - All fields must contain data.<br></br>"),
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (not (get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (get({This, '$class'})):getName(This), get(allbinary_java:static_key('StreetAddressData', 'MIN')), get(allbinary_java:static_key('StreetAddressData', 'MAX')))) of
            true ->
            (get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid name"),
            (get({StringBuffer, '$class'})):append(StringBuffer, "<br></br>");
            false -> ok
        end,
        case (not (get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (get({This, '$class'})):getStreet(This), get(allbinary_java:static_key('StreetAddressData', 'MIN')), get(allbinary_java:static_key('StreetAddressData', 'MAX')))) of
            true ->
            (get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid street"),
            (get({StringBuffer, '$class'})):append(StringBuffer, "<br></br>");
            false -> ok
        end,
        case (not (get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (get({This, '$class'})):getCity(This), get(allbinary_java:static_key('StreetAddressData', 'MIN')), get(allbinary_java:static_key('StreetAddressData', 'MAX')))) of
            true ->
            (get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid city"),
            (get({StringBuffer, '$class'})):append(StringBuffer, "<br></br>");
            false -> ok
        end,
        case (not (get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (get({This, '$class'})):getState(This), get(allbinary_java:static_key('StreetAddressData', 'MIN')), get(allbinary_java:static_key('StreetAddressData', 'MAX')))) of
            true ->
            (get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid state"),
            (get({StringBuffer, '$class'})):append(StringBuffer, "<br></br>");
            false -> ok
        end,
        case (not (get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (get({This, '$class'})):getCode(This), get(allbinary_java:static_key('StreetAddressData', 'MIN')), get(allbinary_java:static_key('StreetAddressData', 'MAX')))) of
            true ->
            (get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid zipcode"),
            (get({StringBuffer, '$class'})):append(StringBuffer, "<br></br>");
            false -> ok
        end,
        case (not (get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (get({This, '$class'})):getCountry(This), get(allbinary_java:static_key('StreetAddressData', 'MIN')), get(allbinary_java:static_key('StreetAddressData', 'MAX')))) of
            true ->
            (get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid country"),
            (get({StringBuffer, '$class'})):append(StringBuffer, "<br></br>");
            false -> ok
        end,
        (get({StringBuffer, '$class'})):toString(StringBuffer).

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        try
        try
            Node = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('StreetAddressData', 'FORM'))),
            (get({Node, '$class'})):appendChild(Node, (get({This, '$class'})):toXmlNode(This, Document)),
            throw({'$return', Node})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N72365) -> (get({Target_N72365, '$class'})):contains(Target_N72365, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, "toValidationInfoNode", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toHashMap(This) ->
        HashMap = (fun(Target_N72625) -> (get({Target_N72625, '$class'})):createHashMap(Target_N72625) end)('StdUtil':getInstance()),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('StreetAddressData', 'ID')), get({This, id})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('StreetAddressData', 'NAME')), get({This, name})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('StreetAddressData', 'STREET')), get({This, street})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('StreetAddressData', 'CITY')), get({This, city})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('StreetAddressData', 'STATE')), get({This, state})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('StreetAddressData', 'CODE')), get({This, code})),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('StreetAddressData', 'COUNTRY')), get({This, country})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        StringUtil = 'StringUtil':getInstance(),
        HashMap = (get({This, '$class'})):toHashMap(This),
        KeySet = (get({HashMap, '$class'})):keySet(HashMap),
        KeyArray = (get({KeySet, '$class'})):toArray(KeySet),
        Size = array:size(KeyArray),
        Node = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('StreetAddressData', 'ADDRESS'))),
        lists:foreach(fun(I) ->
            Name = array:get(I, KeyArray),
            Value = (get({StringUtil, '$class'})):getNonNull(StringUtil, (get({HashMap, '$class'})):get(HashMap, Name)),
            (get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, Name, Value))
        end, lists:seq(0, Size - 1)),
        Node.

