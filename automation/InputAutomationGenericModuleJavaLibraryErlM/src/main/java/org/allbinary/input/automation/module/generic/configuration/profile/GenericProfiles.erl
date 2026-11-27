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
% package org.allbinary.input.automation.module.generic.configuration.profile
% import java.io.DataOutputStream
% import java.io.File
% import java.io.FileInputStream
% import java.io.FileOutputStream
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface
% import org.allbinary.input.automation.module.DefaultListModelHelper
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('GenericProfiles').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
% implements DomDocumentMappingInterface
-allbinary_implements(['DomNodeInterface', 'DomDocumentMappingInterface']).

static_init() ->
    erlang:put({?MODULE, 'DEFAULT_PROFILES_PATH'}, "./modules/configs/profiles/"),
    erlang:put({?MODULE, 'DEFAULT_PROFILE_ACTIONS_PATH'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('GenericProfiles', 'DEFAULT_PROFILES_PATH')), "actions/"])),
    erlang:put({?MODULE, 'DEFAULT_FILE'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('GenericProfiles', 'DEFAULT_PROFILES_PATH')), "profiles.xml"])),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, hashMap, undefined),
    allbinary_java:init_field(This, profilesDefaultListModelHelper, undefined),
    allbinary_java:init_field(This, fileName, undefined),
    ok.


new(FileName) when (is_list(FileName) orelse FileName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, FileName),
    This.

'$init'(This, FileName) when (is_list(FileName) orelse FileName =:= undefined) ->
    init_fields(This),
        erlang:put({This, fileName}, FileName),
        erlang:put({This, profilesDefaultListModelHelper}, 'DefaultListModelHelper':new()),
        erlang:put({This, hashMap}, (fun(Target_N66550) -> (erlang:get({Target_N66550, '$class'})):createHashMap(Target_N66550) end)('StdUtil':getInstance())),
        case (fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):isFile(Target_N66579) end)('JavaFile':new(FileName)) of
            true ->
            erlang:put({local, ?MODULE, 'N66464', bytes}, array:new(100000, {default, 0})),
            IdFile = 'FileInputStream':new(FileName),
            Length = (erlang:get({IdFile, '$class'})):read(IdFile, erlang:get({local, ?MODULE, 'N66464', bytes})),
            Data = allbinary_java:to_string(erlang:get({local, ?MODULE, 'N66464', bytes})),
            EndIndex = allbinary_java:last_index_of(Data, $>),
            Document = 'DomDocumentHelper':create(string:slice(Data, 0, ((EndIndex + 1)) - (0))),
            NodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get(allbinary_java:static_key('GenericProfilesData', 'NAME'))),
            (fun(Target_N67066) -> (erlang:get({Target_N67066, '$class'})):putF(Target_N67066, allbinary_java:string_concat(["Number Of Profiles Specified: ", (erlang:get({NodeList, '$class'})):getLength(NodeList)]), This, "Contructor") end)(erlang:get({This, logUtil})),
            case (NodeList =/= undefined) of
                true ->
                (erlang:get({This, '$class'})):initProfiles(This, (erlang:get({NodeList, '$class'})):item(NodeList, 0));
                false ->
                erlang:error({'Exception', allbinary_java:string_concat([erlang:get(allbinary_java:static_key('GenericProfileActionData', 'NAME')), " Name Node Node Children"])})
            end,
            (fun(Target_N67243) -> (erlang:get({Target_N67243, '$class'})):putF(Target_N67243, allbinary_java:string_concat([allbinary_java:string_concat(["Loaded: ", (fun(Target_N67275) -> (erlang:get({Target_N67275, '$class'})):size(Target_N67275) end)(erlang:get({This, hashMap}))]), " Configuration Profile Actions"]), This, "Contructor") end)(erlang:get({This, logUtil}));
            false ->
            (fun(Target_N66618) -> (erlang:get({Target_N66618, '$class'})):putF(Target_N66618, allbinary_java:string_concat(["No Generic Profile: ", FileName]), This, "Contructor") end)(erlang:get({This, logUtil}))
        end,
        (fun(Target_N67316) -> (erlang:get({Target_N67316, '$class'})):initDefaultModelList(Target_N67316) end)((erlang:get({This, '$class'})):getDefaultListModelHelper(This)).

% throws Exception
initProfiles(This, Node) ->
        NodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        lists:foreach(fun(Index) ->
            ProfileNameNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            case ((fun(Target_N67501) -> (erlang:get({Target_N67501, '$class'})):compareTo(Target_N67501, erlang:get(allbinary_java:static_key('GenericProfileData', 'NAME'))) end)((erlang:get({ProfileNameNode, '$class'})):getNodeName(ProfileNameNode)) =:= 0) of
                true ->
                GenericProfile = 'GenericProfile':new(ProfileNameNode),
                (fun(Target_N67607) -> (erlang:get({Target_N67607, '$class'})):put(Target_N67607, (erlang:get({GenericProfile, '$class'})):getName(GenericProfile), GenericProfile) end)(erlang:get({This, hashMap})),
                (fun(Target_N67657) -> (erlang:get({Target_N67657, '$class'})):add(Target_N67657, (erlang:get({GenericProfile, '$class'})):getName(GenericProfile)) end)((erlang:get({This, '$class'})):getDefaultListModelHelper(This));
                false -> ok
            end
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)).

getDefaultListModelHelper(This) ->
        erlang:get({This, profilesDefaultListModelHelper}).

% throws Exception
get(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        GenericProfile = (fun(Target_N67888) -> (erlang:get({Target_N67888, '$class'})):get(Target_N67888, Name) end)(erlang:get({This, hashMap})),
        case (GenericProfile =:= undefined) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N68020) -> (erlang:get({Target_N68020, '$class'})):putF(Target_N68020, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["No Generic Profile Named: ", Name]), " availability was: "]), erlang:get({This, hashMap})]), This, erlang:get({CommonStrings, 'GET'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        GenericProfile.

% throws Exception
add(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N68183) -> (erlang:get({Target_N68183, '$class'})):put(Target_N68183, Name, 'GenericProfile':new(Name)) end)(erlang:get({This, hashMap})),
        (fun(Target_N68240) -> (erlang:get({Target_N68240, '$class'})):add(Target_N68240, Name) end)((erlang:get({This, '$class'})):getDefaultListModelHelper(This)),
        (fun(Target_N68274) -> (erlang:get({Target_N68274, '$class'})):initDefaultModelList(Target_N68274) end)((erlang:get({This, '$class'})):getDefaultListModelHelper(This)),
        (erlang:get({This, '$class'})):save(This).

% throws Exception
remove(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N68368) -> (erlang:get({Target_N68368, '$class'})):remove(Target_N68368, Name) end)(erlang:get({This, hashMap})),
        (fun(Target_N68402) -> (erlang:get({Target_N68402, '$class'})):remove(Target_N68402, Name) end)((erlang:get({This, '$class'})):getDefaultListModelHelper(This)),
        (fun(Target_N68436) -> (erlang:get({Target_N68436, '$class'})):initDefaultModelList(Target_N68436) end)((erlang:get({This, '$class'})):getDefaultListModelHelper(This)),
        (erlang:get({This, '$class'})):save(This).

% throws Exception
toXmlNode(This, Document) ->
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('GenericProfilesData', 'NAME'))),
        Set = (fun(Target_N68600) -> (erlang:get({Target_N68600, '$class'})):keySet(Target_N68600) end)(erlang:get({This, hashMap})),
        NameArray = (erlang:get({Set, '$class'})):toArray(Set),
        Size = array:size(NameArray),
        lists:foreach(fun(Index) ->
            GenericProfile = (fun(Target_N68758) -> (erlang:get({Target_N68758, '$class'})):get(Target_N68758, array:get(Index, NameArray)) end)(erlang:get({This, hashMap})),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({GenericProfile, '$class'})):toXmlNode(GenericProfile, Document))
        end, lists:seq(0, Size - 1)),
        Node.

% throws Exception
toXmlDoc(This) ->
        Document = 'DomDocumentHelper':create(),
        Node = (erlang:get({This, '$class'})):toXmlNode(This, Document),
        (erlang:get({Document, '$class'})):appendChild(Document, Node),
        Document.

% throws Exception
save(This) ->
        IdFile = 'FileOutputStream':new(erlang:get({This, fileName})),
        IdOutData = 'DataOutputStream':new(IdFile),
        DocumentString = 'XmlDocumentHelper':toString((erlang:get({This, '$class'})):toXmlDoc(This)),
        (erlang:get({IdOutData, '$class'})):writeBytes(IdOutData, DocumentString).

