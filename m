Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874559;
	b=I+/UspmB3TjhG5Op2a7H3hqRLuLFW9rOxHhtAmLH8+6L4echiQAGya6HX6t5xkSDpFK0
	 IHd0/ah60D8UmQgqeJfbFUZ3Ekt74It54jHyvOiNMTXQeMGGkg2ZpYUtX4SzMtBwV19R4
	 FYkYXOJFxBxYfP5uand9BQ7um+bZEVoy5mYjV+sf2Qjt1yTU9v6S+4oc5CtkBKoe3eVWM
	 KYDeXH1ThOyvrPXqiokurYh83oL45poPsZeKjkj6GUQowyGsGIEI2w14BXrY6YlxvnvhM
	 AQQp3G6iKJ6WmMUngR74/nrmjXAs/AbwPgEUqgaFtl9nAREo8zvdLzkTk8Y7QRfomkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874559;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=WnbAAZMhu+wOPtvOTJO3Xav2SLoem55vW9CEn1Dbqaw=;
	b=vWt1bObhYUK1FKibH2WpUQscNKgZnCaugY7CYNK6cROucRpEdqAOj5QrO+1N97RdWQVh
	 6VeBla5H+JZoGALMt57jCejcG/IaIhO8H8igFQvjI344rTBSrzCoj5F6fTkUAdomRQJTH
	 Pxw6qLiRjSmU+6clrF0AGqXnSefc4bN24jcb1k6YG4/RWrvnTFrx6prAZmupVt5CP+2lE
	 wGRGvx52m0tme3PMmgbAEj+WQ7S/qNcisLgGVd4rIp4AmeiBWxktOyuoKRtkg5maN7MxF
	 rQL74V5tep7ebhWaK9KEEX8E52M2gJk5aHfCVBZz89Z35QBuwynC9gTILTRNdEhG7cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnthSN31;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6445A61292E2;
	Mon, 21 Dec 2026 17:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnthSN31
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 387821F000E7;
	Mon, 21 Dec 2026 17:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874559;
	bh=WnbAAZMhu+wOPtvOTJO3Xav2SLoem55vW9CEn1Dbqaw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PnthSN31RlaJZS/4yapBRmXGviWwCPkkNqYB2ryHG2he+qX8XMrJQ9UVTFMZ2CbyA
	 lG/P1oy6Gqob4vXIwtOx0u1ioxNh+Hz4jyw+8hYEJ0YuoHvHX6radMkn29mDhB6ywx
	 gAFJcHsR/0jZGaNqO4qyNWxxCp0LczxFt3cAs6YBQm/MfnhYRnFqf6xoMdL6ZGzjbQ
	 qeE/mJJFiw/T5iGPnLz+0wzuuILtSP6bcs32hn/8+ROOcl5yEaNooANuxOlYY61A49
	 o6mkhR17ZrGttLASOqK9PL1AsHL9NInvTdU7UoGwU7GxbEbbWz55vztYGB/Mqmn7w5
	 NE/hb2XLNf8sA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	sudeep.holla@arm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] firmware: arm_scmi: Set generated device fwnode with platform helpers
Date: Mon, 21 Dec 2026 12:00:50 -0500
Message-ID: <20261221171316.1184659-735-sashal@kernel.org>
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

From: Sudeep Holla <sudeep.holla@kernel.org>

[ Upstream commit 146af926951d5ce25d8c7e352f071de56aecc021 ]

The SCMI transport probe helper creates a platform device for the SCMI
core. device_set_of_node_from_dev() propagates the supplier's OF node,
but leaves generated devices for non-DT transports without a firmware
node.

Use platform_device_set_of_node_from_dev() for devicetree suppliers so
the shared OF node is referenced and marked as reused. For all other
suppliers, use platform_device_set_fwnode() so ACPI and other firmware
nodes are propagated with a reference that platform_device_release()
can balance.

Link: https://patch.msgid.link/20260915-acpi_scmi_pcc-v5-1-298579e9f359@kernel.org
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `146af926951d` to the checked-out Linux v7.3.6 tree.** Its
existing SCMI Device Tree transports take an OF-node reference when they
create the `arm-scmi` platform device. Platform teardown releases
`dev.fwnode`, but the SCMI probe populated only `dev.of_node`. With
`CONFIG_OF_DYNAMIC=y`, that leaves one reference outstanding each time
the generated device is released. The candidate fixes that imbalance on
its own and applies cleanly. [SCMI probe](/home/sasha/linux-
cve/drivers/firmware/arm_scmi/common.h:674) · [OF-node
assignment](/home/sasha/linux-cve/drivers/base/core.c:5354) · [Platform
release](/home/sasha/linux-cve/drivers/base/platform.c:597)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `firmware: arm_scmi`. Action verb `Set`. The stated
intent is to assign the transport’s firmware node to the generated SCMI
core device using platform-device helpers. |
| 1.2 | The complete upstream message has two trailers. `Signed-off-by:
Sudeep Holla <sudeep.holla@kernel.org>` and `Link:` pointing to the [v5
submission](https://patch.msgid.link/20260915-acpi_scmi_pcc-v5-1-
298579e9f359@kernel.org). |
| 1.3 | The author describes a missing firmware node on non-DT
transports and explains how ownership should balance at release. The
message gives no affected version, crash trace, reproducer, or observed
user symptom. |
| 1.4 | The change also fixes a DT reference leak that the message does
not name explicitly. The old helper already took the OF reference and
marked the node reused. The consequential change on this checkout is
making that reference visible to platform teardown. |

### Phase 2 — Diff and ownership

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/firmware/arm_scmi/common.h`, with four
insertions and one deletion in one hunk. It changes the
`__tag##_probe()` generated by `DEFINE_SCMI_TRANSPORT_DRIVER`. |
| 2.2 | Previously, every generated device used
`device_set_of_node_from_dev()`. The new DT branch calls
`platform_device_set_of_node_from_dev()`, which performs the same OF get
and reuse marking, then stores the corresponding handle in `dev.fwnode`.
The non-DT branch passes `dev_fwnode(dev)` to
`platform_device_set_fwnode()`. Assignment occurs after allocation and
before adding platform data or registering the device. |
| 2.3 | This is a reference-counting bug. The old DT path takes one
reference. The platform release path puts the raw `dev.fwnode`, which is
NULL on a freshly allocated device assigned through the old helper. With
the new helper, the put reaches `of_fwnode_put()` and then
`of_node_put()`. [Platform helpers](/home/sasha/linux-
cve/drivers/base/platform.c:732) · [OF firmware-node
operations](/home/sasha/linux-cve/drivers/of/property.c:1045) |
| 2.4 | The fix uses the ownership API documented for
`platform_device_alloc()`. It preserves the DT reuse flag and the
existing cleanup paths. Regression risk is low. The non-DT branch
received a host-side ownership check, but hardware behavior was not
tested locally. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame identifies `8b76a8c95930` as introducing the SCMI
assignment, first present in v6.12. The DT leak began with
`7b5b51b2b05c`, which changed platform release from
`of_node_put(dev.of_node)` to `fwnode_handle_put(dev.fwnode)`. Ancestry
places that change between v7.2 and v7.3-rc1 and confirms it is in this
checkout. |
| 3.2 | The candidate has no `Fixes:` trailer to follow. Inspecting the
actual release-path diff independently identifies `7b5b51b2b05c`. The
later `7d80509ff0da` retained the raw-fwnode put for OF devices. |
| 3.3 | Recent header changes include transport-instance handles,
supplier management, and teardown lookup. The candidate is patch 1 of 9.
Its DT fix stands alone. |
| 3.4 | `MAINTAINERS` names Sudeep Holla as SCMI maintainer. His path-
limited history includes fixes for transport teardown, OF-node
ownership, and mailbox error unwinding. [SCMI maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:26611) |
| 3.5 | The local tree contains both helper introductions,
`5b84ef0b029e` and `8877c06885ce`, and the required release semantics.
The later ACPI matching and PCC transport commits are unnecessary for
the DT fix. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched v5 patch 1/9 by patch ID. It found series
revisions v1 through v5. During v3 review, Jonathan Cameron questioned
combining two node setters. Sudeep Holla identified the ownership
problem, and Bartosz Golaszewski confirmed the platform helper’s
reference-counting contract. V4 adopted the helpers. The v5 changelog
concerns protocol enumeration elsewhere in the series. I found no
outstanding objection to patch 1 in the retrieved v5 thread. [V3 review]
(https://lore.kernel.org/all/20260824095121.00001b9c@oss.qualcomm.com/)
· [Helper discussion](https://lore.kernel.org/all/20260902-tireless-
steadfast-mongoose-cccac7@sudeepholla/) · [V5 cover letter](https://lore
.kernel.org/all/20260915-acpi_scmi_pcc-v5-0-298579e9f359@kernel.org/) |
| 4.2 | `b4 dig -w` listed Holla, SCMI reviewer Cristian Marussi,
Cameron, Breno Leitao, the Arm SCMI and Linux ARM lists, and Meta’s
kernel team. Cameron’s review is visible in the thread. The candidate
carries no formal review or test trailer. |
| 4.3 | The `Link:` leads to the patch submission. No separate user
report, affected-user count, or hardware reproduction of the DT leak was
verified. |
| 4.4 | Later patches add ACPI matching, convert SCMI core paths to
generic firmware nodes, and introduce the PCC transport. The checked-out
tree has four transport source files and no PCC driver. The ACPI feature
series supplies no prerequisite for this backport. [Series overview](htt
ps://lore.kernel.org/all/20260915-acpi_scmi_pcc-v5-0-
298579e9f359@kernel.org/) |
| 4.5 | I found no stable nomination in the retrieved discussion.
Dedicated stable-archive queries returned access or server errors, and a
separate web search returned no results. A separate stable-list
discussion remains unverified. |

### Phase 5 — Call paths

| Step | Record: |
|---|---|
| 5.1 | The sole changed function is the macro-generated transport
probe. The SCMI core’s own `scmi_probe()` is a separate function. |
| 5.2 | Four local drivers instantiate the macro, generating
`scmi_mailbox_probe`, `scmi_smc_probe`, `scmi_optee_probe`, and
`scmi_virtio_probe`. Each is a platform-driver probe callback. |
| 5.3 | The probe allocates the child, assigns its node, adds transport
data, and registers it. Failure in data attachment or registration calls
`platform_device_put()`. Successful setup registers a managed action
that calls `platform_device_unregister()` on teardown. Both paths
eventually use the platform release callback. [Probe and managed
cleanup](/home/sasha/linux-cve/drivers/firmware/arm_scmi/common.h:640) |
| 5.4 | A matching DT transport reaches this code during driver binding.
The local RK3562 description, for example, declares `arm,scmi-smc`,
which the SMC transport matches. Administrative unbind/rebind can repeat
the lifecycle. The driver-core bind controls have mode `0200`. No
unprivileged trigger was verified. [RK3562 SCMI node](/home/sasha/linux-
cve/arch/arm64/boot/dts/rockchip/rk3562.dtsi:209) · [SMC match
table](/home/sasha/linux-
cve/drivers/firmware/arm_scmi/transports/smc.c:301) · [Bind
controls](/home/sasha/linux-cve/drivers/base/bus.c:235) |
| 5.5 | Other generated platform devices already use
`platform_device_set_of_node_from_dev()`, including ChipIdea USB and the
RZ/G2L USB PHY reset driver. Within SCMI, protocol devices have a
separate ownership path and release callback. [ChipIdea
example](/home/sasha/linux-cve/drivers/usb/chipidea/core.c:882) · [SCMI
protocol-device release](/home/sasha/linux-
cve/drivers/firmware/arm_scmi/bus.c:401) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, and the Makefile
independently reported `7.3.6`. HEAD is `1a0388846138`. Both the old
SCMI call and the affected platform release implementation are present.
|
| 6.2 | `git apply --check --verbose` passed on the original upstream
diff. The local header and the candidate’s parent have the identical
blob `a5492dd90b417`. No backport adjustment is needed. |
| 6.3 | `659705f5eb37`, despite its similar subject, fixes references on
SCMI protocol devices in `bus.c` and `driver.c`. It does not repair the
generated platform device. Local source and path-limited history show no
equivalent fix for this assignment. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT.** The affected subsystem is Arm SCMI firmware
transport. The shared probe serves four transports, and the effect is
confined to systems using that path. |
| 7.2 | The latest 20 local SCMI commits include fixes for device
lifetime, receiver setup, registration rollback, and teardown races. The
specific release regression is dated independently by the platform-core
history in phase 3. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The verified impact is on DT-backed SCMI transports with
`CONFIG_OF_DYNAMIC=y`, where `of_node_get()` and `of_node_put()` operate
on a real reference count. With dynamic OF disabled, those operations
are stubs. [OF reference-count configuration](/home/sasha/linux-
cve/include/linux/of.h:127) |
| 8.2 | The imbalance occurs when a generated child is released after
node assignment, either during probe error unwinding or ordinary
transport teardown. It is deterministic and tied to the device
lifecycle. |
| 8.3 | **MEDIUM.** One reference remains per released child. An
outstanding reference can pin a dynamically allocated node. The OF
overlay teardown code explicitly diagnoses excess references on removed
overlay nodes. I verified the diagnostic in source, but did not observe
it on an SCMI system. No crash, corruption, or security impact was
established. [Dynamic OF-node release](/home/sasha/linux-
cve/drivers/of/dynamic.c:344) · [Overlay reference
check](/home/sasha/linux-cve/drivers/of/dynamic.c:532) |
| 8.4 | **Moderate benefit, low regression risk.** The patch restores
balanced teardown for existing hardware with a one-hunk change. It adds
no locking or public API and requires no companion patches. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the identifiable v7.3
regression, a reachable teardown path, a demonstrated reference
imbalance, existing platform helpers, and an exact patch fit. The
limiting evidence is severity and testing scope. The leak occurs at
device release, hardware incidence is unquantified, and the focused
tests did not exercise a running SCMI system.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Source inspection and a focused
host test verified reference balance and DT reuse marking. The patched
mailbox transport also passed two syntax checks. Hardware validation
remains unverified. |
| Fixes a real bug | PASS | The local acquire and release paths use
different fields. The candidate makes them refer to the same node. |
| Important issue | PASS | A repeatable kernel resource leak can prevent
dynamic-node reclamation. Severity is medium. |
| Small and contained | PASS | One hunk, one SCMI header, four
insertions and one deletion. |
| No new feature or API | PASS | The candidate uses existing helpers.
The PCC driver and ACPI matching changes are separate commits. |
| Applies to the local tree | PASS | Identical preimage and successful
`git apply --check`. |

**9.3 Record:** No exception category is needed. This qualifies as a
resource-lifetime fix.

**9.4 Record:** Backport the upstream commit by itself to v7.3.6.

### Verification

- **Phase 1.** Read the complete upstream commit, author, subject, body,
  and trailers with `git show`. Verified the candidate is reachable from
  the local upstream `origin/master` ref.
- **Phase 2.** Compared the parent and candidate diff and line counts.
  Read allocation, assignment, generic fwnode lookup, and release
  implementations. Confirmed generic lookup can derive the OF handle
  while platform release reads the raw field.
- **Phase 3.** Ran line-limited blame on SCMI and platform core,
  inspected the introducing diffs, and checked release-tag and HEAD
  ancestry with `git merge-base --is-ancestor`. Searched file history,
  author history, and `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig`, `b4 dig -a`, and `b4 dig -w`. Read the
  archived v3–v5 threads with `b4 mbox` and searched earlier threads for
  testing evidence. Direct web fetches failed, but b4 recovered the
  patch and review. The stable-list-specific search remained
  inconclusive.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  source inspection to trace the four callbacks, match tables, a board
  DTS, error unwinding, managed unregister, platform release, sysfs
  permissions, and sibling helper users.
- **Phase 6.** Checked `git describe HEAD`, Makefile version fields,
  file blob IDs, transport inventory, related fixes, and the unmodified
  diff with `git apply --check`. The initial sandbox mount failed
  because `/tmp` had exhausted its inodes. The checkout checks succeeded
  on retry.
- **Phase 7.** Examined the latest 20 path-limited SCMI commits and the
  subsystem maintainer entry.
- **Phase 8.** Checked OF reference-count configuration, kobject
  get/put, dynamic-node reclamation, and the overlay diagnostic. A
  temporary host test exercised the candidate’s assignment and the local
  setter and release function bodies with modeled low-level reference
  operations. DT, a counted generic fwnode, and NULL all passed.
- **Phase 9.** Checked the local stable rules. GCC syntax-checked the
  patched mailbox transport against local headers with OF disabled and
  with OF plus dynamic OF enabled. These were focused checks. A full
  kernel build, hardware teardown test, and field incidence remain
  unverified. [Stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

**YES**

 drivers/firmware/arm_scmi/common.h | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/arm_scmi/common.h b/drivers/firmware/arm_scmi/common.h
index a5492dd90b417..d717d5df1463c 100644
--- a/drivers/firmware/arm_scmi/common.h
+++ b/drivers/firmware/arm_scmi/common.h
@@ -671,7 +671,10 @@ static int __tag##_probe(struct platform_device *pdev)			       \
 		goto err_mem;						       \
 	}								       \
 									       \
-	device_set_of_node_from_dev(&spdev->dev, dev);			       \
+	if (dev_of_node(dev))						       \
+		platform_device_set_of_node_from_dev(spdev, dev);	       \
+	else								       \
+		platform_device_set_fwnode(spdev, dev_fwnode(dev));	       \
 									       \
 	strans.supplier = supplier;					       \
 	memcpy(&strans.desc, &(__desc), sizeof(strans.desc));		       \
-- 
2.53.0

