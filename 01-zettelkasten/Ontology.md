---
id: Ontology
aliases:
  - Ontologies
  - "Semantic layer"
  - "Knowledge graph"
  - "Fabric IQ ontology"
tags:
  - ai
  - data
  - concept
type: zettel
status: seedling
area: ai
project: ""
created: 2026-12-15
---
# Ontology

**Up:** [[Agentic AI MOC]] · [[Data Engineering MOC]]

## What it is (in plain words)
A formal, shared model of **the things in your business and how they relate**: entity types (Customer, Order, Pump, Shipment), their properties, relationships ("Order *placed by* Customer"), rules and metrics, **bound to the real data** that stores them.

It's a data model *in business terms*, not table terms.

## Why it's suddenly an "AI thing"
Agents querying raw schemas guess: what is `cust_id_2`? Which revenue measure is the official one? An ontology gives agents **governed vocabulary + relationships + definitions**, so they answer consistently and use the official metric instead of inventing a formula. It's grounding for structured data, the structured-data counterpart of [[RAG]].

## Where you'll meet it
| Product | What "ontology" means there |
|---|---|
| **Microsoft Fabric IQ, Ontology (preview)**[^fabriciq] | entity types, relationships, rules, metrics, namespaces, inheritance; can be generated from Power BI semantic models; *bindings* to lakehouses/warehouses/eventhouses; consumed by agents (Foundry hosted agents can use Fabric IQ as a tool) |
| **Palantir Foundry Ontology** | the original enterprise "ontology" product: objects, links and *actions* over integrated data (not Microsoft Foundry!) |
| **Knowledge graphs** (Neo4j, RDF/OWL, GraphRAG) | the academic/semantic-web roots: RDF triples, OWL, SPARQL |
| **Semantic layers** (dbt Semantic Layer, Databricks metric views, Snowflake semantic views, Power BI semantic models) | lighter-weight cousin: governed metrics and dimensions |

## Ontology vs neighbors
- vs **schema**: a schema describes storage; an ontology describes meaning (and can span many schemas)
- vs **catalog** ([[Unity Catalog]]): a catalog governs *assets* (tables, permissions, lineage); an ontology models *business concepts* on top
- vs **semantic model**: an ontology adds relationships across domains, rules, inheritance and actions

## Related
- [[RAG]]
- [[Context Engineering]]
- [[AI Naming Confusion]]

## References
[^fabriciq]: Microsoft Learn, [What is ontology (preview)?](https://learn.microsoft.com/en-us/fabric/iq/ontology/overview).
- [W3C OWL](https://www.w3.org/OWL/)
- [Palantir Foundry: Ontology overview](https://www.palantir.com/docs/foundry/ontology/overview)
