Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874749;
	b=GWPt3gEmnrP8DhwjVfBnd/fEAXQ6WohgC4QQHmApY+sPDb7EuxGYSxFED+9yoJiwOg+4
	 PPQuxzePp3tCXO4DnfeA0vm2RomCGSaZmuw71SHolWImFk73hqmaUYS2M1hfaFpkNnVee
	 HdokkHl5weFa3kHZlLNWiYwZZTTzMw1/ehEgHhv1LqsFieiKyK7N+7JBkmmjPlc3yjFzH
	 wC9x4f7Uk6k7WaK8yzU0kazK01MgNQiF89aa/oEz8KfJ4nrvsRPWGEMpEnbG4isPeW5/f
	 1sqU3Y1SDQlDfMVaVlcN+htLSD99nUhv/BsYNmpyrM2yLw/oxx9VajaZREiKzxNxmJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=U4W2CNL4MQAE9/UgppEmbwX/REGsTlNzV/uJ36/oY8M=;
	b=nH1sKSB6YevltmHCivtZTSefFGlA6BEVd8INFJ//fr0fHaw0/OF2CpGAbUfa/0yYV27n
	 wUvnjNpy8BnlbCPZTWatpT6rbSogsKrpj0AaTEobMeOAvU81eeozBDdVP+Eapydb8kO8T
	 1xdcCIkC7o7uG8gN+2M9/EM4LuMLaqB4MxX7/gEjbTVWMK0Q3eKmWTZdHTucrtsDKz+C2
	 SxSlD8rdya7sic5WfVqmcIj5xxdfOuu+uRpLwngoBWlMJtZxTTvpdCeJTheNDepGaUYyO
	 cWVeXx72Jg2U4DjTt/+7w3uEnUZLVpYv7ZN62YYerX/ayAYOl7CIKP70fwjnFhPNUkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRuQWDzX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA356072053;
	Mon, 21 Dec 2026 17:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRuQWDzX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F60E1F00AEB;
	Mon, 21 Dec 2026 17:39:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874749;
	bh=U4W2CNL4MQAE9/UgppEmbwX/REGsTlNzV/uJ36/oY8M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CRuQWDzXb/mOSBh/2w6Pem20G2+cbXsmf5c0n/Fh6kyCu6vOwe2lqgaB+ZDcKWSLT
	 bHz2YUsGW8t2v43sxfzeKJVTWRt6CkesPJl39N0EZptl5o/BIFfkx66ZWhpM5l3A7I
	 gCXrS6MpCsCDoFhxl0Eok7Ibg752hEQkDwi6fuI2Fqk/dhEyykKJxpVuQNdnFXPLNp
	 IXl8E6R1BZNDOuAHtuDhKMJ24kGoyfz3Mcyq4H0UcI2Y8AgA3WcIc88BFeryAOFrjt
	 UWzbGpILKqIyktcTGdKMy5Ns38JH31Q4kxbcijpJlDg5E3S59rP90cddo61iDReTZm
	 gYt53EtidsN+A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Christian Loehle <christian.loehle@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	sudeep.holla@arm.com,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] mailbox: pcc: Serialize channel updates with shared memory teardown
Date: Mon, 21 Dec 2026 12:02:34 -0500
Message-ID: <20261221171316.1184659-839-sashal@kernel.org>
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

From: Christian Loehle <christian.loehle@arm.com>

[ Upstream commit c5064ac266508ce946b0a905bdf87652ac083f17 ]

mbox_free_channel() makes a PCC channel available before the subsequent
shared-memory unmap. Without serialization, a concurrent request can bind a
new client and replace the mapping, which the old release then unmaps.

Serialize PCC channel acquisition and release. Keep the channel unavailable
until the old shared-memory mapping has been removed.

Suggested-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Christian Loehle <christian.loehle@arm.com>
Signed-off-by: Jassi Brar <jassisinghbrar@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The commit should go to 7.3.y. It is patch 2/2 of a pair, and v7.3.6
already carries patch 1/2. Patch 1/2 is what opened the race this commit
closes.

## Phase 1: Commit message forensics

**1.1 Subject.** `mailbox: pcc:`; verb "Serialize". Record:
[mailbox/pcc] [serialize] [stop the old release from unmapping a new
client's shared-memory mapping]

**1.2 Tags.** Suggested-by Sudeep Holla (PCC co-maintainer); SoB
Christian Loehle (author); SoB Jassi Brar (mailbox maintainer). There is
no Fixes:, Reported-by:, Link: or Cc: stable trailer in the commit. On
the list, though, the series was sent with stable@vger.kernel.org on Cc,
and Sudeep gave a Reviewed-by that didn't make it into the commit.
Record: maintainer-suggested, maintainer-reviewed on list, stable Cc'd
on the submission.

**1.3 Body.** `mbox_free_channel()` clears `chan->cl`, so the channel
looks free before `pcc_mbox_free_channel()` unmaps shmem. A concurrent
`pcc_mbox_request_channel()` can then bind a new client and ioremap a
new `shmem`. The old release then does `iounmap(pcc_mbox_chan->shmem)`
and sets it to NULL. The new client is left with a NULL or unmapped
shmem pointer. Record: [race between PCC channel release and request]
[new client's shmem unmapped or NULLed, so later access oopses] [no
version given].

**1.4 Hidden fix?** It isn't hidden: it is a race fix (category 3), with
an unmapped-iomem or NULL dereference as the result.

## Phase 2: Diff analysis

**2.1** One file, `drivers/mailbox/pcc.c`, +5/-0: an include, `static
DEFINE_MUTEX(pcc_chan_mutex)`, and `guard(mutex)` in
`pcc_mbox_request_channel()` and `pcc_mbox_free_channel()`. Surgical,
single file.

**2.2**
- **Request, before:** a lockless `chan->cl` check, then ioremap into
  the shared `pcc_mchan->shmem`, then bind.
- **Request, after:** the same sequence runs under the mutex.
- **Free, before:** `mbox_free_channel()` (sets `cl = NULL`), then a
  lockless `iounmap(shmem)` and `shmem = NULL`.
- **Free, after:** the whole sequence holds the mutex, so the channel
  can't be re-acquired until the unmap is done.

**2.3** Synchronization fix. It also closes a second race that predates
patch 1/2. Two concurrent requesters can both see `cl == NULL` and both
ioremap into the same `shmem` field. The one that loses in
`mbox_bind_client()` (-EBUSY) then runs `err_unmap_shmem`, which unmaps
the winner's mapping.

**2.4** Obviously correct. Both functions already sleep:
`acpi_os_ioremap()` and `devm_request_irq()` in startup,
`devm_free_irq()` in shutdown. So a mutex adds no new context
restriction. The only lock nesting is `pcc_chan_mutex` → `con_mutex` (in
`mbox_bind_client()`), and nothing takes them in the other order.
Regression risk is very low.

## Phase 3: Git history

**3.1** Blame on the request/free functions in this tree: 86c22f8c9a3b,
0ffc8ef66122, 7f9e19f207be, 7b6da7fe7bba, fa362ffafa51 and 9f3bbbb72ad0.
The reordering comes from 8825d6836bfc5, the 7.3.y backport of
4ac21f3fac3e, which landed in v7.3.6.

**3.2** There's no Fixes: tag. In practice this follows up 4ac21f3fac3e
("Free the channel before unmapping the shared memory"). That commit
moved `mbox_free_channel()` ahead of the iounmap, which created the
window where the channel looks free but shmem isn't torn down yet. It is
in this tree as 8825d6836bfc5.

**3.3** Upstream, c5064ac266508 directly follows 4ac21f3fac3e
(consecutive, same date). It is not in HEAD. Nothing touches pcc.c after
it in an/linus-next.

**3.4** Christian Loehle (Arm) is a regular PM/PCC contributor. Sudeep
Holla, who suggested and reviewed the patch, maintains PCC.

**3.5** Prerequisites are 4ac21f3fac3e (present as 8825d6836bfc5) and
0ffc8ef66122 (signature check, present). `guard(mutex)` is available;
mailbox.c in this tree already uses it. The pcc.c blob at HEAD is
db30812c5051, the same blob as the upstream parent
`c5064ac266508~1:drivers/mailbox/pcc.c`. Record: standalone here, clean
apply.

## Phase 4: Mailing list

**4.1** `b4 dig -a` finds a single revision, "[PATCH 0/2] mailbox: pcc:
Fix shared-memory teardown race" (2026-09-03, msgid
20260903111328.805352-1-christian.loehle@arm.com). The cover letter
describes 1/2 (Breno's patch) and 2/2 (this one) as one fix for the
teardown race. There were no NAKs.

**4.2** Recipients were Jassi Brar, Sudeep Holla, Breno Leitao, linux-
acpi, LKML and stable@vger.kernel.org. Sudeep sent "Reviewed-by" on 2/2.

**4.3** On the cover letter Sudeep wrote: "Can you please pull these
couple of patches as fixes for v7.3". Jassi replied "Applied to
mailbox/for-next" on 2026-10-11. There's no syzbot or bugzilla report;
the crash Breno reported belongs to patch 1/2.

**4.4** The series is 2/2. Patch 1/2 is already in this tree, and this
commit completes it.

**4.5** stable was Cc'd on the series. I found no objection to stable
inclusion.

## Phase 5: Semantic analysis

**5.1** The modified functions are `pcc_mbox_request_channel()` and
`pcc_mbox_free_channel()`.

**5.2** Callers:
- ACPI PCC opregion (`drivers/acpi/acpi_pcc.c`)
- CPPC (`drivers/acpi/cppc_acpi.c`: `register_pcc_channel()` and
  `acpi_cppc_processor_exit()`)
- `hisi_uncore_freq`
- `xgene-hwmon`
- `i2c-xgene-slimpro`
- `kunpeng_hccs`

These run from probe, remove, processor exit or opregion setup, all in
process context.

**5.3** `mbox_free_channel()` calls `pcc_shutdown()` (`devm_free_irq`)
and then `mbox_clean_and_put_channel()`, which sets `chan->cl = NULL`
under `chan->lock`. That is the moment the channel becomes re-
acquirable.

**5.4** To trigger it, one client releases a subspace while another
requests the same subspace ID. That means driver probe/remove, CPU
hotplug (CPPC exit) or opregion setup. All of these are privileged; an
unprivileged user can't trigger it.

**5.5** The same request-versus-request race exists in the
`err_unmap_shmem` path, and the same mutex fixes it.

## Phase 6: Local tree

**6.1** The tree is v7.3.6 (Makefile 7.3.6). The vulnerable ordering is
present, from 8825d6836bfc5 (`git describe --contains` gives
v7.3.6~1051).

**6.2** It applies cleanly: `git apply --check` passes, and the blob
matches the upstream parent.

**6.3** No other fix for this race is in the tree.

## Phase 7: Subsystem

**7.1** ACPI PCC mailbox, used by CPPC cpufreq on arm64 servers (Ampere,
HiSilicon, Arm-based and others) and by the ACPI PCC opregion. Rating:
IMPORTANT, platform-specific.

**7.2** The subsystem is active: several PCC fixes went into 7.3.y
recently.

## Phase 8: Impact and risk

**8.1** Affected: ACPI systems that expose PCC subspaces, mostly arm64
servers.

**8.2** Trigger: release and request of the same subspace running at the
same time, for example unbind/rebind, probe-failure cleanup, or CPPC
teardown racing another client. The window is narrow and needs
privileges.

**8.3** Failure: the new client's shmem is NULL or unmapped, so its next
access oopses (the same crash class Breno reported). Severity HIGH.

**8.4** Benefit is moderate: it closes a window this tree gained in
7.3.6. Risk is very low: 5 lines, and the mutex is taken in paths that
already sleep. Benefit outweighs risk.

## Phase 9: Synthesis

**9.1 For:**
- It finishes a 2-patch fix whose first half (8825d6836bfc5) is already
  in v7.3.6. That half widened the release/request race.
- The PCC maintainer suggested and reviewed it and asked for both
  patches "as fixes for v7.3".
- stable was Cc'd on submission.
- It is tiny, applies cleanly, and has been in mainline since v7.4-rc1
  (rc1 through rc5 contain it) with no follow-up fixes.

**Against:** no reported crash for this particular race, and the window
is narrow.

**Unresolved:** none that changes the decision.

**9.2 Stable rules:**
1. Obviously correct and tested: PASS (in mainline since v7.4-rc1,
   maintainer-reviewed).
2. Fixes a real bug: PASS (a race that the 7.3.6 backport made
   reachable).
3. Important issue: PASS (oops from NULL or unmapped iomem).
4. Small and contained: PASS (+5 lines, one file).
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS (identical pre-image blob).

**9.3** No exception category applies.

**9.4** YES. v7.3.6 carries 1/2 without 2/2, and this commit closes the
race 1/2 left open.

## Verification
- [Phase 1] Read upstream c5064ac266508: the tags are Suggested-by
  Sudeep, SoB Loehle and SoB Brar, with no Fixes: or Cc: stable trailer.
- [Phase 2] Diff: +5 lines (include, `DEFINE_MUTEX`, two
  `guard(mutex)`), all in pcc.c.
- [Phase 3] `git log -- drivers/mailbox/pcc.c` on HEAD shows
  8825d6836bfc5 (backport of 4ac21f3fac3e). `git describe --contains`
  places it in v7.3.6.
- [Phase 3] `git merge-base --is-ancestor c5064ac266508 HEAD`: not in
  the tree. Upstream it immediately follows 4ac21f3fac3e.
- [Phase 3] The HEAD pcc.c blob and the upstream parent blob are both
  db30812c5051.
- [Phase 4] `b4 dig -a`: one revision, series 0/2 (msgid
  20260903111328.805352-1-christian.loehle@arm.com). The saved thread
  shows stable@vger.kernel.org on Cc, Sudeep's "Reviewed-by" on 2/2, his
  request "as fixes for v7.3", and Jassi's "Applied to mailbox/for-
  next".
- [Phase 5] `git grep`: six caller drivers, all calling from process
  context. `pcc_startup()` and `pcc_shutdown()` use `devm_request_irq()`
  and `devm_free_irq()`, so both paths already sleep.
- [Phase 5] `mbox_clean_and_put_channel()` clears `chan->cl` before
  PCC's iounmap, which is the window. `mbox_bind_client()` takes
  `con_mutex`, and that is the only lock nested inside the new mutex.
- [Phase 6] `git apply --check` of the upstream patch on v7.3.6
  succeeds.
- [Phase 6] c5064ac266508 is in v7.4-rc1 through rc5. `git log
  c5064ac266508..an/linus-next -- drivers/mailbox/pcc.c
  include/acpi/pcc.h` is empty, so there are no follow-up fixes.
- UNVERIFIED: no runtime reproduction of the race; how often it happens
  in the field is unknown.

**YES**

 drivers/mailbox/pcc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/mailbox/pcc.c b/drivers/mailbox/pcc.c
index db30812c50511..14dc4a187bfc6 100644
--- a/drivers/mailbox/pcc.c
+++ b/drivers/mailbox/pcc.c
@@ -53,6 +53,7 @@
 #include <linux/interrupt.h>
 #include <linux/list.h>
 #include <linux/log2.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/mailbox_controller.h>
 #include <linux/mailbox_client.h>
@@ -113,6 +114,7 @@ struct pcc_chan_info {
 #define to_pcc_chan_info(c) container_of(c, struct pcc_chan_info, chan)
 static struct pcc_chan_info *chan_info;
 static int pcc_chan_count;
+static DEFINE_MUTEX(pcc_chan_mutex);
 
 /*
  * PCC can be used with perf critical drivers such as CPPC
@@ -392,6 +394,8 @@ pcc_mbox_request_channel(struct mbox_client *cl, int subspace_id)
 	if (subspace_id < 0 || subspace_id >= pcc_chan_count)
 		return ERR_PTR(-ENOENT);
 
+	guard(mutex)(&pcc_chan_mutex);
+
 	pchan = chan_info + subspace_id;
 	chan = pchan->chan.mchan;
 	if (IS_ERR(chan) || chan->cl) {
@@ -434,6 +438,8 @@ void pcc_mbox_free_channel(struct pcc_mbox_chan *pchan)
 	struct pcc_chan_info *pchan_info;
 	struct pcc_mbox_chan *pcc_mbox_chan;
 
+	guard(mutex)(&pcc_chan_mutex);
+
 	if (!chan || !chan->cl)
 		return;
 	pchan_info = chan->con_priv;
-- 
2.53.0

