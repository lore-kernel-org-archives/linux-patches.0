Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873678;
	b=07ptG+tLiLrKTmguYOxCVkjsoVzCTJHIoWc1xt9HwGfE5iUmlE/liPrTqU+y/qXRQhG8
	 TDwN8MSLO2pXWPWUPC9BKx5BZuK/Hy8+rWxEkrYA1PF8uwquMQOHpGWCPq/fhW3Li5MyZ
	 /n6TzA8GBEMVTmcC/HZ6NCj4rPsCYLRmX/zli95NQYta9vfmf/vF03HWAPqUmZ1ST+xGn
	 2O6qbGiw9ZZ8uoXoygX+ahn9rpQNu+eYfz61jj1AQIosts03NcG9/vFWBE8djKZHragmL
	 uS96ohuf1KB6qf9GMMOOJrhMJtXuKHVEq9XVUky7evDpoJBO5IW6bleloC9KpTRtBdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873678;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=S292Md848uGFy5ZLUTVhUL0WLCRJDzBWloM8b4G9Qkk=;
	b=illVmGfNxHfkj44Ivr2Ou5DqKJEWgbnfb3f4JHp7uOExD6UOoBgkPCVs9Bl7teMF+qtl
	 ZUz9eWJAwGdZbgEBVIBLDzOA7Rgeor5LZgPZIF1me5RUcUyk+1JNb0ZlvDKXMoB+myJOJ
	 2mQwrWTjyj7he9pqmonXcSh4UIZTvWFBOCSsq14tjuH0mC9NUcFnXhiMSRZcvn3Kx67NX
	 4ZMeWmU/m39uk0SWPbD2Ld80fh4ONPts+NGgKauG7dzp764b+WzNo7VFzoQAod+4Bg5xL
	 ETl/7rV2jVBKA+RSDnB9xs5ffasdCJEA5tUBsF9FXTXa+SxOgewl8G7Qv61n85uz6Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MhXQw3n/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF56607C89A;
	Mon, 21 Dec 2026 17:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhXQw3n/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68C8E1F00AEA;
	Mon, 21 Dec 2026 17:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873678;
	bh=S292Md848uGFy5ZLUTVhUL0WLCRJDzBWloM8b4G9Qkk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MhXQw3n/3vIL8qR+7S0Me0KbSoGH5J4a69LZJudccE5Leah/NolNoYFgkgUfFAS0w
	 umi2HgyG/OIaQ0UdlsGgyFw8JiFsmY52BPnUpIjOFJi/LltchwP3zyWZJnGEbihuUr
	 zPLjCTJrYDAvu+kyKvkl/tSKi7DTf9DRauq2Ud8OnbvLLC7qDU52/6NVPPjPJC0HPX
	 TM7fCefAKHHVEGab3QLn/FE29cUFTwZsdD7TJUeeZhDeSkuQIZ3FG2HzXWdJZNAEYO
	 sLyeyFMDe2K6KLQfuaUH+A1Ovfkzq3kRzIVO60BzXG8b78+pYZDJBoyw7XGQufemHK
	 apz1QkyH8tYGA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] um: mconsole: use bounded version string formatting
Date: Mon, 21 Dec 2026 11:52:56 -0500
Message-ID: <20261221171316.1184659-261-sashal@kernel.org>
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

From: Pengpeng Hou <pengpeng@iscas.ac.cn>

[ Upstream commit 5bde583d13efe2592803e3bffaf5462b05003c72 ]

mconsole_version() formats several UTS strings into a fixed 256-byte
local buffer with sprintf() and no length bound.

Use snprintf() so the version reply stays within the local buffer.

Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
Link: https://patch.msgid.link/20260408160001.1-um-mconsole-v2-pengpeng@iscas.ac.cn
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `5bde583d13ef` to the checked-out Linux v7.3.6 tree.**
Its UML management console still formats five UTS fields into a 256-byte
stack buffer with `sprintf()`. The ordinary `Linux` / `x86_64` case
fits, even with the other three fields at their maximum lengths. The
consequential detail is that this tree permits a build-time override of
`UTS_SYSNAME`. Individually valid, NUL-terminated fields can then
produce a reply longer than the buffer. The patch applies cleanly and
preserves every reply that already fits. [Local
formatter](/home/sasha/linux-cve/arch/um/drivers/mconsole_kern.c:105) ·
[UTS defaults](/home/sasha/linux-cve/include/linux/uts.h:8)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `um: mconsole`. Action verb `use`. The stated
intent is to bound formatting of the version reply. |
| 1.2 Tags | `Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>` ·
`Link: https://patch.msgid.link/20260408160001.1-um-
mconsole-v2-pengpeng@iscas.ac.cn` · `Signed-off-by: Johannes Berg
<johannes.berg@intel.com>`. These are the complete committed trailers. |
| 1.3 Body | The author identifies the fixed 256-byte destination and
the unbounded write. The message gives no observed crash, affected
release, reproducer, or sanitizer report. |
| 1.4 Hidden fix | The message describes the memory-safety issue
directly. The technical question left open by the message is whether
valid inputs can exceed the destination. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `arch/um/drivers/mconsole_kern.c`, one
function, `mconsole_version()`, one hunk, **3 insertions and 3
deletions**. |
| 2.2 Before and after | On the normal version-query path, `sprintf()`
writes the full result and its terminator. The replacement passes
`sizeof(version)` to `snprintf()`, which stores at most 255 payload
bytes and a terminator. The five fields, their order, the separators,
and the reply call are identical. |
| 2.3 Mechanism | This is a stack out-of-bounds write when the formatted
payload reaches 256 bytes. At exactly 256, the terminating NUL alone
falls outside the array. The bound covers that edge case. |
| 2.4 Quality and risk | The caller discards the formatting return
value. `mconsole_reply()` uses `strlen()` on the stored string, so a
truncated reply transmits only the bytes present. The observable trade-
off is loss of the tail of an oversized version reply. [Reply
implementation](/home/sasha/linux-
cve/arch/um/drivers/mconsole_user.c:167) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The 256-byte buffer and unbounded five-field `sprintf()`
are visible in `1da177e4c3f41`, the **v2.6.12-rc2 initial Git import**.
This establishes a lower bound on the code’s age. Blame attributes later
lines to `e9ff3990f08e9` and `ae2587e41254e`. |
| 3.2 `Fixes` history | The committed message has no `Fixes:` trailer.
Both mailed revisions named `e9ff3990f08e`, which is an ancestor of
local `HEAD`. Its diff switched from `system_utsname` to the namespace
accessor while retaining the existing buffer and `sprintf()`. The
overflow-prone construction therefore predates the mailed attribution. |
| 3.3 File history | Recent local changes include `69050f8d6d075` for
allocation and `1a3a6a2a035bb` for stop/go handling. The intervening
history and current source show no repair to the version formatter. |
| 3.4 Author | Pengpeng Hou also authored adjacent UML bounds fix
`2f897199494f8`, in `add_arg()`. The UML maintainer entry lists Johannes
Berg, who signed off and committed this patch. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:28498) |
| 3.5 Prerequisites | The adjacent fix touches
`arch/um/kernel/um_arch.c`. This candidate changes one existing
formatting call and applies independently to local `HEAD`. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the patch ID. The recovered thread
contains v1, Johannes Berg’s request to wrap the changelog, and v2. The
v2 changelog identifies wrapping as its revision. The committed diff
matches. The thread contains no technical objection, test result, or
stable nomination. [Original submission](https://patch.msgid.link/202603
29030946.32410-1-pengpeng@iscas.ac.cn) · [Reviewer reply](https://patch.
msgid.link/cedc3888ff787d821508f51f54ae7876ebc71bda.camel@sipsolutions.n
et) · [v2 submission](https://lkml.iu.edu/hypermail/linux/kernel/2604.1/
00359.html) |
| 4.2 Recipients | `b4 dig -w` identified all three listed UML
maintainers, Richard Weinberger, Anton Ivanov, and Johannes Berg, plus
the `linux-um` and `linux-kernel` lists. Berg’s reply is the review
feedback visible in the thread. |
| 4.3 Bug report | The commit link leads to the patch submission.
Neither revision includes a crash report, `Reported-by`, or affected-
user count. A separate incident remains unverified. |
| 4.4 Series | Both revisions are standalone patches. The author-and-
subject archive search returned the same two submissions and reviewer
reply. |
| 4.5 Stable discussion | Direct lore searches returned HTTP 403, and
b4’s stable-specific searches returned server errors. A fallback web
search surfaced no separate stable discussion. The wider stable-list
history remains unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `mconsole_version()` is the sole modified function. |
| 5.2 Callers | The command table registers `version` as
`MCONSOLE_PROC`. Normal dispatch invokes its handler from
`mc_work_proc()` after the socket interrupt queues work.
`mconsole_stop()` can also dispatch it directly from the stopped-console
loop. [Command table](/home/sasha/linux-
cve/arch/um/drivers/mconsole_user.c:22) · [Worker](/home/sasha/linux-
cve/arch/um/drivers/mconsole_kern.c:61) · [Stopped-console
loop](/home/sasha/linux-cve/arch/um/drivers/mconsole_kern.c:225) |
| 5.3 Callees | `utsname()` supplies the current UTS namespace’s fields.
The formatter builds the text, then `mconsole_reply()` measures it and
passes it to `mconsole_reply_len()` for transmission. |
| 5.4 Reachability | The documented host-side client can request
`version` over the UML instance’s Unix datagram socket. The request
selects the command. Its payload does not supply the five strings. [UML
management-console documentation](/home/sasha/linux-
cve/Documentation/virt/uml/user_mode_linux_howto_v2.rst:772) |
| 5.5 Similar code | `setup_hostinfo()` already formats the same five-
field layout using `snprintf(buf, len, ...)`. [Sibling
implementation](/home/sasha/linux-cve/arch/um/os-Linux/util.c:70) |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138e`. The Makefile independently reports 7.3.6. The local
file’s blob is `e2a9e8879f584`, exactly the candidate’s preimage. |
| 6.2 Backport difficulty | `git apply --check --verbose` succeeded on
the exact upstream diff. No context adjustment or prerequisite is
needed. |
| 6.3 Equivalent fix | The local function still calls `sprintf()`. The
path-limited history search found no equivalent version-reply fix. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in scope. This is the UML management-
console driver. `CONFIG_MCONSOLE` depends on `PROC_FS` and defaults on
when available. [Kconfig](/home/sasha/linux-cve/arch/um/Kconfig:195) |
| 7.2 Activity | The last 20 local `arch/um` commits include November
2026 fixes. The formatter itself has remained substantially the same
since the initial Git import. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | UML instances with the management console
enabled. The relevant subset has sufficiently long combined UTS values.
|
| 8.2 Conditions and access | With `Linux`, `x86_64`, and 64 bytes each
for nodename, release, and version, the result is **207 payload bytes**,
or 208 including NUL. A long hostname alone therefore does not establish
an overflow. The local header permits an overridden system name, and the
UTS initializer uses it. I verified that the header accepts a 64-byte
system name and that the resulting field lengths can exceed the reply
capacity. A host client needs access to the management socket. An
unprivileged guest-only trigger and deployment frequency remain
unverified. [UTS layout](/home/sasha/linux-
cve/include/uapi/linux/utsname.h:24) · [UTS
initializer](/home/sasha/linux-cve/init/version-timestamp.c:10) |
| 8.3 Severity | **HIGH** for the conditional stack overwrite. The
source establishes the out-of-bounds write. A particular crash outcome
or privilege escalation remains unverified. |
| 8.4 Benefit and risk | The fix prevents memory corruption in the
affected configurations. Regression risk is very low. In a focused test
of the patched function, replies through 255 bytes were preserved, and
longer replies were correctly truncated and terminated. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the verified size
mismatch, a reachable management command, a clean application, and a
bounded replacement whose edge behavior was tested. The limiting
evidence is the narrow configuration, the absence of a reported incident
in the recovered thread, and the absence of a booted UML integration
test. The decision does not depend on a crash or exploit claim.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The bound is the
destination’s actual size. A host-side test of the exact patched handler
verified the reply prefix and NUL termination at the boundary. |
| Fixes a real bug affecting users | **PASS** | The host-facing command
formats a combination of valid UTS field lengths that can exceed its
stack destination. |
| Important issue | **PASS** | A kernel-stack write past the destination
warrants correction despite the narrow conditions. |
| Small and contained | **PASS** | One function, one file, +3/−3 lines.
|
| No new feature or API | **PASS** | Existing command, fields, reply
format, and interface. |
| Applies to the local tree | **PASS** | Exact preimage and successful
`git apply --check`. |

**9.3 Record:** No exception category applies. This qualifies as a
memory-safety fix under the local [stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:7).

**9.4 Record:** The benefit of bounding a kernel-stack write outweighs
the limited cost of truncating an oversized diagnostic reply on v7.3.6.

### Verification

- **Phase 1.** Located the candidate with path-limited Git history. Read
  the full commit, authorship, and trailers with `git show`.
- **Phase 2.** Compared both supplied blobs, checked `--numstat`, and
  read local `sprintf()`, `snprintf()`, `vsnprintf()` termination, and
  the reply-length implementation. [Kernel formatter](/home/sasha/linux-
  cve/lib/vsprintf.c:2980)
- **Phase 3.** Ran line-limited blame, inspected the initial import and
  namespace conversion, checked ancestry with `merge-base --is-
  ancestor`, and examined path-limited file, function, and author
  histories. Compared the adjacent commit’s changed path and checked
  UML’s `MAINTAINERS` entry.
- **Phase 4.** Ran `b4 dig` by commit, revision, recipients, and
  mailbox. Its patch ID matched local `git patch-id --stable`. Read the
  recovered three-message thread and cross-checked v2 against the public
  LKML archive. Direct web fetches and broader archive searches
  encountered access or server errors. A b4 search initialization error
  was corrected before retrying.
- **Phase 5.** Semcode was unavailable. Traced the command table,
  request parser, IRQ registration, workqueue, stopped-console dispatch,
  namespace accessor, reply sender, and sibling formatter in source.
  Checked the documented client operation.
- **Phase 6.** Verified the root, HEAD, version tag, Makefile version,
  local blob, clean patch application, and target-file diff. The initial
  sandbox process could not start because `/tmp` had exhausted its
  inodes. The local checks succeeded after retry. The matching project-
  memory directory had no memory index.
- **Phase 7.** Read UML Kconfig and the driver Makefile. Compared recent
  `arch/um` history with the target file’s history and blame.
- **Phase 8.** Inspected UTS initialization, release and version length
  limits, hostname handling, sysctl permissions, and UML’s host-derived
  machine name. Compiled the exact **patched** function body against
  local UTS headers with host `snprintf()` and a reply stub. Input
  payloads of 26, 207, 255, 256, and 266 bytes produced stored lengths
  of 26, 207, 255, 255, and 255. All prefix and termination checks
  passed. This was a formatter test, not a UML boot test.
- **Phase 9.** Read the checkout’s stable rules and verified the
  candidate’s mainline ancestry. Production incidence, an unprivileged
  guest trigger, a specific crash outcome, and independent runtime
  testing remain unverified.

**YES**

 arch/um/drivers/mconsole_kern.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/um/drivers/mconsole_kern.c b/arch/um/drivers/mconsole_kern.c
index e2a9e8879f584..18d0ec15557c9 100644
--- a/arch/um/drivers/mconsole_kern.c
+++ b/arch/um/drivers/mconsole_kern.c
@@ -106,9 +106,9 @@ void mconsole_version(struct mc_request *req)
 {
 	char version[256];
 
-	sprintf(version, "%s %s %s %s %s", utsname()->sysname,
-		utsname()->nodename, utsname()->release, utsname()->version,
-		utsname()->machine);
+	snprintf(version, sizeof(version), "%s %s %s %s %s",
+		 utsname()->sysname, utsname()->nodename, utsname()->release,
+		 utsname()->version, utsname()->machine);
 	mconsole_reply(req, version, 0, 0);
 }
 
-- 
2.53.0

