import assert from 'node:assert/strict';
import { createRequire } from 'node:module';
import { mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';

const require = createRequire(import.meta.url);
const {
    BiboStatus, CedarBuilders, CedarWriters, ChildDeploymentInfoBuilder,
    ChildDeploymentInfoElementBuilder, JsonTemplateReader, NumberType,
} = require('cedar-model-typescript-library');
const { SchemaArtifactValidator } = require('cedar-model-typescript-library/schema.js');
const [input, output] = process.argv.slice(2);
const library = JSON.parse(readFileSync(input, 'utf8'));
const folders = { 'stainless-steel': 'stainless-steel', 'organic-polymer': 'organic-polymer' };
const types = ['String', 'Number', 'Range', 'Image', 'File', 'Choice', 'Array', 'Table', 'Container', 'Generator'];
const orderKey = { Table: '_head', Container: '_ord', Generator: '_opt' };
const writer = CedarWriters.json().getStrict().getTemplateWriter();
const reader = JsonTemplateReader.getStrict();

function dcmType(declaration) {
    const coded = types[declaration.t - 1];
    const type = declaration.type ?? coded;
    assert.ok(types.includes(type), `Unknown DCM type: ${declaration.type ?? declaration.t}`);
    if (Object.hasOwn(declaration, 't')) assert.equal(coded, type);
    return type;
}

function makeField(name, type, misc) {
    let builder;
    let description = name;
    switch (type) {
    case 'String':
        builder = CedarBuilders.textFieldBuilder();
        break;
    case 'Number':
        builder = CedarBuilders.numericFieldBuilder().withNumberType(NumberType.DOUBLE);
        if (misc.unit) builder.withUnitOfMeasure(misc.unit);
        break;
    case 'Range':
        builder = CedarBuilders.textFieldBuilder();
        description = 'DCM range' + (misc.unit ? ` (${misc.unit})` : '');
        break;
    case 'Image':
    case 'File':
        builder = CedarBuilders.linkFieldBuilder();
        description = type === 'Image' ? 'Image reference' : 'File reference';
        break;
    case 'Choice':
        builder = CedarBuilders.singleChoiceListFieldBuilder();
        for (const choice of new Set([...misc.opt, ...misc.grp.flatMap(group => group.items)])) {
            builder.addListOption(choice);
        }
        break;
    default:
        throw new Error(`Missing CEDAR mapping for DCM type ${type}`);
    }
    return builder.withSchemaName(name).withDescription(description).withSchemaDescription(description).build();
}

function attach(parent, name, declaration, enclosingArray = false, required = declaration.r) {
    const type = dcmType(declaration);
    const { misc } = declaration;
    if (type === 'Array') {
        attach(parent, name, misc, true, required);
        return;
    }
    if (orderKey[type]) {
        const element = CedarBuilders.templateElementBuilder()
            .withSchemaName(name).withDescription(name).withSchemaDescription(name);
        for (const child of misc[orderKey[type]]) attach(element, child, misc[child]);
        const node = element.build();
        const settings = new ChildDeploymentInfoElementBuilder(node, name);
        if (enclosingArray || type === 'Table') settings.withMultiInstance(true).withMinItems(required ? 1 : 0);
        parent.addChild(node, settings.build());
        return;
    }
    const node = makeField(name, type, misc);
    const settings = new ChildDeploymentInfoBuilder(node, name).withRequiredValue(required);
    if (enclosingArray || (['Image', 'File'].includes(type) && misc.multi)) {
        settings.withMultiInstance(true).withMinItems(required ? 1 : 0);
    }
    parent.addChild(node, settings.build());
}

function inspectFields(source, key, cedar) {
    assert.deepEqual(cedar._ui.order, source[key]);
    let count = 0;
    for (const name of source[key]) {
        let declaration = source[name];
        const array = dcmType(declaration) === 'Array';
        if (array) declaration = declaration.misc;
        const type = dcmType(declaration);
        const { misc } = declaration;
        const repeatable = array || type === 'Table' || (['Image', 'File'].includes(type) && misc.multi === true);
        const property = cedar.properties[name];
        assert.equal(property.type === 'array', repeatable);
        const child = repeatable ? property.items : property;
        assert.equal(child['schema:name'], name);
        count += 1;
        if (orderKey[type]) {
            count += inspectFields(misc, orderKey[type], child);
        } else if (type === 'Number') {
            assert.equal(child._ui.inputType, 'numeric');
            assert.equal(child._valueConstraints.numberType, 'xsd:double');
            if (misc.unit) assert.equal(child._valueConstraints.unitOfMeasure, misc.unit);
        }
    }
    return count;
}

const generated = [];
for (const item of library) {
    const { template_id: id, fields } = item;
    assert.match(id, /^[A-Za-z0-9_-]+$/);
    assert.ok(folders[item.domain]);
    const template = CedarBuilders.templateBuilder().withSchemaName(fields.title)
        .withDescription(fields.abstract || fields.title).withSchemaDescription(fields.abstract || fields.title)
        .withSchemaIdentifier(`DCQL-RQ4:${id}`).withVersion('0.0.1').withStatus(BiboStatus.DRAFT);
    try {
        for (const key of fields.content._ord) attach(template, key, fields.content[key]);
        const artifact = writer.getAsJsonNode(template.build());
        const result = SchemaArtifactValidator.validate(artifact, 'template');
        assert.ok(result.canSave, JSON.stringify(result.findings.slice(0, 8)));
        const reread = reader.readFromObject(artifact);
        assert.equal(reread.parsingResult.getBlueprintComparisonErrorCount(), 0);
        assert.equal(artifact['schema:identifier'], `DCQL-RQ4:${id}`);
        const names = inspectFields(fields.content, '_ord', artifact);
        generated.push({ id, artifact, names, folder: folders[item.domain] });
    } catch (error) {
        throw new Error(`CEDAR conversion failed for ${id}: ${error.message}`, { cause: error });
    }
}
assert.equal(generated.length, 60);
assert.equal(generated.reduce((sum, item) => sum + item.names, 0), 2972);
for (const item of generated) {
    const folder = join(output, item.folder);
    mkdirSync(folder, { recursive: true });
    const path = join(folder, `${item.id}.json`);
    writeFileSync(path, JSON.stringify(item.artifact, null, 2) + '\n', 'utf8');
    const persisted = JSON.parse(readFileSync(path, 'utf8'));
    assert.deepEqual(persisted, item.artifact);
}
console.log(`CEDAR: ${generated.length} templates, ${generated.reduce((sum, item) => sum + item.names, 0)} named declarations, offline reader and schema validation passed.`);
