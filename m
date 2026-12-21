Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875035;
	b=W40FEqzaZzDy0RCuuvIRkZBWXoJ6tT7T61kbGzIUyxs4wwFeCYQI9mCzxE0eApM5/OwG
	 62xpItmPF6eWQFnuVhnARpKagueIdgDR+JWmG+3z8RRMOUsqoGWAgMoNXNAN13ec+BuWW
	 f2NloR3A2zyNwvO4ATu3zArKDzC/BaTePgKhNdPKiZgIQghwOiyslEs4Pi2mY22Ls2MaV
	 k1ykFCIf7fj3UxMI49hdoMKBPDc7E8SevvvOwqY9miv/tsMtV9+vwshKq+W3dBZjcaoA7
	 FPA2p+DnVxUv8IhgsY5W4PJ/tB8il2b0JLsvcFDXjgc9y2DnrokDIh0tF7boRcWvjZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=HsiAZY/avk2V+Y6V1pV/JwBjIlQ6acWygwbbsZsX66Q=;
	b=EhoOqacCaLRBeCqXgw8G4lO6P2q53dHaXhk5tl0YhGrU77wQUfm90Kw18uQVSlmprcmH
	 ZvTGpVgUBWAW8DYPZRo0WUYfF8Vz3T0qh1LxkO8m/vmxhh64epozKeYJPy0Zhr5NYJlfY
	 Ci+2ysGoUcTeAgO7DWPMjH3ELL2xRc1sCd5LDz4Ph4Q5iiJBmFPeStjzwQme621Y7aF8J
	 9YTGlZ3+jcnoBguICoUVjpCMfkX463fF0kbFkTDA7lVqlvFTNcsVXWQTxV6nvpqBsZcIK
	 zSFpHc1VPnkzkoOHf4tYkajB5HSJXg6Li1/Ry46Qiv0IlzGklUL9hLqNaVyPqsMLdZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAheq8pR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EFB60A263B;
	Mon, 21 Dec 2026 17:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAheq8pR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36DDF1F00ACA;
	Mon, 21 Dec 2026 17:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875035;
	bh=HsiAZY/avk2V+Y6V1pV/JwBjIlQ6acWygwbbsZsX66Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hAheq8pRfiAp8zjdFX4SAnD0iafaRsoe7GuAybCqt199tlXpiA3yb22PQVLYxYA1S
	 it0rPD4iKjLkLed65wI8m68hKJ89Vcpf8DuyfZ0U1sHMoetiI++WPL6Z41Yq3irGEF
	 ALNMZAbnxKGFVbGRg4gb5RUVE5YWLjIl43PyAObHUda5fiSAsLBsI1Y/kg6WZIszEE
	 6Iu1jhmhrUGrd3yEbmXIK/N40vlVmOdaI8WCYOiPJ1RPWwRsdCQkZIFRkHK1wTroYX
	 o8czgIz3hf9KX9vTpZV469ZM+W7JGjOXA+S8dwgJSvmqTyfpVJuoWDT7MzCc03Y9CZ
	 2A4CDYZkzvNpA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dumitru Ceclan <dumitru.ceclan@analog.com>,
	Quentin Freimanis <quentin@q-lab.dev>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	wsa@kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] i2c: atr: serialize attach/detach against bus transfers
Date: Mon, 21 Dec 2026 12:05:19 -0500
Message-ID: <20261221171316.1184659-1004-sashal@kernel.org>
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

From: Dumitru Ceclan <dumitru.ceclan@analog.com>

[ Upstream commit 424e37817b94264bc83d393ae45e8752002c4031 ]

The attach_addr() and detach_addr() callbacks may need to reconfigure
the remote side of the bus. Maxim GMSL deserializers, for example,
disable all links but one to reach a serializer at its default address,
since all serializers power up at the same address.

Transfers on other channels of the same ATR can run concurrently with
these callbacks and fail with -EIO while the links are disabled.

Take the ATR bus lock around both callbacks, before alias_pairs_lock.
i2c_atr_replace_mapping_by_addr() already calls them under this lock,
so ATR drivers see no new constraint.

Suggested-by: Quentin Freimanis <quentin@q-lab.dev>
Signed-off-by: Dumitru Ceclan <dumitru.ceclan@analog.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `424e37817b94` to the checked-out Linux v7.3.6 tree.** The
Maxim driver used in the original report is absent here, but the locking
bug has a concrete consequence for an existing driver. On a TI FPC202, a
native SMBus transfer can select an alias, then a concurrent client
attachment can reprogram that alias before the parent adapter uses it.
The patch keeps the mapping valid for the duration of the transfer. It
applies cleanly, and the patched object compiled against the local tree.
[ATR transfer path](/home/sasha/linux-cve/drivers/i2c/i2c-atr.c:469) ·
[FPC202 translation table](/home/sasha/linux-
cve/drivers/misc/ti_fpc202.c:314)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `i2c: atr`. Action `serialize`. The intent is
to exclude bus transfers while client attachment or detachment changes
remote addressing. |
| 1.2 Tags | `Suggested-by: Quentin Freimanis <quentin@q-lab.dev>` ·
`Signed-off-by: Dumitru Ceclan <dumitru.ceclan@analog.com>` · `Signed-
off-by: Sakari Ailus <sakari.ailus@linux.intel.com>`. These are all the
commit trailers. |
| 1.3 Body | The author describes Maxim deserializers temporarily
disabling sibling links to reach one serializer at its power-up address.
A transfer to a disabled link can return `-EIO`. The message identifies
the missing ATR-wide lock and gives no affected kernel version or stack
trace. |
| 1.4 Hidden fix | This is an explicit synchronization fix. The subject
names the missing exclusion, and the body identifies the failing
operation. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/i2c/i2c-atr.c`, with 12 additions
and zero deletions. Two existing functions change. Five added lines are
mutex operations. |
| 2.2 Before and after | `i2c_atr_attach_addr()` previously held only
`chan->alias_pairs_lock`. It now takes `atr->lock` first and releases
both at the common success/error exit. `i2c_atr_detach_addr()` now takes
`atr->lock` before the driver callback and keeps it through mapping
removal. Both the missing-mapping return and normal exit release it. |
| 2.3 Mechanism | The per-channel mutex protects the alias list. The ATR
mutex covers the child transfer through the parent I/O. Using the latter
in the notifier closes the interval in which hardware addressing could
change during a transfer. |
| 2.4 Quality and risk | The order matches the existing transfer path,
which takes the ATR lock before acquiring the channel lock and can
already invoke both driver callbacks during alias replacement. All exits
balance. The added cost is that a transfer on the same ATR can wait for
a client attach or detach to finish. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `a076a860acae` introduced the ATR in v6.6 with
a shared transfer lock and unlocked client callbacks. The specific local
path that can replace a mapping during attachment dates to
`b09d8a9cce26` in v6.16. Both commits are ancestors of this checkout. |
| 3.2 `Fixes:` target | No `Fixes:` trailer. Inspection of the original
implementation and the later mapping changes established the history
independently. |
| 3.3 Related changes | `c3f55241882b` added dynamic translation.
`5988589eb381` split the mapping helpers. `b09d8a9cce26` explicitly
allowed replacement when aliases run out during attachment.
`ec8c1b92eaec` addressed lockdep classes for nested ATRs. None
serializes the two notifier paths. |
| 3.4 Author | The local `drivers/i2c` author search found no earlier
commit by Dumitru Ceclan. He submitted the Maxim series that exposed the
problem. The local `MAINTAINERS` entry names Tomi Valkeinen as ATR
maintainer and Luca Ceresoli as reviewer. |
| 3.5 Dependencies | The mutex, adapter lock operations, notifier, and
mapping helpers all exist in v7.3.6. This patch has no code dependency
on the Maxim series. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch ID to **v18
13/23**. The v18 cover letter identifies ATR serialization as new since
v17. The media archive returned only v18 for this patch subject. `b4 dig
-a` timed out twice, so a complete revision census is unverified. No
objection to patch 13 appeared in the retrieved thread. [Original patch]
(https://lore.kernel.org/all/20260930-gmsl2-3_serdes-v18-13-
43117818f499@analog.com/) · [Series
changelog](https://lists.openwall.net/linux-kernel/2026/09/29/2923) |
| 4.2 Recipients and review | `b4 dig -w` confirmed that Tomi Valkeinen,
Sakari Ailus, Quentin Freimanis, `linux-media`, and `linux-kernel` were
included. `linux-i2c` was absent from the returned recipients. The
commit carries no formal review or test trailer. [Submission
headers](https://lists.openwall.net/linux-kernel/2026/09/29/2927) |
| 4.3 Bug report | Freimanis observed `-EIO` during probe on a MAX96724
with four MAX96717 serializers and four different camera sensors. One
camera requested a reset GPIO through a serializer whose link had
temporarily been disabled. He reported that taking `atr->lock` in both
wrappers fixed it on his setup. He used an older kernel with the series
and his own camera drivers. This is one hardware report. [First-hand rep
ort](https://lore.kernel.org/all/76b9381d-dcd6-40d3-84f2-661413f56521@q-
lab.dev/) |
| 4.4 Series context | Later patches add the Maxim framework and
drivers. The cover letter reports hardware testing of the series. Sakari
raised a series-level Smatch concern involving `field_prep()` in media
CI. The ATR patch contains no such call. [Cover
letter](https://lists.openwall.net/linux-kernel/2026/09/29/2923) ·
[Maintainer reply](https://lore.kernel.org/all/arzcgO9KcD_2Qc2U@kekkonen
.localdomain/) |
| 4.5 Stable discussion | Direct lore stable searches returned HTTP 403.
The stable archive mirror returned no results for the exact subject or
the underlying lock/GMSL terms. I found no stable-specific nomination or
objection in those searches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `i2c_atr_attach_addr()` and `i2c_atr_detach_addr()`. |
| 5.2 Callers | Each has one direct caller,
`i2c_atr_bus_notifier_call()`. It handles `BUS_NOTIFY_ADD_DEVICE` and
`BUS_NOTIFY_REMOVED_DEVICE` for clients on this ATR’s child adapters.
These are blocking device-model notifications.
[Notifier](/home/sasha/linux-cve/drivers/i2c/i2c-atr.c:591) |
| 5.3 Callees | Attach creates a mapping or, on a dynamic ATR, can
replace one. Replacement calls the driver’s detach and attach
operations. Detach calls the driver, looks up the mapping, releases the
alias, and destroys the entry. [Mapping replacement](/home/sasha/linux-
cve/drivers/i2c/i2c-atr.c:287) |
| 5.4 Reachability | Client registration reaches the add notifier
through `i2c_new_client_device()` and `device_register()`.
Independently, kernel clients and permitted `i2c-dev` callers can issue
SMBus transfers. The core holds the child adapter lock through the
transfer. The ATR’s native SMBus callback copies the alias, releases the
channel mutex, and only then submits the parent transaction.
[Registration](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:961) ·
[SMBus core](/home/sasha/linux-cve/drivers/i2c/i2c-core-smbus.c:537) ·
[ATR callback](/home/sasha/linux-cve/drivers/i2c/i2c-atr.c:469) |
| 5.5 Similar paths | The ordinary I²C message path marks selected
mappings `fixed` during the transaction. The native SMBus callback does
not. The two local driver implementations are TI DS90UB960 and FPC202.
Both program hardware alias entries. FPC202 configures two aliases per
port and enables dynamic mapping. [I²C mapping](/home/sasha/linux-
cve/drivers/i2c/i2c-atr.c:380) · [FPC202 port setup](/home/sasha/linux-
cve/drivers/misc/ti_fpc202.c:561) · [DS90UB960
callbacks](/home/sasha/linux-cve/drivers/media/i2c/ds90ub960.c:1292) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Buggy code | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. Both notifier paths lack the outer lock. The Maxim ATR
framework from the report is absent. The FPC202 driver and attach-time
replacement path are present. |
| 6.2 Application | `git apply --check --verbose` passed. The only
difference between the candidate parent’s ATR file and local `HEAD` is
an unrelated adapter-pointer cleanup on registration failure. I applied
the patch to a temporary copy of the local file and compiled `i2c-atr.o`
successfully. The checkout’s `.config` disables ATR, so this was an
explicit object build. |
| 6.3 Equivalent fixes | File history and direct inspection found no
equivalent serialization. The local adapter-pointer fix, `ad34235808b6`,
affects a different function and failure path. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for users of I²C address translators.
The change is confined to the ATR helper. |
| 7.2 Activity | The last 20 local `drivers/i2c` commits include
controller and core fixes through November 2026. The ATR file history
separately establishes that the relevant locking and replacement
behavior predates this release. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Hardware- and configuration-specific. The
strongest local example is an FPC202 port on a parent adapter supporting
native SMBus transfers. |
| 8.2 Trigger | A transfer has selected an alias while registration of
another client on the same port needs to reuse it. With both FPC202
aliases occupied, the attach path may choose the unpinned mapping and
reprogram its destination. No source-level lock in v7.3.6 prevents that
ordering. Frequency is unknown. Userspace can submit transfers with
device access. The explicit sysfs client-creation control is owner-
write-only. |
| 8.3 Severity | **HIGH potential impact** for a misdirected hardware
write. The local code establishes that the parent operation can use a
remapped alias. There is no verified FPC202 field incident or persistent
corruption. The observed Maxim symptom was an I/O failure during probe.
|
| 8.4 Trade-off | The benefit is preserving the destination of in-flight
I/O. Regression risk is low: two lifecycle paths acquire an existing
mutex in the established order. The concrete cost is added waiting
during reconfiguration. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting is the local alias-replacement
path, the reporter’s successful test of the locking approach, balanced
exits, a clean application, and a successful object build. The limits
are the added contention, the absence of the reported Maxim driver here,
and the lack of a local TI hardware test. The local recommendation rests
on the FPC202 and ATR code paths.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — lock ordering and exits
checked, equivalent locking verified by the hardware reporter, local
object compiled. |
| Fixes a real user-facing bug | **PASS** — an in-flight transfer needs
its hardware mapping to remain valid through parent I/O. |
| Important issue | **PASS** — a transfer can fail or reach the wrong
downstream device. |
| Small and contained | **PASS** — 12 additions in two functions in one
file. |
| No new feature or API | **PASS** — the change uses the existing ATR
mutex and callback interfaces. |
| Applies to this tree | **PASS** — clean application to v7.3.6 without
adjustment. |

**9.3 Record:** No exception category is needed. This is a
synchronization fix in an existing helper.

**9.4 Record:** Backport the single commit to this checkout. No
companion Maxim patch is required.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject against path-limited history and read
the full upstream commit with `git show`. Its body and trailers match
the supplied candidate. |
| 2 | Compared the supplied blob IDs, checked the commit stat, and
examined each lock acquisition, return, and unlock. Confirmed `+12/−0`
and both detach exits. |
| 3 | Used scoped `git blame`, file and author logs, original commit
inspection, and `git merge-base --is-ancestor` against release tags and
`HEAD`. These establish the v6.6 locking origin, v6.16 attach-time
replacement, and their presence here. |
| 4 | Ran `b4 dig`, `-w`, `-m`, and `-a`. Read the v17 report, v18
patch, cover letter, and replies. Checked media and stable archive
mirrors after direct fetch failures. The exact submission and first-hand
report were recovered. The exhaustive `-a` lookup remained incomplete. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection for
both callers, notification dispatch, adapter lock operations, I²C and
SMBus transfers, replacement eligibility, and every in-tree ATR driver
callback table. |
| 6 | Checked `git describe HEAD`, the Makefile, local blob differences,
relevant history, local configuration, clean application, and the
isolated Kbuild object build. |
| 7 | Read the ATR and I²C `MAINTAINERS` entries and the last 20 scoped
subsystem commits. |
| 8 | Traced FPC202’s two-entry port configuration, hardware register
writes, and dynamic ATR flags against the SMBus alias lifetime. Checked
`i2c-dev` entry points and sysfs permissions. Local hardware behavior
and incidence remain unmeasured. |
| 9 | Applied the checked-out [stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10) to the verified
local behavior, patch scope, test evidence, and regression risk. |

**YES**

 drivers/i2c/i2c-atr.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/i2c/i2c-atr.c b/drivers/i2c/i2c-atr.c
index ca29633dcd623..b98442ffff946 100644
--- a/drivers/i2c/i2c-atr.c
+++ b/drivers/i2c/i2c-atr.c
@@ -540,6 +540,12 @@ static int i2c_atr_attach_addr(struct i2c_adapter *adapter,
 	struct i2c_atr_alias_pair *c2a;
 	int ret = 0;
 
+	/*
+	 * attach_addr() may reconfigure the remote side of the bus, keep
+	 * transfers on other channels out until it is done.
+	 */
+	mutex_lock(&atr->lock);
+
 	mutex_lock(&chan->alias_pairs_lock);
 
 	c2a = i2c_atr_create_mapping_by_addr(chan, addr);
@@ -557,6 +563,8 @@ static int i2c_atr_attach_addr(struct i2c_adapter *adapter,
 
 out_unlock:
 	mutex_unlock(&chan->alias_pairs_lock);
+	mutex_unlock(&atr->lock);
+
 	return ret;
 }
 
@@ -567,6 +575,8 @@ static void i2c_atr_detach_addr(struct i2c_adapter *adapter,
 	struct i2c_atr *atr = chan->atr;
 	struct i2c_atr_alias_pair *c2a;
 
+	mutex_lock(&atr->lock);
+
 	atr->ops->detach_addr(atr, chan->chan_id, addr);
 
 	mutex_lock(&chan->alias_pairs_lock);
@@ -574,6 +584,7 @@ static void i2c_atr_detach_addr(struct i2c_adapter *adapter,
 	c2a = i2c_atr_find_mapping_by_addr(chan, addr);
 	if (!c2a) {
 		mutex_unlock(&chan->alias_pairs_lock);
+		mutex_unlock(&atr->lock);
 		return;
 	}
 
@@ -586,6 +597,7 @@ static void i2c_atr_detach_addr(struct i2c_adapter *adapter,
 	i2c_atr_destroy_c2a(&c2a);
 
 	mutex_unlock(&chan->alias_pairs_lock);
+	mutex_unlock(&atr->lock);
 }
 
 static int i2c_atr_bus_notifier_call(struct notifier_block *nb,
-- 
2.53.0

