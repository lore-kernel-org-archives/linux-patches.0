Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875370;
	b=st3rY2awUvMnu/OYHepP1ORkaA/qMr/mc2uVNRWm7ZwUKsjf/+ZF8NJU+BRzkfsQXcLS
	 o4QQPEzj3906X4Ms0S8Zq7MMqdK6fHewnunM/B+rDMhhrGmQpQImydur0bimSRyre7Bpr
	 J3CltMEJavWKjTOt6stjPnMcqBzpv+TvN9dSzkvOUf5y/kDrU1eQVLgDAHig6NRhDWaP2
	 3DjOZM3RIm+9RQubJQYFgyvwB8XYn2lFrCK25DukA8xdLL787TMWxdsYgmkoJIQLEsi4F
	 OtjFe1UOF50wiTYhHsRfZQYRsJRrCaSologu2fBLF+DgZ3rq2OxIpoT22RRup0DdZyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=CiKFzpbWN76RVn0gu1IxOLY6FpH18TRH71zwioy7yO0=;
	b=A72yUlwNFCKJ+L1TVVHtXULFivXQQtG76VH62mIQDf0gfO1s3NL6XewSAoz3CxqZQ6+i
	 Wkneb/M5ZeM2E/1JiiX16eNHeQXfdehCDBFKuY8CAbEi8zfEy2ZTpoJ7WnnWP/xtqyxXH
	 HdGSLMCsh2W7EM2RDpuTH8SYtVjg6PcjSkPB6rktKoF+0dmS/65XmX0emu31Y6o2hN9CJ
	 2tbqJsPReK18OWyGMYx4WcrF9+3mFWESOjEOcZfapEoKoTH5sjaqBKz/ks2j63U8RWETJ
	 2UE8iumvdSnopGGS8mz9KFkDzRKp3gDAcmvkX9iYzXw5c1QyBfMAFXbWqT7teOotIYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c33s7YHR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB710608DA9E;
	Mon, 21 Dec 2026 17:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c33s7YHR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58FF31F000DA;
	Mon, 21 Dec 2026 17:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875370;
	bh=CiKFzpbWN76RVn0gu1IxOLY6FpH18TRH71zwioy7yO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c33s7YHRCAf+c9SMnESJR/1UWQ3fWHoOMuPKRzs6aN5q2ZoGyv2/UWFzlBEzdLAKx
	 Ew01f017v3bnCpyIKJCQFI79+wqPgQjiWMda0efsjTmoY+KUN1y6SLpgkx2AHpd29I
	 fpGHjgMrsQnP1NhEeHzrT+YflrZm4NDbb7Il996SC4EaLhiLe4TvbWE/upPEYZqgE1
	 FxvgwZzS1urJNsJX+F/k9osf00ELIwN+3KB8ki94EE/6k67wlX7K1VzcFpVE5yNPGP
	 EXGAieZ8nzYEDu8wLAOFl6fheVMH5JiKxDpPr9dqJV0TwUXcxhWw+KE5QBMQ5OWCHp
	 k3iGdqZ1wtAuQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Linkui Xiao <xiaolinkui@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	yoshfuji@linux-ipv6.org,
	dsahern@kernel.org,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ipmr, ip6mr: annotate data-races in vif_seq_show()
Date: Mon, 21 Dec 2026 12:08:19 -0500
Message-ID: <20261221171316.1184659-1184-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Linkui Xiao <xiaolinkui@kylinos.cn>

[ Upstream commit 0019aa65bbc6223b3c29f519c0c8e040b26ef97e ]

ipmr_vif_seq_show() and ip6mr_vif_seq_show() read vif->bytes_in,
vif->pkt_in, vif->bytes_out and vif->pkt_out with only rcu_read_lock()
held: since commit b96ef16d2f83 ("ipmr: convert /proc handlers to
rcu_read_lock()") both seq_start helpers are annotated __acquires(RCU)
and no longer take mrt_lock.

Those counters are updated from softirq context and the writers already
use WRITE_ONCE(): ipmr_prepare_xmit() and ip_mr_forward() on the IPv4
side, ip6mr_prepare_xmit() and ip6_mr_forward() on the IPv6 side. The
other lockless readers use READ_ONCE() as well - ipmr_ioctl(),
ipmr_compat_ioctl(), ipmr_fill_vif(), ip6mr_ioctl() and
ip6mr_compat_ioctl().

The two vif_seq_show() helpers are the only remaining bare readers, so
KCSAN flags them and the compiler is free to tear or reload the values
while the /proc/net/ip_mr_vif and /proc/net/ip6_mr_vif lines are being
formatted. Annotate them like the other readers; these are plain
statistics, no locking is needed.

Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
Link: https://patch.msgid.link/20260910093452.2070079-1-xiaolinkui@126.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `0019aa65bbc6` to the checked-out Linux 7.3.6 tree.** Both
multicast-routing proc files read four live counters while forwarding
can update them. The patch applies cleanly. In a strict-KCSAN build, I
verified that it changes exactly four plain loads to marked loads in
each formatter. The benefit is reliable sampling of individual
statistics. I found no evidence of a forwarding failure, crash, or
security impact.

## Phase 1 — Commit message

- **1.1 Record:** The subsystem is IPv4 and IPv6 multicast routing
  (`ipmr, ip6mr`). The action is *annotate*. The stated intent is to
  mark concurrent reads in the two virtual-interface statistics
  formatters.
- **1.2 Record:** The committed trailers are `Signed-off-by: Linkui Xiao
  <xiaolinkui@kylinos.cn>`, the `Link` to the original submission, and
  `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. The commit carries
  no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  stable `Cc` trailer. [Original submission](https://patch.msgid.link/20
  260910093452.2070079-1-xiaolinkui@126.com)
- **1.3 Record:** The author reports that KCSAN flags bare reads of
  `bytes_in`, `pkt_in`, `bytes_out`, and `pkt_out`. The explanation is
  that the proc iterator holds RCU while forwarding updates the counters
  with `WRITE_ONCE()`. The message identifies `b96ef16d2f83` as the RCU
  conversion. It supplies no kernel version, trace, observed bad counter
  value, or reproduction procedure.
- **1.4 Record:** This is a correctness fix despite the verb *annotate*.
  `READ_ONCE()` constrains the compiler’s access to each counter and
  changes how KCSAN instruments that access. Both effects are verifiable
  independently of the author’s report.

## Phase 2 — Diff

- **2.1 Record:** `net/ipv4/ipmr.c` and `net/ipv6/ip6mr.c` each change
  by +3/−2 lines, for +6/−4 total. The only modified functions are
  `ipmr_vif_seq_show()` and `ip6mr_vif_seq_show()`.
- **2.2 Record:** In each hunk, the normal per-interface row passes four
  plain counter expressions to `seq_printf()` before the patch and four
  `READ_ONCE()` expressions afterward. The header branch, format string,
  field order, and function return are identical. [IPv4
  formatter](/home/sasha/linux-cve/net/ipv4/ipmr.c:3184) · [IPv6
  formatter](/home/sasha/linux-cve/net/ipv6/ip6mr.c:469)
- **2.3 Record:** This is a reader/writer data race. The fields are
  naturally aligned `unsigned long` members. RCU permits the reader and
  forwarder to run concurrently. `READ_ONCE()` gives each field one
  marked, native-word load and prevents compiler-introduced tearing or
  refetching. Each column is still sampled independently. [Counter
  definitions](/home/sasha/linux-cve/include/linux/mroute_base.h:28) ·
  [Kernel memory-barrier documentation](/home/sasha/linux-
  cve/Documentation/memory-barriers.txt:1773)
- **2.4 Record:** The fix is surgical and matches the existing ioctl
  readers. It introduces no lock ordering, allocation, error path, or
  change to packet accounting. Both modified objects compiled
  successfully.

## Phase 3 — Git history

- **3.1 Record:** IPv4 already had the bare reads in `1da177e4c3f4`, the
  v2.6.12-rc2 Git baseline. IPv6 gained them with `7bc570c8b4f7` in
  v2.6.26. In both historical implementations, the proc iterator and the
  forwarding path held `mrt_lock` in **read** mode, which allowed them
  to overlap. `b96ef16d2f83` established the current RCU form in v6.0.
  The underlying concurrency predates that conversion.
- **3.2 Record:** The committed message has no `Fixes` trailer. The
  original email did name `b96ef16d2f83` in one. Its diff replaces
  `read_lock(&mrt_lock)` with `rcu_read_lock()` in both VIF iterators,
  and ancestry testing confirms it is in local `HEAD`. Later table-
  lookup RCU fixes `fc9c273d6daa` and `f1553c9894b4` left the counter
  reads bare. [Submitted email](https://lists.openwall.net/linux-
  kernel/2026/09/10/1095)
- **3.3 Record:** `559260fd9d9a` and `638cf4a24a09` established the IPv4
  and IPv6 ioctl and writer annotations. Both are ancestors of `HEAD`.
  Another related-looking fix, `3440fa34ad99`, covers multicast
  forwarding-cache counters in `struct mr_mfc`. The VIF counters
  reviewed here belong to `struct vif_device`.
- **3.4 Record:** Linkui Xiao also authored `46bc52d13594`, an IPv4 FIB
  data-race fix in local history. `MAINTAINERS` lists Jakub Kicinski,
  the final signatory, as a networking maintainer. It does not list Xiao
  as an IPv4/IPv6 maintainer. [Networking
  maintainers](/home/sasha/linux-cve/MAINTAINERS:19014)
- **3.5 Record:** The candidate uses an existing macro on existing
  fields. The scoped history, single-patch submission, clean
  application, and successful build support taking it standalone.

## Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the original submission by patch ID.
  `-a` found one revision, v1, dated September 10, 2026. The retrieved
  thread contains the submission and a patchwork-bot reply. It contains
  no human review objection, requested revision, or stable nomination.
  The email also carried `Assisted-by: Qwen:Qwen3.8-max` and the `Fixes`
  trailer described above. [Patch thread](https://lore.kernel.org/netdev
  /20260910093452.2070079-1-xiaolinkui@126.com/T/)
- **4.2 Record:** `b4 dig -w` confirmed recipients David Ahern, Ido
  Schimmel, David Miller, Eric Dumazet, Jakub Kicinski, Paolo Abeni,
  Simon Horman, netdev, and linux-kernel. The thread establishes
  notification of the appropriate maintainers. It contains no
  independent review or test attestation.
- **4.3 Record:** The commit link leads to the patch submission itself.
  I found the author’s KCSAN statement, but no independent report, stack
  trace, affected-user count, or observed incorrect output.
- **4.4 Record:** The submission is a single `[PATCH net]` covering both
  protocol families. `b4` found no companion patch or later revision.
- **4.5 Record:** The recovered thread contains no stable-specific
  discussion. Direct stable-archive searches returned HTTP 403/503, and
  an indexed search found no separate discussion. Stable-list history
  beyond the recovered thread remains unverified.

## Phase 5 — Code semantics

- **5.1 Record:** The two `.show` callbacks are the entire functional
  scope. Neither function is added or removed.
- **5.2 Record:** Each callback is registered in its protocol’s VIF
  `seq_operations`. `proc_create_net()` exposes those operations through
  `ip_mr_vif` or `ip6_mr_vif`. A process reading the file reaches
  `.show` through `seq_read()` and `seq_read_iter()`. [IPv4
  registration](/home/sasha/linux-cve/net/ipv4/ipmr.c:3340) · [IPv6
  registration](/home/sasha/linux-cve/net/ipv6/ip6mr.c:1381) · [Seq-file
  dispatch](/home/sasha/linux-cve/fs/seq_file.c:231)
- **5.3 Record:** The `.start` and `.stop` callbacks bracket iteration
  with RCU. `.show` calls `seq_puts()` for the header or
  `vif_dev_read()` and `seq_printf()` for an interface row. The shared
  iterator selects existing VIF entries from the table. [VIF
  iterator](/home/sasha/linux-cve/net/ipv4/ipmr_base.c:126)
- **5.4 Record:** On IPv4, multicast route input reaches `ip_mr_input()`
  → `ip_mr_forward()` for input accounting and `ipmr_queue_fwd_xmit()` →
  `ipmr_prepare_xmit()` for output accounting. On IPv6, `ip6_mc_input()`
  reaches `ip6_mr_input()` → `ip6_mr_forward()`, with `ip6mr_forward2()`
  → `ip6mr_prepare_xmit()` on output. These receive paths can run in
  softirq context while a process reads procfs. Both cache-resolution
  paths can also call the forwarders for queued packets. [IPv4 input
  accounting](/home/sasha/linux-cve/net/ipv4/ipmr.c:2126) · [IPv6 input
  accounting](/home/sasha/linux-cve/net/ipv6/ip6mr.c:2252)
- **5.5 Record:** The native and compat VIF-count ioctls for both
  protocols already use `READ_ONCE()` on all four fields. IPv4’s
  `ipmr_fill_vif()` does likewise for netlink. The proc formatters are
  the outliers among these statistics-export paths. [IPv4
  ioctl](/home/sasha/linux-cve/net/ipv4/ipmr.c:1723) · [IPv6
  ioctl](/home/sasha/linux-cve/net/ipv6/ip6mr.c:1972) · [Netlink
  export](/home/sasha/linux-cve/net/ipv4/ipmr.c:3027)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. Both bare-read sites are present in this checkout.
  [IPv4 site](/home/sasha/linux-cve/net/ipv4/ipmr.c:3202) · [IPv6
  site](/home/sasha/linux-cve/net/ipv6/ip6mr.c:488)
- **6.2 Record:** `git apply --check --verbose` succeeded. The IPv4 hunk
  moved by 21 lines and the IPv6 hunk matched directly. No backport
  edits were needed.
- **6.3 Record:** Inspection of the actual callbacks and a path-limited
  search for related fixes found no equivalent correction. The two
  checked-out source files matched `HEAD` before and after verification.

## Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, with configuration-specific reach.
  These are IPv4 and IPv6 multicast-router statistics exposed through
  procfs.
- **7.2 Record:** The last 20 commits touching the IPv4/IPv6 directories
  and the separate affected-file history show active maintenance,
  including `e81f8fd56caf` and `3b5b353968ba` in these two multicast-
  routing files. The blame results establish the age of the readers
  independently of that recent activity.

## Phase 8 — Impact and risk

- **8.1 Record:** Affected users are readers of multicast virtual-
  interface statistics on kernels with `CONFIG_PROC_FS` and the
  corresponding `CONFIG_IP_MROUTE` or `CONFIG_IPV6_MROUTE`. The
  checkout’s `.config` enables the IPv4 path. I enabled both protocols
  in the isolated test configuration.
- **8.2 Record:** The relevant overlap is a process reading an existing
  VIF row while traffic updates a counter for that VIF. Both proc
  entries request mode zero, which `proc_create_reg()` expands to world-
  readable permissions. An ordinary process with access to that proc
  mount can perform the read. The frequency of real-world overlap is
  unmeasured. [Proc permission handling](/home/sasha/linux-
  cve/fs/proc/generic.c:572)
- **8.3 Record:** **MEDIUM** for a reachable statistics race. The
  observable surface is a KCSAN diagnostic or a potentially unreliable
  displayed counter. The counter value is passed to `seq_printf()`. I
  found no evidence of a crash, packet loss, security exposure, or a
  field observation of a torn value.
- **8.4 Record:** The benefit is modest and specific. The regression
  risk is very low because only eight loads in proc formatting change,
  with no additional synchronization in packet forwarding. That trade-
  off favors backporting.

## Phase 9 — Stable criteria and decision

**9.1 Record:** The evidence for backporting is the verified overlap,
existing writer annotations, matching sibling readers, clean
application, and successful before-and-after builds. The limiting
evidence is the statistics-only impact and lack of an independent
runtime report. The number of affected users and any separate stable-
list discussion remain unknown.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both objects built before and
after with strict KCSAN. Disassembly confirmed all eight intended access
changes. |
| Fixes a real user-reachable bug | PASS | A world-readable proc
callback uses plain loads on live counters updated by forwarding. |
| Important enough for stable | PASS | A concrete concurrency defect
affects exported kernel statistics. Severity is medium and the fix has
very low risk. |
| Small and contained | PASS | Two functions, +6/−4 lines. |
| No new feature or API | PASS | Same proc files, columns, format
strings, and counter types. |
| Applies to the local tree | PASS | Both hunks applied as written and
both objects compiled. |

- **9.3 Record:** No special exception is needed. This qualifies as a
  targeted concurrency fix.
- **9.4 Record:** The technical evidence supports taking the candidate
  for this checkout.

## Verification

- **Phase 1:** Read the candidate with `git log` and `git show` and
  compared its subject, body, and trailers with the submitted email.
- **Phase 2:** Checked both full hunks and `--numstat`, the `struct
  vif_device` layout, `READ_ONCE()` implementation, and kernel
  documentation on compiler-introduced loads and tearing.
- **Phase 3:** Ran line-limited `git blame` on both formatters and
  iterator starts. Inspected the historical forwarding code, RCU
  conversion, writer-annotation commits, and related cache-counter fix.
  Used `git merge-base --is-ancestor` for ancestry and release
  boundaries. File, author, and subject history searches were path-
  limited.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Parsed the two-
  message mailbox and checked the archived submission. An initial
  recipient lookup returned 503 and succeeded on retry. Direct web and
  stable-list queries were incomplete due to archive errors.
- **Phase 5:** Used source searches and function-body inspection to
  trace proc registration, open/read dispatch, VIF iteration, input and
  output accounting, cache replay, and sibling exports. Semcode was
  unavailable.
- **Phase 6:** Verified the tag, Makefile version, source contents, and
  clean patch application. Built baseline and patched `ipmr.o` and
  `ip6mr.o` for x86-64 with both routing options, procfs, and strict
  KCSAN. An initial temporary build setup exhausted available `/tmp`
  inodes. I removed it, used a smaller isolated setup, and completed
  both builds.
- **Phase 7:** Checked `MAINTAINERS`, both routing Kconfig and Makefile
  entries, and the last 20 path-limited subsystem changes.
- **Phase 8:** Traced proc permissions and inspected both compiled
  callbacks with `objdump`. In **each** callback, `__tsan_read8` calls
  fell from 6 to 2 and `__tsan_volatile_read8` calls rose from 1 to 5.
  This verifies exactly four newly marked reads per protocol. I did not
  run a live KCSAN workload or observe a torn counter.
- **Phase 9:** Compared those results with the checkout’s stable rules.
  The verdict rests on the local code, application check, and compiled
  behavior. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10)

**YES**

 net/ipv4/ipmr.c  | 5 +++--
 net/ipv6/ip6mr.c | 5 +++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/ipmr.c b/net/ipv4/ipmr.c
index 365cf1cf39f38..f7b4e03b1b5bc 100644
--- a/net/ipv4/ipmr.c
+++ b/net/ipv4/ipmr.c
@@ -3203,8 +3203,9 @@ static int ipmr_vif_seq_show(struct seq_file *seq, void *v)
 		seq_printf(seq,
 			   "%2td %-10s %8ld %7ld  %8ld %7ld %05X %08X %08X\n",
 			   vif - mrt->vif_table,
-			   name, vif->bytes_in, vif->pkt_in,
-			   vif->bytes_out, vif->pkt_out,
+			   name,
+			   READ_ONCE(vif->bytes_in), READ_ONCE(vif->pkt_in),
+			   READ_ONCE(vif->bytes_out), READ_ONCE(vif->pkt_out),
 			   vif->flags, vif->local, vif->remote);
 	}
 	return 0;
diff --git a/net/ipv6/ip6mr.c b/net/ipv6/ip6mr.c
index da21022d1bb71..b7ae220d6b21d 100644
--- a/net/ipv6/ip6mr.c
+++ b/net/ipv6/ip6mr.c
@@ -485,8 +485,9 @@ static int ip6mr_vif_seq_show(struct seq_file *seq, void *v)
 		seq_printf(seq,
 			   "%2td %-10s %8ld %7ld  %8ld %7ld %05X\n",
 			   vif - mrt->vif_table,
-			   name, vif->bytes_in, vif->pkt_in,
-			   vif->bytes_out, vif->pkt_out,
+			   name,
+			   READ_ONCE(vif->bytes_in), READ_ONCE(vif->pkt_in),
+			   READ_ONCE(vif->bytes_out), READ_ONCE(vif->pkt_out),
 			   vif->flags);
 	}
 	return 0;
-- 
2.53.0

