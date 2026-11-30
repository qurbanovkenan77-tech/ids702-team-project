'use strict';
const scenes = [
 {file:'people',kicker:'THE SAMPLE',title:'1,877 respondents. Many different stories.',name:'The sample',alt:'A tally of 1,877 squares, one per analyzed respondent.',caption:'Each square represents one respondent in the analyzed sample. The arrangement is illustrative.'},
 {file:'zeros',kicker:'WHAT ZERO MEANS',title:'37.6% reported none of the selected types.',name:'The zeros',alt:'Of 1,877 squares, 706 are highlighted to represent zero counts.',caption:'Teal: 706 respondents with a zero count. Gray: 1,171 respondents with a count above zero.'},
 {file:'distribution',kicker:'THE OUTCOME',title:'The average hides a wide spread.',name:'The count',alt:'Histogram of past-year drug-type counts from zero to thirteen; zero is the largest category.',caption:'The observed range is 0–13, out of 14 possible types. The mean is 2.77. Alcohol, caffeine, chocolate, and nicotine are excluded.'},
 {file:'substances',kicker:'INSIDE THE COUNT',title:'Cannabis was the most common type.',name:'The substances',alt:'Past-year prevalence by substance, led by cannabis at 52.8%, legal highs at 29.9%, and benzodiazepines at 28.3%.',caption:'Percent of the 1,877 analyzed respondents. Categories overlap because a person can report more than one type.'},
 {file:'associations',kicker:'ADJUSTED ASSOCIATIONS',title:'Two traits. Two different patterns.',name:'The associations',alt:'Sensation-seeking count ratios: female 1.554 with 95% CI 1.409–1.715, male 1.179 with CI 1.094–1.271. Both impulsivity intervals cross one.',caption:'Quasi-Poisson model; each ratio corresponds to one score unit. Whiskers are 95% CIs assuming independent observations.'},
 {file:'sensitivity',kicker:'SENSITIVITY CHECKS',title:'Different count models, a similar pattern.',name:'The checks',alt:'Across the primary, negative binomial, no-cannabis, and country-adjusted models, female sensation-seeking ratios exceed male ratios and both exceed one.',caption:'Teal: female. Coral: male. These are point estimates from four count models; they are not estimates of causal effects.'},
 {file:'countries',kicker:'LIMITS TO GENERALIZATION',title:'A sample concentrated in two countries.',name:'The limits',alt:'Bar chart showing the analyzed sample is concentrated in the United Kingdom and United States.',caption:'Country of residence in the analyzed sample. Geography and referral recruitment limit how broadly the results can be applied.'}
];
let active = 0;
const steps = [...document.querySelectorAll('.step')];
const chart = document.getElementById('story-chart');
const previous = document.getElementById('previous');
const next = document.getElementById('next');
function showScene(index) {
 active = Math.max(0,Math.min(scenes.length-1,index));
 const s=scenes[active];
 chart.src=`assets/${s.file}.png`; chart.alt=s.alt;
 document.getElementById("full-chart").href=chart.src;
 document.getElementById('chart-kicker').textContent=s.kicker;
 document.getElementById('chart-title').textContent=s.title;
 document.getElementById('chart-caption').textContent=s.caption;
 document.getElementById('scene-position').textContent=`${active+1} / ${scenes.length}`;
 document.getElementById('chart-status').textContent=s.name;
 previous.disabled=active===0;next.disabled=active===scenes.length-1;
 steps.forEach((step,i)=>step.classList.toggle('is-active',i===active));
}
// Match the narrative to a point in the viewport below the mobile sticky chart.
let ticking=false;
function updateScroll(){
 const anchor=window.innerWidth<=640?window.innerHeight*.73:window.innerHeight*.5;
 let chosen=0;
 for(let i=0;i<steps.length;i++){if(steps[i].getBoundingClientRect().top<=anchor) chosen=i;}
 if(chosen!==active) showScene(chosen);
 const max=document.documentElement.scrollHeight-window.innerHeight;
 document.getElementById('progress-fill').style.width=`${max>0?Math.min(100,100*window.scrollY/max):0}%`;
 ticking=false;
}
window.addEventListener('scroll',()=>{if(!ticking){requestAnimationFrame(updateScroll);ticking=true;}},{passive:true});
window.addEventListener('resize',updateScroll);
function jump(index){const target=Math.max(0,Math.min(scenes.length-1,index));showScene(target);const offset=window.innerWidth<=640?window.innerHeight*.55:window.innerHeight*.22;const y=window.scrollY+steps[target].getBoundingClientRect().top-offset;window.scrollTo({top:y,behavior:window.matchMedia('(prefers-reduced-motion: reduce)').matches?'instant':'smooth'});}
previous.addEventListener('click',()=>jump(active-1));next.addEventListener('click',()=>jump(active+1));
const ages=['18–24','25–34','35–44','45–54','55–64','65+'];
const age=document.getElementById('age'),shape=document.getElementById('shape'),curve=document.getElementById('curve-chart');
function updateCurve(){const i=Number(age.value);const m=shape.value;curve.src=`assets/curve-${m}-${i}.png`;curve.alt=`Model-estimated counts by sensation seeking and recorded gender for age ${ages[i-1]}, using the ${m==='curved'?'curved':'primary log-linear'} model.`;document.getElementById('curve-caption').textContent=`Age ${ages[i-1]} · ${m==='curved'?'Curved model':'Primary log-linear model'} · Each curve averages over the sample’s other traits and education; impulsivity is held at zero.`;}
age.addEventListener('change',updateCurve);shape.addEventListener('change',updateCurve);
showScene(0);updateScroll();
for(const s of scenes){const im=new Image();im.src=`assets/${s.file}.png`;}
