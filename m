Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874346;
	b=t5K5weRMooRjaOB5+SQVRckdd6SmFqWxWnsr5oRpc0qpv2/ODQIJXv5N+yU1UC6twmzJ
	 cQdximg061O6IAyrTgOojXR1fKyyfZIaoqpx5DODh6IcvedmTS1rjovGt9E7JzuinuR2x
	 rKnvdrO2uCkR0bntqZcuAnTkFZ2mDnzyv7Ej/7tWfN7dBwDWmoAiGm84jv13u0MMi+wXU
	 eptrJFr6SV2AWzWS3X9ZjosOWETGeYEybQOzrI0mjD3P8qdRLNf7n8+K/fuCj7FWEur1L
	 yyye+LNyfqpoUHEK4B5FFw64ohAuilepGpYtklOkPGB7fypKvm9SXME6GDz5pIClAOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=AewazyoUjsGXi6JJ8e02f5Ob0fy8YxQtm6SJnsz+VDs=;
	b=GBDfFR3U/BTcjrr8Qpahe/v0Ce1xVpNh9Fl6a120anRSrKK5PN6eU0F6ksTm0DKAtkPs
	 6uAGq3QsedjAbSry8jJK0MpiCJfCmEjtaXF9EHcoBOZS8v03Ideeu0In9+Ekf3UzMNIkZ
	 gqHYDUD+OYJZ/OeHhsHSeAfRszKFk9oVwAl+n/HNhEiEKi5oNeTkySOmXfhl/Ngng8Dbb
	 9kBqQwi0DEC7qa13F8XsICOX1E2vbOQUyul7YIyaD8j1tAcQ0Sjxx6IcVZqBFiGgswwTk
	 Dnwgkjb4tn+MeaIuOqqc3vpdXzjZ9+ibhuyRsrhKjomQfsDTWAefe2Gh69Slj9FhU2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYfCycVc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8790E609BFDD;
	Mon, 21 Dec 2026 17:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYfCycVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698B41F000DE;
	Mon, 21 Dec 2026 17:32:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874346;
	bh=AewazyoUjsGXi6JJ8e02f5Ob0fy8YxQtm6SJnsz+VDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oYfCycVcPgtzJWZCBAuDn4h38II3pRl4BRopJw2mLrWXdanoQRwa9oNkW5leYyjPa
	 DLFSDDrMMclUUrnJdwrIkIDPQPG00gNoF4KGECk7sZh8sUxT79tZXoq+XHC+Asd2gy
	 0Z07NuRnsYmWBL7SdLc6EzNuQni/zz2QGRHJL/yF63swcK2qyxJ/CJHUP+2QKwv8Qs
	 M4wZAczupZfc1gMcNfkLQRsmTWDJ/CBry9QFHCUEESIbDArCJLh1vvqzt1fhHTa6ih
	 A8eV9sJE61qfesxmqEfoBT8Z7Xesl/rW5onvxffqATeFRPKubI6wkTy+XK6hxqua9A
	 Ja+SA5ZtSr9EQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Abdurrahman Hussain <abdurrahman@nexthop.ai>,
	"Rob Herring (Arm)" <robh@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	robh+dt@kernel.org,
	frowand.list@gmail.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] of: property: add i2c-parent to fw_devlink supplier bindings
Date: Mon, 21 Dec 2026 11:58:46 -0500
Message-ID: <20261221171316.1184659-611-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Abdurrahman Hussain <abdurrahman@nexthop.ai>

[ Upstream commit 218ffd1a2cf31cfee63861f80ced0f2a534efe90 ]

Platform-device i2c muxes (i2c-mux-reg, i2c-mux-gpio, ...) reference
the bus they multiplex with an i2c-parent phandle and hold a reference
on that adapter from probe until remove. Unlike muxes that are clients
on the parent bus, they live outside the adapter's device hierarchy,
so nothing orders their teardown against it: if the adapter's device
is unbound first — e.g. while reverting a device-tree overlay whose
changeset attached the mux nodes before the controller nodes —
i2c_del_adapter() blocks forever in
wait_for_completion(&adap->dev_released), waiting for a reference that
is only dropped later in the same teardown sequence.

Teach fw_devlink about i2c-parent so the core creates the
corresponding device links: consumers are unbound before the parent
adapter's device, and probe ordering no longer needs -EPROBE_DEFER.

A plain DEFINE_SIMPLE_PROP() cannot be used because the property has
two incompatible layouts: the i2c mux bindings hold a list of bare
phandles (i2c-demux-pinctrl takes several), while toshiba,tc9563 holds
a single phandle followed by an i2c slave-address cell. The two forms
are indistinguishable in the flattened tree, and a 0-cell parse of the
tc9563 form would read the slave address as a phandle, linking the
consumer to whatever node happens to carry that phandle value. Use a
custom parser that only takes entry 0 for toshiba,tc9563 nodes.

Signed-off-by: Abdurrahman Hussain <abdurrahman@nexthop.ai>
Link: https://patch.msgid.link/20260815-b4-of-property-add-i2c-parent-v3-1-c22588b6482a@nexthop.ai
Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `218ffd1a2cf3` to the checked-out Linux v7.3.6 tree.** A
bound platform I²C mux holds its parent adapter alive. If overlay
removal reaches the controller first, the controller waits for a
reference that the mux would release later in the same teardown. The
patch gives the driver core the missing dependency so it can unbind the
mux first. It applies cleanly. I compiled the patched file and tested
the parser, but did not run an end-to-end overlay removal.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `of: property`. Action `add`. The commit
  makes `fw_devlink` recognize `i2c-parent` as a supplier reference.
- **1.2 Record:** The complete trailers are `Signed-off-by: Abdurrahman
  Hussain <abdurrahman@nexthop.ai>`, the `Link:` to v3, and `Signed-off-
  by: Rob Herring (Arm) <robh@kernel.org>`. There are no reporter,
  tester, reviewer, acknowledgement, `Fixes:`, or stable trailers.
  [Linked submission](https://patch.msgid.link/20260815-b4-of-property-
  add-i2c-parent-v3-1-c22588b6482a@nexthop.ai)
- **1.3 Record:** The author identifies the blocked operation, the exact
  wait in `i2c_del_adapter()`, and the teardown order that prevents
  completion. The body gives no affected version, stack trace, or test
  result. It also explains the two encodings of `i2c-parent`.
- **1.4 Record:** This is an explicit hang fix under an additive
  subject. Probe ordering is a secondary benefit. Teardown ordering is
  the reason to backport it.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/of/property.c`, **+17/−0** in two
  hunks. The patch adds one static function, `parse_i2c_parent()`, and
  one entry in `of_supplier_bindings[]`.
- **2.2 Record:** The first hunk resolves each bare phandle by index.
  For `pci1179,0623`, it resolves only index zero, because the next cell
  is an I²C address. The second hunk registers the parser for normal
  firmware dependency discovery. Previously the table had no parser for
  this property.
- **2.3 Record:** The bug is a device-lifetime ordering error. The mux
  correctly takes and releases its reference. The missing dependency
  lets the controller enter removal before the mux releases it. The
  patch uses existing device-link machinery to order those two
  operations. [Mux reference and release](/home/sasha/linux-
  cve/drivers/i2c/muxes/i2c-mux-reg.c:182) · [Adapter release
  wait](/home/sasha/linux-cve/drivers/i2c/i2c-core-base.c:1845)
- **2.4 Record:** The parser matches the local bindings and follows the
  existing reference convention. `of_link_property()` drops each
  returned node reference after attempting the link. The main regression
  risk is changed probe or power-management ordering for devices
  declaring `i2c-parent`. The compatible check addresses the concrete
  false-link risk identified in review. [OF link
  loop](/home/sasha/linux-cve/drivers/of/property.c:1603) · [TC9563
  binding](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/pci/toshiba,tc9563.yaml:46)

### Phase 3 — Git history

- **3.1 Record:** There is no single line to blame for an omitted
  binding. The GPIO mux’s DT parent lookup and probe-to-remove reference
  lifetime were present in `9b7a0c40de6c5`, first released in v3.8.
  Overlay support arrived in `7518b5890d8ac`, first released in v3.19.
  The register mux had the same lifetime in its initial commit
  `b3fdd32799d83`, first released in v4.3. The adapter completion wait
  traces to the initial Git import. These are component histories. The
  first release on which someone observed the hang is unverified.
- **3.2 Record:** No `Fixes:` target to follow. I verified the relevant
  historical commits are ancestors of this checkout.
- **3.3 Record:** The local file history includes an analogous supplier
  addition for `mmc-pwrseq` (`04657c4060ef4`) and an unrelated
  reference-parser fix (`f36cb64bd39de`). The candidate is a standalone
  patch.
- **3.4 Record:** Hussain has prior changes to the register mux
  (`3279986bfeb8b`) and several OF overlay fixes in this tree.
  `MAINTAINERS` lists Rob Herring and Saravana Kannan for `drivers/of/`.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:20455)
- **3.5 Record:** The parser helpers, indexed callback, supplier table,
  and overlay `fw_devlink` refresh all exist locally. The candidate’s
  parent differs from the local `property.c` at only three unrelated
  boolean returns. No prerequisite backport was identified.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched the exact patch ID. It found v1, v2
  and v3. In v1 review, Rob Herring requested custom parsing for the
  trailing address and accepted the author’s rationale for a compatible-
  specific check. Review of v2 caught the incorrect compatible string.
  V3 uses the binding’s actual `pci1179,0623` value. I found no
  outstanding technical objection or stable nomination in those threads.
  [Rob’s v1 review](https://lore.kernel.org/all/20260814181510.GH1981719
  -robh@kernel.org/) · [V2 review](https://lore.kernel.org/all/202608152
  34819.BA8731F000E9@smtp.kernel.org/) · [V3
  thread](https://lore.kernel.org/all/20260815-b4-of-property-
  add-i2c-parent-v3-1-c22588b6482a@nexthop.ai/)
- **4.2 Record:** `b4 dig -w` confirmed both OF maintainers were
  addressed, with `devicetree` and `linux-kernel` copied. Herring gave
  technical feedback and applied v3 upstream. Kannan’s retrieved reply
  concerned review-email recipients. [Maintainer reply](https://lore.ker
  nel.org/all/178967195044.3153967.12195554835318788893.robh@kernel.org/
  )
- **4.3 Record:** The commit link leads to the submission. An archive
  search for `i2c-parent` and `dev_released` returned the patch
  revisions and replies. I found no independent incident report,
  affected-user count, or hardware test result.
- **4.4 Record:** Each revision was a single patch. V3 was the latest
  revision found and matched the committed diff.
- **4.5 Record:** Stable-list searches by subject and by failure
  mechanism returned no messages. The decision rests on the local code
  and the demonstrated parser behavior.

### Phase 5 — Code semantics

- **5.1 Record:** `parse_i2c_parent()` is the only new function. The
  other change is its callback-table entry.
- **5.2 Record:** `device_add()` invokes `fw_devlink_link_device()` for
  a newly associated firmware node. Firmware-tree parsing invokes the OF
  `add_links` operation, and `of_fwnode_add_links()` passes each
  property to `of_link_property()`. That loop is the parser’s caller.
  This occurs during device discovery. [Driver-core
  entry](/home/sasha/linux-cve/drivers/base/core.c:3758) · [OF
  callback](/home/sasha/linux-cve/drivers/of/property.c:1670)
- **5.3 Record:** The parser calls `strcmp()`,
  `of_device_is_compatible()`, and `of_parse_phandle()`. The surrounding
  code creates firmware links, which the driver core can convert into
  managed device links. On supplier unbind, the core detaches active
  consumers before invoking the supplier’s remove callback. [Link
  conversion](/home/sasha/linux-cve/drivers/base/core.c:2176) ·
  [Consumer-first unbind](/home/sasha/linux-cve/drivers/base/dd.c:1334)
- **5.4 Record:** `of_overlay_remove()` emits changeset removal
  notifications in reverse order. The OF platform notifier unregisters
  the corresponding platform device. A concrete controller, `i2c-gpio`,
  calls `i2c_del_adapter()` from remove. Both the register and GPIO mux
  drivers hold an adapter reference until their own remove callbacks.
  Administrative driver unbind also reaches this path. [Reverse
  notification loop](/home/sasha/linux-cve/drivers/of/dynamic.c:840) ·
  [Platform removal](/home/sasha/linux-cve/drivers/of/platform.c:761) ·
  [Controller removal](/home/sasha/linux-
  cve/drivers/i2c/busses/i2c-gpio.c:646)
- **5.5 Record:** The pinctrl and general-purpose mux drivers also
  consume `i2c-parent` and release a parent adapter on removal. The
  pinctrl **demux** explicitly iterates multiple parents.
  Unconditionally stopping after the first cell would lose legitimate
  dependencies. [Demux iteration](/home/sasha/linux-
  cve/drivers/i2c/muxes/i2c-demux-pinctrl.c:215)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe --exact-match HEAD` returned **v7.3.6**,
  at `1a0388846138`. The source contains the affected drivers, adapter
  wait, and overlay notification path. The checked-out `.config`
  disables OF, so that particular build does not exercise the bug. The
  tree supports affected OF configurations.
- **6.2 Record:** `git apply --check --verbose` succeeded against the
  checkout. I also applied the exact diff to a temporary copy of the
  v7.3.6 file and compiled it against the local kernel headers with OF
  enabled. No adjustment was needed.
- **6.3 Record:** The local supplier table has no `i2c-parent` entry.
  Neither example mux driver creates an equivalent device link itself.
  The existing overlay refresh rechecks dependencies but cannot infer a
  property the parser does not recognize. [Local supplier
  table](/home/sasha/linux-cve/drivers/of/property.c:1541) · [Overlay
  refresh](/home/sasha/linux-cve/drivers/of/overlay.c:976)

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT.** The change is in shared OF dependency
  discovery. Its behavioral scope is DT devices declaring this property.
  A local hardware example is the i.MX8QXP MEK, whose GPIO mux names a
  separate I²C controller as its parent. This establishes use of the
  topology, not an incident on that board. [Board
  description](/home/sasha/linux-
  cve/arch/arm64/boot/dts/freescale/imx8qxp-mek.dts:67)
- **7.2 Record:** The latest 20 local `drivers/of/` commits include
  overlay, IRQ, and reference-lifetime fixes. The subsystem is active,
  while the affected mux lifetime predates those changes.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is DT systems with a bound mux
  outside its supplier’s device hierarchy. The overlay scenario
  additionally requires overlay support. The fix provides teardown
  ordering where `fw_devlink` enforces managed dependencies. `off` and
  `permissive` do not provide that guarantee. [Device-link
  modes](/home/sasha/linux-cve/drivers/base/core.c:1719)
- **8.2 Record:** Controller-first teardown while the mux still holds
  the adapter is sufficient. A narrow race window is unnecessary. Manual
  sysfs unbind is owner-write-only (`0200`). I verified no unprivileged
  trigger or field frequency. [Unbind attribute](/home/sasha/linux-
  cve/drivers/base/bus.c:235)
- **8.3 Record:** **CRITICAL for the affected teardown operation.** The
  adapter waits without a timeout, and the same removal sequence cannot
  advance to the mux callback that would satisfy the wait. The evidence
  establishes a hung operation. It does not establish a machine-wide
  freeze, corruption, or privilege escalation.
- **8.4 Record:** **High benefit on affected systems, low regression
  risk.** The dependency reflects a reference the drivers already hold.
  The change is confined to one property, but it does alter ordering for
  its users. The exact parser passed ten checks, including a three-
  parent list and a TC9563 address deliberately equal to another node’s
  valid phandle.

### Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for backporting is the locally verified wait
  and reference lifetime, reverse teardown order, existing driver-core
  remedy, reviewed binding distinction, clean application, successful
  compilation, and parser tests. The main counterweight is the wider
  ordering effect on `i2c-parent` consumers. End-to-end hardware
  behavior and incident frequency remain unverified.
- **9.2 Record:** The requested criteria, checked against the [local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:12), are below.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The ordering follows the
reference lifetime. The patched file compiled and all ten focused parser
checks passed. Hardware teardown was not tested. |
| Fixes a real user-affecting bug | PASS | Controller removal can wait
for a reference held by a mux scheduled for later removal. |
| Important issue | PASS | An administrative unbind or overlay teardown
can hang indefinitely. |
| Small and contained | PASS | One file, 17 additions, two hunks. |
| No new feature or API | PASS | Uses an existing DT property and
existing internal device-link APIs. |
| Applies to this tree | PASS | Exact diff applies to v7.3.6 and the
patched translation unit compiles. |

- **9.3 Record:** No exception is needed. This qualifies under the
  ordinary stable rule for a hang.
- **9.4 Record:** The benefit of correcting a verified teardown
  dependency outweighs the limited ordering risk on this checkout.

### Verification

- **Phase 1:** Matched the subject in path-limited Git history and read
  the full commit body and trailers with `git show`.
- **Phase 2:** Checked the two hunks and `--numstat`. Compared the
  parser with the local single-phandle, multi-parent, and TC9563 schemas
  and the OF node-reference contract.
- **Phase 3:** Ran line-limited blame on the table, mux release paths,
  and adapter wait. Read the historical changes and checked release
  boundaries with `git merge-base --is-ancestor`. Examined file, author,
  and prerequisite history using path-limited queries.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Direct web
  retrieval failed, and a direct archive request returned HTTP 403. `b4`
  and `lei` successfully retrieved the original correspondence. I read
  all three revision threads and checked the separate bug and stable-
  list search results.
- **Phase 5:** Semcode was unavailable. Used source searches and
  function-body inspection to trace parser dispatch, link creation,
  probe gating, consumer unbind, overlay reversal, controller removal,
  and mux reference release.
- **Phase 6:** Checked the exact Git tag, Makefile version, `.config`,
  local table, and candidate-parent diff. Ran the patch applicability
  and whitespace checks, applied it to a temporary source copy, compiled
  `property.o`, and confirmed the object contains `parse_i2c_parent` and
  `of_supplier_bindings`.
- **Phase 7:** Checked `MAINTAINERS`, the latest 20 path-limited
  subsystem commits, and an in-tree board description using the relevant
  topology.
- **Phase 8:** Read the device-link mode flags, unbind permissions,
  adapter release callback, and completion wait. Ran the candidate
  parser in a host-side harness using compiled DT data and libfdt-backed
  helper adapters. All ten checks passed. This tested parser decisions,
  not kernel teardown.
- **Phase 9:** Compared those results with the local stable rules.
  Independent hardware testing, field incidence, and unprivileged
  reachability were not established or used to justify the verdict.

**YES**

 drivers/of/property.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 72cf12907de03..9bf3bc0a5f38a 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1471,6 +1471,22 @@ static struct device_node *parse_gpio_compat(struct device_node *np,
 	return sup_args.np;
 }
 
+static struct device_node *parse_i2c_parent(struct device_node *np,
+					    const char *prop_name, int index)
+{
+	if (strcmp(prop_name, "i2c-parent"))
+		return NULL;
+
+	/* tc9563 (pci1179,0623) is <phandle addr>; every other user is bare phandles */
+	if (of_device_is_compatible(np, "pci1179,0623")) {
+		if (index)
+			return NULL;
+		return of_parse_phandle(np, prop_name, 0);
+	}
+
+	return of_parse_phandle(np, prop_name, index);
+}
+
 static struct device_node *parse_interrupts(struct device_node *np,
 					    const char *prop_name, int index)
 {
@@ -1562,6 +1578,7 @@ static const struct supplier_bindings of_supplier_bindings[] = {
 	{ .parse_prop = parse_resets, },
 	{ .parse_prop = parse_leds, },
 	{ .parse_prop = parse_backlight, },
+	{ .parse_prop = parse_i2c_parent, },
 	{ .parse_prop = parse_panel, },
 	{ .parse_prop = parse_msi_parent, },
 	{ .parse_prop = parse_pses, },
-- 
2.53.0

