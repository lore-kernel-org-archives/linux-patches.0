Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873548;
	b=vnyw+M+HZ4XwY5aPAj8oIWaz5ArMcCi2yTRbRA7OGU7mC5EcAdQGDk+DgepSPb8MrlKV
	 WvjZOckzLquQcV1clLfJVjlJoVi413EURc4e9ir83N8iehu4RIxca5OcbGe9ilDi4qBrH
	 uLmXjp/PmkNbaHXXcLp+rj0GCgyBHH16QYP+/dXDkUuIgiA9ZxpxumBu3ANLV+dqdK+NN
	 YHX5zNrL57uIlRwv8boqPfyofMPeQxQzvsFNFXGFngthBHWMIdbThYkI1tTDStu5JIRTD
	 8wtIJbshcUJu4/nrU/ia9x38Y38OolXqX0/isdWJ+d33aB2y4PqZcb9FWOvGJ3ovA9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=J+E1fUfZ4IF01qEIb3AhIIVJO0a2ZM5Sp3oDasofWkM=;
	b=GrigRv6LziPLIDV1yHNp2tzgv5GX1Q4iGTHpSCX5qDajG0EE+JGJwSZyJUwHLevI/VR3
	 U/LHkNYTTYGwpxOMT09xNa+R5wux2Q91BeTS5TilC6odBEU3nwv6IYNLimySeyZuL7wpN
	 o2H4jpfWiVQRoUELIdK+ZvEKx7AxQPPNcXtd1x9wgU2J9dbQGmsNBh3jdkhgG2SBaXAIT
	 HXWd2ndeqKXAmlLcR7kMCAkGSjspwXhZL4dvue+INcrZkiuY1ctAmr3t3aoyBfqqznG5U
	 YuW44Juv5PpXVHOSQatZ4L+0j6k93XDueVoA3qI5i5Vj3Q9+VJ7Kb6MY2OyTOAAU75w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hG+vSIYj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B1B606C89E;
	Mon, 21 Dec 2026 17:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hG+vSIYj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19D021F008B5;
	Mon, 21 Dec 2026 17:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873548;
	bh=J+E1fUfZ4IF01qEIb3AhIIVJO0a2ZM5Sp3oDasofWkM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hG+vSIYjE2/mpDpkrRaSlP5/4zdMgoefXDHLTFdg3oEU3Cb3zVtggANTsSUT9IhIT
	 EuyqU7tn7jX+2p5ek/liIAT2EvN5dfSSStSUh3XYHVhSELpTaeeC3vRa0V8i6auGAN
	 q4N5X41WsbZ7f0ZcIL3cxXvowGcOhEUj0OnmTboQ12d4yQsjL5pgkDeOCK5bqqCMWo
	 7HysHsnEOzgiOgLz+mFIqLxn+z+OTtqDkj6h7qgvpsa2LEedWWCcHjHne0pk/WfNqJ
	 p96Leh0arb+BIfn6p/qA9RwOHd1/dHqmMu3aCx4uNexdeMGiMChjJnPgs4rhAMeyE+
	 4b8435zsMKT4Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Martin George <martinus.gpy@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Martin George <marting@netapp.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	axboe@fb.com,
	sagi@grimberg.me,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] nvme-sysfs: serialize DH-HMAC-CHAP secret updates
Date: Mon, 21 Dec 2026 11:51:44 -0500
Message-ID: <20261221171316.1184659-189-sashal@kernel.org>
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

From: Martin George <martinus.gpy@gmail.com>

[ Upstream commit bdd56686afbc4e84eebff90ae7be7c1c62e21c49 ]

dhchap_secret_store() and dhchap_ctrl_secret_store() free/replace the
stored secret and swap ctrl->host_key / ctrl->ctrl_key, but hold
dhchap_auth_mutex only around the key assignment; the free/replace and
the show handlers run unlocked. Concurrent writes to the same attribute
can thus double-free the secret or the old key, and a concurrent show()
can read the secret as it is freed (use-after-free).

Hold dhchap_auth_mutex across the whole update, and in the show handlers.
Keep nvme_auth_stop() outside the mutex, since it waits for
dhchap_auth_work, which itself takes dhchap_auth_mutex.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261116100244.7824-1-marting@netapp.com?part=1
Signed-off-by: Martin George <marting@netapp.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The DH-HMAC-CHAP sysfs handlers in this 7.3.6 tree free and replace
secrets outside `dhchap_auth_mutex`. That is a real double-free and use-
after-free, and the fix is small enough to backport.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [nvme-sysfs] [serialize] [hold `dhchap_auth_mutex` across DH-
HMAC-CHAP secret updates and shows]. The verb is “serialize”; the
message describes a concurrency bug, not a feature.

**Step 1.2**
Record:
- Reported-by: Sashiko <sashiko-bot@kernel.org>
- Closes: https://sashiko.dev/#/patchset/20261116100244.7824-1-
  marting@netapp.com?part=1
- Signed-off-by: Martin George <marting@netapp.com>
- Reviewed-by: Christoph Hellwig <hch@lst.de>
- Signed-off-by: Keith Busch <kbusch@kernel.org>
- No Fixes: tag and no Cc: stable@vger.kernel.org (expected for this
  review)
- One reporter, an automated bot. The maintainer review is the stronger
  signal.

**Step 1.3**
Record: `dhchap_secret_store()` and `dhchap_ctrl_secret_store()` free
and replace the stored secret and swap `ctrl->host_key` /
`ctrl->ctrl_key`, but the mutex covers only the pointer assignment. Show
handlers read the secret with no lock. Concurrent stores can double-free
the secret or the old key. A concurrent show can read the secret while
it is freed. `nvme_auth_stop()` stays outside the mutex because it waits
for `dhchap_auth_work`, and that work takes the same mutex. No kernel
version range is named. No stack trace is included.

**Step 1.4**
Record: This is an explicit memory-safety fix, not a cleanup disguised
as one.

## Phase 2: Diff analysis

**Step 2.1**
Record: `drivers/nvme/host/sysfs.c`, +26/−8. Functions:
`dhchap_secret_show`, `dhchap_secret_store`, `dhchap_ctrl_secret_show`,
`dhchap_ctrl_secret_store`. Single-file, surgical. Both attributes are
`DEVICE_ATTR_ADMIN_RW` (mode 0600).

**Step 2.2**
Record:
- Show handlers: previously returned `sysfs_emit()` of
  `opts->dhchap_secret` or `opts->dhchap_ctrl_secret` with no lock.
  After the change they copy the string into the sysfs buffer while
  `dhchap_auth_mutex` is held, then unlock and return.
- Store handlers: previously called `nvme_auth_stop()`, then `strcmp`,
  `kfree_sensitive` of the old secret, pointer replace, and a snapshot
  of `host_key`/`ctrl_key` all unlocked. The mutex covered only
  `ctrl->host_key = key` / `ctrl->ctrl_key = key`. After the change,
  `nvme_auth_stop()` is still first, then the mutex covers compare,
  parse, free/replace, and the key snapshot/swap. The old key is freed
  after unlock. Every error and same-secret path unlocks before return.

**Step 2.3**
Record: Synchronization fix for a double-free and a use-after-free. Two
stores can both observe the same secret pointer and the same key
pointer, then both free them. A show can be inside `sysfs_emit()` on
that string while a store frees it. Moving the snapshot and the
free/replace under the same mutex the show path takes closes those
windows. `nvme_auth_transform_key()` copies key bytes into a new object,
and the auth work calls it only while holding `dhchap_auth_mutex`
(`nvme_auth_dhchap_setup_host_response` /
`nvme_auth_dhchap_setup_ctrl_response`). Freeing the old key after the
swap and unlock is consistent with that.

**Step 2.4**
Record: The fix is obvious from the handlers. Lock is not held across
`nvme_auth_stop()` (`cancel_work_sync` of work that takes this mutex),
so the change does not add that deadlock. `nvme_auth_parse_key()` can
sleep on `GFP_KERNEL`; a mutex allows that, and the parser does not take
`dhchap_auth_mutex`. No new API, no data-structure change. Residual risk
is low: the mutex is held a bit longer during key parse.

## Phase 3: Git history

**Step 3.1**
Record: On the v7.3.6 tag, the unlocked show and the narrow mutex are
attributed to `942e21c042e6f7` (“nvme: move sysfs code to a dedicated
sysfs.c file”, 2023-06-12). The secret store itself comes from
`f50fff73d620c` (“nvme: implement In-Band authentication”, 2022-08-02).
Both commits are ancestors of v7.3.6. The narrow lock has been in this
tree’s baseline since the sysfs move.

**Step 3.2**
Record: No Fixes: tag. Not applicable. The buggy pattern is the code at
v7.3.6, confirmed by reading that version of
`drivers/nvme/host/sysfs.c`.

**Step 3.3**
Record: Recent history on this file includes `3982d186cd1eb` (“nvme-
sysfs: use kfree_sensitive() for DH-HMAC-CHAP secrets”), which only
changes the free function. The locking fix does not depend on it for
correctness. No later commit touches these four handlers. Standalone,
not a “patch X/Y” series.

**Step 3.4**
Record: Martin George has several recent NVMe auth and fabrics fixes.
Christoph Hellwig and Keith Busch are listed maintainers of NVM EXPRESS
DRIVER in `MAINTAINERS`. Hannes Reinecke maintains NVM EXPRESS FABRICS
AUTHENTICATION. The patch was reviewed by Hellwig and committed by
Busch.

**Step 3.5**
Record: Needs `struct nvme_ctrl`’s `dhchap_auth_mutex`, the four sysfs
handlers, and `nvme_auth_stop()`. All of those exist at v7.3.6.
`nvme_auth_parse_key()` is already what the tag’s store path calls
(`0beeca72cf21c7`). The exact upstream diff context says
`kfree_sensitive()`; v7.3.6 still has `kfree()` on those lines. The
logic backports with a context adjustment if that earlier free change is
absent. No missing helper.

## Phase 4: Mailing list

**Step 4.1**
Record: `b4 dig` matched upstream
`bdd56686afbc4e84eebff90ae7be7c1c62e21c49` to
https://lore.kernel.org/all/20261118100347.14832-1-marting@netapp.com/.
Only v1. Christoph Hellwig replied “Looks good” and gave Reviewed-by:
https://lore.kernel.org/all/20261120172742.GA1055@lst.de/. No NAK, no
requested rewrite, no stable nomination in the replies.

**Step 4.2**
Record: To linux-nvme@lists.infradead.org. Cc: hch@lst.de,
kbusch@kernel.org, sagi@grimberg.me, hare@kernel.org. Those are the NVMe
and auth maintainers.

**Step 4.3**
Record: Reported by Sashiko and closed against a sashiko.dev patchset
URL. The lore copy did not include a crash log or a reproducer. The race
is visible in the v7.3.6 source, so the report is not the only evidence.

**Step 4.4**
Record: Single patch, not a multi-patch series. `b4 dig -a` shows only
v1.

**Step 4.5**
Record: The stable-list search URL returned 404. No stable discussion
was retrieved.

## Phase 5: Code semantics

**Step 5.1**
Record: `dhchap_secret_show`, `dhchap_secret_store`,
`dhchap_ctrl_secret_show`, `dhchap_ctrl_secret_store`.

**Step 5.2**
Record: These are device-attribute callbacks. `sysfs_kf_seq_show()`
calls `ops->show`, and `sysfs_kf_write()` calls `ops->store`. kernfs
locks `of->mutex` on that open file only, so two opens of the same
attribute run concurrently. Callers are root (mode 0600) reads and
writes of the controller `dhchap_secret` and `dhchap_ctrl_secret`
attributes. Process context, not IRQ.

**Step 5.3**
Record: Store calls `nvme_auth_stop()` (`cancel_work_sync` of
`dhchap_auth_work`), `nvme_auth_parse_key()`, `kfree_sensitive`/`kfree`,
`nvme_auth_free_key()`, and `queue_work` of `dhchap_auth_work`. The work
takes `dhchap_auth_mutex` around host and controller response setup.
Show calls `sysfs_emit()`.

**Step 5.4**
Record: Reachable from userspace sysfs on a live NVMe controller when
`CONFIG_NVME_HOST_AUTH` is set and a secret is already installed. Store
returns `-EINVAL` when the corresponding secret pointer is NULL, so this
path is secret rotation, not first-time provisioning. An admin reader
during a rotation is enough for the use-after-free. Two overlapping
writes are enough for the double-free.

**Step 5.5**
Record: The same hole is duplicated for the host secret and the
controller secret, and the patch fixes both. Target configfs has its own
secret handling and is not this host sysfs path.

## Phase 6: This tree

**Step 6.1**
Record: Checkout is `v7.3.6-9106-gd1461b6bd0c5b`. `Makefile` is `VERSION
= 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. At the v7.3.6 tag, both show
handlers emit the secret with no lock, and both store handlers free and
replace it before taking `dhchap_auth_mutex` only for the key pointer
write. The bug is in this tree. It dates from the 2022–2023 auth sysfs
code, which is contained in v7.3.6.

**Step 6.2**
Record: The handlers, mutex, and `nvme_auth_stop()` match what the patch
expects. Against the v7.3.6 tag the hunk context differs where that tag
still uses `kfree()` and the submitted diff uses `kfree_sensitive()`.
That is a trivial context fix. On the branch state that already contains
the `kfree_sensitive()` conversion, the diff matches.

**Step 6.3**
Record: No other commit in this tree’s history of
`drivers/nvme/host/sysfs.c` widens this mutex. The v7.3.6 tag does not
contain the fix (`git merge-base --is-ancestor` of the fix against
`v7.3.6` is false).

## Phase 7: Subsystem

**Step 7.1**
Record: NVMe host sysfs / in-band DH-HMAC-CHAP authentication.
Criticality: IMPORTANT for NVMe-oF hosts that use authentication,
peripheral for everyone else. Gated by `CONFIG_NVME_HOST_AUTH`.

**Step 7.2**
Record: `drivers/nvme/host/sysfs.c` is still changing (timeouts, diag
attributes, auth permissions). The buggy lock scope itself has been
stable since 2023.

## Phase 8: Impact and risk

**Step 8.1**
Record: Config-specific and driver-specific. NVMe controllers with host
authentication enabled. Attributes are mode 0600, so the actor is root.

**Step 8.2**
Record: Trigger is a concurrent read and write, or two writes, of
`dhchap_secret` or `dhchap_ctrl_secret` while a secret is already set.
Ordinary sysfs concurrency, not a single-instruction race. Not reachable
by an unprivileged user in this tree.

**Step 8.3**
Record: Double-free of the secret string or the old `nvme_dhchap_key`,
and use-after-free of the secret string in `sysfs_emit()`. Failure mode
is kernel memory corruption and a likely oops. Severity: HIGH.

**Step 8.4**
Record: Benefit is high for hosts that rotate or display these secrets:
it removes a memory-corruption crash in the auth control path. Risk is
low: one file, lock scope extended, deadlock with `cancel_work_sync`
left unchanged. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1**
For: real double-free and use-after-free; code is in v7.3.6; fix is
small and local; maintainer reviewed it as “Looks good”; Keith Busch
applied it; deadlock with the auth work is explicitly preserved; both
secret attributes are fixed together.

Against: root-only and `CONFIG_NVME_HOST_AUTH` only; trigger needs
overlapping sysfs operations on an existing secret; the bot report has
no public crash dump in the thread; exact patch context needs `kfree`
versus `kfree_sensitive` adjusted if applied to the plain v7.3.6 tag.

Unresolved: stable-list archive search returned 404, so prior stable
discussion was not confirmed. That does not change the code-level
finding.

**Step 9.2**
1. Obviously correct and tested? PASS. The lock movement matches the
   race, and an NVMe maintainer reviewed it. No separate Tested-by tag.
2. Fixes a real bug that affects users? PASS. Concurrent admin sysfs
   access corrupts memory on the v7.3.6 handlers.
3. Important issue? PASS. Double-free and use-after-free, severity HIGH.
4. Small and contained? PASS. +26/−8, one file, four functions.
5. No new features or APIs? PASS. Same attributes and same mutex.
6. Can apply to the local tree? PASS. Handlers and mutex exist at
   v7.3.6. Context adjustment only if `kfree_sensitive()` is not already
   in the file.

**Step 9.3**
Record: No device-ID, quirk, devicetree, build, or documentation
exception. It qualifies as a normal memory-safety bugfix.

**Step 9.4**
This should be backported to this 7.3.6 tree. The unlocked free/replace
is present here, the mutex it needs is already here, and the patch only
closes that race.

Verification:
- [Phase 1] Parsed the supplied message: Reported-by Sashiko, Closes
  sashiko.dev, Reviewed-by Christoph Hellwig, Signed-off-by Martin
  George and Keith Busch. No Fixes: tag and no Cc: stable.
- [Phase 2] Diff is `drivers/nvme/host/sysfs.c`, +26/−8. Show paths take
  `dhchap_auth_mutex` around `sysfs_emit`. Store paths take it around
  compare, parse, free/replace, and key swap, and still call
  `nvme_auth_stop()` before the lock.
- [Phase 2] Read current handlers at `drivers/nvme/host/sysfs.c` lines
  816–946 and `nvme_auth_stop()` at `drivers/nvme/host/auth.c` lines
  1075–1078. `nvme_auth_stop()` is
  `cancel_work_sync(&ctrl->dhchap_auth_work)`.
- [Phase 2] Auth work uses `ctrl->host_key` / `ctrl->ctrl_key` only
  inside `dhchap_auth_mutex` (`auth.c` 826–828 and 873–885).
  `nvme_auth_transform_key()` copies into a new key
  (`drivers/nvme/common/auth.c` 320–350). `nvme_auth_parse_key()` does
  not take this mutex (`auth.c` 488–510).
- [Phase 3] `git blame` on v7.3.6: unlocked show/store and the narrow
  mutex come from `942e21c042e6f7`. Original store added in
  `f50fff73d620c` (2022-08-02). Both are ancestors of `v7.3.6`.
- [Phase 3] `git show v7.3.6:drivers/nvme/host/sysfs.c`: show has no
  lock; store frees the secret and snapshots the key before `mutex_lock`
  / assignment / `mutex_unlock` / `nvme_auth_free_key`.
- [Phase 3] `git log --oneline -30 -- drivers/nvme/host/sysfs.c`:
  `3982d186cd1eb` is the `kfree_sensitive()` change only. No follow-up
  locking fix after this change on that file.
- [Phase 3] `MAINTAINERS` NVM EXPRESS DRIVER: Keith Busch, Jens Axboe,
  Christoph Hellwig, Sagi Grimberg. Fabrics auth: Hannes Reinecke.
- [Phase 4] `b4 dig -c bdd56686afbc4e84eebff90ae7be7c1c62e21c49` found h
  ttps://lore.kernel.org/all/20261118100347.14832-1-marting@netapp.com/.
  `b4 dig -a`: v1 only. `b4 dig -w`: linux-nvme plus hch, kbusch, sagi,
  hare.
- [Phase 4] Fetched Christoph’s reply: “Looks good” and Reviewed-by. No
  NAK.
- [Phase 4] Stable-list query URL returned 404. UNVERIFIED: whether
  stable@ discussed this patch.
- [Phase 5] `fs/sysfs/file.c`: `sysfs_kf_seq_show` calls `ops->show`,
  `sysfs_kf_write` calls `ops->store`. kernfs locks per-open-file
  `of->mutex` (`fs/kernfs/file.c`), so separate opens are concurrent.
- [Phase 5] `DEVICE_ATTR_ADMIN_RW` is mode 0600
  (`include/linux/device.h` lines 255–262). In v7.3.6 these attributes
  use that macro (`d13aa384a56ed`).
- [Phase 6] `git describe HEAD`: `v7.3.6-9106-gd1461b6bd0c5b`. Makefile
  `7.3.6`. `dhchap_auth_mutex` exists in
  `v7.3.6:drivers/nvme/host/nvme.h`. Fix commit is not an ancestor of
  tag `v7.3.6`.
- [Phase 8] Failure mode from the v7.3.6 store/show code: double-free
  and use-after-free on admin sysfs access. Severity HIGH.
- UNVERIFIED: no runtime reproducer was executed in this tree, and the
  sashiko report body was not fetched.

**YES**

 drivers/nvme/host/sysfs.c | 34 ++++++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index e26ef4d44de2e..b9a4b8f4b2d8a 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -817,10 +817,16 @@ static ssize_t dhchap_secret_show(struct device *dev,
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
 	struct nvmf_ctrl_options *opts = ctrl->opts;
+	int ret;
 
+	mutex_lock(&ctrl->dhchap_auth_mutex);
 	if (!opts->dhchap_secret)
-		return sysfs_emit(buf, "none\n");
-	return sysfs_emit(buf, "%s\n", opts->dhchap_secret);
+		ret = sysfs_emit(buf, "none\n");
+	else
+		ret = sysfs_emit(buf, "%s\n", opts->dhchap_secret);
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+
+	return ret;
 }
 
 static ssize_t dhchap_secret_store(struct device *dev,
@@ -842,24 +848,27 @@ static ssize_t dhchap_secret_store(struct device *dev,
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, count);
 	nvme_auth_stop(ctrl);
+	mutex_lock(&ctrl->dhchap_auth_mutex);
 	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
 		struct nvme_dhchap_key *key, *host_key;
 		int ret;
 
 		ret = nvme_auth_parse_key(dhchap_secret, &key);
 		if (ret) {
+			mutex_unlock(&ctrl->dhchap_auth_mutex);
 			kfree_sensitive(dhchap_secret);
 			return ret;
 		}
 		kfree_sensitive(opts->dhchap_secret);
 		opts->dhchap_secret = dhchap_secret;
 		host_key = ctrl->host_key;
-		mutex_lock(&ctrl->dhchap_auth_mutex);
 		ctrl->host_key = key;
 		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		nvme_auth_free_key(host_key);
-	} else
+	} else {
+		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		kfree_sensitive(dhchap_secret);
+	}
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
@@ -874,10 +883,16 @@ static ssize_t dhchap_ctrl_secret_show(struct device *dev,
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
 	struct nvmf_ctrl_options *opts = ctrl->opts;
+	int ret;
 
+	mutex_lock(&ctrl->dhchap_auth_mutex);
 	if (!opts->dhchap_ctrl_secret)
-		return sysfs_emit(buf, "none\n");
-	return sysfs_emit(buf, "%s\n", opts->dhchap_ctrl_secret);
+		ret = sysfs_emit(buf, "none\n");
+	else
+		ret = sysfs_emit(buf, "%s\n", opts->dhchap_ctrl_secret);
+	mutex_unlock(&ctrl->dhchap_auth_mutex);
+
+	return ret;
 }
 
 static ssize_t dhchap_ctrl_secret_store(struct device *dev,
@@ -899,24 +914,27 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, count);
 	nvme_auth_stop(ctrl);
+	mutex_lock(&ctrl->dhchap_auth_mutex);
 	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
 		struct nvme_dhchap_key *key, *ctrl_key;
 		int ret;
 
 		ret = nvme_auth_parse_key(dhchap_secret, &key);
 		if (ret) {
+			mutex_unlock(&ctrl->dhchap_auth_mutex);
 			kfree_sensitive(dhchap_secret);
 			return ret;
 		}
 		kfree_sensitive(opts->dhchap_ctrl_secret);
 		opts->dhchap_ctrl_secret = dhchap_secret;
 		ctrl_key = ctrl->ctrl_key;
-		mutex_lock(&ctrl->dhchap_auth_mutex);
 		ctrl->ctrl_key = key;
 		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		nvme_auth_free_key(ctrl_key);
-	} else
+	} else {
+		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		kfree_sensitive(dhchap_secret);
+	}
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
-- 
2.53.0

