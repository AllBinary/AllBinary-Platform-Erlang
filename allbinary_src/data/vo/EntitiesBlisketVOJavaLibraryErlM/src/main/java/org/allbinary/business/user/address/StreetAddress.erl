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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, id, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, street, undefined),
    allbinary_java:init_field(This, city, undefined),
    allbinary_java:init_field(This, state, undefined),
    allbinary_java:init_field(This, code, undefined),
    allbinary_java:init_field(This, country, undefined),
    erlang:put({This, isDefault}, false),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'StreetAddress')), '$ctor_N67241'}, {(allbinary_java:instance_of(Node, 'HttpServletRequest')), '$ctor_N67593'}, {(allbinary_java:instance_of(Node, 'HashMap')), '$ctor_N68380'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66381} -> apply(?MODULE, AllBinaryCtor_N66381, [This, Node]);
        false ->
    init_fields(This),
        NameNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('StreetAddressData', 'NAME')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        erlang:put({This, name}, 'DomNodeHelper':getTextNodeValue(NameNode)),
        StreetNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('StreetAddressData', 'STREET')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        erlang:put({This, street}, 'DomNodeHelper':getTextNodeValue(StreetNode)),
        CityNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('StreetAddressData', 'CITY')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        erlang:put({This, city}, 'DomNodeHelper':getTextNodeValue(CityNode)),
        StateNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('StreetAddressData', 'STATE')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        erlang:put({This, state}, 'DomNodeHelper':getTextNodeValue(StateNode)),
        CodeNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('StreetAddressData', 'CODE')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        erlang:put({This, code}, 'DomNodeHelper':getTextNodeValue(CodeNode)),
        CountryNode = 'DomSearchHelper':getNode(erlang:get(allbinary_java:static_key('StreetAddressData', 'COUNTRY')), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        erlang:put({This, country}, 'DomNodeHelper':getTextNodeValue(CountryNode)),
        (erlang:get({This, '$class'})):log(This)
    end
% no separate public constructor clause for guards already emitted

% no separate public constructor clause for guards already emitted

% no separate public constructor clause for guards already emitted
.

'$ctor_N67241'(This, StreetAddress) ->
    init_fields(This),
        erlang:put({This, id}, (erlang:get({StreetAddress, '$class'})):getId(StreetAddress)),
        erlang:put({This, name}, (erlang:get({StreetAddress, '$class'})):getName(StreetAddress)),
        erlang:put({This, street}, (erlang:get({StreetAddress, '$class'})):getStreet(StreetAddress)),
        erlang:put({This, city}, (erlang:get({StreetAddress, '$class'})):getCity(StreetAddress)),
        erlang:put({This, state}, (erlang:get({StreetAddress, '$class'})):getState(StreetAddress)),
        erlang:put({This, code}, (erlang:get({StreetAddress, '$class'})):getCode(StreetAddress)),
        erlang:put({This, country}, (erlang:get({StreetAddress, '$class'})):getCountry(StreetAddress)),
        erlang:put({This, isDefault}, (erlang:get({StreetAddress, '$class'})):isDefault(StreetAddress)),
        (erlang:get({This, '$class'})):log(This).

'$ctor_N67593'(This, Request) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setId(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('StreetAddressData', 'ID')))),
        (erlang:get({This, '$class'})):setName(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('StreetAddressData', 'NAME')))),
        (erlang:get({This, '$class'})):setStreet(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('StreetAddressData', 'STREET')))),
        (erlang:get({This, '$class'})):setCity(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('StreetAddressData', 'CITY')))),
        (erlang:get({This, '$class'})):setState(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('StreetAddressData', 'STATE')))),
        (erlang:get({This, '$class'})):setCode(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('StreetAddressData', 'CODE')))),
        (erlang:get({This, '$class'})):setCountry(This, (erlang:get({Request, '$class'})):getParameter(Request, erlang:get(allbinary_java:static_key('StreetAddressData', 'COUNTRY')))),
        (erlang:get({This, '$class'})):log(This).

'$ctor_N68380'(This, Address) ->
    init_fields(This),
        erlang:put({This, id}, (erlang:get({Address, '$class'})):get(Address, erlang:get(allbinary_java:static_key('StreetAddressData', 'ID')))),
        erlang:put({This, name}, (erlang:get({Address, '$class'})):get(Address, erlang:get(allbinary_java:static_key('StreetAddressData', 'NAME')))),
        erlang:put({This, street}, (erlang:get({Address, '$class'})):get(Address, erlang:get(allbinary_java:static_key('StreetAddressData', 'STREET')))),
        erlang:put({This, city}, (erlang:get({Address, '$class'})):get(Address, erlang:get(allbinary_java:static_key('StreetAddressData', 'CITY')))),
        erlang:put({This, state}, (erlang:get({Address, '$class'})):get(Address, erlang:get(allbinary_java:static_key('StreetAddressData', 'STATE')))),
        erlang:put({This, code}, (erlang:get({Address, '$class'})):get(Address, erlang:get(allbinary_java:static_key('StreetAddressData', 'CODE')))),
        erlang:put({This, country}, (erlang:get({Address, '$class'})):get(Address, erlang:get(allbinary_java:static_key('StreetAddressData', 'COUNTRY')))),
        Def = (erlang:get({Address, '$class'})):get(Address, erlang:get(allbinary_java:static_key('StreetAddressData', 'DEFAULT'))),
        case ((Def =/= undefined) andalso ((erlang:get({Def, '$class'})):compareTo(Def, erlang:get(allbinary_java:static_key('StreetAddressData', 'DEFAULT'))) =:= 0)) of
            true ->
            erlang:put({This, isDefault}, true);
            false ->
            erlang:put({This, isDefault}, false)
        end,
        (erlang:get({This, '$class'})):log(This).



new(Name, Street, City, State, Code, Country) when (is_list(Name) orelse Name =:= undefined), (is_list(Street) orelse Street =:= undefined), (is_list(City) orelse City =:= undefined), (is_list(State) orelse State =:= undefined), (is_list(Code) orelse Code =:= undefined), (is_list(Country) orelse Country =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Street, City, State, Code, Country),
    This.

'$init'(This, Name, Street, City, State, Code, Country) when (is_list(Name) orelse Name =:= undefined), (is_list(Street) orelse Street =:= undefined), (is_list(City) orelse City =:= undefined), (is_list(State) orelse State =:= undefined), (is_list(Code) orelse Code =:= undefined), (is_list(Country) orelse Country =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, street}, Street),
        erlang:put({This, city}, City),
        erlang:put({This, state}, State),
        erlang:put({This, code}, Code),
        erlang:put({This, country}, Country),
        (erlang:get({This, '$class'})):log(This).


log(This) ->
        case (fun(Target_N69129) -> (erlang:get({Target_N69129, '$class'})):contains(Target_N69129, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N69188) -> (erlang:get({Target_N69188, '$class'})):putF(Target_N69188, allbinary_java:string_concat(["Created Address: \n", (erlang:get({This, '$class'})):toHashMap(This)]), This, "log") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

setId(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        erlang:put({This, id}, Id).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

setStreet(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, street}, Value).

setCity(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, city}, Value).

setState(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, state}, Value).

setCode(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, code}, Value).

setCountry(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, country}, Value).

getName(This) ->
        erlang:get({This, name}).

getStreet(This) ->
        erlang:get({This, street}).

getCity(This) ->
        erlang:get({This, city}).

getState(This) ->
        erlang:get({This, state}).

getCode(This) ->
        erlang:get({This, code}).

getCountry(This) ->
        erlang:get({This, country}).

getId(This) ->
        erlang:get({This, id}).

isDefault(This) ->
        erlang:get({This, isDefault}).

isEmpty(This) ->
        try
        EMPTY_STRING = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
        case (((((((((((((erlang:get({This, '$class'})):getName(This) =:= undefined) andalso ((fun(Target_N70272) -> (erlang:get({Target_N70272, '$class'})):compareTo(Target_N70272, EMPTY_STRING) end)((erlang:get({This, '$class'})):getName(This)) =:= 0)) andalso ((erlang:get({This, '$class'})):getStreet(This) =:= undefined)) andalso ((fun(Target_N70332) -> (erlang:get({Target_N70332, '$class'})):compareTo(Target_N70332, EMPTY_STRING) end)((erlang:get({This, '$class'})):getStreet(This)) =:= 0)) andalso ((erlang:get({This, '$class'})):getCity(This) =:= undefined)) andalso ((fun(Target_N70392) -> (erlang:get({Target_N70392, '$class'})):compareTo(Target_N70392, EMPTY_STRING) end)((erlang:get({This, '$class'})):getCity(This)) =:= 0)) andalso ((erlang:get({This, '$class'})):getState(This) =:= undefined)) andalso ((fun(Target_N70452) -> (erlang:get({Target_N70452, '$class'})):compareTo(Target_N70452, EMPTY_STRING) end)((erlang:get({This, '$class'})):getState(This)) =:= 0)) andalso ((erlang:get({This, '$class'})):getCode(This) =:= undefined)) andalso ((fun(Target_N70512) -> (erlang:get({Target_N70512, '$class'})):compareTo(Target_N70512, EMPTY_STRING) end)((erlang:get({This, '$class'})):getCode(This)) =:= 0)) andalso ((erlang:get({This, '$class'})):getCountry(This) =:= undefined)) andalso ((fun(Target_N70572) -> (erlang:get({Target_N70572, '$class'})):compareTo(Target_N70572, EMPTY_STRING) end)((erlang:get({This, '$class'})):getCountry(This)) =:= 0)) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValid(This) ->
        try
        EMPTY_STRING = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
        case (((((((((((((erlang:get({This, '$class'})):getName(This) =:= undefined) orelse ((fun(Target_N70814) -> (erlang:get({Target_N70814, '$class'})):compareTo(Target_N70814, EMPTY_STRING) end)((erlang:get({This, '$class'})):getName(This)) =:= 0)) orelse ((erlang:get({This, '$class'})):getStreet(This) =:= undefined)) orelse ((fun(Target_N70874) -> (erlang:get({Target_N70874, '$class'})):compareTo(Target_N70874, EMPTY_STRING) end)((erlang:get({This, '$class'})):getStreet(This)) =:= 0)) orelse ((erlang:get({This, '$class'})):getCity(This) =:= undefined)) orelse ((fun(Target_N70934) -> (erlang:get({Target_N70934, '$class'})):compareTo(Target_N70934, EMPTY_STRING) end)((erlang:get({This, '$class'})):getCity(This)) =:= 0)) orelse ((erlang:get({This, '$class'})):getState(This) =:= undefined)) orelse ((fun(Target_N70994) -> (erlang:get({Target_N70994, '$class'})):compareTo(Target_N70994, EMPTY_STRING) end)((erlang:get({This, '$class'})):getState(This)) =:= 0)) orelse ((erlang:get({This, '$class'})):getCode(This) =:= undefined)) orelse ((fun(Target_N71054) -> (erlang:get({Target_N71054, '$class'})):compareTo(Target_N71054, EMPTY_STRING) end)((erlang:get({This, '$class'})):getCode(This)) =:= 0)) orelse ((erlang:get({This, '$class'})):getCountry(This) =:= undefined)) orelse ((fun(Target_N71114) -> (erlang:get({Target_N71114, '$class'})):compareTo(Target_N71114, EMPTY_STRING) end)((erlang:get({This, '$class'})):getCountry(This)) =:= 0)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Address Failed To Validate - All fields must contain data.<br></br>"),
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (erlang:get({This, '$class'})):getName(This), erlang:get(allbinary_java:static_key('StreetAddressData', 'MIN')), erlang:get(allbinary_java:static_key('StreetAddressData', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid name"),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br></br>");
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (erlang:get({This, '$class'})):getStreet(This), erlang:get(allbinary_java:static_key('StreetAddressData', 'MIN')), erlang:get(allbinary_java:static_key('StreetAddressData', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid street"),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br></br>");
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (erlang:get({This, '$class'})):getCity(This), erlang:get(allbinary_java:static_key('StreetAddressData', 'MIN')), erlang:get(allbinary_java:static_key('StreetAddressData', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid city"),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br></br>");
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (erlang:get({This, '$class'})):getState(This), erlang:get(allbinary_java:static_key('StreetAddressData', 'MIN')), erlang:get(allbinary_java:static_key('StreetAddressData', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid state"),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br></br>");
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (erlang:get({This, '$class'})):getCode(This), erlang:get(allbinary_java:static_key('StreetAddressData', 'MIN')), erlang:get(allbinary_java:static_key('StreetAddressData', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid zipcode"),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br></br>");
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (erlang:get({This, '$class'})):getCountry(This), erlang:get(allbinary_java:static_key('StreetAddressData', 'MIN')), erlang:get(allbinary_java:static_key('StreetAddressData', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid country"),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br></br>");
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        try
        try
            Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('StreetAddressData', 'FORM'))),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({This, '$class'})):toXmlNode(This, Document)),
            throw({'$return', Node})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N72365) -> (erlang:get({Target_N72365, '$class'})):contains(Target_N72365, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N72474) -> (erlang:get({Target_N72474, '$class'})):put(Target_N72474, erlang:get({CommonStrings, 'EXCEPTION'}), This, "toValidationInfoNode", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toHashMap(This) ->
        HashMap = (fun(Target_N72625) -> (erlang:get({Target_N72625, '$class'})):createHashMap(Target_N72625) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'ID')), erlang:get({This, id})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'NAME')), erlang:get({This, name})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'STREET')), erlang:get({This, street})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'CITY')), erlang:get({This, city})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'STATE')), erlang:get({This, state})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'CODE')), erlang:get({This, code})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('StreetAddressData', 'COUNTRY')), erlang:get({This, country})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        StringUtil = 'StringUtil':getInstance(),
        HashMap = (erlang:get({This, '$class'})):toHashMap(This),
        KeySet = (erlang:get({HashMap, '$class'})):keySet(HashMap),
        KeyArray = (erlang:get({KeySet, '$class'})):toArray(KeySet),
        Size = array:size(KeyArray),
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('StreetAddressData', 'ADDRESS'))),
        lists:foreach(fun(I) ->
            Name = array:get(I, KeyArray),
            Value = (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({HashMap, '$class'})):get(HashMap, Name)),
            (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, Name, Value))
        end, lists:seq(0, Size - 1)),
        Node.

