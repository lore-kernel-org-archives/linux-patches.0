Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873507;
	b=X+1Qj7ynqCJ7AG8hfbYnYUtoidgCDd516ojjLHpKfC4VFRWdcunFUWhDOIFUkeOcBZze
	 58IEvUgK9laNUn7j6zPxGZX20YS5/EQfexK9JIUTGBPZEMMiZXUxsGV6vtaswToJSkKmz
	 XhJnS8jWwruDktflT5U5CusUUIXcFBV5x5eZdcCoB0auIMvkrvGzRB/iGvrWvxXmJyA5A
	 8cYkBm0w3diyGbROSxWjeRGms8+TVOQ3sybReof6DGSeK/N8LVELalXC8slv7LMVeqFke
	 n832VYmK36i2ZjSEnn621qA+ZsBdPX4H2KedGgmlJwHwMCMqwowP9BZt8IqHlgO5RUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7VDxDY4yBgF0pHYY4kaeQ5otFCOWucDmAqADdtDnUag=;
	b=EYEErZTfdQyK362W+1GjaOz8kKdfxPsK7bz5K7l6l7plh+iYyx9GH2Yu0t2tyNJoZILu
	 +iCFvJpgeVUS4rSAe2hHraSyqa/wu8FaRmz7ljta7Y+JGS5Hh/AVDjnHMdI3iOe84oA9C
	 g8l8TXxTWswAc/o1JMLBkjtMdzuBOOtKetHpZy1QVQ5vSajZgTAFoZozwOu3vfl2I3UlD
	 Y13xpvFIcvj9qx+EQoQK0bxjcNMjs5pLo+GJz0oYGu4ZWn8SOMEuxu1adt8boo8iJoLAr
	 jKKPQCnUEmclfosJDdRnTXHkY2Vm1aBXM91cBNkVCmAbzJCEp2iORDZYXZNR6Yk+hDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QmFo/yDh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC4C606AB09;
	Mon, 21 Dec 2026 17:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QmFo/yDh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31ED1F000D9;
	Mon, 21 Dec 2026 17:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873507;
	bh=7VDxDY4yBgF0pHYY4kaeQ5otFCOWucDmAqADdtDnUag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QmFo/yDhves6tMzxU1D4LQnDUIuGmeuFiIB3drcF8mk6gnsibT0tgK33+5P0dNF/6
	 s2kedbhqEDpWGwvg2r0FoeA8EY19tRxmdia0tkMN9zItw7aBNszeydEfMJtsdQkxnX
	 nVMNdTA2/hNtbzfxt1x8uhJeuBwpy0m3VDSUGkWzmngkFDY5gBAffwbyDAr0KX9cmH
	 PhQu+R21j9ja2zlEH6GKdJ0+wud313eEEQhY1nzup4OJgBZ9YuTmAPzmCgg+2gwmW+
	 awxi2So+CSzUpVx/LR2IcCyk2SE8PY2KJHDMeeD4IKh+MLfPae6MlNI7GgzTuCL4GW
	 8DbTXUZ8K21Hw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bui Viet Dung <dungvn2345@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: cfg80211: Pin module for debugfs file operations
Date: Mon, 21 Dec 2026 11:51:22 -0500
Message-ID: <20261221171316.1184659-167-sashal@kernel.org>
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

[ Upstream commit ad0726b61b85b0e75834581dcf9d00031dc5ec42 ]

An open debugfs file retains its file_operations pointer in the
debugfs proxy state. However, the file_operations defined by the
DEBUGFS_READONLY_FILE and DEBUGFS_RADIO_READONLY_FILE macros, as well
as ht40allow_map_ops in net/wireless/debugfs.c, have no .owner set to
THIS_MODULE.

As a result, full_proxy_open_regular() calls fops_get() which succeeds
without taking a reference to the cfg80211 module. When CONFIG_CFG80211=m
and wireless debugfs is enabled, a userspace process can open any of these
debugfs files (e.g. /sys/kernel/debug/ieee80211/phy0/rts_threshold or
ht40allow_map) and keep the file descriptor open while the module is
unloaded (rmmod cfg80211).

When the userspace process subsequently closes the descriptor,
full_proxy_release() accesses the already unmapped file_operations
structure, triggering a kernel oops in full_proxy_release():

  BUG: unable to handle page fault for address: fffffbfff8056f03
  #PF: supervisor read access in kernel mode
  Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:full_proxy_release+0x8e/0x140
  Call Trace:
   <TASK>
   __fput+0x39f/0xa60
   fput_close_sync+0xff/0x200
   __x64_sys_close+0x8c/0xf0
   do_syscall_64+0x115/0x6a0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

The issue was discovered via manual code audit of
net/wireless/debugfs.c.

Set .owner = THIS_MODULE on all debugfs file_operations tables in
net/wireless/debugfs.c so that debugfs pins the module until all open
file descriptors have been closed.

Signed-off-by: Bui Viet Dung <dungvn2345@gmail.com>
Link: https://patch.msgid.link/20261008052936.555554-1-dungvn2345@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `ad0726b61b85b` to the checked-out Linux v7.3.6 tree.** Its
cfg80211 debugfs code matches the patch’s preimage exactly. The local
debugfs release path dereferences a cfg80211 operations table after the
module can be unloaded. Three initializers supply the missing module
reference. I verified clean application and compiled both versions: the
patched object has an owner reference in all six affected tables, and
the original has none. The kernel oops was reported by the author. I did
not run a post-fix runtime test.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **`wifi: cfg80211:` · `Pin`.** Keep the module resident while an
open debugfs file retains its operations table. |
| 1.2 | The commit has three trailers. `Signed-off-by: Bui Viet Dung
<dungvn2345@gmail.com>`, `Link:
https://patch.msgid.link/20261008052936.555554-1-dungvn2345@gmail.com`,
and `Signed-off-by: Johannes Berg <johannes.berg@intel.com>`. No
`Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`, or
stable `Cc:` appears in the commit. The submitted email differs as
recorded in Phase 4. |
| 1.3 | The author found the missing owner by manual audit and supplied
a kernel-mode page-fault trace in `full_proxy_release()` during final
close. The message identifies modular cfg80211 with wireless debugfs
enabled. It gives no affected release number. [Original submission](http
s://patch.msgid.link/20261008052936.555554-1-dungvn2345@gmail.com) |
| 1.4 | The subject describes the repair. The body explicitly identifies
the lifetime bug and its observed outcome. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `net/wireless/debugfs.c`, **+3/−0**. Three static
operations-table initializers change. No function body changes. |
| 2.2 | Hunk 1 sets the owner for the four per-PHY threshold and retry
tables. Hunk 2 sets it for the per-radio RTS threshold table. Hunk 3
sets it for `ht40allow_map_ops`. Each previously had an implicitly null
owner. [Local table definitions]( /home/sasha/linux-
cve/net/wireless/debugfs.c:26) |
| 2.3 | **Missing module reference, leading to use after unload.**
`fops_get()` calls `try_module_get(owner)`. A null owner succeeds
without incrementing a refcount. On final close, the proxy reads
`real_fops->release` even when the table has no release callback.
Reading the callback field itself requires the table to remain mapped.
[VFS reference helpers](/home/sasha/linux-cve/include/linux/fs.h:2353) ·
[Proxy release](/home/sasha/linux-cve/fs/debugfs/file.c:415) |
| 2.4 | The existing proxy pairs a successful open with `fops_put()` on
release and handles open errors. Supplying the owner completes that
pairing. The intended operational effect is that ordinary unload reports
the module is busy while an affected file holds a reference. [Proxy
open](/home/sasha/linux-cve/fs/debugfs/file.c:434) · [Unload reference
check](/home/sasha/linux-cve/kernel/module/main.c:772) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and release-tag ancestry place the per-PHY tables in
`1ac61302dcd18` and the HT40 table in `80a3511d70e8f`, both first
released in v2.6.31. The per-radio table arrived in `88de08348af8c`,
first released in v6.19. The full proxy’s close-time table access is
visible in `49d200deaa680`, first released in v4.7. All four commits are
ancestors of local `HEAD`. |
| 3.2 | The committed message has no `Fixes:` target. The **email**
names `1da177e4c3f4` (`Linux-2.6.12-rc2`). I checked that commit: it is
an ancestor, but it contains no `net/wireless/debugfs.c`. It cannot date
the introduction of these tables. |
| 3.3 | The latest local change to the file is the per-radio addition.
Earlier nearby changes include locked debugfs wrappers (`b590b9ae1efc3`)
and an HT40 reader return-type correction (`d776763f48084`). The
candidate changes only the table initializers and stands alone. |
| 3.4 | The path-limited author search found this candidate under
`net/wireless` and a sibling mac80211 owner fix, `507b014f7f744`.
`MAINTAINERS` lists Johannes Berg, the second signatory, as the cfg80211
maintainer. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:112) |
| 3.5 | No prerequisite backport was identified. Local `HEAD` already
has both macros, the HT40 table, the owner-aware proxy, and the module
get/put helpers. The exact patch passes `git apply --check`. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID. Its revision search found
one standalone v1, dated October 8, 2026. The exported thread contained
one message. It showed no reviewer objection, requested change, or
independent test result. [Matched thread](https://lore.kernel.org/all/20
261008052936.555554-1-dungvn2345@gmail.com/) |
| 4.2 | The author sent the patch to Johannes Berg and copied `linux-
wireless`, `linux-kernel`, `stable`, and himself. Berg’s sign-off is in
the commit. The thread contains no separate review reply. |
| 4.3 | The submission itself contains the oops. A focused archive
search for `ht40allow_map` and `full_proxy_release` found that same
report. The number of affected installations is unverified. |
| 4.4 | The author also submitted separate owner fixes for mac80211 and
mac80211_hwsim. They concern different modules. Neither supplies code
used by this patch. [mac80211 submission](https://patch.msgid.link/20261
008052412.541780-1-dungvn2345@gmail.com) · [hwsim submission](https://pa
tch.msgid.link/20261008122838.224835-1-dungvn2345@gmail.com) |
| 4.5 | The original email explicitly includes `Cc:
stable@vger.kernel.org` in its body. The stable-list searches found the
author’s submission and no exact-subject discussion reply. The technical
basis for inclusion is the verified lifetime defect. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The changed definitions are the `file_operations` initializers
in `DEBUGFS_READONLY_FILE`, `DEBUGFS_RADIO_READONLY_FILE`, and
`ht40allow_map_ops`. They produce six distinct tables. |
| 5.2 | `wiphy_register()` calls `cfg80211_debugfs_rdev_add()`, which
registers five files per PHY and one RTS file per configured radio.
Their full `struct file_operations` type selects
`debugfs_create_file_full()`, which installs the full proxy.
[Registration](/home/sasha/linux-cve/net/wireless/core.c:1245) · [File
creation](/home/sasha/linux-cve/net/wireless/debugfs.c:129) · [Proxy
selection](/home/sasha/linux-cve/fs/debugfs/inode.c:459) |
| 5.3 | `full_proxy_open_regular()` gets the real operations and calls
`simple_open()`. That callback sets private data and leaves the proxy
installed. On release, `fops_put()` drops the owner reference after the
last access to the table. [Simple open](/home/sasha/linux-
cve/fs/libfs.c:745) · [Proxy open and release](/home/sasha/linux-
cve/fs/debugfs/file.c:415) |
| 5.4 | The affected path is reachable from ordinary file operations. On
final close, `fput_close_sync()` reaches `__fput()`, which invokes the
proxy release callback. `wiphy_unregister()` removes the debugfs
directory, but the release callback still consults the retained table.
[Final close](/home/sasha/linux-cve/fs/file_table.c:615) · [VFS release
dispatch](/home/sasha/linux-cve/fs/file_table.c:512) · [PHY
teardown](/home/sasha/linux-cve/net/wireless/core.c:1375) |
| 5.5 | ath10k has comparable debugfs tables pairing `simple_open` with
`.owner = THIS_MODULE`. The candidate uses an established wireless-
driver pattern. [ath10k example](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath10k/debug.c:201) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138`. The
Makefile independently reports 7.3.6. The local file’s blob is
`f9e7fff1ef257`, the exact candidate preimage. [Kernel
version](/home/sasha/linux-cve/Makefile:2) |
| 6.2 | **Clean apply.** The full commit diff passed `git apply --check
--verbose`. Applying it to an isolated copy produced `63503dbd89385`,
the exact upstream postimage. No adjustment is needed. |
| 6.3 | The local source contains all three omissions, and the original
module-mode object has zero `__this_module` relocations. File history
and the current proxy code showed no equivalent local repair. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT** — cfg80211 is the wireless configuration
subsystem. This particular defect is confined to its optional debugfs
interface. [Kconfig](/home/sasha/linux-cve/net/wireless/Kconfig:169) ·
[Object selection](/home/sasha/linux-cve/net/wireless/Makefile:13) |
| 7.2 | The latest 20 local `net/wireless` history entries include
active regulatory, lifetime, and bounds fixes. The affected file has
seen comparatively little churn since its per-radio addition. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected builds have modular cfg80211, cfg80211 debugfs enabled,
and module unloading enabled. The checkout’s existing `.config` has
built-in cfg80211 and disables `CONFIG_CFG80211_DEBUGFS`. The source
tree supports the affected configuration, which I used for the isolated
object check. |
| 8.2 | The file must remain open across an otherwise permitted module
unload. A reader needs debugfs access, and ordinary unload requires
`CAP_SYS_MODULE` and no dependent modules. An unprivileged reader cannot
independently perform the unload. Trigger frequency is unverified.
[Debugfs default permissions](/home/sasha/linux-
cve/fs/debugfs/inode.c:33) · [Module removal checks](/home/sasha/linux-
cve/kernel/module/main.c:812) |
| 8.3 | **CRITICAL under the supplied oops criterion.** The documented
outcome is a kernel-mode page fault during close. The source confirms
the stale dereference. The report establishes an oops; it provides no
evidence of privilege escalation or data corruption. |
| 8.4 | **High benefit for affected builds, very low regression risk.**
The fix prevents a reported kernel fault through an existing reference-
counting contract. It adds three fields to initializers, introduces no
locking, and changes no read or seek implementation. In built-in code,
`THIS_MODULE` evaluates to null. [Definition of
`THIS_MODULE`](/home/sasha/linux-cve/include/linux/init.h:174) |

### Phase 9 — Synthesis

**9.1 Record:** Evidence for inclusion is the author’s fault trace, the
matching local release path, exact source applicability, and the
verified owner reference in every patched table. The limiting factors
are configuration-specific exposure and privileged unload. Post-fix
runtime behavior and incident frequency were not independently measured.

**9.2 Record:** The six requested criteria, checked against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:6).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The get/put pairing is
visible in source. Both objects compiled, and ELF inspection verified
the intended change in all six tables. Testing was at object level. |
| Fixes a real user-visible bug | **PASS** | The submission contains an
oops on final close, consistent with the local source. |
| Important issue | **PASS** | Kernel-mode page fault from use after
module unload. |
| Small and contained | **PASS** | One file, three insertions, zero
deletions. |
| No new features or APIs | **PASS** | Sets an existing owner field on
existing operations. |
| Applies to the local tree | **PASS** | Exact preimage, successful
application check, exact postimage. |

**9.3 Record:** No exception category is needed. This qualifies as an
ordinary crash fix.

**9.4 Record:** Include the upstream change unchanged in the checked-out
v7.3.6 tree.

### Verification

- **Phase 1.** Located the commit by subject in path-limited history and
  read its full message and trailers with `git log` and `git show`.
- **Phase 2.** Compared the Git blobs, numstat, three hunks, macro
  expansions, and existing proxy error handling.
- **Phase 3.** Ran line-limited blame, inspected the introducing
  commits, checked ancestry against adjacent release tags and `HEAD`,
  and searched bounded file, function, and author history. Checked the
  email’s proposed `Fixes:` target with `git ls-tree`.
- **Phase 4.** Ran `b4 dig` with the commit, `-a`, `-w`, and `-m`. Read
  the exported mbox and searched the wireless and stable archives.
  Direct web fetches failed, including HTTP 403 responses. The b4
  archive transport succeeded after its Python client was initialized
  with the installed version’s configuration.
- **Phase 5.** Semcode was unavailable. Traced registration, proxy
  selection, get/put, teardown, close, and sibling implementations with
  local source searches and direct reads.
- **Phase 6.** Verified `HEAD`, Makefile version, preimage, clean
  application, and postimage. The sandbox launcher initially failed
  because `/tmp` had exhausted its inodes. The checks completed using an
  isolated workspace directory, which was removed afterward. The
  reviewed source still matched `HEAD`.
- **Phase 7.** Read `MAINTAINERS`, Kconfig, Kbuild, and the latest 20
  path-limited subsystem history entries.
- **Phase 8.** Checked the local `.config`, unload capability and
  reference checks, and built-in `THIS_MODULE` definition. Compiled
  original and patched `debugfs.o` in isolated module mode. `readelf`
  showed zero owner relocations before the patch and six afterward, one
  at the owner field of each affected table.
- **Phase 9.** Compared those results with the local stable rules.
  **Unverified:** post-fix runtime testing, the number of affected
  users, and trigger frequency.

**YES**

 net/wireless/debugfs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/wireless/debugfs.c b/net/wireless/debugfs.c
index f9e7fff1ef257..63503dbd89385 100644
--- a/net/wireless/debugfs.c
+++ b/net/wireless/debugfs.c
@@ -24,6 +24,7 @@ static ssize_t name## _read(struct file *file, char __user *userbuf,	\
 }									\
 									\
 static const struct file_operations name## _ops = {			\
+	.owner = THIS_MODULE,						\
 	.read = name## _read,						\
 	.open = simple_open,						\
 	.llseek = generic_file_llseek,					\
@@ -42,6 +43,7 @@ static ssize_t name## _read(struct file *file, char __user *userbuf,	\
 }									\
 									\
 static const struct file_operations name## _ops = {			\
+	.owner = THIS_MODULE,						\
 	.read = name## _read,						\
 	.open = simple_open,						\
 	.llseek = generic_file_llseek,					\
@@ -113,6 +115,7 @@ static ssize_t ht40allow_map_read(struct file *file,
 }
 
 static const struct file_operations ht40allow_map_ops = {
+	.owner = THIS_MODULE,
 	.read = ht40allow_map_read,
 	.open = simple_open,
 	.llseek = default_llseek,
-- 
2.53.0

