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
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, logoFileItem, undefined),
    allbinary_java:init_field(This, logoAbPath, undefined),
    allbinary_java:init_field(This, logoFile, undefined),
    allbinary_java:init_field(This, isFile, false),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Validation':'$init'(This),
    init_fields(This),
        put({This, isFile}, false),
        put({This, logoAbPath}, undefined),
        put({This, logoFile}, undefined).

new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    'Validation':'$init'(This),
    init_fields(This),
        put({This, isFile}, false),
        put({This, logoAbPath}, 'AbPath':new((fun(Target_N66541) -> (get({Target_N66541, '$class'})):getNodeValue(Target_N66541) end)('DomSearchHelper':getNode(get({'LogoData':getInstance(), 'IMAGEPATH'}), (get({Node, '$class'})):getChildNodes(Node))), get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        put({This, logoFile}, (fun(Target_N66654) -> (get({Target_N66654, '$class'})):getNodeValue(Target_N66654) end)('DomSearchHelper':getNode(get({'LogoData':getInstance(), 'IMAGEFILENAME'}), (get({Node, '$class'})):getChildNodes(Node))))
% unreachable Java constructor overload with the same guards as an earlier clause
.


% throws Exception
getFormData(This, HashMap) ->
        put({This, logoFileItem}, (get({HashMap, '$class'})):get(HashMap, get({'LogoData':getInstance(), 'IMAGE'}))),
        put({This, logoAbPath}, 'AbPath':new((get({HashMap, '$class'})):get(HashMap, get({'LogoData':getInstance(), 'IMAGEPATH'})), get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        case (get({This, logoFileItem}) =/= undefined) of
            true ->
            put({This, logoFile}, (fun(Target_N67113) -> (get({Target_N67113, '$class'})):generateFileName(Target_N67113, (get({get({This, logoFileItem}), '$class'})):getName(get({This, logoFileItem}))) end)('HttpRequestUtil':getInstance()));
            false -> ok
        end,
        case (fun(Target_N67167) -> (get({Target_N67167, '$class'})):contains(Target_N67167, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, "HashMap: "),
            (get({StringBuffer, '$class'})):append(StringBuffer, (get({HashMap, '$class'})):toString(HashMap)),
            (get({StringBuffer, '$class'})):append(StringBuffer, "\nLogoFileName: "),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({This, logoFile})),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, "getFormData()");
            false -> ok
        end.

isValid(This) ->
        try
        try
            Valid = true,
            FileData = 'FileData':getInstance(),
            case (fun(Target_N67594) -> (get({Target_N67594, '$class'})):contains(Target_N67594, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "LogoValidation", This, get({get({This, commonStrings}), 'IS_VALID'}));
                false -> ok
            end,
            case (not (fun(Target_N67712) -> (get({Target_N67712, '$class'})):isValidRequired(Target_N67712, (get({get({This, logoAbPath}), '$class'})):toString(get({This, logoAbPath})), 0, 512) end)('StringValidationUtil':getInstance())) of
                true ->
                case (fun(Target_N67775) -> (get({Target_N67775, '$class'})):contains(Target_N67775, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["logoPath is invalid: ", (get({get({This, logoAbPath}), '$class'})):toString(get({This, logoAbPath}))]), This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            case (not (fun(Target_N67940) -> (get({Target_N67940, '$class'})):isValidRequired(Target_N67940, get({This, logoFile}), get({FileData, 'MINLEN'}), get({FileData, 'MAXLEN'})) end)('StringValidationUtil':getInstance())) of
                true ->
                case (fun(Target_N68019) -> (get({Target_N68019, '$class'})):contains(Target_N68019, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["logoFile is invalid: ", get({This, logoFile})]), This, get({get({This, commonStrings}), 'IS_VALID'}));
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            case get({This, isFile}) of
                true ->
                case (get({This, logoFileItem}) =:= undefined) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                case (((get({get({This, logoFileItem}), '$class'})):getSize(get({This, logoFileItem})) > get({FileData, 'MAXIMAGEFILESIZE'})) orelse ((get({get({This, logoFileItem}), '$class'})):getSize(get({This, logoFileItem})) < get({FileData, 'MINIMAGEFILESIZE'}))) of
                    true ->
                    case (fun(Target_N68334) -> (get({Target_N68334, '$class'})):contains(Target_N68334, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Image File Is Not The Right Size. ", get({FileData, 'MINIMAGEFILESIZE'})]), "< > "]), get({FileData, 'MAXIMAGEFILESIZE'})]), This, get({get({This, commonStrings}), 'IS_VALID'}));
                        false -> ok
                    end,
                    throw({'$return', false});
                    false -> ok
                end;
                false -> ok
            end,
            case (fun(Target_N68529) -> (get({Target_N68529, '$class'})):contains(Target_N68529, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Logo Validation: ", Valid]), This, get({get({This, commonStrings}), 'IS_VALID'}));
                false -> ok
            end,
            throw({'$return', Valid})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68680) -> (get({Target_N68680, '$class'})):contains(Target_N68680, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to validate form", This, get({get({This, commonStrings}), 'IS_VALID'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, "Logo is not valid."),
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68980) -> (get({Target_N68980, '$class'})):contains(Target_N68980, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation error info", This, "validationInfo()", E);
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
        HashMap = (fun(Target_N69306) -> (get({Target_N69306, '$class'})):createHashMap(Target_N69306) end)('StdUtil':getInstance()),
        (get({HashMap, '$class'})):put(HashMap, get({'LogoData':getInstance(), 'IMAGE'}), get({StringUtil, 'EMPTY_STRING'})),
        case (get({This, logoFile}) =/= undefined) of
            true ->
            (get({HashMap, '$class'})):put(HashMap, get({'LogoData':getInstance(), 'IMAGEPATH'}), (get({get({This, logoAbPath}), '$class'})):toString(get({This, logoAbPath}))),
            (get({HashMap, '$class'})):put(HashMap, get({'LogoData':getInstance(), 'IMAGEFILENAME'}), get({This, logoFile}));
            false ->
            (get({HashMap, '$class'})):put(HashMap, get({'LogoData':getInstance(), 'IMAGEPATH'}), undefined),
            (get({HashMap, '$class'})):put(HashMap, get({'LogoData':getInstance(), 'IMAGEFILENAME'}), get({This, logoFile}))
        end,
        HashMap.

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (get({This, '$class'})):toHashMap(This),
        'ModDomHelper':createNameValueNodes(Document, get({'LogoData':getInstance(), 'NAME'}), HashMap).

% throws Exception
processLogoFile(This) ->
        case (fun(Target_N69885) -> (get({Target_N69885, '$class'})):contains(Target_N69885, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, "Processing logoFile: "),
            (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, logoAbPath}), '$class'})):toString(get({This, logoAbPath}))),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({This, logoFile})),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, "processLogoFile()");
            false -> ok
        end,
        (fun(Target_N70138) -> (get({Target_N70138, '$class'})):saveFiles(Target_N70138, get({This, logoFileItem})) end)('LogoImageFileUtil':new(get({This, logoAbPath}), get({This, logoFile}))).

