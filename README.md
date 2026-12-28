<div rel="foaf:primaryTopic" resource="#" typeof="owl:Ontology">

Author  
<a href="https://doriantaylor.com/person/dorian-taylor#me"
rel="dct:creator" typeof="foaf:Person"><span property="foaf:name">Dorian
Taylor</span></a>

Created  
December 22, 2026

Namespace URI  
[`https://vocab.methodandstructure.com/visualization#`](https://vocab.methodandstructure.com/visualization#)

Preferred Namespace Prefix  
`iivv`

<span property="rdfs:comment">The Interactive Information Visualization
Vocabulary marshals the code, data, and relevant parameters involved in
rendering such visualizations, as well as any code involved in
manipulating said parameters via user input.</span> Precisely what it
says on the tin.

The paradigm use case for this vocabulary is to organize a set of
interactive [sparklines](https://en.wikipedia.org/wiki/Sparkline) that
are embedded in a user interface to represent specific parametrizations
of mathematical functions, which in turn are fed into a dynamical model.
This entails yoking together a number of functions and their respective
parameters:

- The function that is the ultimate subject of the representation,
- An alternate representation of the function for the display (e.g.
  suppose the function used in the model is a <span class="abbr"
  title="cumulative distribution function">CDF</span>, but we want to
  show its <span class="abbr"
  title="probability mass function">PMF</span>/<span class="abbr"
  title="probability density function">PDF</span> in the interface),
- Any parameters these functions have in common,
- Any *other* function that transduces user input into a parameter
  (sub)set,
- Any additional tuning parameters for either the display or the input
  transduction.

The “visualizations” in this information visualization ontology need not
strictly be visual. The same ontology could just as easily describe an
aural, haptic, or even some exotic multimodal experience.

</div>

<div id="ch.classes" class="section" rel="dct:hasPart"
resource="#ch.classes" typeof="bibo:Chapter">

## Classes

<div id="Visualization" class="section" rel="dct:hasPart"
resource="#Visualization" typeof="owl:Class">

### `Visualization`

`iivv:Visualization` is the central class of this vocabulary.

Properties:  

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

</div>

<div id="ch.properties" class="section" rel="dct:hasPart"
resource="#ch.properties" typeof="bibo:Chapter">

## Properties

<div id="transition" class="section" rel="dct:hasPart"
resource="#transition" typeof="owl:FunctionalProperty">

### `transition`

Relates the `spv:State` to the root `spv:Fork` of the transition set.

If the transition is omitted, the state is interpreted as being
absorbing.

Domain:  
<a href="https://vocab.methodandstructure.com/visualization#State"
rel="rdfs:domain"><code>spv:State</code></a>

Range:  
<a href="https://vocab.methodandstructure.com/visualization#Fork"
rel="rdfs:range"><code>spv:Fork</code></a>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

</div>
