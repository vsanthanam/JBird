// JBird
// JSONRepresentableMacro.swift
//
// MIT License
//
// Copyright (c) 2026 Varun Santhanam
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.

import Foundation
import RegexBuilder
import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

public struct JSONRepresentableMacro: ExtensionMacro, MemberMacro {

    // MARK: - ExtensionMacro

    public static func expansion(
        of node: AttributeSyntax,
        attachedTo declaration: some DeclGroupSyntax,
        providingExtensionsOf type: some TypeSyntaxProtocol,
        conformingTo protocols: [TypeSyntax],
        in context: some MacroExpansionContext
    ) throws -> [ExtensionDeclSyntax] {

        let name = type.trimmedDescription

        if !declaration.is(StructDeclSyntax.self),
           !declaration.is(ClassDeclSyntax.self),
           !declaration.is(EnumDeclSyntax.self) {
            throw MacroExpansionErrorMessage("@JSONRepresentable macro can only be applied to structs, enums or classes.")
        }

        #if compiler(>=6.3)
            let convertible = try DeclSyntax(
                """
                extension \(raw: name): JBirdCore::JSONConvertible {}
                """
            )
            .as(ExtensionDeclSyntax.self)
            .mustExist()

            let initializable = try DeclSyntax(
                """
                extension \(raw: name): JBirdCore::JSONInitializable {}
                """
            )
            .as(ExtensionDeclSyntax.self)
            .mustExist()
        #else
            let convertible = try DeclSyntax(
                """
                extension \(raw: name): JBirdCore.JSONConvertible {}
                """
            )
            .as(ExtensionDeclSyntax.self)
            .mustExist()

            let initializable = try DeclSyntax(
                """
                extension \(raw: name): JBirdCore.JSONInitializable {}
                """
            )
            .as(ExtensionDeclSyntax.self)
            .mustExist()
        #endif

        return [convertible, initializable]
    }

    // MARK: - MemberMacro

    public static func expansion(
        of node: AttributeSyntax,
        providingMembersOf declaration: some DeclGroupSyntax,
        conformingTo protocols: [TypeSyntax],
        in context: some MacroExpansionContext
    ) throws -> [DeclSyntax] {
        if let structDecl = declaration.as(StructDeclSyntax.self) {
            try buildStructMembers(from: structDecl)
        } else if let classDecl = declaration.as(ClassDeclSyntax.self) {
            try buildClassMembers(from: classDecl)
        } else if let enumDecl = declaration.as(EnumDeclSyntax.self) {
            try buildEnumMembers(from: enumDecl)
        } else {
            throw MacroExpansionErrorMessage("@JSONRepresentable macro can only be applied to structs, enums or classes.")
        }
    }

    // MARK: - Private

    private struct StoredProperty {
        let name: String
        let key: String
        let omitIfNil: Bool
        let type: String?
    }

    private static func buildStructMembers(
        from structDecl: StructDeclSyntax
    ) throws -> [DeclSyntax] {
        try storedMembers(
            from: structDecl,
            useRequiredInit: false,
            isNoncopyable: suppressesCopyable(structDecl.inheritanceClause)
        )
    }

    private static func buildClassMembers(
        from classDecl: ClassDeclSyntax
    ) throws -> [DeclSyntax] {
        if classDecl.modifiers.map(\.trimmedDescription).contains("final") {
            try storedMembers(
                from: classDecl,
                useRequiredInit: false,
                isNoncopyable: false
            )
        } else {
            try storedMembers(
                from: classDecl,
                useRequiredInit: true,
                isNoncopyable: false
            )
        }
    }

    private static func storedMembers(
        from decl: some DeclGroupSyntax,
        useRequiredInit: Bool,
        isNoncopyable: Bool
    ) throws -> [DeclSyntax] {
        let stored = try parseStoredProperties(in: decl)

        if Set(stored.map(\.key)).count != stored.count {
            throw MacroExpansionErrorMessage("Cannot generate JSONRepresentable conformance. Duplicate keys found.")
        }

        let encodeItems = stored
            .map { prop in
                if prop.omitIfNil {
                    let condition = isNoncopyable ? "\(prop.name) != nil" : "let \(prop.name)"
                    return """
                    if \(condition) {
                        "\(prop.key)" => \(prop.name)
                    }
                    """
                } else {
                    return "\"\(prop.key)\" => \(prop.name)"
                }
            }
            .joined(separator: "\n")

        #if compiler(>=6.3)
            let convertible = DeclSyntax(
                """
                @JBirdCore::JSON.Builder
                public var jsonValue: JBirdCore::JSON {
                    \(raw: encodeItems)
                }
                """
            )
        #else
            let convertible = DeclSyntax(
                """
                @JBirdCore.JSON.Builder
                public var jsonValue: JBirdCore.JSON {
                    \(raw: encodeItems)
                }
                """
            )
        #endif

        let convertItems = if isNoncopyable {
            try noncopyableConvertItems(for: stored)
        } else {
            stored
                .map { prop in
                    if prop.omitIfNil {
                        """
                        if let \(prop.name) = try? json["\(prop.key)"] {
                            self.\(prop.name) = try \(prop.name).convert()
                        } else {
                            self.\(prop.name) = nil
                        }
                        """
                    } else {
                        "self.\(prop.name) = try json[\"\(prop.key)\"]"
                    }
                }
                .joined(separator: "\n")
        }

        #if compiler(>=6.3)
            let initializable = if useRequiredInit {
                DeclSyntax(
                    """
                    public required init(json: JBirdCore::JSON) throws {
                        \(raw: convertItems)
                    }
                    """
                )
            } else {
                DeclSyntax(
                    """
                    public init(json: JBirdCore::JSON) throws {
                        \(raw: convertItems)
                    }
                    """
                )
            }
        #else
            let initializable = if useRequiredInit {
                DeclSyntax(
                    """
                    public required init(json: JBirdCore.JSON) throws {
                        \(raw: convertItems)
                    }
                    """
                )
            } else {
                DeclSyntax(
                    """
                    public init(json: JBirdCore.JSON) throws {
                        \(raw: convertItems)
                    }
                    """
                )
            }
        #endif

        return [convertible, initializable]
    }

    private static func noncopyableConvertItems(
        for stored: [StoredProperty]
    ) throws -> String {
        var declarations: [String] = []
        var assignments: [String] = []

        for prop in stored {
            guard let type = prop.type else {
                throw MacroExpansionErrorMessage("@JSONRepresentable requires stored properties of a noncopyable type to declare their types explicitly")
            }

            let local = "_" + prop.name.trimmingCharacters(in: CharacterSet(charactersIn: "`"))

            if prop.omitIfNil {
                declarations.append(
                    """
                    let \(local): \(type)
                    if let \(prop.name) = try? json["\(prop.key)"] {
                        \(local) = try \(prop.name).convert()
                    } else {
                        \(local) = nil
                    }
                    """
                )
            } else {
                declarations.append("let \(local): \(type) = try json[\"\(prop.key)\"].convert()")
            }

            assignments.append("self.\(prop.name) = \(local)")
        }

        return (declarations + assignments).joined(separator: "\n")
    }

    private static func parseStoredProperties(
        in structDecl: some DeclGroupSyntax
    ) throws -> [StoredProperty] {
        var result: [StoredProperty] = []

        for member in structDecl.memberBlock.members {
            guard let property = member.decl.as(VariableDeclSyntax.self) else {
                continue
            }
            guard property.bindings.count == 1 else {
                throw MacroExpansionErrorMessage("@JSONRepresentable can only be applied to single-value stored properties")
            }

            let binding = try property.bindings.first.mustExist()
            guard binding.accessorBlock == nil else { continue }

            let name = try binding.pattern
                .as(IdentifierPatternSyntax.self)
                .mustExist()
                .identifier.text

            let key = try resolveJSONKey(
                for: property,
                defaultName: name
            )
            let omitIfNil = try resolveOmitIfNil(
                for: property,
                binding: binding
            )

            result.append(
                StoredProperty(
                    name: name,
                    key: key,
                    omitIfNil: omitIfNil,
                    type: binding.typeAnnotation?.type.trimmedDescription
                )
            )
        }

        return result
    }

    private static func resolveJSONKey(
        for property: VariableDeclSyntax,
        defaultName name: String
    ) throws -> String {
        guard let keyAttribute = try findAttribute(
            named: "JSONKey",
            in: property.attributes
        ) else {
            return name
        }

        if let arguments = keyAttribute.arguments,
           let labeledList = arguments.as(LabeledExprListSyntax.self),
           let first = labeledList.first {
            if let config = first.expression.as(MemberAccessExprSyntax.self) {
                switch config.declName.baseName.text {
                case "copy":
                    return name
                case "snakeCase":
                    return try snakeCase(name)
                default:
                    return name
                }
            } else if let str = first.expression.as(StringLiteralExprSyntax.self),
                      let segment = str.segments.first?.as(StringSegmentSyntax.self) {
                return segment.content.text
            }
        }

        return name
    }

    private static func resolveOmitIfNil(
        for property: VariableDeclSyntax,
        binding: PatternBindingSyntax
    ) throws -> Bool {
        if let omitIfNilAttribute = try findAttribute(
            named: "OmitIfNil",
            in: property.attributes
        ) {
            if let arguments = omitIfNilAttribute.arguments,
               let labeledList = arguments.as(LabeledExprListSyntax.self),
               let first = labeledList.first,
               let boolExpr = first.expression.as(BooleanLiteralExprSyntax.self) {
                boolExpr.literal.text == "true"
            } else {
                true
            }
        } else {
            isOptionalType(binding.typeAnnotation?.type)
        }
    }

    private static func findAttribute(
        named name: String,
        in attributes: AttributeListSyntax?
    ) throws -> AttributeSyntax? {
        guard let attributes,
              !attributes.isEmpty else {
            return nil
        }

        for attribute in attributes {
            let attr = try attribute.as(AttributeSyntax.self).mustExist()
            if let memberName = attr.attributeName.as(MemberTypeSyntax.self) {
                if memberName.name.text == name {
                    return attr
                }
            } else if let identifierName = attr.attributeName.as(IdentifierTypeSyntax.self),
                      identifierName.name.text == name {
                return attr
            }
        }
        return nil
    }

    private static func buildEnumMembers(
        from enumDecl: EnumDeclSyntax
    ) throws -> [DeclSyntax] {
        let enumCases: [EnumCaseElementSyntax] = enumDecl.memberBlock.members
            .compactMap { member in
                member.decl.as(EnumCaseDeclSyntax.self)
            }
            .flatMap(\.elements)

        guard !enumCases.isEmpty else {
            throw MacroExpansionErrorMessage("Enums annotated with @JSONRepresentable must contain at least one enum case.")
        }

        var encodeSwitchCases: [String] = []
        var convertFunctions: [String] = []
        var convertAttempts: [String] = []

        for element in enumCases {
            if let parameterClause = element.parameterClause {
                let usesObject = parameterClause.parameters.contains { $0.firstName != nil }
                let (vars, keys) = enumAssociatedVarsAndKeys(from: parameterClause)

                let varsAsArgument = vars.joined(separator: ", ")

                if usesObject {
                    let varsAsBody = try vars.map { varName in
                        let key = try keys[varName].mustExist()
                        return "\"\(key)\" => \(varName)"
                    }.joined(separator: "\n")

                    #if compiler(>=6.3)
                        encodeSwitchCases.append(
                            """
                            case let .\(element.name)(\(varsAsArgument)):
                                JBirdCore::JSON {
                                    "\(element.name.text)" => JBirdCore::JSON {
                                        \(varsAsBody)
                                    }
                                }
                            """
                        )
                    #else
                        encodeSwitchCases.append(
                            """
                            case let .\(element.name)(\(varsAsArgument)):
                                JBirdCore.JSON {
                                    "\(element.name.text)" => JBirdCore.JSON {
                                        \(varsAsBody)
                                    }
                                }
                            """
                        )
                    #endif

                    let associatedDecode = try vars
                        .map { varName in
                            try "let \(varName) = try associatedValues[\"\(keys[varName].mustExist())\"]"
                        }
                        .joined(separator: "\n")

                    let varsAsEnumCases = try vars
                        .map { varName in
                            let key = try keys[varName].mustExist()
                            if UInt(key) != nil {
                                return "try \(varName).convert()"
                            } else {
                                return "\(varName): try \(varName).convert()"
                            }
                        }
                        .joined(separator: ", ")

                    let fnName = "convert_case_\(element.name.text)"
                    let fn = """
                    func \(fnName)() throws -> Self {
                        let associatedValues = try json[\"\(element.name.text)\"]
                        \(associatedDecode)
                        return .\(element.name.text)(\(varsAsEnumCases))
                    }
                    """
                    convertFunctions.append(fn)
                    convertAttempts.append("""
                    if let value = try? \(fnName)() {
                        self = value
                        return
                    }
                    """)
                } else {
                    if vars.count == 1, let only = vars.first {
                        #if compiler(>=6.3)
                            encodeSwitchCases.append(
                                """
                                case let .\(element.name)(\(varsAsArgument)):
                                    JBirdCore::JSON {
                                        \"\(element.name.text)\" => \(only)
                                    }
                                """
                            )
                        #else
                            encodeSwitchCases.append(
                                """
                                case let .\(element.name)(\(varsAsArgument)):
                                    JBirdCore.JSON {
                                        \"\(element.name.text)\" => \(only)
                                    }
                                """
                            )
                        #endif

                        let fnName = "convert_case_\(element.name.text)"
                        let fn = """
                        func \(fnName)() throws -> Self {
                            let value = try json[\"\(element.name.text)\"]
                            return .\(element.name.text)(try value.convert())
                        }
                        """
                        convertFunctions.append(fn)
                        convertAttempts.append("""
                        if let value = try? \(fnName)() {
                            self = value
                            return
                        }
                        """)
                    } else {
                        let varsAsBody = vars.joined(separator: "\n")
                        #if compiler(>=6.3)
                            encodeSwitchCases.append(
                                """
                                case let .\(element.name)(\(varsAsArgument)):
                                    JBirdCore::JSON {
                                        \"\(element.name.text)\" => JBirdCore::JSON {
                                            \(varsAsBody)
                                        }
                                    }
                                """
                            )
                        #else
                            encodeSwitchCases.append(
                                """
                                case let .\(element.name)(\(varsAsArgument)):
                                    JBirdCore.JSON {
                                        \"\(element.name.text)\" => JBirdCore.JSON {
                                            \(varsAsBody)
                                        }
                                    }
                                """
                            )
                        #endif

                        let indices = Array(0..<vars.count)
                        let associatedDecode = indices.map { idx in
                            "let \(vars[idx]) = try associatedValues[\(idx)]"
                        }.joined(separator: "\n")

                        let varsAsEnumCases = vars.map { varName in
                            "try \(varName).convert()"
                        }.joined(separator: ", ")

                        let fnName = "convert_case_\(element.name.text)"
                        let fn = """
                        func \(fnName)() throws -> Self {
                            let associatedValues = try json[\"\(element.name.text)\"]
                            \(associatedDecode)
                            return .\(element.name.text)(\(varsAsEnumCases))
                        }
                        """
                        convertFunctions.append(fn)
                        convertAttempts.append("""
                        if let value = try? \(fnName)() {
                            self = value
                            return
                        }
                        """)
                    }
                }
            } else {
                encodeSwitchCases.append(
                    """
                    case .\(element.name.text):
                        \"\(element.name.text)\"
                    """
                )

                let fnName = "convert_case_\(element.name.text)"
                #if compiler(>=6.3) && canImport(SwiftSyntax603)
                    let fn = """
                    func \(fnName)() throws -> Self {
                        let raw = try json.convert(into: Swift::String.self)
                        guard raw == \"\(element.name.text)\" else {
                            throw JBirdMacros::JSONMacroDecodingError(\"Enum case decoding failure\")
                        }
                        return .\(element.name.text)
                    }
                    """
                #else
                    let fn = """
                    func \(fnName)() throws -> Self {
                        let raw = try json.convert(into: Swift.String.self)
                        guard raw == \"\(element.name.text)\" else {
                            throw JBirdMacros.JSONMacroDecodingError(\"Enum case decoding failure\")
                        }
                        return .\(element.name.text)
                    }
                    """
                #endif
                convertFunctions.append(fn)
                convertAttempts.append("""
                if let value = try? \(fnName)() {
                    self = value
                    return
                }
                """)
            }
        }

        #if compiler(>=6.3) && canImport(SwiftSyntax603)
            let convertible = DeclSyntax(
                """
                public var jsonValue: JBirdCore::JSON {
                    switch self {
                        \(raw: encodeSwitchCases.joined(separator: "\n"))
                    }
                }
                """
            )
        #else
            let convertible = DeclSyntax(
                """
                public var jsonValue: JBirdCore.JSON {
                    switch self {
                        \(raw: encodeSwitchCases.joined(separator: "\n"))
                    }
                }
                """
            )
        #endif

        var convertBodySections: [String] = []
        let convertFunctionsTogether = convertFunctions.joined(separator: "\n")
        if !convertFunctionsTogether.isEmpty {
            convertBodySections.append(convertFunctionsTogether)
        }
        let convertAttemptsBody = convertAttempts.joined(separator: "\n")
        if !convertAttemptsBody.isEmpty {
            convertBodySections.append(convertAttemptsBody)
        }
        #if compiler(>=6.3) && canImport(SwiftSyntax603)
            convertBodySections.append("throw JBirdMacros::JSONMacroDecodingError(\"Enum case decoding failure\")")
        #else
            convertBodySections.append("throw JBirdMacros.JSONMacroDecodingError(\"Enum case decoding failure\")")
        #endif

        #if compiler(>=6.3) && canImport(SwiftSyntax603)
            let initializable = DeclSyntax(
                """
                public init(json: JBirdCore::JSON) throws {
                    \(raw: convertBodySections.joined(separator: "\n\n"))
                }
                """
            )
        #else
            let initializable = DeclSyntax(
                """
                public init(json: JBirdCore.JSON) throws {
                    \(raw: convertBodySections.joined(separator: "\n\n"))
                }
                """
            )
        #endif

        return [convertible, initializable]
    }

    private static func enumAssociatedVarsAndKeys(from clause: EnumCaseParameterClauseSyntax) -> ([String], [String: String]) {
        var vars: [String] = []
        var keys: [String: String] = [:]

        var occurrences: [String: Int] = [:]
        var used: Set<String> = []

        func sanitize(_ raw: String) -> String {
            let lowered = raw.lowercased()
            let filteredScalars = lowered.unicodeScalars
                .map { scalar -> Character in
                    if CharacterSet.alphanumerics.contains(scalar) {
                        return Character(scalar)
                    }
                    if scalar == "_" {
                        return Character("_")
                    }
                    return Character("_")
                }
            let candidate = String(filteredScalars).trimmingCharacters(in: CharacterSet(charactersIn: "_"))
            return candidate.isEmpty ? "value" : candidate
        }

        // Build a deterministic base name from a type by removing optional wrappers and flattening generics.
        func typeBaseName(_ type: TypeSyntax) -> String {
            if let opt = type.as(OptionalTypeSyntax.self) {
                return typeBaseName(opt.wrappedType)
            }

            if let iuo = type.as(ImplicitlyUnwrappedOptionalTypeSyntax.self) {
                return typeBaseName(iuo.wrappedType)
            }

            if let array = type.as(ArrayTypeSyntax.self) {
                return sanitize("array_\(typeBaseName(array.element))")
            }

            if let dict = type.as(DictionaryTypeSyntax.self) {
                let k = typeBaseName(dict.key)
                let v = typeBaseName(dict.value)
                return sanitize("dictionary_\(k)_\(v)")
            }

            if let tuple = type.as(TupleTypeSyntax.self) {
                let parts = tuple.elements.map { typeBaseName($0.type) }
                return sanitize((["tuple"] + parts).joined(separator: "_"))
            }

            if let member = type.as(MemberTypeSyntax.self) {
                return sanitize(member.name.text)
            }

            if let ident = type.as(IdentifierTypeSyntax.self) {
                let base = ident.name.text
                if let clause = ident.genericArgumentClause {
                    let args: [String] = clause.arguments.map { ga in
                        switch ga.argument {
                        case let .type(ty):
                            typeBaseName(ty)
                        default:
                            sanitize(ga.description)
                        }
                    }
                    // Special-case Optional<T> to strip the wrapper
                    if base == "Optional", args.count == 1 {
                        return args[0]
                    }
                    let combined = ([sanitize(base)] + args).joined(separator: "_")
                    return sanitize(combined)
                }
                return sanitize(base)
            }

            return sanitize(type.description)
        }

        func uniqueName(for baseRaw: String) -> String {
            let base = sanitize(baseRaw)
            let nextCount = (occurrences[base] ?? 0) + 1
            occurrences[base] = nextCount
            var candidate = nextCount == 1 ? base : "\(base)\(nextCount)"
            while used.contains(candidate) {
                let bump = (occurrences[base] ?? nextCount) + 1
                occurrences[base] = bump
                candidate = "\(base)\(bump)"
            }
            used.insert(candidate)
            return candidate
        }

        for (i, param) in clause.parameters.enumerated() {
            let base: String = if let firstName = param.firstName?.text,
                                  !firstName.isEmpty {
                firstName
            } else {
                typeBaseName(param.type)
            }
            let varName = uniqueName(for: base)
            vars.append(varName)
            keys[varName] = param.firstName?.text ?? String(i)
        }

        return (vars, keys)
    }

    // MARK: - Private

    private static func suppressesCopyable(
        _ inheritanceClause: InheritanceClauseSyntax?
    ) -> Bool {
        guard let inheritanceClause else { return false }
        return inheritanceClause.inheritedTypes.contains { inherited in
            suppressesCopyable(inherited.type)
        }
    }

    private static func suppressesCopyable(
        _ type: TypeSyntax
    ) -> Bool {
        if let suppressed = type.as(SuppressedTypeSyntax.self) {
            isCopyableType(suppressed.type)
        } else if let composition = type.as(CompositionTypeSyntax.self) {
            composition.elements.contains { element in
                suppressesCopyable(element.type)
            }
        } else {
            false
        }
    }

    private static func isCopyableType(
        _ type: TypeSyntax
    ) -> Bool {
        if let identifier = type.as(IdentifierTypeSyntax.self) {
            identifier.name.text == "Copyable" && isSwiftQualified(identifier)
        } else if let member = type.as(MemberTypeSyntax.self),
                  let base = member.baseType.as(IdentifierTypeSyntax.self) {
            member.name.text == "Copyable"
                && isUnqualified(member)
                && base.name.text == "Swift"
                && isUnqualified(base)
                && base.genericArgumentClause == nil
        } else {
            false
        }
    }

    private static func isOptionalType(
        _ type: TypeSyntax?
    ) -> Bool {
        guard let type else { return false }
        if type.is(OptionalTypeSyntax.self) || type.is(ImplicitlyUnwrappedOptionalTypeSyntax.self) {
            return true
        } else if let identifier = type.as(IdentifierTypeSyntax.self) {
            return identifier.name.text == "Optional" && isSwiftQualified(identifier)
        } else if let member = type.as(MemberTypeSyntax.self),
                  let base = member.baseType.as(IdentifierTypeSyntax.self) {
            return member.name.text == "Optional"
                && isUnqualified(member)
                && base.name.text == "Swift"
                && isUnqualified(base)
                && base.genericArgumentClause == nil
        } else {
            return false
        }
    }

    #if compiler(>=6.3) && canImport(SwiftSyntax603)
        private static func isSwiftQualified(
            _ identifier: IdentifierTypeSyntax
        ) -> Bool {
            guard let selector = identifier.moduleSelector else {
                return true
            }
            return selector.moduleName.text == "Swift"
        }

        private static func isUnqualified(
            _ identifier: IdentifierTypeSyntax
        ) -> Bool {
            identifier.moduleSelector == nil
        }

        private static func isUnqualified(
            _ member: MemberTypeSyntax
        ) -> Bool {
            member.moduleSelector == nil
        }
    #else
        private static func isSwiftQualified(
            _ identifier: IdentifierTypeSyntax
        ) -> Bool {
            true
        }

        private static func isUnqualified(
            _ identifier: IdentifierTypeSyntax
        ) -> Bool {
            true
        }

        private static func isUnqualified(
            _ member: MemberTypeSyntax
        ) -> Bool {
            true
        }
    #endif

    private static func snakeCase(
        _ name: String
    ) throws -> String {
        let regex = Regex {
            ChoiceOf {
                Regex {
                    Capture {
                        ChoiceOf {
                            CharacterClass.generalCategory(.lowercaseLetter)
                            CharacterClass.generalCategory(.decimalNumber)
                        }
                    }
                    Capture {
                        CharacterClass.generalCategory(.uppercaseLetter)
                    }
                }
                Regex {
                    Capture {
                        CharacterClass.generalCategory(.uppercaseLetter)
                    }
                    Capture {
                        CharacterClass.generalCategory(.uppercaseLetter)
                        CharacterClass.generalCategory(.lowercaseLetter)
                    }
                }
            }
        }

        var result = name

        result = try result
            .replacing(regex) { match in
                if let first = match.output.1 {
                    return try "\(first)_\(match.output.2.mustExist())"
                } else if let third = match.output.3 {
                    return try "\(third)_\(match.output.4.mustExist())"
                }
                return String(match.output.0)
            }
        return result.lowercased()
    }

}
