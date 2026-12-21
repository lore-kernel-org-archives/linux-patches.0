Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874612;
	b=037bGOrs3E52UnG5BbeT2fvw6hwuuRkoBTmlG4FIv+44ynB2UDK+/dik8e8c8jHUce/S
	 T2xNRrqivqWtjKs/srBuGW96VyBR3LevBsvgqR+zMXdBtIGHjJlq2ncUW3AoL5g67+DTi
	 FMsckMnSOL0DkDtX0yFLu2pEY9UJY/K8D8CrRiFbZtbHSmX2Ims001JFpCAe3Fzw+aiGk
	 6UBCIofrxrDcKu08UjsUk5OCPnrWa9kd2IcAL+nvH6cjpxekbN0IVSBevdtSx067FniT/
	 N2QcfsDCaZVV2HcF+jsIiEWD7Yb2fKWaxsP0Or0Zd0eSJqwNQ2DIqP+Qc0oB2PJmWbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874612;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6o34SeDLNGch7K1+p9Eqeo/B1xpxiVFEyErj3JRTjnY=;
	b=DIp1yeunDm4ebyMKU5MTtIro+Wd6FpzUoLIfyoqzBH5KF9dBCG1DKX4uX9mpsMdIvQEf
	 Md9ecVkzc0nV1dg/vebj7eEeCH9/CQs0NV7qHKaOGDKSJ1zdrZ3PSHOt7zLvU7FnHUTI1
	 K26/JJDoqBSrT2hZdWfNg7/6kT5y8iM5SFon78x/d5X+QQUoGI2DZH6cdcdUSwh21fy4O
	 l6D1ItOHDDVFDCcg1urUKU12LDzA/37DDxsgvzmxsnVuhgy72xISk46gkCbeenNBZAYZ+
	 bmDk4/FyA0H2+rGsPmMGrZmYeOM92yomuHDmgoIKHM7MWMh0kKp1C8IGPkJ1tNX2hDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJ+9EVSt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98F260B026B;
	Mon, 21 Dec 2026 17:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJ+9EVSt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 598851F000D9;
	Mon, 21 Dec 2026 17:36:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874612;
	bh=6o34SeDLNGch7K1+p9Eqeo/B1xpxiVFEyErj3JRTjnY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eJ+9EVStLtYnvaTW+DrSSdq2rjxilRXTVTcKYdNRh3C+hsGFY0A9uXRry4Raa5p4Z
	 +SJ6yYmVyYQ4piEWOAMzGtwMo8nf8iQ2nW9wZLFkrn/a5Py6GCKxkB4q/98+47qIaG
	 J7QQd0EYINf2TV8b7kn3qd00AMBNppHSaGLVVNYObDI42lbFBPoz12kdPYiyf38b2+
	 EoMYEeUzErD9XFuFHez/z821DyfTSV4sDwGW1isZZi40qK4GKowMObRlO61VkU7gtc
	 3UG/fQEuULcfhfBszievMAX4st52kN7ULiiSiCVC4mvqS6XxXpdH/w2ZlFd9uu62/6
	 gLXKWIvyT2wJQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bui Viet Dung <dungvn2345@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: mac80211_hwsim: Pin module for debugfs file operations
Date: Mon, 21 Dec 2026 12:01:19 -0500
Message-ID: <20261221171316.1184659-764-sashal@kernel.org>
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

From: Bui Viet Dung <dungvn2345@gmail.com>

[ Upstream commit 81a6e0248d8362c69636f312ae78708cad543e93 ]

An open debugfs file retains its file_operations pointer in the
debugfs proxy state. However, hwsim_background_cac_ops and
hwsim_simulate_incumbent_signal_fops in mac80211_hwsim_main.c have no
.owner set to THIS_MODULE.

As a result, full_proxy_open_regular() calls fops_get() which succeeds
without taking a reference to the mac80211_hwsim module. When a userspace
process opens either of these debugfs files, a subsequent module unload
(rmmod mac80211_hwsim) can succeed while the file descriptor remains open.

When the userspace process subsequently closes the descriptor,
full_proxy_release() accesses the already unmapped file_operations
structure, triggering a kernel oops in full_proxy_release():

  BUG: unable to handle page fault for address: fffffbfff84f49e7
  Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:full_proxy_release+0x8e/0x140
  Call Trace:
   <TASK>
   __fput+0x39f/0xa60
   __x64_sys_close+0x80/0xe0
   do_syscall_64+0xc3/0x590
   entry_SYSCALL_64_after_hwframe+0x76/0x7e
   </TASK>

The issue was discovered via manual code audit of mac80211_hwsim_main.c
and reproduced on a Linux 7.3-rc6 test VM with CONFIG_MAC80211_HWSIM=m.

Set .owner = THIS_MODULE on both debugfs file_operations structures in
mac80211_hwsim_main.c so that debugfs pins the module until close has
completed.

Signed-off-by: Bui Viet Dung <dungvn2345@gmail.com>
Link: https://patch.msgid.link/20261008122838.224835-1-dungvn2345@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `81a6e0248d83` to the checked-out **Linux v7.3.6** tree. Both
affected debugfs operations tables lack a module owner. On final close,
debugfs reads the saved table even when the driver supplies no release
callback. The author reported a kernel oops at that read. The two-line
patch applies cleanly, and I verified that the compiled driver object
points both tables at the owning module.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `wifi: mac80211_hwsim`. The verb is **Pin**. The intent
is to keep the simulator module loaded for the lifetime of an open
debugfs file. |
| 1.2 Tags | `Signed-off-by: Bui Viet Dung <dungvn2345@gmail.com>` ·
`Link:
https://patch.msgid.link/20261008122838.224835-1-dungvn2345@gmail.com` ·
`Signed-off-by: Johannes Berg <johannes.berg@intel.com>`. These are all
the trailers in the Git commit. The original email also copied the
stable list. |
| 1.3 Body | The author found the issue by manual audit and reported
reproducing it on v7.3-rc6 with `CONFIG_MAC80211_HWSIM=m`. The trace
shows a page-fault oops in `full_proxy_release()` from `__fput()` during
close. The missing owner lets an open file retain a pointer into module
memory without holding a reference to that module. |
| 1.4 Hidden fix | This is an explicit lifetime fix. The message
identifies the invalid access, gives a crash trace, and explains which
reference is missing. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`drivers/net/wireless/virtual/mac80211_hwsim_main.c`, **+2/−0**. Both
changes are static initializers. No function body changes. |
| 2.2 Hunks | Hunk 1 sets `.owner = THIS_MODULE` in
`hwsim_background_cac_ops`. Hunk 2 does the same in
`hwsim_simulate_incumbent_signal_fops`. Each previously had an
implicitly null owner. |
| 2.3 Mechanism | `fops_get()` calls `try_module_get(owner)`. In this
tree a null owner succeeds without incrementing a count. With the owner
set, a successful open holds a module reference. `full_proxy_release()`
reads the table and then calls `fops_put()` to release that reference. |
| 2.4 Quality | The fix uses the reference pair debugfs already
implements. It covers both affected tables and follows the ownership
convention used by adjacent debugfs attributes. The intended observable
effect is that ordinary module removal reports busy while a reference is
held. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `668b233b7a3e` introduced the background-CAC table.
`4e0417a00971` introduced the incumbent-signal table. Both original
diffs omit `.owner`. Both commits first appeared in the v7.1 release
cycle and are ancestors of local `HEAD`. |
| 3.2 Fixes target | The commit has no `Fixes:` trailer. Blame and the
two introducing diffs independently establish provenance. |
| 3.3 File history | `340f2ab83a5c` renamed `mac80211_hwsim.c` to
`mac80211_hwsim_main.c` during the NAN split. The checkout includes that
rename. Recent changes such as `87840d4a3a21` concern other driver
paths. |
| 3.4 Author | Bui Viet Dung also authored `ad0726b61b85`, a similar fix
in `net/wireless/debugfs.c`. `MAINTAINERS` lists Johannes Berg, the
final signatory, as maintainer for the hwsim files. |
| 3.5 Dependencies | The candidate uses an existing field and existing
module-reference machinery. The separate cfg80211 change touches a
different file. The hwsim patch applies and builds on local `HEAD` on
its own. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` matched the commit by patch ID.
`-a` found one revision, v1, submitted October 8, 2026. The retrieved
thread contained the submission alone. It supplied no reviewer
objection, revision request, or independent post-fix test result.
[Original submission](https://patch.msgid.link/20261008122838.224835-1-
dungvn2345@gmail.com) |
| 4.2 Recipients | `b4 dig -w` identified Johannes Berg, `linux-
wireless`, `linux-kernel`, the author, and `stable`. Berg signed the Git
commit. There is no `Reviewed-by:` trailer. |
| 4.3 Bug report | The submission itself contains the author’s VM report
and crash trace. An archive search for the driver and
`full_proxy_release` returned that report. The number of other affected
users is unverified. |
| 4.4 Series | The submission is a standalone `[PATCH]`. The author sent
similarly titled fixes for cfg80211, WWAN, and Bluetooth separately that
day. |
| 4.5 Stable discussion | The driver-specific stable archive search
returned the original submission, which explicitly copied stable. I
found no separate reviewer nomination or objection in the matching
results. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified symbols | `hwsim_background_cac_ops` and
`hwsim_simulate_incumbent_signal_fops` are the only modified symbols. |
| 5.2 Callers | `mac80211_hwsim_new_radio()` registers each table once.
Both module initialization and the netlink radio-creation handler call
that function. [Driver registration](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:6168) |
| 5.3 Callees | Both tables use `simple_open()`, which sets private data
and returns success. The debugfs proxy handles the module reference. On
release it must inspect `real_fops->release` even though neither table
defines that callback. [Debugfs release and open](/home/sasha/linux-
cve/fs/debugfs/file.c:415) |
| 5.4 Reachability | The VFS dispatches open through the debugfs full
proxy. Final file cleanup in `__fput()` dispatches to its release
callback. This verifies the userspace close path in the reported trace.
Neither driver write callback needs to run. [VFS release
dispatch](/home/sasha/linux-cve/fs/file_table.c:512) |
| 5.5 Similar patterns | The neighboring power-save, simulated-radar,
group, and RSSI attributes use `DEFINE_DEBUGFS_ATTRIBUTE`, which already
sets `.owner = THIS_MODULE`. [Debugfs attribute
definition](/home/sasha/linux-cve/include/linux/debugfs.h:54) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected checkout | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. Both ownerless tables are present at driver lines 1151
and 1211. [Background CAC table](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:1151) ·
[Incumbent-signal table](/home/sasha/linux-
cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:1211) |
| 6.2 Application | `git apply --check --index --verbose` accepted both
hunks with a one-line offset. I applied the patch to a disposable copy
and built `mac80211_hwsim.o` against the checkout’s v7.3.6 headers. Both
tables had a relocation to `__this_module` at offset zero, the `owner`
field. |
| 6.3 Equivalent fix | The scoped history search found no equivalent
driver fix. Direct inspection confirmed that local `HEAD` still combines
both ownerless tables with the affected debugfs release behavior. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** `MAC80211_HWSIM` is the virtual
radio testing driver. The affected population is users of modular hwsim
with accessible debugfs files. [Driver Kconfig](/home/sasha/linux-
cve/drivers/net/wireless/virtual/Kconfig:1) |
| 7.2 Activity | The latest 20 commits under
`drivers/net/wireless/virtual/` include active hwsim maintenance, among
it fixes for radio cleanup, stop handling, and PMSR state. Blame
identifies the precise origin of this fault. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | The unload fault requires a module build, module
unloading, and an accessible hwsim debugfs entry. Radio creation
registers the incumbent-signal entry and conditionally registers the
background-CAC entry when background radar is enabled. |
| 8.2 Conditions | The fault requires an open file whose lifetime
overlaps module removal. Both entries are registered with mode `0200`.
The module-removal syscall checks `CAP_SYS_MODULE`, so an unprivileged
process acting alone cannot perform the complete sequence through
ordinary unload. Frequency is unverified. [Module removal
checks](/home/sasha/linux-cve/kernel/module/main.c:812) |
| 8.3 Severity | **CRITICAL under the requested oops classification.**
The observed outcome was a kernel page-fault oops. The available
evidence establishes neither a system-wide panic nor privilege
escalation. |
| 8.4 Trade-off | **High benefit for affected users, very low regression
risk.** Two initializers prevent the reported invalid access. The normal
unload path already refuses removal while references remain, and the
existing final-close path drops the reference. [Module reference
check](/home/sasha/linux-cve/kernel/module/main.c:772) |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** reported oops, verified local lifetime defect,
maintainer sign-off, clean application, successful object build, and
direct verification of both compiled owner fields. **Limits:** exposure
is confined to a simulator and requires module removal. A post-fix
runtime test and incidence in deployed systems remain unverified. |
| 9.2 Stable rules | **1. Correct and tested — PASS** for source, build,
and compiled-owner verification. Runtime validation is unverified. **2.
Real user-visible bug — PASS** on the author’s crash report and matching
local code. **3. Important issue — PASS** for a kernel oops. **4. Small
and contained — PASS** at two lines in one driver. **5. No new feature
or API — PASS. 6. Applies locally — PASS** by indexed apply check and
build. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| 9.3 Exception | None needed. The local stable rules explicitly
identify an oops as a qualifying problem. |
| 9.4 Decision basis | The local tree contains both sides of the
demonstrated lifetime defect. The candidate corrects both tables without
prerequisites or backport adjustments. |

### Verification

- **Phase 1.** Read the original Git object, author, body, and trailers.
  Compared them with the submitted email to distinguish its stable Cc
  from the committed trailers.
- **Phase 2.** Checked `git show --numstat` and both diff hunks. Read
  `fops_get()`, `fops_put()`, `try_module_get()`, and the debugfs
  proxy’s success, open-error, and release paths.
- **Phase 3.** Ran line-limited blame, inspected both introducing
  commits, and checked ancestry against v7.0, v7.1-rc1, v7.1, and
  `HEAD`. Checked path-limited file and author history, the rename, the
  separate cfg80211 diff, `MAINTAINERS`, and the candidate’s mainline
  ancestry.
- **Phase 4.** Ran `b4 dig`, `-a`, `-w`, and `-m`. Read the matched
  message and searched the public-inbox mbox indexes by subject, author,
  driver, and faulting function. Direct web retrieval failed and some
  archive requests returned HTTP 403. The b4 and mbox queries succeeded.
- **Phase 5.** Semcode was unavailable. Source searches and direct reads
  verified the table registrations, both radio-creation callers, debugfs
  proxy selection, VFS open and release dispatch, `simple_open()`, and
  the sibling attribute definitions.
- **Phase 6.** Checked `HEAD`, the top-level Makefile, generated kernel
  release, both table definitions, and path-limited equivalent-fix
  history. Ran the indexed apply check, built the patched module object
  in a disposable directory, and inspected its symbols and relocations.
  The initial sandbox launch failed on `/tmp` inode exhaustion. The
  subsequent checks completed.
- **Phase 7.** Read the driver Kconfig and inspected the latest 20 path-
  limited subsystem commits.
- **Phase 8.** Checked registration conditions and modes, module-unload
  configuration, the capability gate, busy-reference handling, and the
  author’s oops trace. I did not run a live unload test.
- **Phase 9.** Compared the verified scope, failure mode, build result,
  and applicability with the checkout’s `Documentation/process/stable-
  kernel-rules.rst`. The decision does not rely on mailing-list
  nomination or an assumed post-fix runtime result.

**YES**

 drivers/net/wireless/virtual/mac80211_hwsim_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index d6db56d5e9847..9bd03bb639201 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -1149,6 +1149,7 @@ static ssize_t hwsim_background_cac_write(struct file *file,
 }
 
 static const struct file_operations hwsim_background_cac_ops = {
+	.owner = THIS_MODULE,
 	.write = hwsim_background_cac_write,
 	.open = simple_open,
 	.llseek = default_llseek,
@@ -1209,6 +1210,7 @@ static ssize_t hwsim_simulate_incumbent_signal_write(struct file *file,
 }
 
 static const struct file_operations hwsim_simulate_incumbent_signal_fops = {
+	.owner	= THIS_MODULE,
 	.open	= simple_open,
 	.write	= hwsim_simulate_incumbent_signal_write,
 };
-- 
2.53.0

