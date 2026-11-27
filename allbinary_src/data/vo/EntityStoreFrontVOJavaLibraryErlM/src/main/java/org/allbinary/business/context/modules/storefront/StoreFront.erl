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
% package org.allbinary.business.context.modules.storefront
% import java.util.Calendar
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.context.configuration.ContextConfiguration
% import org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping
% import org.allbinary.business.context.configuration.ContextConfigurationInterface
% import org.allbinary.business.context.configuration.ContextConfigurationInterfaceFactory
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.UserData
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.RequestParams
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.file.FileUtil
% import org.allbinary.logic.io.file.directory.Directory
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.io.path.AbPathUtil
% import org.allbinary.logic.string.SpecialCharacterUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.string.regex.replace.Replace
% import org.allbinary.logic.string.tokens.Tokenizer
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.apache.commons.lang3.StringEscapeUtils
% import org.w3c.dom.Document
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreFront').
-allbinary_package('org.allbinary.business.context.modules.storefront').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements StoreFrontInterface
-allbinary_implements(['StoreFrontInterface']).

static_init() ->
    erlang:put({?MODULE, 'RESOURCES'}, allbinary_java:string_concat([" Resources", erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})])),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, directory}, 'Directory':getInstance()),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, abPathUtil}, 'AbPathUtil':getInstance()),
    erlang:put({This, name}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, basketName}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, homeHostName}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, homeHostNamePath}, erlang:get({erlang:get({This, abPathUtil}), 'NO_ABPATH'})),
    erlang:put({This, hostName}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, hostNamePath}, erlang:get({erlang:get({This, abPathUtil}), 'NO_ABPATH'})),
    erlang:put({This, testHomeHostName}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, testHomeHostNamePath}, erlang:get({erlang:get({This, abPathUtil}), 'NO_ABPATH'})),
    erlang:put({This, testHostName}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, testHostNamePath}, erlang:get({erlang:get({This, abPathUtil}), 'NO_ABPATH'})),
    erlang:put({This, imagePath}, erlang:get({erlang:get({This, abPathUtil}), 'NO_ABPATH'})),
    erlang:put({This, staticPath}, erlang:get({erlang:get({This, abPathUtil}), 'NO_ABPATH'})),
    erlang:put({This, categoryPath}, erlang:get({erlang:get({This, abPathUtil}), 'NO_ABPATH'})),
    erlang:put({This, inventoryControl}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    allbinary_java:init_field(This, contextConfigurationInterface, undefined),
    erlang:put({This, subStores}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, tagLocation}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, packageLocation}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, ftp}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, ftpPath}, erlang:get({erlang:get({This, abPathUtil}), 'NO_ABPATH'})),
    erlang:put({This, ftpUserName}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, ftpPassword}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, testFtp}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, testFtpPath}, erlang:get({erlang:get({This, abPathUtil}), 'NO_ABPATH'})),
    erlang:put({This, testFtpUserName}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, testFtpPassword}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, timeCreated}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, lastModified}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
    erlang:put({This, 'MINCHAR'}, 0),
    erlang:put({This, 'MINSTORENAMELENGTH'}, 1),
    erlang:put({This, 'MAXCHAR'}, 255),
    erlang:put({This, 'EMPTY_STRING'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, 'ONE_EMPTY_STRING_ARRAY'}, erlang:get({'StringUtil':getInstance(), 'ONE_EMPTY_STRING_ARRAY'})),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, contextConfigurationInterface}, 'ContextConfiguration':new()).

new(Request) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Request),
    This.

'$init'(This, Request) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Request, 'HashMap')), '$ctor_N68976'}, {false, undefined}]) of
        {true, AllBinaryCtor_N68715} -> apply(?MODULE, AllBinaryCtor_N68715, [This, Request]);
        false ->
    init_fields(This),
        (erlang:get({This, '$class'})):getFormData(This, (fun(Target_N68738) -> (erlang:get({Target_N68738, '$class'})):toHashMap(Target_N68738) end)('RequestParams':new(Request))),
        case (fun(Target_N68775) -> (erlang:get({Target_N68775, '$class'})):contains(Target_N68775, erlang:get({'LogConfigTypeFactory':getInstance(), 'EMAILLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68834) -> (erlang:get({Target_N68834, '$class'})):putF(Target_N68834, "TWB- needs update for adding and updating context configuration - currently defaults to admin context config", This, "StoreFront") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):setContextConfigurationInterface(This, (fun(Target_N68886) -> (erlang:get({Target_N68886, '$class'})):getInstance(Target_N68886, "Admin") end)('ContextConfigurationInterfaceFactory':getInstance()))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N68976'(This, HashMap) ->
    init_fields(This),
        (erlang:get({This, '$class'})):getFormData(This, HashMap),
        DomDocumentString = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'StoreFrontData':getInstance(), 'CONFIGURATION'})),
        case (DomDocumentString =:= undefined) of
            true ->
            Document = 'DomDocumentHelper':create(DomDocumentString),
            (erlang:get({This, '$class'})):setContextConfigurationInterface(This, (fun(Target_N69199) -> (erlang:get({Target_N69199, '$class'})):getInstance(Target_N69199, Document) end)('ContextConfigurationInterfaceFactory':getInstance()));
            false -> ok
        end.


isColumn(This, ColumnName) when (is_list(ColumnName) orelse ColumnName =:= undefined) ->
        try
        case (((erlang:get({ColumnName, '$class'})):compareTo(ColumnName, erlang:get({'StoreFrontData':getInstance(), 'NAME'})) =:= 0) orelse ((erlang:get({ColumnName, '$class'})):compareTo(ColumnName, erlang:get(allbinary_java:static_key('UserData', 'MAINEMAIL'))) =:= 0)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
createPath(This, Key, HashMap) when (is_list(Key) orelse Key =:= undefined) ->
        'AbPath':new((erlang:get({This, '$class'})):create(This, erlang:get({This, 'EMPTY_STRING'}), Key, HashMap), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

% throws Exception
createPath(This, Append, Key, HashMap) when (is_list(Append) orelse Append =:= undefined), (is_list(Key) orelse Key =:= undefined) ->
        'AbPath':new((erlang:get({This, '$class'})):create(This, Append, Key, HashMap), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

get(This, Key, HashMap) when (is_list(Key) orelse Key =:= undefined) ->
        (erlang:get({This, '$class'})):create(This, erlang:get({This, 'EMPTY_STRING'}), Key, HashMap).

create(This, Append, Key, HashMap) when (is_list(Append) orelse Append =:= undefined), (is_list(Key) orelse Key =:= undefined) ->
        try
        Path = (erlang:get({HashMap, '$class'})):get(HashMap, Key),
        case (fun(Target_N70008) -> (erlang:get({Target_N70008, '$class'})):isEmpty(Target_N70008, Path) end)('StringValidationUtil':getInstance()) of
            true ->
            throw({'$return', erlang:get({This, 'EMPTY_STRING'})});
            false ->
            case (erlang:get({This, '$class'})):isColumn(This, Path) of
                true ->
                throw({'$return', allbinary_java:string_concat([(erlang:get({HashMap, '$class'})):get(HashMap, Path), Append])});
                false ->
                throw({'$return', Path})
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getFormData(This, StoreHashMap) ->
        StoreFrontData = 'StoreFrontData':getInstance(),
        erlang:put({This, name}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'NAME'}))),
        erlang:put({This, basketName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'NAME'}))),
        erlang:put({This, homeHostName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'HOMEHOSTNAME'}))),
        erlang:put({This, homeHostNamePath}, (erlang:get({This, '$class'})):createPath(This, erlang:get({StoreFrontData, 'HOMEHOSTNAMEPATH'}), StoreHashMap)),
        erlang:put({This, hostName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'HOSTNAME'}))),
        erlang:put({This, hostNamePath}, (erlang:get({This, '$class'})):createPath(This, erlang:get({StoreFrontData, 'HOSTNAMEPATH'}), StoreHashMap)),
        erlang:put({This, testHomeHostName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TESTHOMEHOSTNAME'}))),
        erlang:put({This, testHomeHostNamePath}, (erlang:get({This, '$class'})):createPath(This, erlang:get({StoreFrontData, 'TESTHOMEHOSTNAMEPATH'}), StoreHashMap)),
        erlang:put({This, testHostName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TESTHOSTNAME'}))),
        erlang:put({This, testHostNamePath}, (erlang:get({This, '$class'})):createPath(This, erlang:get({StoreFrontData, 'TESTHOSTNAMEPATH'}), StoreHashMap)),
        erlang:put({This, imagePath}, (erlang:get({This, '$class'})):createPath(This, erlang:get(allbinary_java:static_key('StoreFront', 'RESOURCES')), erlang:get({StoreFrontData, 'IMAGEPATH'}), StoreHashMap)),
        erlang:put({This, staticPath}, (erlang:get({This, '$class'})):createPath(This, allbinary_java:string_concat([" Products", erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})]), erlang:get({StoreFrontData, 'STATICPATH'}), StoreHashMap)),
        erlang:put({This, categoryPath}, (erlang:get({This, '$class'})):createPath(This, erlang:get(allbinary_java:static_key('StoreFront', 'RESOURCES')), erlang:get({StoreFrontData, 'CATEGORYPATH'}), StoreHashMap)),
        erlang:put({This, inventoryControl}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'INVENTORYCONTROL'}))),
        erlang:put({This, subStores}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'SUBSTORES'}))),
        erlang:put({This, tagLocation}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TAGLOCATION'}))),
        erlang:put({This, packageLocation}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'PACKAGELOCATION'}))),
        erlang:put({This, ftp}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'FTP'}))),
        erlang:put({This, ftpPath}, (erlang:get({This, '$class'})):createPath(This, erlang:get({StoreFrontData, 'FTPPATH'}), StoreHashMap)),
        erlang:put({This, ftpUserName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'FTPUSERNAME'}))),
        erlang:put({This, ftpPassword}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'FTPPASSWORD'}))),
        erlang:put({This, testFtp}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TESTFTP'}))),
        erlang:put({This, testFtpPath}, (erlang:get({This, '$class'})):createPath(This, erlang:get({StoreFrontData, 'TESTFTPPATH'}), StoreHashMap)),
        erlang:put({This, testFtpUserName}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TESTFTPUSERNAME'}))),
        erlang:put({This, testFtpPassword}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({StoreFrontData, 'TESTFTPPASSWORD'}))),
        erlang:put({This, timeCreated}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({'EntryData':getInstance(), 'TIMECREATED'}))),
        erlang:put({This, lastModified}, (erlang:get({StoreHashMap, '$class'})):get(StoreHashMap, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}))).

isNameValid(This) ->
        try
        case (not (fun(Target_N72184) -> (erlang:get({Target_N72184, '$class'})):isValidRequired(Target_N72184, erlang:get({This, name}), erlang:get({This, 'MINSTORENAMELENGTH'}), erlang:get({This, 'MAXCHAR'})) end)('StringValidationUtil':getInstance())) of
            true ->
            throw({'$return', false});
            false ->
            erlang:put({local, ?MODULE, 'N72169', isEscapedCharactersContained}, false),
            StoreNameEscaped = 'StringEscapeUtils':escapeHtml3(erlang:get({This, name})),
            case ((fun(Target_N72352) -> (erlang:get({Target_N72352, '$class'})):compareTo(Target_N72352, StoreNameEscaped) end)(erlang:get({This, name})) =/= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N72169', isEscapedCharactersContained}, true);
                false -> ok
            end,
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            erlang:put({local, ?MODULE, 'N72169', isSpacesContained}, false),
            case (erlang:get({StringValidationUtil, '$class'})):containsSpaces(StringValidationUtil, erlang:get({This, name})) of
                true ->
                erlang:put({local, ?MODULE, 'N72169', isSpacesContained}, true);
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N72169', isSpacesContained}) orelse erlang:get({local, ?MODULE, 'N72169', isEscapedCharactersContained})) of
                true ->
                HashMap = 'SpecialCharacterUtil':getHashMap(),
                (erlang:get({HashMap, '$class'})):put(HashMap, array:from_list([erlang:get({'CommonSeps':getInstance(), 'SPACE'})]), erlang:get({This, 'ONE_EMPTY_STRING_ARRAY'})),
                erlang:put({This, name}, (fun(Target_N72735) -> (erlang:get({Target_N72735, '$class'})):all(Target_N72735, erlang:get({This, name})) end)('Replace':new(HashMap)));
                false -> ok
            end
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValid(This) ->
        try
        erlang:put({local, ?MODULE, 'N72857', valid}, true),
        erlang:put({local, ?MODULE, 'N72857', valid}, (erlang:get({This, '$class'})):isNameValid(This)),
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, basketName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, homeHostName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, (fun(Target_N73212) -> (erlang:get({Target_N73212, '$class'})):toString(Target_N73212) end)(erlang:get({This, homeHostNamePath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, hostName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (fun(Target_N73422) -> (erlang:get({Target_N73422, '$class'})):toString(Target_N73422) end)(erlang:get({This, hostNamePath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, testHomeHostName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, (fun(Target_N73632) -> (erlang:get({Target_N73632, '$class'})):toString(Target_N73632) end)(erlang:get({This, testHomeHostNamePath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, testHostName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, (fun(Target_N73842) -> (erlang:get({Target_N73842, '$class'})):toString(Target_N73842) end)(erlang:get({This, testHostNamePath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (fun(Target_N73951) -> (erlang:get({Target_N73951, '$class'})):toString(Target_N73951) end)(erlang:get({This, imagePath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (fun(Target_N74060) -> (erlang:get({Target_N74060, '$class'})):toString(Target_N74060) end)(erlang:get({This, staticPath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (fun(Target_N74169) -> (erlang:get({Target_N74169, '$class'})):toString(Target_N74169) end)(erlang:get({This, categoryPath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, inventoryControl}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, subStores}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, tagLocation}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, packageLocation}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, ftp}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, (fun(Target_N74787) -> (erlang:get({Target_N74787, '$class'})):toString(Target_N74787) end)(erlang:get({This, ftpPath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, ftpUserName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, ftpPassword}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, testFtp}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, (fun(Target_N75199) -> (erlang:get({Target_N75199, '$class'})):toString(Target_N75199) end)(erlang:get({This, testFtpPath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, testFtpUserName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, testFtpPassword}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72857', valid}, false);
            false -> ok
        end,
        case ((fun(Target_N75493) -> (erlang:get({Target_N75493, '$class'})):booleanValue(Target_N75493) end)(erlang:get({local, ?MODULE, 'N72857', valid})) =:= true) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

nameValidationInfo(This) ->
        try
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, name}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Name is invalid. Must be < "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, 'MAXCHAR'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters.<br>"),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
            false -> ok
        end,
        erlang:get({This, 'EMPTY_STRING'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):nameValidationInfo(This)),
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, basketName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Basket name is invalid. Must be < "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, 'MAXCHAR'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters.<br>");
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, homeHostName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Home host name is invalid. Must be < "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, 'MAXCHAR'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters.<br>");
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, (fun(Target_N76394) -> (erlang:get({Target_N76394, '$class'})):toString(Target_N76394) end)(erlang:get({This, homeHostNamePath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Home host name path is invalid. Must be < "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, 'MAXCHAR'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters.<br>");
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, hostName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Host name is invalid. Must be < "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, 'MAXCHAR'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters.<br>");
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (fun(Target_N76714) -> (erlang:get({Target_N76714, '$class'})):toString(Target_N76714) end)(erlang:get({This, hostNamePath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Host name path is invalid. Must be < "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, 'MAXCHAR'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters.<br>");
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, testHomeHostName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Test home host name is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, (fun(Target_N76998) -> (erlang:get({Target_N76998, '$class'})):toString(Target_N76998) end)(erlang:get({This, testHomeHostNamePath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Test home host name path is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, testHostName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Test host name is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, (fun(Target_N77246) -> (erlang:get({Target_N77246, '$class'})):toString(Target_N77246) end)(erlang:get({This, testHostNamePath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Test host name path is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (fun(Target_N77374) -> (erlang:get({Target_N77374, '$class'})):toString(Target_N77374) end)(erlang:get({This, imagePath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Image path is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (fun(Target_N77502) -> (erlang:get({Target_N77502, '$class'})):toString(Target_N77502) end)(erlang:get({This, staticPath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Static path is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, (fun(Target_N77630) -> (erlang:get({Target_N77630, '$class'})):toString(Target_N77630) end)(erlang:get({This, categoryPath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Category path is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, inventoryControl}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Inventory control is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, subStores}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Sub stores is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, tagLocation}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Tag location is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, packageLocation}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Package location is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, ftp}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Ftp is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, (fun(Target_N78362) -> (erlang:get({Target_N78362, '$class'})):toString(Target_N78362) end)(erlang:get({This, ftpPath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Ftp path is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, ftpUserName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Ftp username is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, ftpPassword}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Ftp password is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, testFtp}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Test ftp is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, (fun(Target_N78850) -> (erlang:get({Target_N78850, '$class'})):toString(Target_N78850) end)(erlang:get({This, testFtpPath})), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Test ftp Path is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, testFtpUserName}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Test ftp username is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, testFtpPassword}), erlang:get({This, 'MINCHAR'}), erlang:get({This, 'MAXCHAR'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Test ftp password is invalid. Must be < ", erlang:get({This, 'MAXCHAR'})]), " and > 0 characters.<br>"]));
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N79229) -> (erlang:get({Target_N79229, '$class'})):contains(Target_N79229, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N79288) -> (erlang:get({Target_N79288, '$class'})):put(Target_N79288, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getTestHtmlPath(This) ->
        ('URLGLOBALS':getTestHtmlPath() + (erlang:get({This, '$class'})):getCurrentHostNamePath(This)).

getCurrentHostName(This) ->
        erlang:put({local, ?MODULE, 'N79459', location}, erlang:get({This, 'EMPTY_STRING'})),
        case 'URLGLOBALS':isTestingMode() of
            true ->
            erlang:put({local, ?MODULE, 'N79459', location}, (erlang:get({This, '$class'})):getTestHostName(This));
            false ->
            erlang:put({local, ?MODULE, 'N79459', location}, (erlang:get({This, '$class'})):getHostName(This))
        end,
        erlang:get({local, ?MODULE, 'N79459', location}).

getCurrentHostNamePath(This) ->
        erlang:put({local, ?MODULE, 'N79633', location}, erlang:get({This, 'EMPTY_STRING'})),
        case 'URLGLOBALS':isTestingMode() of
            true ->
            erlang:put({local, ?MODULE, 'N79633', location}, (erlang:get({This, '$class'})):getTestHostNamePath(This));
            false ->
            erlang:put({local, ?MODULE, 'N79633', location}, (erlang:get({This, '$class'})):getHostNamePath(This))
        end,
        erlang:get({local, ?MODULE, 'N79633', location}).

getCurrentHomeHostName(This) ->
        erlang:put({local, ?MODULE, 'N79811', location}, erlang:get({This, 'EMPTY_STRING'})),
        case 'URLGLOBALS':isTestingMode() of
            true ->
            erlang:put({local, ?MODULE, 'N79811', location}, (erlang:get({This, '$class'})):getTestHomeHostName(This));
            false ->
            erlang:put({local, ?MODULE, 'N79811', location}, (erlang:get({This, '$class'})):getHomeHostName(This))
        end,
        erlang:get({local, ?MODULE, 'N79811', location}).

getCurrentHomeHostNamePath(This) ->
        erlang:put({local, ?MODULE, 'N79989', location}, erlang:get({This, 'EMPTY_STRING'})),
        case 'URLGLOBALS':isTestingMode() of
            true ->
            erlang:put({local, ?MODULE, 'N79989', location}, (erlang:get({This, '$class'})):getTestHomeHostNamePath(This));
            false ->
            erlang:put({local, ?MODULE, 'N79989', location}, (erlang:get({This, '$class'})):getHomeHostNamePath(This))
        end,
        erlang:get({local, ?MODULE, 'N79989', location}).

getName(This) ->
        erlang:get({This, name}).

getBasketName(This) ->
        erlang:get({This, basketName}).

getHomeHostName(This) ->
        erlang:get({This, homeHostName}).

getHomeHostNamePath(This) ->
        (fun(Target_N80309) -> (erlang:get({Target_N80309, '$class'})):toString(Target_N80309) end)(erlang:get({This, homeHostNamePath})).

getHostName(This) ->
        erlang:get({This, hostName}).

getHostNamePath(This) ->
        (fun(Target_N80407) -> (erlang:get({Target_N80407, '$class'})):toString(Target_N80407) end)(erlang:get({This, hostNamePath})).

getTestHomeHostName(This) ->
        erlang:get({This, testHomeHostName}).

getTestHomeHostNamePath(This) ->
        (fun(Target_N80505) -> (erlang:get({Target_N80505, '$class'})):toString(Target_N80505) end)(erlang:get({This, testHomeHostNamePath})).

getTestHostName(This) ->
        erlang:get({This, testHostName}).

getTestHostNamePath(This) ->
        (fun(Target_N80603) -> (erlang:get({Target_N80603, '$class'})):toString(Target_N80603) end)(erlang:get({This, testHostNamePath})).

getStaticPath(This) ->
        (fun(Target_N80656) -> (erlang:get({Target_N80656, '$class'})):toString(Target_N80656) end)(erlang:get({This, staticPath})).

getCategoryPath(This) ->
        (fun(Target_N80713) -> (erlang:get({Target_N80713, '$class'})):toString(Target_N80713) end)(erlang:get({This, categoryPath})).

getInventoryControl(This) ->
        erlang:get({This, inventoryControl}).

% throws Exception
getSubStores(This) ->
        try
        try
            Tokenizer = 'Tokenizer':new(erlang:get({'CommonSeps':getInstance(), 'SEMICOLON'})),
            SubStoreVector = (erlang:get({Tokenizer, '$class'})):getTokensFromString(Tokenizer, erlang:get({This, subStores}), 'BasicArrayListD':new()),
            throw({'$return', SubStoreVector})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getTagLocation(This) ->
        erlang:get({This, tagLocation}).

getPackageLocation(This) ->
        erlang:get({This, packageLocation}).

getFtp(This) ->
        erlang:get({This, ftp}).

getFtpUserName(This) ->
        erlang:get({This, ftpUserName}).

getFtpPassword(This) ->
        erlang:get({This, ftpPassword}).

getTestFtp(This) ->
        erlang:get({This, testFtp}).

getTestFtpUserName(This) ->
        erlang:get({This, testFtpUserName}).

getTestFtpPassword(This) ->
        erlang:get({This, testFtpPassword}).

getFtpPath(This) ->
        (fun(Target_N81427) -> (erlang:get({Target_N81427, '$class'})):toString(Target_N81427) end)(erlang:get({This, ftpPath})).

getTestFtpPath(This) ->
        (fun(Target_N81480) -> (erlang:get({Target_N81480, '$class'})):toString(Target_N81480) end)(erlang:get({This, testFtpPath})).

getTimeCreated(This) ->
        erlang:get({This, timeCreated}).

getLastModified(This) ->
        erlang:get({This, lastModified}).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, name}, Value).

setBasketName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, basketName}, Value).

setHomeHostName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, homeHostName}, Value).

% throws Exception
setHomeHostNamePath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, homeHostNamePath}, 'AbPath':new(Value, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))).

setHostName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, hostName}, Value).

% throws Exception
setHostNamePath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, hostNamePath}, 'AbPath':new(Value, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))).

setTestHomeHostName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, testHomeHostName}, Value).

% throws Exception
setTestHomeHostNamePath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, testHomeHostNamePath}, 'AbPath':new(Value, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))).

setTestHostName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, testHostName}, Value).

% throws Exception
setTestHostNamePath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, testHostNamePath}, 'AbPath':new(Value, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))).

% throws Exception
setImagePath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, imagePath}, 'AbPath':new(Value, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))).

% throws Exception
setStaticPath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, staticPath}, 'AbPath':new(Value, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))).

% throws Exception
setCategoryPath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, categoryPath}, 'AbPath':new(Value, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))).

setSubStores(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, subStores}, Value).

setTagLocation(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, tagLocation}, Value).

setPackageLocation(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, packageLocation}, Value).

setInventoryControl(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, inventoryControl}, Value).

getPackageLocation(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, packageLocation}, Value).

setFtp(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, ftp}, Value).

setFtpUserName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, ftpUserName}, Value).

setFtpPassword(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, ftpPassword}, Value).

setTestFtp(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, testFtp}, Value).

setTestFtpUserName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, testFtpUserName}, Value).

setTestFtpPassword(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, testFtpPassword}, Value).

setTimeCreated(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, timeCreated}, Value).

setLastModified(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, lastModified}, Value).

% throws Exception
setFtpPath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, ftpPath}, 'AbPath':new(Value, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))).

% throws Exception
setTestFtpPath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, testFtpPath}, 'AbPath':new(Value, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))).

% throws Exception
createDirectories(This) ->
        try
        StoreAbPath = 'AbPath':new(('URLGLOBALS':getWebappPath() + (erlang:get({This, '$class'})):getCurrentHomeHostNamePath(This)), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        case (not (fun(Target_N84237) -> (erlang:get({Target_N84237, '$class'})):create(Target_N84237, StoreAbPath) end)(erlang:get({This, directory}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case (not (fun(Target_N84291) -> (erlang:get({Target_N84291, '$class'})):create(Target_N84291, 'AbPath':new((StoreAbPath + (erlang:get({This, '$class'})):getCategoryPath(This)), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))) end)(erlang:get({This, directory}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case (not (fun(Target_N84400) -> (erlang:get({Target_N84400, '$class'})):create(Target_N84400, 'AbPath':new((StoreAbPath + (erlang:get({This, '$class'})):getStaticPath(This)), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))) end)(erlang:get({This, directory}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
install(This, Current, Total) when is_integer(Current), is_integer(Total) ->
        try
            case (not (erlang:get({This, '$class'})):createDirectories(This)) of
                true ->
                erlang:error({'Exception', "Unable to create store directories"});
                false -> ok
            end,
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getMainPath()),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
            ViewPath = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ViewPath),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'INSTALLPATH'})),
            FromDirectoryAbPath = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ViewPath),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "special"),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
            FromSpecialDirectoryAbPath = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ViewPath),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getName(This)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
            ToDirectoryAbPath = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            case (Current =:= 0) of
                true ->
                case (not (fun(Target_N85561) -> (erlang:get({Target_N85561, '$class'})):create(Target_N85561, ToDirectoryAbPath) end)(erlang:get({This, directory}))) of
                    true ->
                    erlang:error({'Exception', allbinary_java:string_concat(["Unable to create store view directory: ", (erlang:get({ToDirectoryAbPath, '$class'})):toString(ToDirectoryAbPath)])});
                    false -> ok
                end;
                false -> ok
            end,
            ViewTotal = (((Total * 85)) div 100),
            InstallTotal = (((Total * 93)) div 100),
            case (Current < ViewTotal) of
                true ->
                File = 'AbFile':createAbFileFromAbPath(FromSpecialDirectoryAbPath),
                case (erlang:get({File, '$class'})):isDirectory(File) of
                    true ->
                    HalfViewTotal = (ViewTotal div 2),
                    case (Current < HalfViewTotal) of
                        true ->
                        (erlang:get({This, '$class'})):installViews(This, FromSpecialDirectoryAbPath, ToDirectoryAbPath, Current, HalfViewTotal);
                        false ->
                        case (Current < ViewTotal) of
                        true ->
                        (erlang:get({This, '$class'})):installViews(This, FromDirectoryAbPath, ToDirectoryAbPath, (Current - HalfViewTotal), (ViewTotal - HalfViewTotal));
                        false -> ok
                    end
                    end;
                    false ->
                    (erlang:get({This, '$class'})):installViews(This, FromDirectoryAbPath, ToDirectoryAbPath, Current, ViewTotal)
                end;
                false ->
                case (Current < InstallTotal) of
                true ->
                (erlang:get({This, '$class'})):installResources(This, FromDirectoryAbPath, (Current - ViewTotal), (InstallTotal - ViewTotal));
                false ->
                (erlang:get({This, '$class'})):installMedia(This, FromDirectoryAbPath, (Current - InstallTotal), (Total - InstallTotal))
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N86364) -> (erlang:get({Target_N86364, '$class'})):contains(Target_N86364, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N86423) -> (erlang:get({Target_N86423, '$class'})):put(Target_N86423, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "install()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

% throws Exception
installViews(This, FromDirectoryAbPath, ToDirectoryAbPath, Current, Total) when is_integer(Current), is_integer(Total) ->
        (fun(Target_N86607) -> (erlang:get({Target_N86607, '$class'})):copyDirectoryPortion(Target_N86607, FromDirectoryAbPath, ToDirectoryAbPath, true, false, Current, Total) end)('FileUtil':getInstance()).

% throws Exception
installResources(This, FromDirectoryAbPath, Current, Total) when is_integer(Current), is_integer(Total) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FromDirectoryAbPath, '$class'})):toString(FromDirectoryAbPath)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Resources"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        InstallCategoryAbPath = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getMainPath()),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getCurrentHomeHostNamePath(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getCategoryPath(This)),
        CategoryAbPath = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        (fun(Target_N87394) -> (erlang:get({Target_N87394, '$class'})):copyDirectoryPortion(Target_N87394, InstallCategoryAbPath, CategoryAbPath, true, false, Current, Total) end)('FileUtil':getInstance()).

% throws Exception
installMedia(This, FromDirectoryAbPath, Current, Total) when is_integer(Current), is_integer(Total) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({FromDirectoryAbPath, '$class'})):toString(FromDirectoryAbPath)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'TEMPLATEPATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "images"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        ViewStoreImagesDirectoryAbPath = 'AbPath':new((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        StoreAbPath = 'AbPath':new(('URLGLOBALS':getWebappPath() + (erlang:get({This, '$class'})):getCurrentHomeHostNamePath(This)), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        (fun(Target_N88019) -> (erlang:get({Target_N88019, '$class'})):copyDirectoryPortion(Target_N88019, ViewStoreImagesDirectoryAbPath, StoreAbPath, true, false, Current, Total) end)('FileUtil':getInstance()).

% throws Exception
toVector(This) ->
        DataVector = 'BasicArrayListD':new(),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, name})),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, homeHostName})),
        (erlang:get({DataVector, '$class'})):add(DataVector, (fun(Target_N88324) -> (erlang:get({Target_N88324, '$class'})):toString(Target_N88324) end)(erlang:get({This, homeHostNamePath}))),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, hostName})),
        (erlang:get({DataVector, '$class'})):add(DataVector, (fun(Target_N88400) -> (erlang:get({Target_N88400, '$class'})):toString(Target_N88400) end)(erlang:get({This, hostNamePath}))),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, testHomeHostName})),
        (erlang:get({DataVector, '$class'})):add(DataVector, (fun(Target_N88476) -> (erlang:get({Target_N88476, '$class'})):toString(Target_N88476) end)(erlang:get({This, testHomeHostNamePath}))),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, testHostName})),
        (erlang:get({DataVector, '$class'})):add(DataVector, (fun(Target_N88552) -> (erlang:get({Target_N88552, '$class'})):toString(Target_N88552) end)(erlang:get({This, testHostNamePath}))),
        (erlang:get({DataVector, '$class'})):add(DataVector, (fun(Target_N88594) -> (erlang:get({Target_N88594, '$class'})):toString(Target_N88594) end)(erlang:get({This, imagePath}))),
        (erlang:get({DataVector, '$class'})):add(DataVector, (fun(Target_N88636) -> (erlang:get({Target_N88636, '$class'})):toString(Target_N88636) end)(erlang:get({This, staticPath}))),
        (erlang:get({DataVector, '$class'})):add(DataVector, (fun(Target_N88678) -> (erlang:get({Target_N88678, '$class'})):toString(Target_N88678) end)(erlang:get({This, categoryPath}))),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, inventoryControl})),
        ContextConfigurationDomDocumentMapping = 'ContextConfigurationDomDocumentMapping':new((erlang:get({This, '$class'})):getContextConfigurationInterface(This)),
        (erlang:get({DataVector, '$class'})):add(DataVector, (erlang:get({ContextConfigurationDomDocumentMapping, '$class'})):toDomDocumentString(ContextConfigurationDomDocumentMapping)),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, subStores})),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, tagLocation})),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, packageLocation})),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, ftp})),
        (erlang:get({DataVector, '$class'})):add(DataVector, (fun(Target_N88989) -> (erlang:get({Target_N88989, '$class'})):toString(Target_N88989) end)(erlang:get({This, ftpPath}))),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, ftpUserName})),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, ftpPassword})),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, testFtp})),
        (erlang:get({DataVector, '$class'})):add(DataVector, (fun(Target_N89133) -> (erlang:get({Target_N89133, '$class'})):toString(Target_N89133) end)(erlang:get({This, testFtpPath}))),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, testFtpUserName})),
        (erlang:get({DataVector, '$class'})):add(DataVector, erlang:get({This, testFtpPassword})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N89290) -> (erlang:get({Target_N89290, '$class'})):toString(Target_N89290) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({DataVector, '$class'})):add(DataVector, Time),
        (erlang:get({DataVector, '$class'})):add(DataVector, Time),
        DataVector.

% throws Exception
toHashMap(This) ->
        StoreFrontData = 'StoreFrontData':getInstance(),
        DataHashMap = (fun(Target_N89530) -> (erlang:get({Target_N89530, '$class'})):createHashMap(Target_N89530) end)('StdUtil':getInstance()),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'NAME'}), erlang:get({This, name})),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'HOMEHOSTNAME'}), erlang:get({This, homeHostName})),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'HOMEHOSTNAMEPATH'}), (fun(Target_N89706) -> (erlang:get({Target_N89706, '$class'})):toString(Target_N89706) end)(erlang:get({This, homeHostNamePath}))),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'HOSTNAME'}), erlang:get({This, hostName})),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'HOSTNAMEPATH'}), (fun(Target_N89814) -> (erlang:get({Target_N89814, '$class'})):toString(Target_N89814) end)(erlang:get({This, hostNamePath}))),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'TESTHOMEHOSTNAME'}), erlang:get({This, testHomeHostName})),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'TESTHOMEHOSTNAMEPATH'}), (fun(Target_N89922) -> (erlang:get({Target_N89922, '$class'})):toString(Target_N89922) end)(erlang:get({This, testHomeHostNamePath}))),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'TESTHOSTNAME'}), erlang:get({This, testHostName})),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'TESTHOSTNAMEPATH'}), (fun(Target_N90030) -> (erlang:get({Target_N90030, '$class'})):toString(Target_N90030) end)(erlang:get({This, testHostNamePath}))),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'IMAGEPATH'}), (fun(Target_N90088) -> (erlang:get({Target_N90088, '$class'})):toString(Target_N90088) end)(erlang:get({This, imagePath}))),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'STATICPATH'}), (fun(Target_N90146) -> (erlang:get({Target_N90146, '$class'})):toString(Target_N90146) end)(erlang:get({This, staticPath}))),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'CATEGORYPATH'}), (fun(Target_N90204) -> (erlang:get({Target_N90204, '$class'})):toString(Target_N90204) end)(erlang:get({This, categoryPath}))),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'INVENTORYCONTROL'}), erlang:get({This, inventoryControl})),
        ContextConfigurationDomDocumentMapping = 'ContextConfigurationDomDocumentMapping':new((erlang:get({This, '$class'})):getContextConfigurationInterface(This)),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'CONFIGURATION'}), (erlang:get({ContextConfigurationDomDocumentMapping, '$class'})):toDomDocumentString(ContextConfigurationDomDocumentMapping)),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'SUBSTORES'}), erlang:get({This, subStores})),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'TAGLOCATION'}), erlang:get({This, tagLocation})),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'PACKAGELOCATION'}), erlang:get({This, packageLocation})),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'FTP'}), erlang:get({This, ftp})),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'FTPPATH'}), (fun(Target_N90620) -> (erlang:get({Target_N90620, '$class'})):toString(Target_N90620) end)(erlang:get({This, ftpPath}))),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'FTPUSERNAME'}), erlang:get({This, ftpUserName})),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'FTPPASSWORD'}), erlang:get({This, ftpPassword})),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'TESTFTP'}), erlang:get({This, testFtp})),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'TESTFTPPATH'}), (fun(Target_N90828) -> (erlang:get({Target_N90828, '$class'})):toString(Target_N90828) end)(erlang:get({This, testFtpPath}))),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'TESTFTPUSERNAME'}), erlang:get({This, testFtpUserName})),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({StoreFrontData, 'TESTFTPPASSWORD'}), erlang:get({This, testFtpPassword})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N91031) -> (erlang:get({Target_N91031, '$class'})):toString(Target_N91031) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({DataHashMap, '$class'})):put(DataHashMap, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        DataHashMap.

getKey(This) ->
        (erlang:get({This, '$class'})):getName(This).

getContextConfigurationInterface(This) ->
        erlang:get({This, contextConfigurationInterface}).

setContextConfigurationInterface(This, ContextConfigurationInterface) ->
        erlang:put({This, contextConfigurationInterface}, ContextConfigurationInterface).

