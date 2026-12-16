Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445442;
	b=LaQ4zvE3cGQfFXYY7v/VuSFc6tGIPzATCr+PwxVKDE3rjqWKVdcZ/K+OkVLMKhkG0tIr
	 30bykXm/7GwFR7gzBTVlWWCOYoDrKXwNRpaDIi0oPWQnxpmdzNfwnhSDw8if20gZSaSXu
	 5H9i8tEdwgF0LnE//x89m0nO7DJhnoK6TPpda8gCLy49cLeQn6FkavDbzfqZSSnvRQnan
	 2p0Ips3xNo3ItUcxOj4unFtP7nLXEendfl3HHRjKkUCNOv3s5VavyxVE8BWleFTi+svEP
	 BYi7oU0FD+gGidp3OumxH7V8ebusTJkvk+zPIsQJX00hXva/ylvMT7hmbQaSQIvuZBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VEhx/Oeli3f4US8mFuWmPR+7ZzUK8MWBFyOnZaRJeL8=;
	b=kX+8qZthZJBlyYPE/HsfApg0Fp8bJrAUjKbxN7ifrUQVc1HaLYAy/NeGq/M8OIKJsLH4
	 RzlarZJgRTYiy4ABLXBByeSDxA/PdbbhFthR7Dy5Zmd2I5WGaxBJNOKoenOYjx6WYC7kb
	 Al7X7//zuTQ4mmRarnY08yjqxPUJ9OtJwIXirEOWxFl0oOP5mSoIj5gpDZ/xY8q+3YXw2
	 mGlk5EI6++u4rEatKjY3tWmK7ZnOW5vBtSppuMEHrGNyxgljP+cSpLV+3VMH3KTpTe4ck
	 0eNmXmBKczXywCdTiXfHb+mfKokBz3jHfR0yF6IppTgV7Bl1oE/r1rgreZquVJRpgYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pl2Oy9eF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E683606A321;
	Wed, 16 Dec 2026 18:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pl2Oy9eF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9511F00936;
	Wed, 16 Dec 2026 18:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445442;
	bh=VEhx/Oeli3f4US8mFuWmPR+7ZzUK8MWBFyOnZaRJeL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pl2Oy9eFDzSQ/iOsAe7orwXEPyaoP/whNzTPvmkAknZgjLnlH9Z6E60ZZAczX8jq/
	 AvXGf/ZY6SvnZ9uMbOYFm14eelSz2ijPra3Kf0OQygcQRdtBHSJFKYe9pSy2lRbCwJ
	 EnjghSVAvGEl9xYHeA4bC/5O5MC//qNTuYjgX3io=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+0054fed3dc9085390f51@syzkaller.appspotmail.com,
	shaos <shawnq1@163.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.1 463/540] net/sched: act_gate: bound the cycle time and start time arithmetic
Date: Wed, 16 Dec 2026 15:52:00 +0100
Message-ID: <20261216145259.062360621@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jamal Hadi Salim <jhs@mojatatu.com>

commit 836cbd7b947f195b65c8818b7d9c24da6657cb9d upstream.

The issue:
TCA_GATE_BASE_TIME and TCA_GATE_CYCLE_TIME are u64 attributes read into a
signed ktime_t; a value above S64_MAX turns negative and the cycle
arithmetic wraps instead of saturating.

With base_time = 1 and cycle_time = 0xffffffffffffffff the start time
comes out as 0: the timer is armed in the past and every expiry recomputes
it, so the softirq never finishes.  Neither attribute has ever been
bounded, so one request stalls a CPU on any kernel that has the action.

Reported by syzbot and independently by shaos; the request below
reproduces the stall.

The Fix:
Cap base_time and cycle_time at KTIME_MAX in the policy.  Both keep NLA_U64
and 0 stays accepted (a 0 cycle time derives from the entries); the _EXT
attribute does not drive the timer and stays unbounded.

Work out the part of the cycle still ahead of now and add it with
ktime_add_safe(), so an unrepresentable expiry saturates instead of
wrapping into the past.  gate_timer_func() reuses that helper, stores the
boundary it computes, and restarts the walk at the first entry.

Conditions to recreate the bug:
CONFIG_NET_ACT_GATE=y.  The action can also be created from a filter,
where the only capability check is netns-scoped, so a user namespace of
its own is enough:

  unshare -Urn
  ip link set lo up
  tc qdisc add dev lo clsact
  tc filter add dev lo ingress matchall action gate base-time 1 \
      cycle-time -1 sched-entry close 1000000

iproute2 parses the attribute as a signed 64-bit value, so -1 reaches the
kernel as 0xffffffffffffffff.  The raw RTM_NEWACTION path also tests
netlink_capable() against the init ns; the reproducer writes those values.

The send never returns and the CPU stays in the timer softirq.  With
softlockup_panic=1 and watchdog_thresh=5 the kernel reports

  watchdog: BUG: soft lockup - CPU#0 stuck for 13s! [poc:832]

with tcf_gate_init() on the stack; on the fixed kernel both requests are
refused.

Fixes: a51c328df310 ("net: qos: introduce a gate control flow action")
Reported-by: syzbot+0054fed3dc9085390f51@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0054fed3dc9085390f51
Reported-by: shaos <shawnq1@163.com>
Link: https://lore.kernel.org/netdev/20261022144732.61188-1-shawnq1@163.com/
Link: https://lore.kernel.org/netdev/20260827191547.4004973-2-kuba@kernel.org/
Link: https://lore.kernel.org/netdev/20260827121751.33dac8aa@kernel.org/
Link: https://lore.kernel.org/netdev/DN37NBGPJJG9.2DSVDCKS3UYTV@gmail.com/
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Link: https://patch.msgid.link/ACT-WEXM.v5.r0.20261127063407-1@mojatatu.com
Acked-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/sched/act_gate.c |   34 +++++++++++++++++++---------------
 1 file changed, 19 insertions(+), 15 deletions(-)

--- a/net/sched/act_gate.c
+++ b/net/sched/act_gate.c
@@ -37,8 +37,8 @@ static void gate_get_start_time(struct t
 				const struct tcf_gate_params *param,
 				ktime_t *start)
 {
-	ktime_t now, base, cycle;
-	u64 n;
+	ktime_t now, base;
+	u64 cycle, rem;
 
 	base = ns_to_ktime(param->tcfg_basetime);
 	now = gate_get_time(gact);
@@ -50,8 +50,8 @@ static void gate_get_start_time(struct t
 
 	cycle = param->tcfg_cycletime;
 
-	n = div64_u64(ktime_sub_ns(now, base), cycle);
-	*start = ktime_add_ns(base, (n + 1) * cycle);
+	div64_u64_rem(ktime_sub_ns(now, base), cycle, &rem);
+	*start = ktime_add_safe(now, ns_to_ktime(cycle - rem));
 }
 
 static void gate_start_timer(struct tcf_gate *gact, ktime_t start)
@@ -86,8 +86,8 @@ static enum hrtimer_restart gate_timer_f
 	gact->current_entry_octets = 0;
 	gact->current_max_octets = next->maxoctets;
 
-	gact->current_close_time = ktime_add_ns(gact->current_close_time,
-						next->interval);
+	gact->current_close_time = ktime_add_safe(gact->current_close_time,
+						  next->interval);
 
 	close_time = gact->current_close_time;
 
@@ -100,13 +100,10 @@ static enum hrtimer_restart gate_timer_f
 	now = gate_get_time(gact);
 
 	if (ktime_after(now, close_time)) {
-		ktime_t cycle, base;
-		u64 n;
-
-		cycle = p->tcfg_cycletime;
-		base = ns_to_ktime(p->tcfg_basetime);
-		n = div64_u64(ktime_sub_ns(now, base), cycle);
-		close_time = ktime_add_ns(base, (n + 1) * cycle);
+		gate_get_start_time(gact, p, &close_time);
+		gact->current_close_time = close_time;
+		next = list_first_entry(&p->entries,
+					struct tcfg_gate_entry, list);
 	}
 
 	gact->next_entry = next;
@@ -162,13 +159,20 @@ static const struct nla_policy entry_pol
 	[TCA_GATE_ENTRY_MAX_OCTETS]	= { .type = NLA_S32 },
 };
 
+static struct netlink_range_validation gate_time_range = {
+	.min = 0,
+	.max = KTIME_MAX,
+};
+
 static const struct nla_policy gate_policy[TCA_GATE_MAX + 1] = {
 	[TCA_GATE_PARMS]		=
 		NLA_POLICY_EXACT_LEN(sizeof(struct tc_gate)),
 	[TCA_GATE_PRIORITY]		= { .type = NLA_S32 },
 	[TCA_GATE_ENTRY_LIST]		= { .type = NLA_NESTED },
-	[TCA_GATE_BASE_TIME]		= { .type = NLA_U64 },
-	[TCA_GATE_CYCLE_TIME]		= { .type = NLA_U64 },
+	[TCA_GATE_BASE_TIME]		=
+		NLA_POLICY_FULL_RANGE(NLA_U64, &gate_time_range),
+	[TCA_GATE_CYCLE_TIME]		=
+		NLA_POLICY_FULL_RANGE(NLA_U64, &gate_time_range),
 	[TCA_GATE_CYCLE_TIME_EXT]	= { .type = NLA_U64 },
 	[TCA_GATE_FLAGS]		= { .type = NLA_U32 },
 	[TCA_GATE_CLOCKID]		= { .type = NLA_S32 },


