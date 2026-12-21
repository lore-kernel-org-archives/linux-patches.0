Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875160;
	b=hVK6AvqoDN40Gu9O7eonSoYJ/Ox9HOGvr7y+OK+uWZBTkV/G2RcSgGOWwIb7v9SAU9hm
	 fIt3gSTVz23rvYsizEcj1vtMhmWtbWdqd3/J9gWp2PzK0KbQR3E2jCak4dHC16At4P13l
	 YnYG85VreUHNfKOx1UGwO0CQseuEEwc+QdZnkWkruKB6T4XJ0g6ymHbwiJqhtM33d/nrm
	 kMWUGPqyWSGxfcG9sITwpJzWMSO7y67aKtmfffggV1vgp8OBGaNz4RLQ+6xWSQcTpMyPR
	 HqUtg+rwvkFiL5J7dGXzcQjVUdoacGcyC20gGWA1TBccFOE7MnkcKPNN82JYMCfb+BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875160;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=lyekqhHjy1LJBZ8B3PmjtyP3Sd5OnpZphHarus3OXvM=;
	b=kEvKkXXVCSaAoSR0O6FaeuECioaAIpJsqpHk/IQcBFG9RCZq2HoHM277K2p5qP56wCrH
	 D2CGyLpd/MjGDKJuc6QNOFVgHr6Niv9JUP4ISOt5+a5w9sWBp5Nug4EhUqNxFjUvfuPgs
	 QYSPIx1GCgwlnalq7ykwboDvehoH+LhsgXrmBz3oF6ZpAHea4HQW575XQJNT9YfYb9RF/
	 +GUUSDJ1GTlCJDiL2qhDRBTiobRwA5vG6RJmQ6Z+0poeZvDHlTYBHzAVxukBP8RTkUr1y
	 OSZXKo1sTAMwtK8oiNenpXwrZiSaHeUbSW3H2oKkrDM66KTMZYIq8mj3lER/2s/Lecw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etdKGuGe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5372B6186080;
	Mon, 21 Dec 2026 17:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etdKGuGe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33EB1F000E4;
	Mon, 21 Dec 2026 17:45:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875160;
	bh=lyekqhHjy1LJBZ8B3PmjtyP3Sd5OnpZphHarus3OXvM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=etdKGuGedhnNgqeL1nJJDuOkUqnHdKftClYHvao348ZFuwGPD9vxXOYbs3Q5XRCy9
	 Z7h7jbUrMQmBbZn98lsg/Ue9PIo7RVUqpNf0NSmsRNAbt8VYDnz1hWNYoks9jNTeG2
	 q44mCLdmsDS/vGISgjuJIxGWJV8/plSrsH3He0+vlVbDCnkR9f4bk4sSjK0g+Yudxe
	 YWpB+/kyan3Ikv4Wt6d6NRJ5jWAi86HG0N0T7kXcemjnAPBZ8IY72AroRubDAjwprO
	 cjBlU1BrwMocpouOkqoe3izXSOrvikWO75Mef5DTClvXMy4pslstlskRxRxOL3sMPs
	 5V8dyYCYS5mTQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ian Lin <ian.lin@jetone.com.tw>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	bjorn@mork.no,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: usb: qmi_wwan: add Compal EXC-T1 support
Date: Mon, 21 Dec 2026 12:06:29 -0500
Message-ID: <20261221171316.1184659-1074-sashal@kernel.org>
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

From: Ian Lin <ian.lin@jetone.com.tw>

[ Upstream commit 3bfa48d011fbf41b50480a12efa0e26990c43b36 ]

The Compal EXC-T1 is a Qualcomm MDM9207-based LTE modem which reports
"EXC-x1" as its USB product string. It exposes its QMI function on
interface 5.

Add a fixed-interface match for the QMI function.

Tested on a Compal EXC-T1 modem using an Ubuntu kernel build. Interface
5 bound to qmi_wwan and exposed cdc-wdm2 and wwan1.

Signed-off-by: Ian Lin <ian.lin@jetone.com.tw>
Link: https://patch.msgid.link/20260904075741.55778-1-ian.lin@jetone.com.tw
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3bfa48d011fb` to the checked-out Linux 7.3.6 tree.** I
tested the local `qmi_wwan` ID table against all six USB interfaces
reported for the Compal EXC-T1. Before the patch, none matched. After
applying the upstream patch unchanged, only interface 5 matched. The
author tested that interface on the modem and observed both `cdc-wdm2`
and `wwan1`. This meets the local stable rules’ explicit device-ID
exception. [Hardware test and submission](https://patch.msgid.link/20260
904075741.55778-1-ian.lin@jetone.com.tw) · [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `net: usb: qmi_wwan`. Action `add`. The
  intent is to bind the existing QMI driver to the EXC-T1’s QMI
  interface.
- **1.2 Record:** The commit has exactly three trailers, in order:
  `Signed-off-by: Ian Lin <ian.lin@jetone.com.tw>`, `Link: https://patch
  .msgid.link/20260904075741.55778-1-ian.lin@jetone.com.tw`, and
  `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. The hardware test
  is in the body. There are no `Fixes`, `Reported-by`, `Tested-by`,
  `Reviewed-by`, `Acked-by`, or `Cc` trailers. [Upstream commit](https:/
  /kernel.googlesource.com/pub/scm/linux/kernel/git/netdev/net-
  next.git/+/3bfa48d011fbf41b50480a12efa0e26990c43b36)
- **1.3 Record:** The author identifies an MDM9207-based modem with
  product string `EXC-x1` and QMI on interface 5. The stated remedy is a
  fixed-interface match. The Ubuntu test gives the resulting device
  names, but no kernel version, pre-patch trace, or data-session result.
  [Original submission](https://patch.msgid.link/20260904075741.55778-1-
  ian.lin@jetone.com.tw)
- **1.4 Record:** The subject accurately describes device recognition.
  The practical problem is that the local static table cannot bind
  `qmi_wwan` to this modem automatically.

### Phase 2 — Diff

- **2.1 Record:** `drivers/net/usb/qmi_wwan.c`, **+1/−0**, one hunk in
  `products[]`. No function changes.
- **2.2 Record:** The added row is `QMI_FIXED_INTF(0x04b7, 0x4d22, 5)`.
  During normal USB probing, it selects the existing `qmi_wwan_info` for
  that vendor, product, and interface number. The product string plays
  no part in matching. [QMI macro](/home/sasha/linux-
  cve/drivers/net/usb/qmi_wwan.c:951) · [USB match
  fields](/home/sasha/linux-cve/include/linux/usb.h:1077)
- **2.3 Record:** This is a missing USB device ID. The existing Compal
  entry has product `8217`. The existing MeiG entry has product `4d22`
  and interface 5, but vendor `2dee`. Neither matches the EXC-T1. [Local
  ID table](/home/sasha/linux-cve/drivers/net/usb/qmi_wwan.c:1451)
- **2.4 Record:** Regression risk is very low. The new row matches only
  one interface of one VID/PID pair. The existing probe also requires a
  vendor-specific class for fixed-number matches and rejects two-
  endpoint interfaces. The reported interface 5 is vendor-specific and
  has three endpoints. [Probe checks](/home/sasha/linux-
  cve/drivers/net/usb/qmi_wwan.c:1537) · [Reported USB
  descriptors](https://lkml.iu.edu/2609.0/09638.html)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the fixed-interface macro to
  `03304bcb5ec4` in 2012 and the neighboring Compal EXM-G1x row to
  `08710f033e3e`. Neither introduced a regression in EXC-T1 support.
  There is no identified first-bad release for this missing ID.
- **3.2 Record:** No `Fixes` target exists to trace.
- **3.3 Record:** The local file history includes the EXM-G1x addition
  and the analogous MeiG SRM825L entry, `1ca645a2f74a`. The candidate is
  a standalone table addition.
- **3.4 Record:** Ian Lin also authored the EXM-G1x entry. The checkout
  lists Bjørn Mork as QMI WWAN maintainer and Jakub Kicinski as a
  networking-drivers maintainer. [QMI maintainership](/home/sasha/linux-
  cve/MAINTAINERS:28343) · [Networking
  maintainership](/home/sasha/linux-cve/MAINTAINERS:18896)
- **3.5 Record:** The candidate uses an existing macro, driver-info
  object, and probe path. It requires no prerequisite code change.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the submission by patch ID. It found
  one revision, v1. The retrieved thread contains the patch and a
  Patchwork bot reply confirming upstream application. It contains no
  reviewer objection, change request, or stable nomination. [Original
  thread](https://lore-
  kernel.gnuweeb.org/lkml/178900500887.1147948.5790523206837140758.git-
  patchwork-notify%40kernel.org/T/)
- **4.2 Record:** The patch went to Bjørn Mork and copied Andrew Lunn,
  David S. Miller, Eric Dumazet, Jakub Kicinski, Paolo Abeni, `netdev`,
  `linux-usb`, and `linux-kernel`. Kicinski signed the commit. The
  thread contains no independent review or test reply. [Original
  thread](https://lore-
  kernel.gnuweeb.org/lkml/178900500887.1147948.5790523206837140758.git-
  patchwork-notify%40kernel.org/T/)
- **4.3 Record:** The linked message is the submission and first-hand
  hardware test. I found one tester. The same author supplied the six-
  interface `usb-devices` output in the companion serial submission.
  [Hardware test](https://patch.msgid.link/20260904075741.55778-1-
  ian.lin@jetone.com.tw) · [USB
  descriptors](https://lkml.iu.edu/2609.0/09638.html)
- **4.4 Record:** The serial patch is a separate submission. Local
  commit `b51faf3f2e307` matches the EXC-T1’s serial protocols `01`
  through `04` in `option`. The reported QMI interface uses protocol
  `05`, so the two drivers’ entries do not compete for it. [Local serial
  table](/home/sasha/linux-cve/drivers/usb/serial/option.c:2439)
- **4.5 Record:** The stable archive mirror returned seven EXC-T1
  subject matches, all for the serial driver. I found no stable-specific
  nomination or objection for the QMI change in those results. [Stable
  archive search](https://lore-
  kernel.gnuweeb.org/stable/?q=s%3A%22EXC-T1%22)

### Phase 5 — Code semantics

- **5.1 Record:** `products[]` is the only modified object.
  `qmi_wwan_driver` references it as `.id_table` and registers
  `qmi_wwan_probe` as `.probe`. [Driver registration](/home/sasha/linux-
  cve/drivers/net/usb/qmi_wwan.c:1611)
- **5.2 Record:** USB core consults the table in `usb_device_match()`
  and `usb_probe_interface()`. On a successful static match, the latter
  invokes the driver’s probe callback. [USB matching](/home/sasha/linux-
  cve/drivers/usb/core/driver.c:906) · [Probe
  dispatch](/home/sasha/linux-cve/drivers/usb/core/driver.c:399)
- **5.3 Record:** `qmi_wwan_probe()` calls `usbnet_probe()`, which
  invokes `qmi_wwan_bind()`. The bind path registers the QMI control
  interface through `usb_cdc_wdm_register()`. On success,
  `usbnet_probe()` registers the net device. [QMI control
  registration](/home/sasha/linux-cve/drivers/net/usb/qmi_wwan.c:711) ·
  [Network registration](/home/sasha/linux-
  cve/drivers/net/usb/usbnet.c:1906)
- **5.4 Record:** The path runs when USB core configures the device and
  adds its interfaces. A user encounters the issue by connecting the
  modem with the driver available. No userspace command or timing race
  is required for automatic matching. [USB interface
  registration](/home/sasha/linux-cve/drivers/usb/core/message.c:2275)
- **5.5 Record:** The MeiG SRM825L uses the same fixed-interface
  pattern. Testing the complete local table against the reported
  interface descriptors confirmed that the new row selects interface 5
  alone. [Comparable entry](/home/sasha/linux-
  cve/drivers/net/usb/qmi_wwan.c:1459)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe --exact-match HEAD` returned
  **`v7.3.6`**, commit `1a0388846138`. The driver and macro exist. The
  unmodified local table matched none of the six EXC-T1 interfaces.
- **6.2 Record:** `git apply --check --index --verbose` accepted the
  upstream patch with a two-line offset. It also applied cleanly to a
  temporary copy of the local file. No backport edits are needed.
- **6.3 Record:** Local file history and the complete-table match test
  show no equivalent QMI entry. The local `option` entries provide the
  modem’s serial functions only.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for this change. The affected path is
  USB WWAN device recognition for a specific modem. The build option is
  `CONFIG_USB_NET_QMI_WWAN`, which depends on `USB_USBNET` and selects
  `USB_WDM`. [Kconfig](/home/sasha/linux-
  cve/drivers/net/usb/Kconfig:530)
- **7.2 Record:** The local USB networking history is active. Its latest
  20 commits include November `usbnet` fixes. The QMI driver’s recent
  history includes Rolling Wireless and Quectel device additions.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is EXC-T1 users running the
  QMI WWAN driver.
- **8.2 Record:** The trigger is normal enumeration of the reported USB
  configuration. The static match result is deterministic. There is no
  privilege-sensitive syscall trigger to evaluate.
- **8.3 Record:** **MEDIUM severity**, with loss of automatic QMI
  control and network-device availability for the affected modem. The
  evidence establishes interface binding and registration. It does not
  establish a crash, data loss, or an end-to-end LTE session.
- **8.4 Record:** **High benefit for affected owners, very low
  regression risk.** The author observed both expected interfaces on
  hardware. The local before-and-after check confirms that the other
  five interfaces acquire no QMI match.

### Phase 9 — Synthesis

- **9.1 Record:** The hardware report, local descriptor-match test,
  clean application, and existing driver support favor inclusion. The
  benefit is confined to one model. Independent hardware testing and
  end-to-end traffic remain unverified.
- **9.2 Record:** The six requested stable checks are below.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Author’s hardware test and
local before-and-after match test agree on interface 5. |
| Real user-visible issue | **PASS** | The local driver has no static
match for the modem’s QMI function. |
| Important issue | **PASS under the device-ID exception** | The modem
gains automatic access to its QMI function. The local rule explicitly
admits a device ID on its own. |
| Small and contained | **PASS** | One line added to one existing table.
|
| No new feature or API | **PASS** | The entry selects the existing QMI
driver behavior and interfaces. |
| Applies to this tree | **PASS** | The exact upstream hunk applies
unchanged to `v7.3.6`. |

- **9.3 Record:** The applicable exception is **a new device ID in an
  existing driver**. [Local stable rule](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:15)
- **9.4 Record:** Include the commit in this tree. The missing match and
  the scope of the fix are both verified locally.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Located the commit by path-limited subject search. Read `git show
--format=fuller` and checked its subject, body, author, committer, and
three trailers against the supplied candidate. |
| 2 | Read the upstream patch and `--numstat`, local table, match
macros, and probe guards. Confirmed one insertion, exact
vendor/product/interface matching, and default QMI driver info. |
| 3 | Ran line-limited `git blame`, path-limited file and author
histories, macro-name history search, and ancestry checks. Confirmed the
named historical commits and maintainer roles. The upstream commit is
reachable from `origin/master`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read both messages in
the saved thread. Direct lore web requests returned HTTP 403 and a
narrowly filtered mirror query timed out. The mirror’s device-subject
search succeeded, as did retrieval of the original discussion through
`b4`. Wider stable correspondence is unverified. |
| 5 | Semcode was unavailable. Traced the callbacks with `git grep`,
`rg`, and source reads through USB core, `qmi_wwan`, `usbnet`, and CDC
WDM. Compared the local serial entries with the descriptor dump in
`b51faf3f2e307`. |
| 6 | Checked the exact tag, Makefile version, file history, index, and
working file. Dry-ran the upstream diff against the index and applied it
to a temporary copy. Compiled the local USB match functions and both
versions of the table in a host test. The first compile encountered
unexported-header errors. The retry with exported USB descriptor headers
passed: **before `0x00`, after `0x20`**, with bit 5 representing
interface 5. |
| 7 | Read `MAINTAINERS`, Kconfig, the driver Makefile, and the latest
20 path-limited USB networking commits to verify ownership,
configuration, and activity. |
| 8 | Compared the author’s test, the six reported descriptors, probe
checks, and host-test results. I did not run a full kernel build, a
physical-modem test, or an LTE traffic test. |
| 9 | Read the checked-out `stable-kernel-rules.rst` and applied its
device-ID provision to the verified one-line change. |

**YES**

 drivers/net/usb/qmi_wwan.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/usb/qmi_wwan.c b/drivers/net/usb/qmi_wwan.c
index a44d1b9756a1d..e9873dc1d531e 100644
--- a/drivers/net/usb/qmi_wwan.c
+++ b/drivers/net/usb/qmi_wwan.c
@@ -1448,6 +1448,7 @@ static const struct usb_device_id products[] = {
 	{QMI_QUIRK_SET_DTR(0x2c7c, 0x0316, 3)},	/* Quectel RG255C */
 	{QMI_QUIRK_SET_DTR(0x2cb7, 0x0104, 4)},	/* Fibocom NL678 series */
 	{QMI_QUIRK_SET_DTR(0x2cb7, 0x0112, 0)},	/* Fibocom FG132 */
+	{QMI_FIXED_INTF(0x04b7, 0x4d22, 5)},	/* Compal EXC-T1 */
 	{QMI_QUIRK_SET_DTR(0x04b7, 0x8217, 8)},	/* Compal EXM-G1x */
 	{QMI_FIXED_INTF(0x0489, 0xe0b4, 0)},	/* Foxconn T77W968 LTE */
 	{QMI_FIXED_INTF(0x0489, 0xe0b5, 0)},	/* Foxconn T77W968 LTE with eSIM support*/
-- 
2.53.0

