-- Credits v5: Standard packs 10,000 checks a month; both paid plans have a
-- 7-day free trial.
--
--   Standard     10,000 check credits a month (was 1,500). Calls unchanged:
--                100 a month.
--   Founder One  Trial 7 days (was 45). Unlimited checks, 300 calls a month.
--
-- Only the plan catalogue changes. Overage settings are left as they were, and
-- stores already on a plan keep their current cycle; the new allowance applies
-- from their next cycle. Run in the Supabase SQL editor; safe to run twice.

update public.plans set included_credits = 10000 where code = 'standard';
update public.plans set trial_days = 7 where code = 'founder';

select code, included_credits, trial_days, included_calls
from public.plans order by sort_order;
