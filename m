Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874135;
	b=XLe8v2Z9D+fY1P12nJVi46dCPJ8rcxwVFNhVrLa1VhhBXR7bJ0DNXM9aJTvWECi6lVb5
	 mbHCvvUEsXXIBVUNrthGmGkZuj2Jp2tUmgqxWqp9aMSmaKGyk4UvUhHsjl6XgT5k0G3CN
	 8C4FtEijnMUwVOFxtaERfJKkSUhQKxMWQdcUhnX5uhSd0l9ISPNfl7KKonxomPf0zxxmd
	 PD+k90r4jc6Ku7ku1bXMALvXS2+N9TWn7XwCnsjHfEGXLjYYmIouDxLSqEbTjVUjg6bUV
	 7/8p6x6W6PlN4I1Anxv9iEkR2C4dEYZAjDeUMHhODY5+npEAM8zOt/itlfp49HWR9pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GUX5+fAxN8i93BO6lyVCHWKJuoa9uptftgkhtEX1qgg=;
	b=LGGoC6og2JnNx9HQplcE1KuwrAIA3PGt1eg4lvrI5Dp2fG/RPmSiGULL7NBWc7ZgwYwR
	 PsoAdISMZuTl/uYUisrYhzoFMfgpuyI/VkJXLgHlK1j3J/5mMhk2CmhL253CqSzB5859O
	 qaf9pMJfBDBN5iZ9lroZKA97EPZEkcuKBBcJt5acPI6GY/aLniN8R8GxvsSH+OttB6DmN
	 QombfYSWzwvJ6nksFqnTsWrCn49VpatGTppZ6JHh3FckhhkvTzjLdmzG9sCnJeJfhXK4h
	 jDpdC0XDFr21XAoeGmR92nzust2Z6JC4zU7ZPc6TCzVdfUKbVlH0gXtL136yQSOaHfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P/X4EpkZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A029606A69C;
	Mon, 21 Dec 2026 17:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/X4EpkZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573241F000DB;
	Mon, 21 Dec 2026 17:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874135;
	bh=GUX5+fAxN8i93BO6lyVCHWKJuoa9uptftgkhtEX1qgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P/X4EpkZHlEGjE19C9E2iYXdSjxI8SJ4bEVuYgvwqu69HsSdeU/TmAZ74VrxpQgR9
	 0TEcZeNurcUhh62f6qXUmwVY36dcIvF3ftWlqXzuH3T2q7BB4xi6qmsodx6GGSoqYp
	 JUOFJqBD5qa65JMHPoXn9+pGqQ4fUTQu3RcZ4KNI61JNXZ1yws0NhSvfxRYgN/BhAA
	 AnvbGIw6j8jwUnAqAMEpSDoIwQc1ZPHeQcoiJKkC0SKiUx+RVzjiiLpTb2GdTOrKKY
	 egRIAWTIMjw4Aszc/Mks6eEt3qVEtbhOfJvHUVMi7vlQbdDm+POiTvy6lWfEcZx72T
	 eNniU4CHiJp+Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sven Peter <sven@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] usb: typec: tipd: Disable mode control for CD321x
Date: Mon, 21 Dec 2026 11:56:52 -0500
Message-ID: <20261221171316.1184659-497-sashal@kernel.org>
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

From: Sven Peter <sven@kernel.org>

[ Upstream commit 052024d03b263b7e649021f3e02098928aea249c ]

Apple's CD321X firmware controls which alternate mode is entered and
cannot be influenced from Linux. Set the no_mode_control capability to
accurately reflect this to the typec subsystem.

Signed-off-by: Sven Peter <sven@kernel.org>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Link: https://patch.msgid.link/20260906-b4-tipd-mode-ctrl-v1-1-71032eaaa452@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `052024d03b263` to the checked-out Linux v7.3.6 tree.** On
Apple CD321x ports, userspace can write a DisplayPort or Thunderbolt
`priority` and read the new value back, even though the controller
firmware chooses the mode independently. The patch removes that
misleading control. It applies cleanly, the patched driver object
builds, and a focused before-and-after test confirmed that only CD321x
loses the `priority` attribute. [Local priority write
handler](/home/sasha/linux-cve/drivers/usb/typec/class.c:502) ·
[Firmware behavior described by the
author](https://lists.openwall.net/linux-kernel/2026/09/06/453)

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `usb: typec: tipd`. Action `Disable`. The
  subject refers to Linux control over the choice of alternate mode on
  CD321x.
- **1.2 Record:** `Signed-off-by: Sven Peter <sven@kernel.org>`,
  `Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>`,
  `Link: https://patch.msgid.link/20260906-b4-tipd-mode-
  ctrl-v1-1-71032eaaa452@kernel.org`, `Signed-off-by: Greg Kroah-Hartman
  <gregkh@linuxfoundation.org>`. These are the complete commit trailers.
- **1.3 Record:** The author explains that CD321x firmware decides which
  alternate mode to enter. The driver omits the capability that tells
  the Type‑C core about that restriction. The message gives no affected
  version, crash, reproduction procedure, or user report. [Original
  submission](https://lists.openwall.net/linux-kernel/2026/09/06/453)
- **1.4 Record:** This is a user-visible correctness fix. The local code
  supplies the symptom omitted from the subject: sysfs accepts a mode
  preference the hardware cannot honor.

## Phase 2 — Diff

- **2.1 Record:** One file, `drivers/usb/typec/tipd/core.c`, **3
  insertions, 0 deletions**. One function changes,
  `tps6598x_register_port()`. The other two hunks change a private
  structure and a static device-data initializer.
- **2.2 Record:** Hunk 1 gives `struct tipd_data` a `no_mode_control`
  field. Hunk 2 copies it into the previously zero-initialized
  `typec_cap` during normal port registration. Hunk 3 sets it to `true`
  in `cd321x_data`. The other static variant initializers retain their
  zero default.
- **2.3 Record:** The bug is an inverted capability default. The class
  computes `port->mode_control = !cap->no_mode_control`. The omitted
  driver assignment therefore advertises OS control. Setting the flag
  makes the class hide the port alternate-mode `priority` file.
  [Capability consumer](/home/sasha/linux-
  cve/drivers/usb/typec/class.c:2870) · [Attribute
  visibility](/home/sasha/linux-cve/drivers/usb/typec/class.c:533)
- **2.4 Record:** Regression risk is low. The patch adds no controller
  command, locking, allocation, or error path. Its observable
  compatibility effect is that software enumerating CD321x port modes
  will no longer find `priority`.

## Phase 3 — Git history

- **3.1 Record:** Blame attributes the zero-initialized registration
  helper to `8f999ce60ea3d` and CD321x DisplayPort/Thunderbolt
  registration to `7b1d318506839`, present by v6.18. The user-visible
  `priority` mismatch dates to the v7.0 development cycle:
  `dfd7b082c0a22` added the mode-control capability and `027b304ca3f69`
  exposed alternate-mode priority. Both are ancestors of this checkout.
- **3.2 Record:** There is no `Fixes:` target. I traced the relevant
  commits through blame and checked their ancestry directly.
- **3.3 Record:** Recent local changes include `e24e3370356bd`,
  correcting CD321x Thunderbolt VDOs, and `88c7e458af53f`, initializing
  a partner descriptor. Neither supplies the missing capability. The
  candidate is standalone.
- **3.4 Record:** Sven Peter is listed as an ARM/Apple maintainer. His
  prior TIPD changes include registering the two CD321x port modes and
  fixing their Thunderbolt VDOs. Heikki Krogerus, who reviewed this
  patch, is the listed USB Type‑C class maintainer. [Apple
  maintainers](/home/sasha/linux-cve/MAINTAINERS:2620) · [Type‑C class
  maintainer](/home/sasha/linux-cve/MAINTAINERS:28414)
- **3.5 Record:** The required driver match data, shared registration
  helper, public capability field, and class consumer all exist locally.
  No prerequisite backport is needed.

## Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the patch by patch ID. `-a` found one
  standalone v1 dated September 6, 2026. The retrieved thread contained
  the submission and Krogerus’s September 7 review. His reply gave
  `Reviewed-by` without a change request, objection, test report, or
  stable nomination. [Submission](https://lore.kernel.org/linux-
  usb/20260906-b4-tipd-mode-ctrl-v1-1-71032eaaa452@kernel.org/) ·
  [Review reply](https://lists.openwall.net/linux-
  kernel/2026/09/07/1667)
- **4.2 Record:** `b4 dig -w` and the message headers showed Heikki
  Krogerus and Greg Kroah-Hartman as direct recipients. The Asahi, Linux
  USB, and Linux kernel lists were copied, along with the author.
- **4.3 Record:** The `Link:` points to the patch submission. The thread
  and subject search yielded no separate incident report, measured
  severity, or affected-user count.
- **4.4 Record:** The separately posted Apple USB4/Thunderbolt series
  includes work to publish partner alternate modes. The local CD321x
  driver already registers the **port** modes that expose `priority`, so
  that series is unnecessary for this fix. [Separate
  series](https://lore.landau.one/lkml/20260906-b4-apple-soc-
  tbt-v2-0-1f80085f93fb@kernel.org/T/) · [Local port-mode
  registration](/home/sasha/linux-
  cve/drivers/usb/typec/tipd/core.c:1287)
- **4.5 Record:** Searches for CD321x mode control or alternate-mode
  priority found no stable-specific nomination or objection. Direct Lore
  web access returned HTTP 403. The stable-scoped public-inbox search
  returned its no-match response. This establishes what the searches
  found, not an exhaustive mailing-list history.

## Phase 5 — Code semantics

- **5.1 Record:** `tps6598x_register_port()` is the only modified
  function. No function is added.
- **5.2 Record:** During I²C probe, `apple,cd321x` selects
  `cd321x_data`. Probe calls its `register_port` callback,
  `cd321x_register_port()`, which calls the modified helper. TPS6598x
  and TPS66993 use the helper directly. TPS25750 has a separate
  registration function. [Probe dispatch](/home/sasha/linux-
  cve/drivers/usb/typec/tipd/core.c:1887) · [Variant callbacks and match
  table](/home/sasha/linux-cve/drivers/usb/typec/tipd/core.c:2022)
- **5.3 Record:** The helper reads `TPS_REG_SYSTEM_CONF`, fills
  `typec_cap`, and calls `typec_register_port()`. The CD321x wrapper
  then registers DisplayPort and Thunderbolt alternate modes.
  Separately, `cd321x_typec_update_mode()` configures the mux from
  controller-reported status. [Registration helper](/home/sasha/linux-
  cve/drivers/usb/typec/tipd/core.c:1236) · [Controller-status
  handling](/home/sasha/linux-cve/drivers/usb/typec/tipd/core.c:675)
- **5.4 Record:** Successful port-mode registration exposes `priority`
  through `typec_altmode_attr_is_visible()`. A valid write reaches
  `priority_store()` and `typec_mode_set_priority()`, updates the
  class’s stored priority, and returns the write length. The CD321x
  mode-handling path does not consume that priority. The patch hides
  `priority`; the visibility rule for the port’s own `active` file still
  returns its existing permissions. [Priority update and visibility
  logic](/home/sasha/linux-cve/drivers/usb/typec/class.c:475)
- **5.5 Record:** UCSI provides a local precedent. It sets
  `no_mode_control` when its firmware lacks
  `UCSI_CAP_ALT_MODE_OVERRIDE`. [UCSI capability
  assignment](/home/sasha/linux-cve/drivers/usb/typec/ucsi/ucsi.c:1897)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138e`; the Makefile independently reports 7.3.6. This
  checkout has the faulty driver default and the class code that exposes
  `priority`.
- **6.2 Record:** `git apply --check --verbose` passed. Two hunks moved
  by line offsets of −2 and +1. The patch also applied to a temporary
  copy of the driver from `HEAD`, where Kbuild produced `tps6598x.o`. No
  backport edits were needed.
- **6.3 Record:** The path-limited history search found no equivalent
  TIPD fix. Direct inspection and the before-patch visibility test
  confirmed that this checkout still exposes the attribute.

## Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, in the requested classification. The
  affected code is the Apple CD321x variant of the USB Type‑C TIPD
  controller driver. The device-tree match and Apple board descriptions
  identify the hardware population. [Driver match](/home/sasha/linux-
  cve/drivers/usb/typec/tipd/core.c:2101) · [Example Apple
  board](/home/sasha/linux-
  cve/arch/arm64/boot/dts/apple/t8112-j415.dts:79)
- **7.2 Record:** The Type‑C subsystem is active. Its 20 most recent
  local path-history entries include TIPD, UCSI, TCPM, and Type‑C port-
  mapper fixes.

## Phase 8 — Impact and risk

- **8.1 Record:** Affected users have a CD321x port bound to the TIPD
  driver, built under `CONFIG_TYPEC_TPS6598X`.
- **8.2 Record:** The misleading attribute appears on successful
  registration of the port modes, without a cable event or timing race.
  Ordinary users can see it. Its default `0644` permissions restrict
  writes to the owner. [Attribute declaration](/home/sasha/linux-
  cve/drivers/usb/typec/class.c:522) · [Permission
  definition](/home/sasha/linux-cve/include/linux/device.h:210)
- **8.3 Record:** **LOW severity.** Software can report a successful
  preference change even though firmware retains the choice. The
  evidence establishes an incorrect control interface. It establishes no
  crash, data loss, security impact, or failed display connection.
- **8.4 Record:** **Modest benefit, very low regression risk.** Removing
  a demonstrably ineffective setting is worthwhile because the change is
  confined to the affected hardware and uses the class’s existing
  mechanism.

## Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the observable sysfs
  mismatch, the driver’s status-driven mode handling, subsystem-
  maintainer review, clean application, successful compilation, and the
  visibility test. Limiting factors are the narrow hardware population
  and low failure severity. Physical CD321x testing and the number of
  users who encountered the problem remain unverified.
- **9.2 Record:** The six requested stable criteria are evaluated below.
  The local rules expressly include hardware quirks among qualifying
  problems. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The flag matches documented
firmware behavior. The patched object built, and the focused visibility
test passed. |
| Fixes a real user-visible bug | PASS | Sysfs accepts and displays a
preference CD321x firmware cannot honor. |
| Important enough for stable | PASS | A hardware-specific correction
removes a false writable control. Severity is low. |
| Small and contained | PASS | Three additions in one driver file. |
| No new feature or API | PASS | Uses an existing Type‑C capability and
existing visibility logic. |
| Applies to this checkout | PASS | Clean application to v7.3.6 with
line offsets only. |

- **9.3 Record:** Hardware-specific capability correction for an
  existing controller, within the hardware-quirk exception.
- **9.4 Record:** The demonstrated userspace benefit and narrow, tested
  effect justify backporting to v7.3.6.

## Verification

| Phase | Checks performed and results |
|---|---|
| 1 | Matched the subject and supplied blob IDs to `052024d03b263`. Read
the complete Git message and trailers. |
| 2 | Inspected `git show --numstat`, all three hunks, each variant
initializer, and the class flag consumers. Confirmed `+3/−0` and the
polarity of the flag. |
| 3 | Ran line-limited blame on the driver and class, inspected the
originating commits, checked release and `HEAD` ancestry with `git
merge-base --is-ancestor`, and reviewed path-limited file and author
histories. These establish the v7.0-era mismatch and local
prerequisites. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both mbox messages and
the archived reviewer reply. Cross-checked the separate Apple series and
searched for reports and stable discussion. Direct web archive access
failed; `b4` retrieved the original thread. The stable-scoped search
yielded no match. |
| 5 | Used local source searches and function reads to trace I²C match
data, registration, both port modes, sysfs visibility, the priority
setter, firmware-status handling, and the UCSI precedent. |
| 6 | Checked the tag, Makefile, local source, and file history. Dry-ran
the upstream patch, applied it to a temporary `HEAD` copy, and compiled
the patched x86-64 driver object against the prepared v7.3.6 headers
with Type‑C and role-switch support enabled for the compile. `nm`
confirmed both registration functions in the object. The reviewed source
files remained clean. |
| 7 | Checked `MAINTAINERS`, the driver Kconfig and Makefile, Apple
device trees, and the last 20 local Type‑C commits. |
| 8 | Checked the documented `priority` ABI, the `0644` permission
definition, and the successful write path. A host-side test using the
source capability assignments and actual class visibility callback, with
device objects stubbed, returned `0644` before and hidden after for
CD321x. TPS6598x, TPS66993, and TPS25750 returned `0644` in both runs. |
| 9 | Compared those results with the checked-out stable rules and
confirmed upstream ancestry. No physical CD321x runtime test or
independently reported incident was verified. |

**YES**

 drivers/usb/typec/tipd/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/typec/tipd/core.c b/drivers/usb/typec/tipd/core.c
index 4835391851778..02539378ffeda 100644
--- a/drivers/usb/typec/tipd/core.c
+++ b/drivers/usb/typec/tipd/core.c
@@ -150,6 +150,7 @@ struct tipd_data {
 	irq_handler_t irq_handler;
 	u64 irq_mask1;
 	size_t tps_struct_size;
+	bool no_mode_control;
 	void (*remove)(struct tps6598x *tps);
 	int (*register_port)(struct tps6598x *tps, struct fwnode_handle *node);
 	void (*unregister_port)(struct tps6598x *tps);
@@ -1249,6 +1250,7 @@ tps6598x_register_port(struct tps6598x *tps, struct fwnode_handle *fwnode)
 	typec_cap.driver_data = tps;
 	typec_cap.ops = &tps6598x_ops;
 	typec_cap.fwnode = fwnode;
+	typec_cap.no_mode_control = tps->data->no_mode_control;
 
 	switch (TPS_SYSCONF_PORTINFO(conf)) {
 	case TPS_PORTINFO_SINK_ACCESSORY:
@@ -2025,6 +2027,7 @@ static const struct tipd_data cd321x_data = {
 		     APPLE_CD_REG_INT_DATA_STATUS_UPDATE |
 		     APPLE_CD_REG_INT_PLUG_EVENT,
 	.tps_struct_size = sizeof(struct cd321x),
+	.no_mode_control = true,
 	.remove = cd321x_remove,
 	.register_port = cd321x_register_port,
 	.unregister_port = cd321x_unregister_port,
-- 
2.53.0

