Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875346;
	b=Lju8F5EZuOv0BFf7wlC/voqsPINfkNYYZfvgCzDR8pA91n5f7VUrMNwrRl825vHlfcji
	 1QovtRnRQNNKB0kO+hDzSV8AnUFZipob/Gvs/urRpivfcAGdpuzzYkTwG0lPrybxba5te
	 Houd/6taJEgmauGvpbO0OC1BB/1mALGaGnRZ/9fcjNozWVnI9Hl83+94cW1VK4ag3SK9h
	 oNyP7Trhxgc7noVaPy3j5GIoUfrmL58RuZ8xyBdk23bqyP/tTCygUQlE+8ILm0lZDTN8S
	 1BCt/Dk08R9kelmov8ohIlFeuMtaj4+evOMg6K45OsALzZl070IoOo6N2NBaB0w3Zhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=RZc9f9YDsoRTdrRdXcavcs9jLxMSm6qU5WVSHZtIzA8=;
	b=cyC7wJ9xl//HG7rL0yDrGUmnoxh6WnICc23bPXuTnvRC0ZAZ40lc3WCVAlmOi35TMVnW
	 7Yv4vn0TwjMMU7vxvWyRHK88sVDgtW0bAfKnEWfxYTZXTcALfNI200MU2hSkcSxUPG1TS
	 mMIMC32q52lpq/2OV3lIIBXLwD3WM328eHHoqlRz4WJxd3AdTC64F//fDp3YExTEWODYR
	 Xb8RZj9BQUxiPPFeavSwSDLgV0EMol5eiyDFQe04Tq0vGNhiSw5AiAaBwlixBq3IPi7mR
	 obgjGniWFRm5WogUOYpEzfY3xNO7rHeodI+wKAyE6htLEWGLCpdPGgotB37lFJPp12Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfF9lRuB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7EA606BA67;
	Mon, 21 Dec 2026 17:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfF9lRuB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE8421F008B4;
	Mon, 21 Dec 2026 17:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875346;
	bh=RZc9f9YDsoRTdrRdXcavcs9jLxMSm6qU5WVSHZtIzA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hfF9lRuBRQb09CLl7ySHw6WaWVe0+u3XzRzIRW1KNqvYOzmuiLYPUeyrfe7v7e6ZW
	 1BfwsJ/3yeOyJhvdqoPsGgoY13limWdhDLPs9tuNMTONbkSIcAOXgj+yo86TgEa+Ab
	 F3PSSV5bXhAvX6rVNdd9ccPSr/nNWvirwMtheTb5ypa407lga9YKcnZgFtUfTLb2G1
	 aWhSSyJLTaWq01KHNf9ex/W4/Ij6uWcdL81/qulSUH8Q9G//ddBQzQNsEHChlwrh3X
	 jg1Eb6PIcMMp3cu2z/CnHnYpvUimi94MGE8On3iwMcVwZHmZZUQsr6oLBXNyBbKWRw
	 ZpLdz91H2sqrg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	gregory.greenman@intel.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: iwlwifi: trans: don't memset trans::conf when it is still needed
Date: Mon, 21 Dec 2026 12:08:05 -0500
Message-ID: <20261221171316.1184659-1170-sashal@kernel.org>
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

From: Miri Korenblit <miriam.rachel.korenblit@intel.com>

[ Upstream commit bd212a6f298841dbc7e74c7726ca5f0e648f322e ]

Currently, trans::conf is cleared in opmode_leave(), which means that
in the rest of the remove() it will be zeroed.

But some of the freeing code still needs some data from it, for example
the cmd_queue id.

For older devices that their cmd_queue id is not 0, it can cause us to
free queue 0 as it was a command queue.

A command queue is different from a regular queue, the first has its cmd as
regular kmalloc'ed memory while a regular queue has it from a
kmem_cache, so the two should be freed differently.

To avoid that, don't clear the trans::conf, there won't be a new opmode
anyway in the device's lifecycle.

Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Link: https://patch.msgid.link/20260930122439.5ea1111fca04.I2214b2bee4d2051f3597d7ab8c7746f521d48cc4@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `bd212a6f29884` to the checked-out **Linux
v7.3.6** tree. Its DVM driver uses command queue **4 or 9**, but device
removal clears that ID to **0** before freeing the transmit queues.
Teardown then skips the real command queue’s buffers and can pass data-
queue pointers to the wrong cleanup routine. The one-line deletion
applies cleanly, and the resulting file exactly matches the version
posted for review. [DVM queue IDs](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/dvm/commands.h:149) · [Premature
clear](/home/sasha/linux-cve/drivers/net/wireless/intel/iwlwifi/iwl-
trans.c:424) · [Queue cleanup](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c:451)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: iwlwifi: trans`. The action is “don't
memset.” The stated intent is to preserve transport configuration until
its last consumer finishes. |
| 1.2 Tags | The committed message has `Reviewed-by: Johannes Berg
<johannes.berg@intel.com>`, `Signed-off-by: Miri Korenblit
<miriam.rachel.korenblit@intel.com>`, and the `Link:` below. It has no
`Fixes:`, `Reported-by:`, `Tested-by:`, `Acked-by:`, or stable `Cc:`.
The posted version has a `Fixes:` tag examined in step 3.2. [Commit’s
Link trailer](https://patch.msgid.link/20260930122439.5ea1111fca04.I2214
b2bee4d2051f3597d7ab8c7746f521d48cc4@changeid) |
| 1.3 Body | The author describes queue 0 being freed as the command
queue on older hardware. Command and data queues allocate their command
buffers differently. The message gives no affected release, crash trace,
or observed user symptom. |
| 1.4 Hidden fix | The deletion fixes an allocation-lifetime bug.
Clearing the queue ID changes which buffers teardown frees. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/wireless/intel/iwlwifi/iwl-
trans.c`. One function, `iwl_trans_op_mode_leave()`. Zero additions and
one deletion. |
| 2.2 Before and after | Previously, leave canceled restart work,
cleared the op-mode pointer, zeroed `trans->conf`, and set
`IWL_TRANS_NO_FW`. The patch removes only the zeroing. Later queue
destruction can therefore read the configured ID. |
| 2.3 Mechanism | `iwl_pcie_txq_alloc()` preallocates `entries[i].cmd`
with `kmalloc_obj()` for the command queue. Ordinary TX commands come
from `dev_cmd_pool`. At destruction, `iwl_pcie_txq_free()` uses the
queue ID to select the `kfree_sensitive()` loop. With an ID of 0, it
skips that loop for queue 4 or 9, then frees the entries array. It also
runs the loop on queue 0, where a previously used entry can retain a
data-command pointer. [Command allocation](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c:749) · [Data-
command pool](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/internal.h:895) ·
[Data entry assignment](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c:2185) |
| 2.4 Quality and risk | The deletion restores agreement between
allocation and destruction without changing locking or an interface. It
preserves the entire configuration. That matters when assessing op-mode
restart or reload separately from terminal PCI removal. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both local and upstream-parent blame identify
`08e77d5edf706` (“wifi: iwlwifi: rework transport configuration”) as
adding the exact `memset`. Ancestry checks place its first mainline
release at v6.16 and confirm it is in local `HEAD`. |
| 3.2 `Fixes:` investigation | The original email names `432a41232ca9`.
That commit is in this checkout, but its entire change restores
`n_no_reclaim_cmds` in DVM startup. Its own `Fixes:` points to
`08e77d5edf706`. The latter commit introduced the premature clear. The
report attached to `432a41232ca9` concerns firmware-notification
warnings. [Original submission](https://lore.kernel.org/linux-wireless/2
0260930122439.5ea1111fca04.I2214b2bee4d2051f3597d7ab8c7746f521d48cc4@cha
ngeid/) |
| 3.3 File history | Upstream commit `5567873198b2e` changed the nearby
transport callback dispatch. The local tree calls the PCIe routines
directly. Both implementations reach the same configuration clear after
the callback. |
| 3.4 Author | Local `MAINTAINERS` names Miri Korenblit as the iwlwifi
maintainer. Her path-limited history includes transport changes and
teardown work, including `c99bc4d4e0ba6`, which cancels MLD work before
freeing the wiphy. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:13558) |
| 3.5 Prerequisites | The fix needs no companion patch. `5567873198b2e`
is absent from local `HEAD`, and the standard upstream diff applies
successfully with the local dispatch intact. |

### Phase 4 — Mailing list and reports

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch by patch ID
as **2/5**, posted September 30, 2026. `b4 dig -a` returned v1 only. The
nine-message thread has no reply to patch 2. All four replies concern
patch 3. No objection, later revision, or reviewer stable nomination for
patch 2 was identified. [Archived thread](https://lore-
kernel.gnuweeb.org/linux-wireless/20260930122439.5ea1111fca04.I2214b2bee
4d2051f3597d7ab8c7746f521d48cc4@changeid/) |
| 4.2 Review | `b4 dig -w` and the original headers identify Miri
Korenblit, `linux-wireless@vger.kernel.org`, and Johannes Berg. Berg
supplied the review and is listed locally as a mac80211 maintainer.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:15661) |
| 4.3 Bug report | The commit link leads to the submission. I found no
separate report, affected-user count, or hardware test result for this
issue. Syzbot CI lists the series as **skipped**. [CI
record](https://ci.syzbot.org/series/027f82dc-
fe73-4ded-b695-d30136cec581) |
| 4.4 Series | The siblings address an RSS debugfs divisor, a 320 MHz
regulatory flag, a firmware command, and VHT reporting. None supplies
code required by the deletion. [Series overview](https://lore-
kernel.gnuweeb.org/linux-wireless/20260930122439.f8a1ea3af242.I282fab02a
b2f183633df0f070229fb5a2d5c9ec3@changeid/T/) |
| 4.5 Stable discussion | Indexed searches found no stable-specific
discussion of this defect. Direct stable-archive queries returned HTTP
403 or were inaccessible, so the broader archive result is inconclusive.
|

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Function | `iwl_trans_op_mode_leave()` is the only modified
function. |
| 5.2 Callers | There are seven direct call sites. DVM and MLD each call
it from startup error handling and normal stop. MVM calls it from
startup error handling, deferred MEI startup failure, and normal stop. |
| 5.3 Callees | The local function calls `might_sleep()`, selects the
generation-specific PCIe leave routine, then synchronously cancels
delayed restart work. The legacy PCIe leave routine disables interrupts
and synchronizes IRQs. Queue storage survives until transport teardown.
[PCIe leave](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/trans.c:1845) |
| 5.4 Reachability | `iwl_pci_remove()` calls
`iwl_pcie_gen1_2_remove()`, which calls **`iwl_drv_stop()` before
`iwl_trans_pcie_free()`**. DVM stop invokes the affected leave function.
Transport free subsequently calls `iwl_pcie_tx_free()`, which iterates
the allocated queues. Administrative PCI unbind reaches this ordinary
removal path. [Removal ordering](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/trans.c:4385) · [DVM
stop](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/dvm/main.c:1551) · [Queue
iteration](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c:647) |
| 5.5 Similar patterns | Gen2 teardown also compares the queue ID
against `trans->conf.cmd_queue`. MVM configures command queue 0, so
clearing that particular field does not change MVM’s queue number. DVM
explicitly configures 4 or 9. The driver-wide search found one whole-
configuration clear. [Gen2 teardown](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx-gen2.c:903) · [MVM
queue constant](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/fw/api/txq.h:35) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138e`. The premature clear is present at line 424. |
| 6.2 Application | `git apply --check` passed for the upstream commit’s
normal diff, with an 11-line offset. The supplied 20-line-context
rendering fails on surrounding callback differences. Applying the normal
diff to a temporary copy produced blob `486752d4da75`, exactly the
posted patch’s result. No source adjustment is needed. |
| 6.3 Equivalent fixes | The local file still clears the configuration,
and the later free still reads the cleared field. Path-limited history
and direct inspection found no intervening fix for this teardown. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, scoped to the Intel PCIe wireless
driver. The demonstrated nonzero-queue case is DVM-specific. |
| 7.2 Activity | The latest 20 local iwlwifi commits include ongoing
maintenance. Examples are `13107a8c842e9` in MLD and `a94f50d95ba33` in
MVM, both dated November 23, 2026. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of DVM hardware with `CONFIG_IWLWIFI` and
`CONFIG_IWLDVM` enabled. The workspace’s current build configuration
disables iwlwifi, but the release tree supports it. [Driver
configuration](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/Kconfig:66) |
| 8.2 Trigger | Removal after TX queues have been allocated. The queue-
ID mismatch follows from teardown order and requires no race. A wrong
free on queue 0 additionally depends on its entries containing pointers.
The verified sysfs unbind control is owner-write-only (`0200`). I found
no evidence of an unprivileged trigger. [Unbind
implementation](/home/sasha/linux-cve/drivers/base/bus.c:235) |
| 8.3 Severity | **HIGH**. Teardown loses the real command queue’s
preallocated buffers and can incorrectly free a data-command pointer. A
field crash, panic, or security exploit was not verified. |
| 8.4 Trade-off | **High benefit on affected devices, low backport
risk.** The exact posted result builds and passes an isolated leave-
state test. The remaining test gap is hardware teardown and op-mode
reload. The local core supports startup retries and re-registration, so
the author’s lifecycle rationale is strongest for terminal PCI removal.
DVM startup explicitly sets its queue ID before entering the transport.
[Retry logic](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/iwl-drv.c:1580) · [Re-
registration](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/iwl-drv.c:2063) · [DVM
setup](/home/sasha/linux-
cve/drivers/net/wireless/intel/iwlwifi/dvm/main.c:1352) |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the verified
allocation/free mismatch, the ordering of ordinary device removal, the
independent review, and a clean one-line application. The main concern
is that the deletion retains every configuration field across other
leave paths. Hardware behavior across reload, field incidence, and any
separate stable-list discussion remain unverified.

**9.2 Record:** Assessment against the requested stable criteria and the
[local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | The allocation and
destruction predicates agree after the change. The patched translation
unit compiled, and six isolated state checks passed with PCIe and
workqueue calls stubbed. |
| 2. Fixes a real user-affecting bug | PASS | Normal removal of an
initialized DVM device reaches the incorrect free decision. |
| 3. Important issue | PASS | Lost command buffers and a possible
invalid free during kernel driver teardown. |
| 4. Small and contained | PASS | One deletion in one driver function. |
| 5. No new feature or API | PASS | The diff removes one `memset`. |
| 6. Applies to this tree | PASS | Clean application produced the
reviewed postimage. |

**9.3 Record:** No exception category is needed. This is a driver
memory-management fix.

**9.4 Record:** The verified teardown defect and the small, directly
applicable correction justify backporting to v7.3.6.

### Verification

- **Phase 1.** Checked the repository root, project-memory location,
  Makefile, exact tag, and `HEAD`. The matching project had no memory
  directory. Located the candidate by a file-scoped subject search and
  read its complete Git message and trailers.
- **Phase 2.** Used `git show --numstat --patch`, the parent source, and
  `git show --check` to verify the single deletion. Read the local
  allocation, TX entry assignment, reclaim, pool-release, and queue-
  destruction code.
- **Phase 3.** Blamed the changed lines in both trees, inspected
  `08e77d5edf706`, `432a41232ca9`, and `5567873198b2e`, and checked
  ancestry against `HEAD` and release tags. Examined path-limited file,
  function, and author histories and both maintainer entries.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. The `-m` fetch
  returned HTTP 503. A direct download of the canonical Lore mbox
  succeeded, allowing inspection of all nine messages. Cross-checked the
  public mirror and CI record. Stable-list searches were inconclusive.
  An optional vendor-history page also could not be fetched.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  source reads to enumerate the seven call sites, trace PCI removal
  through DVM stop and TX destruction, compare generation-specific free
  routines, and verify queue constants.
- **Phase 6.** Checked the local file and scoped history for an
  equivalent fix. Tested both diff context sizes, applied the normal
  diff in a temporary copy, and verified the before/after blob IDs
  against the posting. The checkout’s driver source was unchanged.
- **Phase 7.** Inspected the driver’s Kconfig, Makefile, maintainer
  entry, and latest 20 path-limited subsystem commits.
- **Phase 8.** Traced driver-core unbind permissions and PCI callback
  dispatch. Built the patched `iwl-trans.o` separately against the
  checkout and confirmed it contains `iwl_trans_op_mode_leave`. An
  isolated test of the patched function preserved IDs 0, 4, and 9 across
  both dispatch branches and verified op-mode detachment, work
  cancellation, and the no-firmware state. No hardware test was run.
- **Phase 9.** Compared the verified defect, test scope, diff size,
  upstream history, and local applicability with
  `Documentation/process/stable-kernel-rules.rst`. The recommendation
  does not depend on an assumed crash or an unverified nomination.

**YES**

 drivers/net/wireless/intel/iwlwifi/iwl-trans.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/iwl-trans.c b/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
index 73aae11250421..486752d4da75c 100644
--- a/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
+++ b/drivers/net/wireless/intel/iwlwifi/iwl-trans.c
@@ -421,7 +421,6 @@ void iwl_trans_op_mode_leave(struct iwl_trans *trans)
 	cancel_delayed_work_sync(&trans->restart.wk);
 
 	trans->op_mode = NULL;
-	memset(&trans->conf, 0, sizeof(trans->conf));
 
 	trans->state = IWL_TRANS_NO_FW;
 }
-- 
2.53.0

