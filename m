Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874157;
	b=QEHePvo65eGUaphQbcAfYii2lRJC+nV0u11GFAVit0ZiiYm7/UxXUpV+E4332j1gtd+d
	 YS7WMHPvUKdkewElQYfgeEN3x5Ze9MtGweMYCPwCK3oIpmrlrmfvWBqIC3CK3RrhAzEX/
	 1T3Vi8cfVVm9+pcGpvbjI3qh0bIvPMbglrHz280Unuxkqfi+jI6rtgHUYP9L7TihQz09d
	 xnTDxh6POpzQZ0DYuhAr39UAyjKXRixmyUGosN6x2tyw7QSyynucqti45g5su7EvN7kSe
	 K9XuWJFxCPBT8Du8LPJmlpVrrLeRAD/7nhVZeLp+Q2uhUduAhfpfLtHl62PF5T6rjMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874157;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3fZaD7noQMx+IY8pSOL4lINNQA4KDhAqfzUUbvfaAeA=;
	b=o0ZbNyaqrlpmjVcbNQKWsbIUzuCRPlVjS7kF7ngqRzzNDERb2oR0tt/eeh+9i8ajPUPg
	 ReJQPGAfUCrX6KQNWi16Alc32mMxEXGnT889CtXqluBv2plWaTmrp3A2za648gQ1L3d4a
	 Sd4TgzmskP6LUMfcBu4asGBctbRJwr87Yc4ZO89yFgepsoI6kiqwLxIgNhKtOeTH5doyt
	 8o6ELNPLTC7QXZDTuDKdA2QZOgVWa17RhVkhkVxDhhrX6Keo4ts7xUa7kfxKwY7NjhZQS
	 x8HSf8QYJWsqzmM6gzruZ8QjU9PhuKtwn46p7wrWagFZnmwG/D0dN4tM3UakqQEaKAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEnK9Xqy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 651B860ED487;
	Mon, 21 Dec 2026 17:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEnK9Xqy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 330181F008B4;
	Mon, 21 Dec 2026 17:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874157;
	bh=3fZaD7noQMx+IY8pSOL4lINNQA4KDhAqfzUUbvfaAeA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eEnK9XqyPjILknZIsnmxJOvTgGQ3b8wequqCSbyyMIR8HbY7yZQjRMlzPC0cq9Vsd
	 YvtNVtJ5h5hr8odrDjt/MFz/GC4UEgY+Ddw8bEvQ8PvoOrgaOKh2kkKrPQTE4XMzaI
	 ZBBcvSFxo517SsqsSyTtlsTXjlN+SUN4I8MAOjPc7E4m8AvWjNUptOlltdtrlvqv4z
	 NJDauRjIKKkY+BgjwBHnidAiYJyNrYBVAw8sTeWjGDnb56swW1VzbAr3/qW572WYc3
	 we587jXZ/bC/koV05zp87Yjps5d0neSIOWh1K46tb6VO3KLSkQ08ZJzh4MTcxEh1Wp
	 EZBCiewI8NviQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shengzhuo Wei <me@cherr.cc>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] um: mconsole: Fix out-of-bounds read in mconsole_log()
Date: Mon, 21 Dec 2026 11:57:04 -0500
Message-ID: <20261221171316.1184659-509-sashal@kernel.org>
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

From: Shengzhuo Wei <me@cherr.cc>

[ Upstream commit af20aad1ddcea3e74a1c779a84a57fc9e9cbdd08 ]

mconsole_parse() matches the 3-byte prefix "log", but mconsole_log()
skips strlen("log ") = 4 bytes, advancing ptr past the NUL terminator
when a client sends "log" without a trailing space.

The length then comes from req->len, the raw recvfrom() count, instead
of req->request.len, so printk() reads up to req->len - 4 bytes of
stale data from a previous request left in the static mc_request
buffer, leaking it to the kernel log.

Use req->cmd->command for the actual command length, add skip_spaces(),
use req->request.len, and guard against non-positive length.

Signed-off-by: Shengzhuo Wei <me@cherr.cc>
Link: https://patch.msgid.link/20260425-mconsole-oob-read-leak-v1-1-7d46e5892c5c@cherr.cc
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `af20aad1ddce` to the checked-out Linux v7.3.6 tree.** Its
UML management console can write bytes from an earlier request into the
guest kernel log. The upstream patch applies cleanly, the patched UML
object compiles, and seven focused handler tests passed. The fix needs
no prerequisite commit. [Local log handler](/home/sasha/linux-
cve/arch/um/drivers/mconsole_kern.c:115) · [Upstream commit](https://git
.kernel.org/linus/af20aad1ddcea3e74a1c779a84a57fc9e9cbdd08)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `um: mconsole`. Action `Fix`. The stated
intent is to prevent an out-of-bounds read in `mconsole_log()`. |
| 1.2 Tags | The committed message has three trailers, in order.
`Signed-off-by: Shengzhuo Wei <me@cherr.cc>`, `Link:
https://patch.msgid.link/20260425-mconsole-oob-read-
leak-v1-1-7d46e5892c5c@cherr.cc`, and `Signed-off-by: Johannes Berg
<johannes.berg@intel.com>`. The original email also carried a `Fixes:`
trailer, examined in Phase 3. |
| 1.3 Body | The parser accepts the three-character command `log`. The
old handler assumes a fourth character and uses the entire datagram
length to bound the print. On an argument-free request, it can start
beyond the current command’s terminator and print stale bytes. The
stated destination is the UML kernel log. The message gives no affected
release, crash trace, or observed incident count. |
| 1.4 Hidden fix | The subject explicitly identifies the memory-read
error, and the body identifies the user-visible consequence. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `arch/um/drivers/mconsole_kern.c`. One hunk
in `mconsole_log()`, with 5 insertions and 3 deletions. |
| 2.2 Code flow | On the normal request path, the handler now advances
by the registered command’s length, skips whitespace, and computes the
remaining length from `req->request.len`. It calls `printk()` only for a
positive remainder. Every request still receives the empty success
reply. |
| 2.3 Mechanism | This is a read beyond the **current payload**. The
interrupt handler reuses a static request object. The receiver
terminates the command at its declared length, but the old handler can
step past that terminator. Its print precision then includes bytes
counted by `recvfrom()` outside the command text. That suffices to
explain disclosure of prior request data. |
| 2.4 Quality and risk | The receiver already bounds the declared length
and inserts the terminator before dispatch. `skip_spaces()` stops there,
and the positive-length guard suppresses an empty log write. One
observable formatting change is that multiple leading separators are
stripped. The patch introduces no allocation, locking, or wire-format
change. |

[Request parser and terminator](/home/sasha/linux-
cve/arch/um/drivers/mconsole_user.c:81) · [Request
structures](/home/sasha/linux-cve/arch/um/drivers/mconsole.h:20) ·
[`skip_spaces()`](/home/sasha/linux-cve/lib/string_helpers.c:846)

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | Local blame places both faulty
calculations at `1da177e4c3f4`, the Linux 2.6.12-rc2 Git import. The
historical repository identifies the actual mainline introduction as
`1cded5514cb5`. The handler is absent in v2.6.9-rc1 and present in
v2.6.9-rc2. The first final release containing it was v2.6.9. |
| 3.2 `Fixes:` target | The submitted email names `1da177e4c3f4
("Linux-2.6.12-rc2")`. I confirmed it is an ancestor of local `HEAD` and
contains the faulty handler and matching parser. Later commit
`ae2587e41254` added `KERN_WARNING` to the print and retained both
calculations. |
| 3.3 File history | The preceding upstream change `5bde583d13ef` bounds
version-string formatting in the adjacent `mconsole_version()`. Local
history also includes `1a3a6a2a035b`, which fixes stop/go handling.
Neither supplies a dependency for this patch. |
| 3.4 Author | The path-limited author search through the candidate
found this as Shengzhuo Wei’s only `arch/um` commit in that history.
Local `MAINTAINERS` lists Johannes Berg, the committer and second
signatory, as a UML maintainer. |
| 3.5 Dependencies | The command descriptor, declared payload length,
and whitespace helper all exist in v7.3.6. The clean application and
object build verify that the patch stands alone. |

[Historical introduction](https://git.kernel.org/pub/scm/linux/kernel/gi
t/tglx/history.git/commit/?id=1cded5514cb55603df3e512ccf0ee1a998f6c8b1)
· [Original submission](https://lore.kernel.org/all/20260425-mconsole-
oob-read-leak-v1-1-7d46e5892c5c@cherr.cc/) · [UML
maintainers](/home/sasha/linux-cve/MAINTAINERS:28498)

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the April 25 submission
by patch ID. `b4 dig -a` found v1. A separate archive search found a
June 16 resend with the same patch ID. Each retrieved thread contained
only its submission. Neither thread recorded an objection, requested
change, independent test, or stable nomination. |
| 4.2 Recipients | `b4 dig -w` and the email headers identify all three
listed UML maintainers as recipients: Richard Weinberger, Anton Ivanov,
and Johannes Berg. The author copied `linux-um` and `linux-kernel`. Berg
signed the commit. No `Reviewed-by:` or `Tested-by:` trailer appears. |
| 4.3 Bug report | The commit’s link leads to the author’s patch. I
found no independent incident report, sanitizer report, or affected-user
count. An older report with a similar subject concerned delayed log
output due to newline handling. |
| 4.4 Series | Both submissions contain one patch. The resend carries
the same code as the committed version. |
| 4.5 Stable discussion | Public-inbox searches of `stable` for
`mconsole_log` and for `mconsole` with `stale data` returned no matches.
I found no stable-specific objection or nomination in those searches. |

[April submission](https://lore.kernel.org/all/20260425-mconsole-oob-
read-leak-v1-1-7d46e5892c5c@cherr.cc/) · [June
resend](https://lore.kernel.org/all/20260616-mconsole-oob-read-
leak-v1-1-528d711f63fb@cherr.cc/) · [Earlier newline
report](https://lore.kernel.org/all/401AC241.1080205@darkman.de/)

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `mconsole_log()` is the only modified
function. |
| 5.2 Callers | The command table registers `log` as `MCONSOLE_INTR`.
`mconsole_interrupt()` normally dispatches it directly. The command loop
in `mconsole_stop()` can also dispatch it while UML is stopped. |
| 5.3 Callees | The patched handler uses `strlen()`, `skip_spaces()`,
conditional `printk()`, and `mconsole_reply()`. The kernel string
formatter stops at NUL or at the supplied precision. |
| 5.4 Reachability | `mconsole_init()` creates a host Unix-domain
datagram socket and registers its read interrupt.
`mconsole_get_request()` receives and parses the command, then dispatch
reaches the log handler. This establishes reachability from a host-side
management client with socket access. |
| 5.5 Similar code | Nearby `mconsole_proc()`, `mconsole_config()`, and
`mconsole_sysrq()` already skip the command name and then whitespace.
The log handler was the occurrence using `req->len` for the print bound
in this file. |

[Command table](/home/sasha/linux-
cve/arch/um/drivers/mconsole_user.c:15) · [Interrupt
dispatch](/home/sasha/linux-cve/arch/um/drivers/mconsole_kern.c:78) ·
[Stopped-state dispatch](/home/sasha/linux-
cve/arch/um/drivers/mconsole_kern.c:225) · [Socket
initialization](/home/sasha/linux-
cve/arch/um/drivers/mconsole_kern.c:718) · [String
formatter](/home/sasha/linux-cve/lib/vsprintf.c:641)

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected checkout | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The Makefile independently reports 7.3.6. The checked-
out handler contains both the fixed four-byte skip and the raw receive-
length calculation. |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted the
upstream diff without adjustment. The patched local
`arch/um/drivers/mconsole_kern.o` compiled with `ARCH=um` and
`CONFIG_MCONSOLE=y`. |
| 6.3 Equivalent local fix | The local handler and parser still
implement the faulty path. Focused file-history and subject searches
found no equivalent correction. The reviewed source files match `HEAD`.
|

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by the supplied classification. This
is the architecture-specific UML management console. `CONFIG_MCONSOLE`
depends on `PROC_FS` and defaults on when available. |
| 7.2 Activity | The last 20 `arch/um` changes include scheduler-
behavior, host-build, and driver fixes. The subsystem is maintained,
while blame shows that these particular length calculations are
longstanding. |

[UML configuration](/home/sasha/linux-cve/arch/um/Kconfig:195) ·
[Management-console documentation](/home/sasha/linux-
cve/Documentation/virt/uml/user_mode_linux_howto_v2.rst:713)

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | UML instances with a working management console. The
exposed destination is that instance’s kernel log. |
| 8.2 Trigger and privilege | An argument-free log command reaches the
faulty path. Disclosure depends on residual request bytes. There is no
timing race. A non-root host user can operate UML and can reach this
interface when socket permissions allow. Deployment permissions and
trigger frequency are unverified. |
| 8.3 Severity | **CRITICAL under the supplied information-disclosure
rubric**, with exposure limited by management-socket access and
visibility of the UML log. The verified consequence is disclosure of
previous command data. The client receives an empty acknowledgment. |
| 8.4 Trade-off | **High benefit for affected instances, low regression
risk.** The patch removes a confidentiality failure with a single-
handler change. The main compatibility consideration is whitespace
handling, which the focused tests exercised. |

[Host socket creation](/home/sasha/linux-cve/arch/um/os-
Linux/file.c:542) · [Unix socket permission check](/home/sasha/linux-
cve/net/unix/af_unix.c:1225)

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on a reachable disclosure
in the local code, a self-contained upstream fix, clean application, a
successful UML object build, and passing handler tests. The
considerations against are limited to the scope of affected deployments
and the change in leading-whitespace treatment. A full booted-UML test,
production incidence, and independent third-party testing remain
unverified.

**9.2 Record:** I applied the six requested criteria against the
checkout’s [stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Parser and handler bounds agree.
The patched object built, and seven isolated handler tests passed. |
| Fixes a real user-affecting bug | PASS | The reachable local handler
can print data left by an earlier management request. |
| Important issue | PASS | Prior command contents can enter the UML
kernel log. |
| Small and contained | PASS | One function, one file, +5/−3. |
| No new feature or API | PASS | The existing command, request format,
and reply format are retained. |
| Applies to this tree | PASS | The exact upstream diff passed the
applicability check and compiled against v7.3.6. |

**9.3 Record:** No exception category is needed. The ordinary security-
fix criterion applies.

**9.4 Record:** Backport the upstream change as written to this
checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit with a path-limited subject search. `git show`
verified its author, committer, message, and three trailers. |
| 2 | Inspected the patch, `--numstat`, request structures, receive
path, `skip_spaces()`, and formatter. These established the +5/−3 scope
and the distinction between datagram length and payload length. |
| 3 | Ran line-limited blame, inspected the import and later formatting
change, and confirmed import ancestry. Compared historical tagged
sources around v2.6.9 and inspected the introducing diff. Checked file
history, author history, adjacent changes, and `MAINTAINERS`. An initial
historical-log endpoint denied access, so I verified the introduction
through kernel.org’s historical repository. |
| 4 | Ran `b4 dig` in default, `-a`, and `-w` modes. Read both thread
mailboxes and matched the resend’s patch ID to
`369bd243d666682d280b37e2814b35125a2f8f7a`. Direct browser and archive
GET searches failed. Public-inbox POST searches recovered both
submissions and returned no stable-list matches. |
| 5 | Semcode was unavailable. Scoped `git grep`, source reads, and the
UML documentation verified the command table, both dispatch paths,
socket registration, callees, and neighboring handlers. |
| 6 | Verified checkout identity with Git and the Makefile. Initial
sandbox startup failed because `/tmp` had exhausted its inodes. The
checks succeeded on retry. `git apply --check` passed. Kbuild initially
rejected the preconfigured source directory, then compiled the patched
object from an isolated source layout. |
| 7 | Inspected UML Kconfig, its driver Makefile, the maintainer entry,
and the last 20 path-limited subsystem commits. |
| 8 | Checked socket creation and write-permission enforcement. Seven
tests of the patched handler covered empty, whitespace-only, ordinary,
prefix-adjacent, and maximum-length inputs. They checked print
precision, text, and acknowledgment using stand-ins for `printk()` and
the reply function. |
| 9 | Compared the findings with the local stable rules and confirmed
the reviewed source files match `HEAD`. The recommendation relies on
source inspection, the object build, and isolated tests. No booted-guest
result or production incident count is claimed. |

**YES**

 arch/um/drivers/mconsole_kern.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/arch/um/drivers/mconsole_kern.c b/arch/um/drivers/mconsole_kern.c
index 18d0ec15557c9..f01b7d8a07bca 100644
--- a/arch/um/drivers/mconsole_kern.c
+++ b/arch/um/drivers/mconsole_kern.c
@@ -117,10 +117,12 @@ void mconsole_log(struct mc_request *req)
 	int len;
 	char *ptr = req->request.data;
 
-	ptr += strlen("log ");
+	ptr += strlen(req->cmd->command);
+	ptr = skip_spaces(ptr);
 
-	len = req->len - (ptr - req->request.data);
-	printk(KERN_WARNING "%.*s", len, ptr);
+	len = req->request.len - (ptr - req->request.data);
+	if (len > 0)
+		printk(KERN_WARNING "%.*s", len, ptr);
 	mconsole_reply(req, "", 0, 0);
 }
 
-- 
2.53.0

