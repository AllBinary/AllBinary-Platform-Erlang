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
% package org.allbinary.input.automation.module.generic.configuration.profile.actions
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
% import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.CommonDataFileStrings
% import org.allbinary.logic.io.path.AbPath
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('GenericProfileActions').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile.actions').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
% implements DomDocumentMappingInterface
-allbinary_implements(['DomNodeInterface', 'DomDocumentMappingInterface']).

static_init() ->
    erlang:put({?MODULE, 'DEFAULT_PROFILE_ACTIONS_PATH'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('GenericProfiles', 'DEFAULT_PROFILES_PATH')), "actions/"])),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonFileStrings}, 'CommonDataFileStrings':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, genericProfileActionsJPanel, undefined),
    allbinary_java:init_field(This, actionsDefaultListModelHelper, undefined),
    allbinary_java:init_field(This, hashMap, undefined),
    ok.


new(GenericProfileActionsJPanel, Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GenericProfileActionsJPanel, Name),
    This.

'$init'(This, GenericProfileActionsJPanel, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setName(This, Name),
        (erlang:get({This, '$class'})):init(This, GenericProfileActionsJPanel),
        (erlang:get({This, '$class'})):load(This).

new(GenericProfileActionsJPanel, AbPath, Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GenericProfileActionsJPanel, AbPath, Name),
    This.

'$init'(This, GenericProfileActionsJPanel, AbPath, Name) when (is_list(Name) orelse Name =:= undefined) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(AbPath, 'FileInputStream')), '$ctor_N66771'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66617} -> apply(?MODULE, AllBinaryCtor_N66617, [This, GenericProfileActionsJPanel, AbPath, Name]);
        false ->
    init_fields(This),
        (erlang:get({This, '$class'})):setName(This, Name),
        (erlang:get({This, '$class'})):init(This, GenericProfileActionsJPanel),
        (erlang:get({This, '$class'})):load(This)
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66771'(This, GenericProfileActionsJPanel, FileInputStream, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setName(This, Name),
        (erlang:get({This, '$class'})):init(This, GenericProfileActionsJPanel),
        (erlang:get({This, '$class'})):fileInit(This, FileInputStream).


% throws Exception
init(This, GenericProfileActionsJPanel) ->
        (erlang:get({This, '$class'})):setGenericProfileActionsJPanel(This, GenericProfileActionsJPanel),
        erlang:put({This, actionsDefaultListModelHelper}, 'DefaultListModelHelper':new()),
        (erlang:get({This, '$class'})):setHashMap(This, 'HashMap':new()).

% throws Exception
save(This) ->
        IdFile = 'FileOutputStream':new(allbinary_java:string_concat([allbinary_java:string_concat([erlang:get(allbinary_java:static_key('GenericProfileActions', 'DEFAULT_PROFILE_ACTIONS_PATH')), (erlang:get({This, '$class'})):getName(This)]), erlang:get({erlang:get({This, commonFileStrings}), '_XML'})])),
        IdOutData = 'DataOutputStream':new(IdFile),
        (erlang:get({IdOutData, '$class'})):writeBytes(IdOutData, 'XmlDocumentHelper':toString((erlang:get({This, '$class'})):toXmlDoc(This))).

getFile(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        FileName = allbinary_java:string_concat([allbinary_java:string_concat([erlang:get(allbinary_java:static_key('GenericProfileActions', 'DEFAULT_PROFILE_ACTIONS_PATH')), Name]), erlang:get({erlang:get({This, commonFileStrings}), '_XML'})]),
        'JavaFile':new(FileName).

% throws Exception
load(This) ->
        File = (erlang:get({This, '$class'})):getFile(This, (erlang:get({This, '$class'})):getName(This)),
        case (erlang:get({File, '$class'})):isFile(File) of
            true ->
            IdFile = 'FileInputStream':new(File),
            (erlang:get({This, '$class'})):fileInit(This, IdFile);
            false ->
            (fun(Target_N67547) -> (erlang:get({Target_N67547, '$class'})):putF(Target_N67547, allbinary_java:string_concat(["No Profile: ", (erlang:get({File, '$class'})):getAbsolutePath(File)]), This, "Contructor") end)(erlang:get({This, logUtil}))
        end.

% throws Exception
fileInit(This, FileInputStream) ->
        erlang:put({local, ?MODULE, 'N67716', bytes}, array:new(100000, {default, 0})),
        Length = (erlang:get({FileInputStream, '$class'})):read(FileInputStream, erlang:get({local, ?MODULE, 'N67716', bytes})),
        Data = allbinary_java:to_string(erlang:get({local, ?MODULE, 'N67716', bytes})),
        EndIndex = allbinary_java:last_index_of(Data, $>),
        Document = 'DomDocumentHelper':create(string:slice(Data, 0, ((EndIndex + 1)) - (0))),
        NameNodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get(allbinary_java:static_key('GenericProfileActionsData', 'NAME'))),
        (fun(Target_N68068) -> (erlang:get({Target_N68068, '$class'})):putF(Target_N68068, allbinary_java:string_concat(["Number Of Profiles Specified: ", (erlang:get({NameNodeList, '$class'})):getLength(NameNodeList)]), This, "Contructor") end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            Node = (erlang:get({NameNodeList, '$class'})):item(NameNodeList, Index),
            NodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
            case (NodeList =/= undefined) of
                true ->
                (erlang:get({This, '$class'})):initActions(This, NodeList);
                false ->
                erlang:error({'Exception', allbinary_java:string_concat([erlang:get(allbinary_java:static_key('GenericProfileActionData', 'NAME')), " Name Node Node Children"])})
            end
        end, lists:seq(0, (erlang:get({NameNodeList, '$class'})):getLength(NameNodeList) - 1)),
        (fun(Target_N68409) -> (erlang:get({Target_N68409, '$class'})):putF(Target_N68409, allbinary_java:string_concat([allbinary_java:string_concat(["Loaded: ", (fun(Target_N68441) -> (erlang:get({Target_N68441, '$class'})):size(Target_N68441) end)((erlang:get({This, '$class'})):getHashMap(This))]), " Configuration Profile Action(s)"]), This, "Contructor") end)(erlang:get({This, logUtil})),
        (fun(Target_N68479) -> (erlang:get({Target_N68479, '$class'})):initDefaultModelList(Target_N68479) end)((erlang:get({This, '$class'})):getDefaultListModelHelper(This)).

% throws Exception
initActions(This, NodeList) ->
        lists:foreach(fun(Index) ->
            ActionNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            case (ActionNode =/= undefined) of
                true ->
                GenericConfigurationProfileAction = 'GenericProfileAction':new((fun(Target_N68716) -> (erlang:get({Target_N68716, '$class'})):getGenericProfileActionJPanel(Target_N68716) end)((erlang:get({This, '$class'})):getGenericProfileActionsJPanel(This)), ActionNode),
                (fun(Target_N68764) -> (erlang:get({Target_N68764, '$class'})):put(Target_N68764, (erlang:get({GenericConfigurationProfileAction, '$class'})):getName(GenericConfigurationProfileAction), GenericConfigurationProfileAction) end)((erlang:get({This, '$class'})):getHashMap(This)),
                (fun(Target_N68814) -> (erlang:get({Target_N68814, '$class'})):add(Target_N68814, (erlang:get({GenericConfigurationProfileAction, '$class'})):getName(GenericConfigurationProfileAction)) end)((erlang:get({This, '$class'})):getDefaultListModelHelper(This));
                false ->
                erlang:error({'Exception', allbinary_java:string_concat([erlang:get(allbinary_java:static_key('GenericProfileActionData', 'NAME')), " Node Null"])})
            end
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)).

getDefaultListModelHelper(This) ->
        erlang:get({This, actionsDefaultListModelHelper}).

getAction(This, String) when (is_list(String) orelse String =:= undefined) ->
        (fun(Target_N69041) -> (erlang:get({Target_N69041, '$class'})):get(Target_N69041, String) end)((erlang:get({This, '$class'})):getHashMap(This)).

% throws Exception
add(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        GenericProfileAction = 'GenericProfileAction':new(Name),
        (fun(Target_N69184) -> (erlang:get({Target_N69184, '$class'})):put(Target_N69184, (erlang:get({GenericProfileAction, '$class'})):getName(GenericProfileAction), GenericProfileAction) end)((erlang:get({This, '$class'})):getHashMap(This)),
        (fun(Target_N69234) -> (erlang:get({Target_N69234, '$class'})):add(Target_N69234, (erlang:get({GenericProfileAction, '$class'})):getName(GenericProfileAction)) end)((erlang:get({This, '$class'})):getDefaultListModelHelper(This)),
        (fun(Target_N69276) -> (erlang:get({Target_N69276, '$class'})):initDefaultModelList(Target_N69276) end)((erlang:get({This, '$class'})):getDefaultListModelHelper(This)),
        (erlang:get({This, '$class'})):save(This).

% throws Exception
remove(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N69370) -> (erlang:get({Target_N69370, '$class'})):remove(Target_N69370, Name) end)((erlang:get({This, '$class'})):getHashMap(This)),
        (fun(Target_N69404) -> (erlang:get({Target_N69404, '$class'})):remove(Target_N69404, Name) end)((erlang:get({This, '$class'})):getDefaultListModelHelper(This)),
        (fun(Target_N69438) -> (erlang:get({Target_N69438, '$class'})):initDefaultModelList(Target_N69438) end)((erlang:get({This, '$class'})):getDefaultListModelHelper(This)),
        (erlang:get({This, '$class'})):save(This).

toHashMap(This) ->
        HashMap = (fun(Target_N69540) -> (erlang:get({Target_N69540, '$class'})):createHashMap(Target_N69540) end)('StdUtil':getInstance()),
        (fun(Target_N69583) -> (erlang:get({Target_N69583, '$class'})):putF(Target_N69583, allbinary_java:string_concat(["HashMap: ", (erlang:get({HashMap, '$class'})):toString(HashMap)]), This, "toHashMap()") end)(erlang:get({This, logUtil})),
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('GenericProfileActionsData', 'NAME'))),
        Set = (fun(Target_N69753) -> (erlang:get({Target_N69753, '$class'})):keySet(Target_N69753) end)((erlang:get({This, '$class'})):getHashMap(This)),
        ActionNameArray = (erlang:get({Set, '$class'})):toArray(Set),
        Size = array:size(ActionNameArray),
        lists:foreach(fun(Index) ->
            NextActionName = array:get(Index, ActionNameArray),
            NextGenericProfileAction = (erlang:get({This, '$class'})):getAction(This, NextActionName),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({NextGenericProfileAction, '$class'})):toXmlNode(NextGenericProfileAction, Document))
        end, lists:seq(0, Size - 1)),
        Node.

% throws Exception
toXmlDoc(This) ->
        Document = 'DomDocumentHelper':create(),
        Node = (erlang:get({This, '$class'})):toXmlNode(This, Document),
        (erlang:get({Document, '$class'})):appendChild(Document, Node),
        Document.

getGenericProfileActionsJPanel(This) ->
        erlang:get({This, genericProfileActionsJPanel}).

setGenericProfileActionsJPanel(This, GenericProfileActionsJPanel) ->
        erlang:put({This, genericProfileActionsJPanel}, GenericProfileActionsJPanel).

getHashMap(This) ->
        erlang:get({This, hashMap}).

setHashMap(This, HashMap) ->
        erlang:put({This, hashMap}, HashMap).

getName(This) ->
        erlang:get({This, name}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

