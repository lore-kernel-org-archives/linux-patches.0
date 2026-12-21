Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875087;
	b=U1ePl7y0ylN9SnXUGX5UmJSsEDl8QMSxjxbPV5EdB4YYdOt+dPR1dU6a41n04U6izozk
	 5104sIZX2epU2/bVhi4OdCoLF9xAU4TRoWo/Zm3ghPKjEXGboHSFeSpk8UNenDETsdIGW
	 Rifh2pQObiO7TscUIYf1HbGg0/HBkEy6ZtJIJUVG8pMg0vhsp8Di6iD5k+LQLVYpAIb4u
	 oU2fHYEq6vBEBn6LYWU7ucFHwGDOV3LU0hJD6nBL0lV3KbHnu+W3lM+y6i+LvidEHyX7v
	 RSyX5CqIzIiHLsE7kA8H2KY4N0sBRvmNSacNqpIKdHtZqyi5tHh6h2qqgj7+5By/UbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0aAoxknRdKt9aawIYTLlTMdhIq6a8AXG8bWitC3aig4=;
	b=eYo0MMt7hqZpuxA08RTmutSvBM7mVEO1+goGvODW0TKf8bpoXNURRIl9x7mFsVD37jyF
	 K1YNNMhiu/20Vw7cwC56PzCuzIGv/8UCRrFAZIBy47eGUc8pQVOd6xDPuKjKUdRWhe7o+
	 r3Y8ATxygOUN6i72X3Z7ZnRYwPITj8FgpIpbSqqpLO8x89GXPUCqc/uX1W6XY2I4i72zV
	 XWyPjOm4BjzIKFeFqR1/QyhKhgTAEBiL9qq3zZDEZX4/5P6YMs7Yve2U7Vc0EJVsY8N3Z
	 HGitVr01fsXjPeXBcsAkl0C68JqH4LdoiI3bOiJdKyHZtf/TwsLoragQdfXuUP5Vo+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUvTxFe4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B030E6089000;
	Mon, 21 Dec 2026 17:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUvTxFe4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 566351F000D9;
	Mon, 21 Dec 2026 17:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875087;
	bh=0aAoxknRdKt9aawIYTLlTMdhIq6a8AXG8bWitC3aig4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FUvTxFe4zJimh7qm6Bq38IMDhNvhHL5YiK8NHhE5O2Wxex8d+EtzLw51iJKHM4rP6
	 T+aoB+oWi0LuQirBPyY+9hayDp1v/yfZcJQZvnxGDq1ZDWjmtDsjVKohJoohqnMJkp
	 9OLymv+0C1/5y9DeqTy1b0i2MjggUlNY9GDld4sop/Q7WwJ/2K30p4Q8ouOOWGzfpv
	 uR02MPZRj6QLGcOLG2rM0Cwj2iqOLEKSXvzCK6anCeNmKfsL93pNCw4ihen3uvbyD3
	 Tu4PbZMfz4IbbiFSD5KY+X7UMPRv1pXF0MXlmoAnlD6MBahAsXYYRMlCDgooB/c82R
	 l3xtEoiDiJj+A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	Cheng Yongkang <teel4res@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	viro@zeniv.linux.org.uk,
	bcrl@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-aio@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] aio: avoid request count overflow in ioctx_alloc()
Date: Mon, 21 Dec 2026 12:05:49 -0500
Message-ID: <20261221171316.1184659-1034-sashal@kernel.org>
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

From: Jan Kara <jack@suse.cz>

[ Upstream commit b44341e39d856e4cc6ad8ed94ebffd440f39846c ]

ioctx_alloc() saves the 32-bit nr_events in max_reqs, then doubles
nr_events before checking the ring-size bound.  For
nr_events=0x80000001, the doubled value wraps to 2, so the ring check
passes and aio_setup_ring() builds a one-page/127-slot ring.  The
original 0x80000001 is still stored in ctx->max_reqs and charged to the
global aio_nr quota.

If an administrator has raised fs.aio-max-nr to at least 0x80000001,
an unprivileged process can create that context and make later normal
io_setup() calls fail with -EAGAIN until the wrapped context is
destroyed.

Check for too large number of requests before multiplying.

Link: https://lore.kernel.org/all/20261022091748.3653127-1-teel4res@gmail.com
Reported-by: Cheng Yongkang <teel4res@gmail.com>
Signed-off-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261022112534.3513745-2-jack@suse.cz
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `b44341e39d856` to the checked-out **v7.3.6** tree. Its native
AIO allocator can charge a small ring as an enormous reservation against
the system-wide quota. On a system with an unusually high `fs.aio-max-
nr`, that can make ordinary `io_setup()` calls fail with `EAGAIN` until
the context is destroyed. The patch applies cleanly, preserves the
existing limit for valid requests, and passed a targeted arithmetic
test.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `aio`, action `avoid`. The stated intent is to
prevent request-count overflow in `ioctx_alloc()`. |
| 1.2 Tags | `Reported-by: Cheng Yongkang <teel4res@gmail.com>`.
`Signed-off-by: Jan Kara <jack@suse.cz>`. `Signed-off-by: Christian
Brauner (Amutable) <brauner@kernel.org>`. Two `Link:` trailers point to
the [original report](https://lore.kernel.org/all/20261022091748.3653127
-1-teel4res@gmail.com) and the [patch submission](https://patch.msgid.li
nk/20261022112534.3513745-2-jack@suse.cz). No `Fixes:`, `Tested-by:`,
`Reviewed-by:`, `Acked-by:`, or stable `Cc:` trailer appears. |
| 1.3 Body | The allocator saves the original request count for quota
accounting, then doubles a 32-bit copy for ring sizing. The
multiplication can wrap before validation. The body describes a
successful small allocation followed by quota exhaustion. It gives no
affected release or crash trace. |
| 1.4 Hidden fix | The subject and body explicitly describe an
arithmetic correctness fix and its user-visible consequence. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `fs/aio.c`, two insertions and three
deletions, all in `ioctx_alloc()`. |
| 2.2 Before and after | Previously the allocator applied the CPU-
dependent minimum, doubled the count, and checked the result. The patch
applies the minimum, checks against half the old bound, and only then
doubles the count. Oversized inputs return `-EINVAL` before allocation.
|
| 2.3 Mechanism | Unsigned integer wrap lets ring sizing and quota
accounting disagree. The later overflow check on `aio_nr +
ctx->max_reqs` protects the addition. It still permits a numerically
valid charge that fits the configured quota. [Local allocator and quota
check](/home/sasha/linux-cve/fs/aio.c:818) |
| 2.4 Quality and risk | A local `struct io_event` is 32 bytes. The
patched guard accepts an adjusted count of 4,194,304 and doubles it to
8,388,608, exactly the old ring-size ceiling. It rejects the next count.
The observable compatibility change is confined to oversized requests,
some of which previously reached a later `-EAGAIN` check. [Event
layout](/home/sasha/linux-cve/include/uapi/linux/aio_abi.h:60) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `e1bdd5f27a5b` introduced doubling before validation,
first present in v3.12. `2a8a98673c13` introduced charging the original
count, first present in v4.14. The reported quota mismatch requires both
changes. Both are ancestors of local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` target. Inspection of
`2a8a98673c13` confirms it deliberately separated the count used for
ring allocation from the count charged to `aio_nr`. |
| 3.3 File history | Recent local AIO fixes cover ring truncation, poll
recursion, and mapping behavior. The candidate is a standalone patch. |
| 3.4 Author | Jan Kara is a listed VFS reviewer and a recurring AIO
contributor. His earlier AIO commits include `70fe2f48152e` on freeze
protection and `7137c6bd4552` on the `io_destroy()`/`io_submit()` race.
[VFS maintainer entry](/home/sasha/linux-cve/MAINTAINERS:10061) |
| 3.5 Prerequisites | The candidate uses existing variables, types, and
error handling. Comparing the upstream parent with local `HEAD` found
differences elsewhere in `fs/aio.c`, outside `ioctx_alloc()`. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the patch by patch ID.
`-a` found one posted revision, v1. Christian Brauner confirmed applying
it to `vfs.fixes`. The patch thread contains no change request or stable
nomination. [Maintainer
reply](https://lore.kernel.org/all/20261030-zuhauf-anmut-
halme-8b5e37b28c93@brauner/) |
| 4.2 Review audience | `b4 dig -w` identified Christian Brauner,
`linux-fsdevel`, `linux-aio`, Jan Kara, and Cheng Yongkang. Benjamin
LaHaise, the listed AIO maintainer, responded separately to the bug
report. [AIO maintainer entry](/home/sasha/linux-cve/MAINTAINERS:746) |
| 4.3 Bug report and objection | One reporter described a QEMU run with
a 4 KiB ring, a header count of 127, a failed subsequent setup, and
quota returning to zero after destruction. LaHaise disputed both the
significance of the configuration and whether `aio_nr` was updated. The
reporter agreed the impact was configuration-dependent. On local v7.3.6,
the successful path explicitly increments `aio_nr` and then installs the
context, supporting the reporter on the disputed code path. [Report and
replies](https://lore.kernel.org/all/20261022091748.3653127-1-
teel4res@gmail.com/) · [Local charge and
installation](/home/sasha/linux-cve/fs/aio.c:865) |
| 4.4 Series | The maintainer identified the patch as `1/1`. Revision
and subject searches found no companion patch. [Maintainer
reply](https://lore.kernel.org/all/20261030-zuhauf-anmut-
halme-8b5e37b28c93@brauner/) |
| 4.5 Stable discussion | Stable-list searches by patch subject and bug
terms found no matching discussion. The maintainer’s objection above was
on the original report thread. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `ioctx_alloc(unsigned nr_events)` is the sole
modified function. |
| 5.2 Callers | Native and compat `io_setup()` both call it directly, in
process context during context creation. [Native
caller](/home/sasha/linux-cve/fs/aio.c:1463) · [Compat
caller](/home/sasha/linux-cve/fs/aio.c:1494) |
| 5.3 Callees and effects | After validation, the allocator allocates
the context and per-CPU state, calls `aio_setup_ring()`, charges the
original count under `aio_nr_lock`, and calls `ioctx_add_table()`.
Failed installation rolls back the charge. `kill_ioctx()` releases the
charge on destruction. [Allocation and rollback](/home/sasha/linux-
cve/fs/aio.c:830) · [Destruction](/home/sasha/linux-cve/fs/aio.c:938) |
| 5.4 Reachability | Both syscall entry points accept an unsigned count
and reach the allocator without a capability check. An administrator
must first raise the system quota for the reported availability failure.
[Syscall entry](/home/sasha/linux-cve/fs/aio.c:1446) · [Sysctl
definition](/home/sasha/linux-cve/fs/aio.c:235) |
| 5.5 Similar patterns | A search of `fs/aio.c` found one request-count
doubling and one corresponding ring-size guard. Both syscall paths share
the fix. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile agrees. The checkout contains the original
multiply-before-check implementation and the original-count quota
charge. [Local version](/home/sasha/linux-cve/Makefile:2) · [Affected
code](/home/sasha/linux-cve/fs/aio.c:807) |
| 6.2 Application | The upstream diff passed `git apply --check
--index`. I applied it to a temporary copy of local `fs/aio.c` and
compiled the patched translation unit with the checkout’s x86-64 headers
and configuration. No backport adjustment was required. |
| 6.3 Equivalent fixes | Path-limited history searches and direct
inspection found no equivalent guard in local `HEAD`. The earlier quota-
accounting fix is present and leaves the multiplication exposed. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** Native AIO provides a userspace I/O
interface. Its setup quota is shared system-wide across users of that
interface. [AIO quota documentation](/home/sasha/linux-
cve/Documentation/admin-guide/sysctl/fs.rst:31) |
| 7.2 Activity | The last 20 commits affecting `fs/` and `fs/aio.c` show
continuing maintenance. Blame dates the relevant arithmetic and
accounting to 2013 and 2017 respectively. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users creating native AIO contexts on `CONFIG_AIO`
systems with an unusually high administrator-set quota. The checkout’s
build configuration enables AIO, compat, and sysctl support. |
| 8.2 Conditions | The default quota of 65,536 blocks the reported
charge. With sufficient configured headroom, an unprivileged caller can
obtain a context whose charge leaves too little quota for another setup.
The failure follows from the arithmetic and available quota, without a
timing race. |
| 8.3 Severity | **MEDIUM overall.** New AIO contexts can be refused
system-wide while the quota is consumed. The reporter observed recovery
after destruction. The evidence establishes an availability and
accounting defect under a nondefault configuration. |
| 8.4 Trade-off | The benefit is concrete on affected hosts. Regression
risk is low because the change preserves the valid size boundary and
runs before allocation, locking, or quota updates. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Balance | **For:** a locally verified accounting defect, a
reported user-visible failure, clean application, and successful compile
and arithmetic checks. **Against:** the unusually high quota required
and the AIO maintainer’s objection about its practical importance.
**Unresolved:** deployment prevalence, the reporter’s exact kernel
object, and end-to-end behavior on a booted patched v7.3.6 kernel. |
| 9.2 Stable criteria | **1 PASS** — the patched arithmetic compiled and
matched a widened reference in targeted tests. **2 PASS** — the source
and report establish a real accounting failure. **3 PASS** — exhaustion
can deny new AIO contexts across the system. **4 PASS** — one function,
`+2/−3`. **5 PASS** — no new feature or API. **6 PASS** — the exact
patch applies cleanly. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:6) |
| 9.3 Exception | No exception is needed. This is a runtime correctness
fix. |
| 9.4 Decision basis | The configuration limits how often users
encounter the defect. Once that configuration is in use, the failure
follows directly from this tree’s code, and the fix restores the size
limit the allocator already intends to enforce. |

### Verification

- **Phase 1.** Located the candidate using a subject-and-path-limited
  history search. `git show --format=fuller` verified the author,
  committer, body, links, and trailers.
- **Phase 2.** `git show --patch --stat`, `--numstat`, and inspection of
  `struct io_event` verified the hunk, line counts, and size
  calculation.
- **Phase 3.** Line-limited `git blame`, `git show` on the introducing
  changes, and `git merge-base --is-ancestor` against adjacent release
  tags and `HEAD` verified the history. Path-limited file, function, and
  author logs and `MAINTAINERS` verified the contributor and
  prerequisite findings.
- **Phase 4.** Used `b4 dig -c`, `-a`, `-w`, `-m`, and `b4 mbox`. Read
  the two-message patch thread and five-message report thread. Direct
  web fetches failed, but `b4` retrieved both threads. After
  initializing the archive client, the stable queries returned its no-
  match response and a control query returned stable-list messages. The
  report’s exact kernel SHA was unavailable locally, so its runtime
  observations are attributed to the reporter.
- **Phase 5.** Semcode was unavailable. Scoped `git grep`, `rg`, and
  source reads verified both syscall callers, ring sizing, quota
  charging, table installation, rollback, destruction, and the single
  doubling site.
- **Phase 6.** Checked `git describe`, `HEAD`, the Makefile, index and
  worktree state, candidate ancestry, parent-to-local diff, path
  history, and clean patch application. Compiled the patched `fs/aio.c`
  after correcting the compile flags to use the checkout’s configured
  `-fms-extensions`.
- **Phase 7.** Checked AIO build selection, maintainer entries, quota
  documentation, and the last 20 path-limited filesystem and AIO
  commits.
- **Phase 8.** Checked the default quota, sysctl mode, admission
  condition, and release path against the report. A compiled test of the
  actual patched guard matched a 64-bit reference for counts zero
  through 4,194,305, 65,536 additional inputs, and unsigned extremes.
  The initial harness build used unexported supporting headers; it
  passed after using exported supporting headers with the checkout’s AIO
  ABI definition.
- **Phase 9.** Compared those results with the local stable rules and
  verified the candidate is in the inspected mainline history. Testing
  covered the patched translation unit and guard. A booted patched-
  kernel test and production prevalence remain unverified.

**YES**

 fs/aio.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/fs/aio.c b/fs/aio.c
index f15cfa7d8af08..85ad95ab3b812 100644
--- a/fs/aio.c
+++ b/fs/aio.c
@@ -816,13 +816,12 @@ static struct kioctx *ioctx_alloc(unsigned nr_events)
 	 * counters at a time, so make sure that isn't 0:
 	 */
 	nr_events = max(nr_events, num_possible_cpus() * 4);
-	nr_events *= 2;
-
 	/* Prevent overflows */
-	if (nr_events > (0x10000000U / sizeof(struct io_event))) {
+	if (nr_events > (0x8000000U / sizeof(struct io_event))) {
 		pr_debug("ENOMEM: nr_events too high\n");
 		return ERR_PTR(-EINVAL);
 	}
+	nr_events *= 2;
 
 	if (!nr_events || (unsigned long)max_reqs > aio_max_nr)
 		return ERR_PTR(-EAGAIN);
-- 
2.53.0

