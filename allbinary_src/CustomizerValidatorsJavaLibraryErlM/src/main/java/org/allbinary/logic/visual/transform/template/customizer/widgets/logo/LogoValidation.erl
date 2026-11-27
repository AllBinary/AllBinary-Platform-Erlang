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
% package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.HttpRequestUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.Validation
% import org.allbinary.logic.io.file.FileData
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.apache.commons.fileupload.FileItem
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('LogoValidation').
-allbinary_package('org.allbinary.logic.visual.transform.template.customizer.widgets.logo').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['Validation']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Validation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, logoFileItem, undefined),
    allbinary_java:init_field(This, logoAbPath, undefined),
    allbinary_java:init_field(This, logoFile, undefined),
    allbinary_java:init_field(This, isFile, false),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Validation':'$init'(This),
    init_fields(This),
        erlang:put({This, isFile}, false),
        erlang:put({This, logoAbPath}, undefined),
        erlang:put({This, logoFile}, undefined).

new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'HashMap')), '$ctor_N66768'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66478} -> apply(?MODULE, AllBinaryCtor_N66478, [This, Node]);
        false ->
    'Validation':'$init'(This),
    init_fields(This),
        erlang:put({This, isFile}, false),
        erlang:put({This, logoAbPath}, 'AbPath':new((fun(Target_N66541) -> (erlang:get({Target_N66541, '$class'})):getNodeValue(Target_N66541) end)('DomSearchHelper':getNode(erlang:get({'LogoData':getInstance(), 'IMAGEPATH'}), (erlang:get({Node, '$class'})):getChildNodes(Node))), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        erlang:put({This, logoFile}, (fun(Target_N66654) -> (erlang:get({Target_N66654, '$class'})):getNodeValue(Target_N66654) end)('DomSearchHelper':getNode(erlang:get({'LogoData':getInstance(), 'IMAGEFILENAME'}), (erlang:get({Node, '$class'})):getChildNodes(Node))))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66768'(This, HashMap) ->
    'Validation':'$init'(This),
    init_fields(This),
        erlang:put({This, isFile}, true),
        (erlang:get({This, '$class'})):getFormData(This, HashMap).


% throws Exception
getFormData(This, HashMap) ->
        erlang:put({This, logoFileItem}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'LogoData':getInstance(), 'IMAGE'}))),
        erlang:put({This, logoAbPath}, 'AbPath':new((erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'LogoData':getInstance(), 'IMAGEPATH'})), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        case (erlang:get({This, logoFileItem}) =/= undefined) of
            true ->
            erlang:put({This, logoFile}, (fun(Target_N67113) -> (erlang:get({Target_N67113, '$class'})):generateFileName(Target_N67113, (fun(Target_N67138) -> (erlang:get({Target_N67138, '$class'})):getName(Target_N67138) end)(erlang:get({This, logoFileItem}))) end)('HttpRequestUtil':getInstance()));
            false -> ok
        end,
        case (fun(Target_N67167) -> (erlang:get({Target_N67167, '$class'})):contains(Target_N67167, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "HashMap: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({HashMap, '$class'})):toString(HashMap)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nLogoFileName: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, logoFile})),
            (fun(Target_N67392) -> (erlang:get({Target_N67392, '$class'})):putF(Target_N67392, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "getFormData()") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

isValid(This) ->
        try
        try
            Valid = true,
            FileData = 'FileData':getInstance(),
            case (fun(Target_N67594) -> (erlang:get({Target_N67594, '$class'})):contains(Target_N67594, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67653) -> (erlang:get({Target_N67653, '$class'})):putF(Target_N67653, "LogoValidation", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (not (fun(Target_N67712) -> (erlang:get({Target_N67712, '$class'})):isValidRequired(Target_N67712, (fun(Target_N67737) -> (erlang:get({Target_N67737, '$class'})):toString(Target_N67737) end)(erlang:get({This, logoAbPath})), 0, 512) end)('StringValidationUtil':getInstance())) of
                true ->
                case (fun(Target_N67775) -> (erlang:get({Target_N67775, '$class'})):contains(Target_N67775, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67834) -> (erlang:get({Target_N67834, '$class'})):putF(Target_N67834, allbinary_java:string_concat(["logoPath is invalid: ", (fun(Target_N67862) -> (erlang:get({Target_N67862, '$class'})):toString(Target_N67862) end)(erlang:get({This, logoAbPath}))]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            case (not (fun(Target_N67940) -> (erlang:get({Target_N67940, '$class'})):isValidRequired(Target_N67940, erlang:get({This, logoFile}), erlang:get({FileData, 'MINLEN'}), erlang:get({FileData, 'MAXLEN'})) end)('StringValidationUtil':getInstance())) of
                true ->
                case (fun(Target_N68019) -> (erlang:get({Target_N68019, '$class'})):contains(Target_N68019, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68078) -> (erlang:get({Target_N68078, '$class'})):putF(Target_N68078, allbinary_java:string_concat(["logoFile is invalid: ", erlang:get({This, logoFile})]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            case erlang:get({This, isFile}) of
                true ->
                case (erlang:get({This, logoFileItem}) =:= undefined) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                case (((fun(Target_N68249) -> (erlang:get({Target_N68249, '$class'})):getSize(Target_N68249) end)(erlang:get({This, logoFileItem})) > erlang:get({FileData, 'MAXIMAGEFILESIZE'})) orelse ((fun(Target_N68289) -> (erlang:get({Target_N68289, '$class'})):getSize(Target_N68289) end)(erlang:get({This, logoFileItem})) < erlang:get({FileData, 'MINIMAGEFILESIZE'}))) of
                    true ->
                    case (fun(Target_N68334) -> (erlang:get({Target_N68334, '$class'})):contains(Target_N68334, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N68393) -> (erlang:get({Target_N68393, '$class'})):putF(Target_N68393, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Image File Is Not The Right Size. ", erlang:get({FileData, 'MINIMAGEFILESIZE'})]), "< > "]), erlang:get({FileData, 'MAXIMAGEFILESIZE'})]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    throw({'$return', false});
                    false -> ok
                end;
                false -> ok
            end,
            case (fun(Target_N68529) -> (erlang:get({Target_N68529, '$class'})):contains(Target_N68529, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68588) -> (erlang:get({Target_N68588, '$class'})):putF(Target_N68588, allbinary_java:string_concat(["Logo Validation: ", Valid]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Valid})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68680) -> (erlang:get({Target_N68680, '$class'})):contains(Target_N68680, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68739) -> (erlang:get({Target_N68739, '$class'})):put(Target_N68739, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Logo is not valid."),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68980) -> (erlang:get({Target_N68980, '$class'})):contains(Target_N68980, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69039) -> (erlang:get({Target_N69039, '$class'})):put(Target_N69039, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

toHashMap(This) ->
        StringUtil = 'StringUtil':getInstance(),
        HashMap = (fun(Target_N69306) -> (erlang:get({Target_N69306, '$class'})):createHashMap(Target_N69306) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'LogoData':getInstance(), 'IMAGE'}), erlang:get({StringUtil, 'EMPTY_STRING'})),
        case (erlang:get({This, logoFile}) =/= undefined) of
            true ->
            (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'LogoData':getInstance(), 'IMAGEPATH'}), (fun(Target_N69595) -> (erlang:get({Target_N69595, '$class'})):toString(Target_N69595) end)(erlang:get({This, logoAbPath}))),
            (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'LogoData':getInstance(), 'IMAGEFILENAME'}), erlang:get({This, logoFile}));
            false ->
            (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'LogoData':getInstance(), 'IMAGEPATH'}), undefined),
            (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'LogoData':getInstance(), 'IMAGEFILENAME'}), erlang:get({This, logoFile}))
        end,
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (erlang:get({This, '$class'})):toHashMap(This),
        'ModDomHelper':createNameValueNodes(Document, erlang:get({'LogoData':getInstance(), 'NAME'}), HashMap).

% throws Exception
processLogoFile(This) ->
        case (fun(Target_N69885) -> (erlang:get({Target_N69885, '$class'})):contains(Target_N69885, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Processing logoFile: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70027) -> (erlang:get({Target_N70027, '$class'})):toString(Target_N70027) end)(erlang:get({This, logoAbPath}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, logoFile})),
            (fun(Target_N70086) -> (erlang:get({Target_N70086, '$class'})):putF(Target_N70086, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "processLogoFile()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (fun(Target_N70138) -> (erlang:get({Target_N70138, '$class'})):saveFiles(Target_N70138, erlang:get({This, logoFileItem})) end)('LogoImageFileUtil':new(erlang:get({This, logoAbPath}), erlang:get({This, logoFile}))).

