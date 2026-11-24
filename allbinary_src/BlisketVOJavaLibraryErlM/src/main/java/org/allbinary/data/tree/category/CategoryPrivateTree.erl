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
% package org.allbinary.data.tree.category
% import org.allbinary.business.category.CategoryComponent
% import org.allbinary.business.category.CategoryData
% import org.allbinary.business.category.CategoryFactoryInterface
% import org.allbinary.business.category.CategoryInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.crypt.file.CryptFileWriter
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CategoryPrivateTree').
-allbinary_package('org.allbinary.data.tree.category').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, categoryFactoryInterface, undefined),
    ok.


new(CategoryFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, CategoryFactoryInterface),
    This.

'$init'(This, CategoryFactoryInterface) ->
    init_fields(This),
        case (fun(Target_N66049) -> (get({Target_N66049, '$class'})):contains(Target_N66049, get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({CommonStrings, 'START'}), This, "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)");
            false -> ok
        end,
        put({This, categoryFactoryInterface}, CategoryFactoryInterface).

% throws Exception
save(This, CategoryInterface) ->
        case (fun(Target_N66280) -> (get({Target_N66280, '$class'})):contains(Target_N66280, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Saving Category File: ", (get({CategoryInterface, '$class'})):getFilePath(CategoryInterface)]), This, "save()");
            false -> ok
        end,
        Document = (fun(Target_N66408) -> (get({Target_N66408, '$class'})):toXmlDoc(Target_N66408) end)('CategoryComponent':new(CategoryInterface)),
        CryptFileWriter = 'CryptFileWriter':new(get({'CategoryData':getInstance(), 'UNCRYPTED_EXTENSION'}), get({'CategoryData':getInstance(), 'ENCRYPTED_EXTENSION'})),
        (get({CryptFileWriter, '$class'})):write(CryptFileWriter, (get({CategoryInterface, '$class'})):getFilePath(CategoryInterface), Document),
        case (fun(Target_N66599) -> (get({Target_N66599, '$class'})):contains(Target_N66599, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "end", This, "save()");
            false -> ok
        end.

% throws Exception
delete(This, CategoryInterface) ->
        case (get({CategoryInterface, '$class'})):isLeaf(CategoryInterface) of
            true ->
            CategoryFile = 'AbFile':createAbFileFromAbPath((get({CategoryInterface, '$class'})):getFilePath(CategoryInterface)),
            case (get({CategoryFile, '$class'})):delete(CategoryFile) of
                true ->
                case (fun(Target_N66974) -> (get({Target_N66974, '$class'})):contains(Target_N66974, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Removed: ", (get({CategoryInterface, '$class'})):getFilePath(CategoryInterface)]), This, "delete(CategoryInterface)");
                    false -> ok
                end;
                false -> ok
            end;
            false ->
            case (fun(Target_N66782) -> (get({Target_N66782, '$class'})):contains(Target_N66782, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Not a leaf unable to remove", This, "delete(CategoryInterface)");
                false -> ok
            end
        end.

