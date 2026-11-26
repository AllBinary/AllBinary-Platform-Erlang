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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, categoryFactoryInterface, undefined),
    ok.


new(CategoryFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CategoryFactoryInterface),
    This.

'$init'(This, CategoryFactoryInterface) ->
    init_fields(This),
        case (fun(Target_N66049) -> (erlang:get({Target_N66049, '$class'})):contains(Target_N66049, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66158) -> (erlang:get({Target_N66158, '$class'})):putF(Target_N66158, erlang:get({CommonStrings, 'START'}), This, "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, categoryFactoryInterface}, CategoryFactoryInterface).

% throws Exception
save(This, CategoryInterface) ->
        case (fun(Target_N66280) -> (erlang:get({Target_N66280, '$class'})):contains(Target_N66280, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66339) -> (erlang:get({Target_N66339, '$class'})):putF(Target_N66339, allbinary_java:string_concat(["Saving Category File: ", (erlang:get({CategoryInterface, '$class'})):getFilePath(CategoryInterface)]), This, "save()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Document = (fun(Target_N66408) -> (erlang:get({Target_N66408, '$class'})):toXmlDoc(Target_N66408) end)('CategoryComponent':new(CategoryInterface)),
        CryptFileWriter = 'CryptFileWriter':new(erlang:get({'CategoryData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'CategoryData':getInstance(), 'ENCRYPTED_EXTENSION'})),
        (erlang:get({CryptFileWriter, '$class'})):write(CryptFileWriter, (erlang:get({CategoryInterface, '$class'})):getFilePath(CategoryInterface), Document),
        case (fun(Target_N66599) -> (erlang:get({Target_N66599, '$class'})):contains(Target_N66599, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66658) -> (erlang:get({Target_N66658, '$class'})):putF(Target_N66658, "end", This, "save()") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

% throws Exception
delete(This, CategoryInterface) ->
        case (erlang:get({CategoryInterface, '$class'})):isLeaf(CategoryInterface) of
            true ->
            CategoryFile = 'AbFile':createAbFileFromAbPath((erlang:get({CategoryInterface, '$class'})):getFilePath(CategoryInterface)),
            case (erlang:get({CategoryFile, '$class'})):delete(CategoryFile) of
                true ->
                case (fun(Target_N66974) -> (erlang:get({Target_N66974, '$class'})):contains(Target_N66974, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67033) -> (erlang:get({Target_N67033, '$class'})):putF(Target_N67033, allbinary_java:string_concat(["Removed: ", (erlang:get({CategoryInterface, '$class'})):getFilePath(CategoryInterface)]), This, "delete(CategoryInterface)") end)(erlang:get({This, logUtil}));
                    false -> ok
                end;
                false -> ok
            end;
            false ->
            case (fun(Target_N66782) -> (erlang:get({Target_N66782, '$class'})):contains(Target_N66782, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66841) -> (erlang:get({Target_N66841, '$class'})):putF(Target_N66841, "Not a leaf unable to remove", This, "delete(CategoryInterface)") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

