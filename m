Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874160;
	b=1H2Ps3qxb9o54tseEdZwDBHFM1InNYNIgrquzxz61L4Q3F7wThlWEoVisvVO3YBtVpms
	 HfjNTULOknuB+E6WWSYeabdjX0VkE08z8aO1+OZSerbU13wH0ZRfJaa0caimDugKQhB6O
	 cTuz6g1TIGjQcE8A1WhGlzDc6eOMyQ8dfl1uruLIZgZBdF2rkvM5TN1tpYqguGk6If2Mj
	 vH6TscAhzExaN92235O0YU0ZpZSNwjLhJTezywx0/L3QnqUtzGeSSvRC2sZhsRxUX+6EJ
	 4hiChzEPTu4+gOrkXpl1lQ8EQsYRLPjjKf27329wiU8F7Pg2Q8kOTKfoht/xd0IhPag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874160;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=pRExD+nciriggoeCyuHL5RRymFB3X/YBq4PsVE0K3YY=;
	b=lbN4POZ6MEtKD/DpQGCCvdci42PC9wsd04oGzq8YEiZXnTjvCRU2p7kd1urwlpDrkWxt
	 lb/+5mMUEL691uvLgst93RuiP68v7u3Y2Sj1sFtg/gmjjYxhfLLuuA6EHTPTGglWObLVM
	 ldqmbvYBfFXc8Zeu5Lylh0oTi8N4tGaFIssPBkm+FgAzFGwrpbxPsULdRFNvc34iDP+lA
	 Ha1x4XxdfBaH0nz0RqnYitxDBydyBC42zpUFJkQqP/OXn0ENRDzUYEloRJr0qU2JS21PL
	 eIxanLVFWp3hKKjCvtKkYXfbbJsAfuNI62zZgZP8AP3lUacMCcrIHuiI/PNpaUTS/3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oximvS2x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CF160EE545;
	Mon, 21 Dec 2026 17:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oximvS2x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 077581F000E4;
	Mon, 21 Dec 2026 17:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874160;
	bh=pRExD+nciriggoeCyuHL5RRymFB3X/YBq4PsVE0K3YY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oximvS2x3j/1DtQe7T0iGCuzQwph1BrxMq4N0Hya8rqsZ8+Qc1H2Ud0S29Poif/7v
	 WHS2haH0JSKFeFpQ0h/RwURWtBD7+dsuN9rhcLJCYVoXXOQmp2RXzjSnSUsSijqvZp
	 wkc9/a4yhYKV4gkv1xTz2jWFpFvUbvQ7KPNCxrz1Vc26JshWQsAY5J37VO8yjdAZBN
	 KEU1BCfi8rL1SUqxzmt0bzTyP6kWb8krWlF1ICQ8jtOy8eOR3n8U5ZToCdtjpLtjdl
	 CEIuRk+3lpRqJnjeZ/aZfgRFSXiRqfEtrXKGhMwyM/LmG+2FUmQsfdZYTKVfZavyJ3
	 4VV0f45ZyvU/Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: ZhaoJinming <zhaojinming@uniontech.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] Bluetooth: virtio_bt: Fix use-after-free and memory leak in probe error paths
Date: Mon, 21 Dec 2026 11:57:06 -0500
Message-ID: <20261221171316.1184659-511-sashal@kernel.org>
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

From: ZhaoJinming <zhaojinming@uniontech.com>

[ Upstream commit 9fb154391dcf2ddc869273091cd13a52104a7855 ]

When virtbt_open_vdev() fails in virtbt_probe(), hci_free_dev(hdev) is
called without first calling hci_unregister_dev(hdev). Since
hci_register_dev() already succeeded, the HCI device remains registered
while its memory is freed, leading to a use-after-free when accessed
via sysfs or HCI sockets.

Additionally, the probe function leaks the virtio_bluetooth structure
(vbt) in several error paths:
  - When virtio_find_vqs() fails, vbt is not freed.
  - When hci_alloc_dev() or hci_register_dev() fails, vbt is not freed.
  - When virtbt_open_vdev() fails, vbt is not freed.

Furthermore, when virtbt_open_vdev() fails after virtio_device_ready()
has been called, the device is left live (DRIVER_OK set) while its
virtqueues are torn down, and any scheduled work is not flushed,
potentially allowing a use-after-free from device-initiated callbacks.

Fix all of these by restructuring the error labels to properly unwind
in reverse order of the allocation/registration sequence. The new
labels err_del_vqs and err_free_vbt ensure that del_vqs and kfree(vbt)
are called as appropriate for each failure point. For the
virtbt_open_vdev() failure path, call virtio_reset_device() and
virtbt_close_vdev() before unregistering the HCI device, matching the
cleanup pattern in virtbt_remove().

Signed-off-by: ZhaoJinming <zhaojinming@uniontech.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.6 (YES). It fixes a use-after-free
and several leaks in `virtbt_probe()` error paths. The fix is small,
applies cleanly here, and only changes code that runs when probe fails.

## Phase 1: Commit message forensics
- **1.1** Record: [Bluetooth: virtio_bt] [Fix] [use-after-free and
  memory leak in the probe error paths]
- **1.2** Record: tags are the author's SoB (ZhaoJinming, uniontech) and
  the maintainer's SoB (Luiz Augusto von Dentz). There is no Fixes:,
  Reported-by:, Tested-by:, Reviewed-by:, Link: or Cc: stable.
- **1.3** Record: the message describes three bugs:
  1. When `virtbt_open_vdev()` fails, `hci_free_dev()` runs on an hdev
     that is still registered, so later sysfs or HCI socket access hits
     freed memory.
  2. `vbt` leaks on every probe failure after its allocation.
  3. When `virtbt_open_vdev()` fails, the device is left in DRIVER_OK
     with its vqs deleted, and the rx work is never flushed.
- **1.4** Record: this is an explicit fix, not a hidden one.

## Phase 2: Diff analysis
- **2.1** Record: one file, `drivers/bluetooth/virtio_bt.c`, +13/−8.
  Only `virtbt_probe()` changes. Surgical, single function.
- **2.2** Record, per hunk:
  - `virtio_find_vqs` failure: was `return err` (leaks vbt), now `goto
    err_free_vbt`.
  - `hci_alloc_dev` failure: was `goto failed` (del_vqs only), now `goto
    err_del_vqs`, which also frees vbt.
  - `hci_register_dev` failure: was `hci_free_dev` + `goto failed`, now
    `hci_free_dev` + `goto err_del_vqs`.
  - `virtbt_open_vdev` failure: was `hci_free_dev` with no unregister.
    Now it runs `hci_unregister_dev`, `virtio_reset_device`,
    `virtbt_close_vdev`, `hci_free_dev`, then `goto err_del_vqs`.
- **2.3** Record: two bug classes. The open-failure path is a missing-
  unregister UAF. The rest are leaks on error paths.
  `hci_register_dev()` adds hdev to `hci_dev_list` and sysfs and queues
  `hdev->power_on` (`net/bluetooth/hci_core.c:2650`). Freeing it without
  `hci_unregister_dev()` leaves a dangling list entry and a pending work
  item.
- **2.4** Record: the fix is obviously correct. The new open-failure
  sequence matches `virtbt_remove()` line for line. The success path is
  unchanged, so regression risk is very low. One nit: the message says
  reset/close happen "before unregistering", but the code (correctly)
  unregisters first, same as `virtbt_remove()`.

## Phase 3: Git history
- **3.1** Record: blame shows the vbt leaks and the `hci_register_dev`
  path come from afd2daa26c7a (driver added, v5.13). The `open_failed`
  path, which skips unregister, comes from dc65b4b0f90a ("Bluetooth:
  virtio_bt: fix device removal", merged for v6.2). Both are in this
  tree.
- **3.2** Record: no Fixes: tag. The effective origins are afd2daa26c7a
  and dc65b4b0f90a, both present here.
- **3.3** Record: recent file history in this tree has rx hardening
  fixes (21bd244b6de5, daf23014e5d9, 502adc06ba76), already in 7.3.6.
  Unrelated to probe. The fix is standalone (b4 shows v1, single patch).
- **3.4** Record: the author is not the subsystem maintainer. The BT
  maintainer applied it.
- **3.5** Record: no dependencies. It uses only `virtio_reset_device()`
  and `virtbt_close_vdev()`, which `virtbt_remove()` already uses in
  this file.

## Phase 4: Mailing list
- **4.1** Record: `b4 dig` found one revision, v1 (20260811-virtio-bt-
  fix-probe-errors-v1-1-2f1acfde8336@uniontech.com). The applied version
  is the only one. The thread has 3 messages: the patch, the bluez CI
  bot (all checks PASS: checkpatch, builds, sparse, TestRunnerSetup),
  and the patchwork "applied to bluetooth-next" notice (444612a87229).
- **4.2** Record: sent to Marcel Holtmann and Luiz von Dentz, Cc linux-
  bluetooth and LKML. No human review replies, no NAKs.
- **4.3** Record: no bug report. Found by code inspection.
- **4.4** Record: standalone single patch.
- **4.5** Record: a `lei` search returned nothing usable, and my local
  review notes have no record of this commit.

## Phase 5: Semantic analysis
- **5.1** Record: only `virtbt_probe()` is modified.
- **5.2** Record: `virtbt_probe()` is the `.probe` of `virtbt_driver`
  (`module_virtio_driver`). It runs when a virtio-bt device binds in a
  guest.
- **5.3** Record: `virtbt_open_vdev()` fails only if
  `alloc_skb(GFP_KERNEL)` or `virtqueue_add_inbuf()` fails.
  `virtbt_close_vdev()` does `cancel_work_sync(&vbt->rx)` and drains
  unused buffers. `hci_unregister_dev()` runs
  `disable_work_sync(&hdev->power_on)`, plus the rx/cmd/tx work, and
  removes hdev from `hci_dev_list`.
- **5.4** Record: reached at device probe, which only fails under memory
  pressure or with a broken or misbehaving virtio device. Once the open
  path fails, the freed-but-registered hdev is reachable by userspace
  through HCI sockets and sysfs, and by the queued `power_on` work.
- **5.5** Record: no other instance; this is the only probe in this
  driver.

## Phase 6: Local tree
- **6.1** Record: the tree is v7.3.6. The buggy code is present exactly
  as in the pre-fix upstream. The upstream commit (9fb154391dcf) is not
  an ancestor of HEAD.
- **6.2** Record: `git apply --check` of the upstream patch succeeds
  cleanly.
- **6.3** Record: no other fix for these paths is in this tree. Mainline
  and linux-next have no follow-up that references 9fb154391dcf.

## Phase 7: Subsystem
- **7.1** Record: Bluetooth transport driver for virtio guests,
  PERIPHERAL (VMs exposing virtio-bt).
- **7.2** Record: the file gets occasional fixes, recently a hardening
  series.

## Phase 8: Impact and risk
- **8.1** Record: affects guests with `CONFIG_BT_VIRTIO` and a virtio-bt
  device.
- **8.2** Record: triggered by probe failures: allocation failure,
  `find_vqs` failure, `hci_register_dev` failure, or `add_inbuf` failure
  (a hostile or broken device in untrusted-host setups). Rare. Users
  can't trigger the failure themselves, but once it happens they can
  reach the freed hdev.
- **8.3** Record: UAF of a registered hci_dev, which means a crash or
  memory corruption: HIGH. The vbt leaks are LOW.
- **8.4** Record: benefit is moderate (a real UAF on a rare path). Risk
  is very low (13/8 lines, error paths only, copies the existing remove
  sequence). The ratio favours backporting.

## Phase 9: Synthesis
- **9.1** For: a real UAF (registered hdev freed, `power_on` work still
  queued) and real leaks; tiny; clean apply; same teardown as
  `virtbt_remove()`; maintainer applied it; CI passed. Against: rare
  trigger; no Tested-by or human review. Unresolved: the patched file
  was not compiled locally.
- **9.2**
  1. Obviously correct and tested: PASS (matches the remove path;
     upstream CI build passed).
  2. Fixes a real bug: PASS (code-verified missing `hci_unregister_dev`
     and missing `kfree(vbt)`).
  3. Important issue: PASS (UAF), though only on rare paths.
  4. Small and contained: PASS (+13/−8, one function).
  5. No new features or APIs: PASS.
  6. Applies to the local tree: PASS (clean).
- **9.3** Record: no exception category; this is a normal bug fix.
- **9.4** Decision: YES.

## Verification
- [Phase 1] Read the upstream commit
  9fb154391dcf2ddc869273091cd13a52104a7855 message: only SoBs, no other
  tags.
- [Phase 2] Read the local `virtbt_probe()`: confirmed `open_failed`
  calls `hci_free_dev` without `hci_unregister_dev`, and `vbt` is never
  freed on any error path.
- [Phase 3] `git blame`: error paths come from afd2daa26c7a (v5.13) and
  dc65b4b0f90a (merged for v6.2). Both are in v7.3.6.
- [Phase 3] `git describe --contains 9fb154391dcf` gives next-20261015,
  and `merge-base --is-ancestor` confirms it is NOT in HEAD.
- [Phase 3] Mainline and linux-next show no commits referencing
  9fb154391dcf (no follow-up fixes).
- [Phase 4] `b4 dig -a`: single v1 revision. `b4 dig -m`: 3-message
  thread (patch, CI all PASS, applied notice). No reviewer comments.
- [Phase 5] `hci_unregister_dev` (hci_core.c:2666) disables `power_on`
  and the other work items. `hci_register_dev` queues `power_on`
  (hci_core.c:2650).
- [Phase 5] `virtbt_open_vdev` fails only on `alloc_skb` or
  `virtqueue_add_inbuf` failure (virtio_bt.c:30-64).
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` of the
  upstream patch: clean.
- [Phase 4] `lei` lore search returned nothing usable; local review
  notes have no record of this commit.
- UNVERIFIED: no local compile of the patched file. It applies cleanly
  and only uses identifiers already used in this file.
- UNVERIFIED: no runtime reproduction of the UAF; the analysis rests on
  reading the code.

**YES**

 drivers/bluetooth/virtio_bt.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/bluetooth/virtio_bt.c b/drivers/bluetooth/virtio_bt.c
index c67f329b67529..638140406b06e 100644
--- a/drivers/bluetooth/virtio_bt.c
+++ b/drivers/bluetooth/virtio_bt.c
@@ -315,12 +315,12 @@ static int virtbt_probe(struct virtio_device *vdev)
 
 	err = virtio_find_vqs(vdev, VIRTBT_NUM_VQS, vbt->vqs, vqs_info, NULL);
 	if (err)
-		return err;
+		goto err_free_vbt;
 
 	hdev = hci_alloc_dev();
 	if (!hdev) {
 		err = -ENOMEM;
-		goto failed;
+		goto err_del_vqs;
 	}
 
 	vbt->hdev = hdev;
@@ -390,20 +390,25 @@ static int virtbt_probe(struct virtio_device *vdev)
 	if (hci_register_dev(hdev) < 0) {
 		hci_free_dev(hdev);
 		err = -EBUSY;
-		goto failed;
+		goto err_del_vqs;
 	}
 
 	virtio_device_ready(vdev);
 	err = virtbt_open_vdev(vbt);
-	if (err)
-		goto open_failed;
+	if (err) {
+		hci_unregister_dev(hdev);
+		virtio_reset_device(vdev);
+		virtbt_close_vdev(vbt);
+		hci_free_dev(hdev);
+		goto err_del_vqs;
+	}
 
 	return 0;
 
-open_failed:
-	hci_free_dev(hdev);
-failed:
+err_del_vqs:
 	vdev->config->del_vqs(vdev);
+err_free_vbt:
+	kfree(vbt);
 	return err;
 }
 
-- 
2.53.0

