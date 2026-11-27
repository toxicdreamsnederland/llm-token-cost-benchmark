#!/usr/bin/env node
const args = Object.fromEntries(process.argv.slice(2).map(a => a.replace(/^--/, '').split('=')));
const inTok = Number(args['input-tokens'] || 100000);
const outTok = Number(args['output-tokens'] || 25000);
const inRate = Number(args['in-rate'] || 0.25);   // USD or EUR per 1M input tokens
const outRate = Number(args['out-rate'] || 1.25); // USD or EUR per 1M output tokens
const callsDay = Number(args['calls-per-day'] || 500);
const perCall = (inTok / 1e6) * inRate + (outTok / 1e6) * outRate;
const monthly = perCall * callsDay * 30;
console.log(JSON.stringify({
  perCallCost: Number(perCall.toFixed(6)),
  dailyCost: Number((perCall * callsDay).toFixed(4)),
  monthlyCost30d: Number(monthly.toFixed(2)),
  recommendedMarginFloorEur: Number((monthly * 4).toFixed(2))
}, null, 2));
