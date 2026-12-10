# English reference for schema retrieval and reuse

The [English template catalog](data/template_titles_en.csv) lists the titles of all 60 templates by experiment ID. Use the same IDs to locate their definitions in the [NMDMS snapshot](data/nmdms_templates.json), their baseline representations in the [ID manifest](data/template_manifest.csv), and their matches in the [recorded retrieval results](6.6.1-results/retrieval_validation.csv).

The original templates and runnable queries retain the field names used during the experiments. Run the original queries to reproduce the reported measurements. The English terms below are glosses for reading the queries. The [complete target requirements](6.6.2-reuse/target_design.json) give the English descriptions of the ten targets used for Figure 13.

## Initial retrieval conditions

| Task | Initial condition in English | Expected template IDs |
|---|---|---|
| SS-1 | A field for stainless-steel grade. | 5736, 5738, 6188 |
| SS-2 | Both a heat number and a test batch number. | 5712, 5746, 5753 |
| SS-3 | A numeric simulation potential or a numeric simulation temperature in the Basic Information group. | 2039, 2040 |
| SS-4 | Numeric chloride-ion concentration and test temperature in the same group, either Test Conditions or Treatment and Test Conditions. | 5720, 6188 |
| SS-5 | Both a numeric field named `Cr` and a numeric field named `Ni`. They can occur at different depths. | 2286, 5738, 5768, 5769 |
| OP-1 | A polymer name field. | 4409, 4414 |
| OP-2 | Both a specimen identifier and a test standard. | 2663, 2669 |
| OP-3 | Numeric number-average molecular weight, weight-average molecular weight, and melt index in Raw Material Information. | 4123, 4136, 4139, 4145, 4146, 4458 |
| OP-4 | Numeric holding pressure and mold temperature in the Processing Parameters group of an injection-molding alternative in either of the two process arrays. | 4123, 4139, 4145, 4458 |
| OP-5 | A numeric glass transition temperature anywhere in the template, under either registered field name. | 2236, 4123, 4139, 4458 |

## Exact query fields and English glosses

The table pairs the field and group names in the original queries with their English equivalents. Two source names can have the same English gloss when the template library uses two names for the same quantity or process.

| Original name | English gloss | Task |
|---|---|---|
| `不锈钢牌号` | Stainless-steel grade | SS-1 |
| `炉号` | Heat number | SS-2 |
| `试批号` | Test batch number | SS-2 |
| `基本信息` | Basic Information | SS-3 |
| `模拟电位` | Simulation potential | SS-3 |
| `模拟温度` | Simulation temperature | SS-3 |
| `试验条件` | Test Conditions | SS-4 |
| `处理工艺及测试条件` | Treatment and Test Conditions | SS-4 |
| `氯离子浓度` | Chloride-ion concentration | SS-4 |
| `测试温度` | Test temperature | SS-4 |
| `Cr` | Chromium | SS-5 |
| `Ni` | Nickel | SS-5 |
| `高聚物名称` | Polymer name | OP-1 |
| `样品编号` | Specimen identifier | OP-2 |
| `测试标准` | Test standard | OP-2 |
| `原料信息` | Raw Material Information | OP-3 |
| `数均分子量` | Number-average molecular weight | OP-3 |
| `重均分子量` | Weight-average molecular weight | OP-3 |
| `熔体指数` | Melt index | OP-3 |
| `加工成型工艺` | Processing and Molding Processes | OP-4 |
| `高分子材料成型工艺` | Polymer Molding Processes | OP-4 |
| `注射成型` | Injection Molding | OP-4 |
| `注塑成型` | Injection Molding | OP-4 |
| `加工参数` | Processing Parameters | OP-4 |
| `保压压力` | Holding pressure | OP-4 |
| `模具温度` | Mold temperature | OP-4 |
| `玻璃化转变温度` | Glass transition temperature | OP-5 |
| `玻璃化转变温度Tg` | Glass transition temperature (Tg) | OP-5 |
