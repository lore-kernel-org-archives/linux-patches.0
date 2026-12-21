Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874417;
	b=ChBy1KLxCjPMtUqIi1Ggdh9hkoT9hcezbvhVNRLp2mGyXOAo4O8YjG405MNrHpiUs3BP
	 K7VJEXf1EZqmiIw3AO9nHu7y1baHGLyQdCXhkNw+xT+N/E7Z7XbB/irT1sou1I4tT+3hE
	 FFflEdo1lVLsud/2u+aha5wmj7DM2ZqjbjLrq393HJR6VAKGHn5MMGxPP/CrSS2rsv/yz
	 4euZTdRj1wuqgqwPdQbfFxOaycc58mqyJCuOT42dS8UWn46MlS4EuEn9JdeaQ0Ft4gD6x
	 oTeYLe/GnAHrv6NS7pvmPd5XpEg4tsJtjeuhz7DEmEXV5fN9aDdgV7MzDNUx80v5pmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=95e+w5UUbbov374+8T7Q4/kRPhL9XPNnmUAbp3WfMUo=;
	b=VA5RY25ZtHOtdWJ9jr403YyCk6/9Wgq0QUD6rJe11wR3Ti37tUViONfpg3M1MYPgqaZg
	 gI3Hjc9fjuskWRd69bctYg+GshWcA3NThqWg+bWnfdtxB9C8EoWqStDpno+urJRJimkCW
	 s3uMSRL27kfW9lKwYSIhWoGhlzs5Ag9uOHMLQyER+UiPds3ck7XISZ1sfVRt0jz/YH5Y+
	 Ee30310bqJsx2pepbVpXmuvKbqWhnFFCuWzlr0eqhaNR3zhf46HpcK8ABn3jjmTfoY9xm
	 MAPOUXdYxpJa4NMoWN9k2UN+LNB4Z8rW33gxKr9qe7n7SQ5ISvEP8ayZ33OY8MzrK0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaysMkkh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9726607C8A3;
	Mon, 21 Dec 2026 17:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaysMkkh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38BF01F000DB;
	Mon, 21 Dec 2026 17:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874417;
	bh=95e+w5UUbbov374+8T7Q4/kRPhL9XPNnmUAbp3WfMUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IaysMkkh8qlN85PKze50lwHPK0sMYJDhOxYRL/TFpc6uGQAJEDSxhK/1e0+AmosLF
	 oIpXqGLZO3ttooTBqTiqGNV03hQqP4TpUbV4AigQygAv2vwV1FJCLbVH2Ub9m/9LiP
	 rsf5NrQHUuGbh7TaeqR4AOzfongOmg51ugpiuAq0EYf9RL8Xa/Y53QSvs4JNiyJNi5
	 K7yDCTz0SvZtjCjDYxTPabgBBiBnD6Q5cdI0lrcocLjKCoRBTFKiKkqFfjGn3VDxjT
	 /NLY/T+e+OUqEeB8g6S5/Ip0n5rwxw93SR1biOtWZx2fGU/ap+CF1C+B4DtZoD60di
	 vy9+qk86oeECg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] Bluetooth: hci_qca: Reopen the UART after enabling QCA2066
Date: Mon, 21 Dec 2026 11:59:25 -0500
Message-ID: <20261221171316.1184659-650-sashal@kernel.org>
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

From: Shuai Zhang <shuai.zhang@oss.qualcomm.com>

[ Upstream commit a57a255ce204b51327ac4e840a7726b0ab9a1942 ]

QCA2066 does not reopen the UART after the controller is enabled, which
causes RX/TX out-of-sync errors. The UART has to be reopened once the
controller is powered on.

qca_regulator_init() already enables the controller and then reopens the
UART, but QCA2066 does not go through it. QCA2066 was added with its own
SoC type and handled in the default case.

Let QCA2066 go through qca_regulator_init() as well, and handle it in the
other places that check the SoC type in the same way. This also applies
the baudrate switching, flow control, shutdown and probe handling of
those chips to QCA2066. btqca.c checks the SoC type in the same way, so
the firmware version is also shown in the log.

Signed-off-by: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a57a255ce204` to the checked-out v7.3.6 tree, together with
its follow-up `45e28b01e4d0`.** This tree recognizes QCA2066, but its
power-on path can assert `BT_EN` and return without reopening the UART.
The author reports RX/TX synchronization errors on that hardware. The
candidate routes QCA2066 through the existing power-on sequence that
reopens the port. The follow-up handles the case where that reopen
fails. Both patches applied cleanly in order and the affected driver
objects compiled. [Local power-on path](/home/sasha/linux-
cve/drivers/bluetooth/hci_qca.c:1843) · [Upstream series](https://lore.k
ernel.org/all/20261110092929.234617-1-shuai.zhang@oss.qualcomm.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `Bluetooth: hci_qca`. Action `Reopen`. The
  claimed intent is to synchronize the host UART with QCA2066 after
  controller power-on.
- **1.2 Record:** The commit has exactly two trailers, `Signed-off-by:
  Shuai Zhang <shuai.zhang@oss.qualcomm.com>` and `Signed-off-by: Luiz
  Augusto von Dentz <luiz.von.dentz@intel.com>`. The reviewer’s
  suggested `Fixes:` tag appears in the mailing-list discussion.
- **1.3 Record:** The author reports RX/TX out-of-sync errors and
  attributes them to QCA2066 taking the default SoC branch. Earlier
  submissions identify RTS/CTS as the signals involved. The commit gives
  no affected version, failure rate, crash trace, or reproducer.
  [Original submission](https://lore.kernel.org/all/20261015092224.26215
  8-1-shuai.zhang@oss.qualcomm.com/)
- **1.4 Record:** This is an explicit hardware bug fix. The important
  operation is the port reopen after enabling the controller. The
  firmware-version log is a secondary change.

### Phase 2 — Diff analysis

**2.1 Record:** `drivers/bluetooth/hci_qca.c` gains 13 lines and
`drivers/bluetooth/btqca.c` gains one. All 14 additions select existing
behavior for `QCA_QCA2066`, across nine functions in one driver family.
There are no deletions. [Upstream
diff](https://git.kernel.org/bluetooth/bluetooth-next/c/a57a255ce204)

**2.2 Record:** The following covers each changed branch, including the
paired setup, flow-control, and probe changes.

| Function | Effect on QCA2066 |
|---|---|
| `qca_power_on` | The default path optionally asserts `BT_EN` and waits
150 ms. The new path calls `qca_regulator_init()`, which handles power,
pulses `BT_EN` when present, sets the initial speed, and finishes with
`qca_port_reopen()`. |
| `qca_set_baudrate` | The settling delay after sending the controller’s
baud-rate command changes from 300 ms to 1–10 ms. |
| `qca_check_speeds` | Validation now accepts either configured speed.
Previously it required both initial and operating speeds. |
| `qca_set_speed` | Two additions disable hardware flow control and
deassert RTS around the operating-speed change, then restore both on the
common exit path, including on error. |
| `qca_setup` | Two additions move the SoC-version read ahead of the
operating-speed change and skip the later read. The early branch also
applies the board-address quirk when indicated and marks the controller
AOSP-capable when configured. |
| `qca_uart_setup` | After HCI reset, setup requests and logs the
firmware build information. A failed query returns an error from this
function. |
| `qca_power_off` | On the GPIO-managed path, shutdown deasserts
`BT_EN`, waits 100 ms, disables managed power resources, and samples
`SW_CTRL` when available. |
| `qca_serdev_probe` | Four additions allocate `bt_power`, select the
power-sequencer or regulator/GPIO path, handle an absent enable GPIO,
and propagate errors acquiring `SW_CTRL`. The regulator path also
changes how the optional sleep clock is acquired and enabled. |
| `qca_serdev_remove` | Removal calls `qca_power_off()` when `vregs_on`
is set, before unregistering the UART device. |

- **2.3 Record:** The defect is hardware sequencing. `qca_port_reopen()`
  closes and reopens the serial device and restores flow control. Its
  existing comment identifies RTS/CTS synchronization as the reason. The
  probe allocation matters because `qca_regulator_init()` dereferences
  `bt_power`. [Reopen and regulator helpers](/home/sasha/linux-
  cve/drivers/bluetooth/hci_qca.c:1748)
- **2.4 Record:** Reusing the existing sequence is a direct fix. The
  main regression concern is a failed reopen leaving the port closed
  while the driver still considers it ready. The companion fixes that.
  The shorter baud-rate delay, clock handling, and mandatory firmware
  query also expand what needs hardware validation. [Companion
  patch](https://git.kernel.org/bluetooth/bluetooth-next/c/45e28b01e4d0)

### Phase 3 — Git history

- **3.1 Record:** Blame and the original diff identify `a7f8dedb4be2` as
  the introduction. It added the QCA2066 enum and DT/ACPI matches while
  leaving power-on in the default branch. Ancestry places it in v6.7-rc1
  and v6.7, after v6.6. It is an ancestor of local `HEAD`. Later commit
  `f29bc37dfc4a` rearranged the chipset definitions.
- **3.2 Record:** The candidate has no `Fixes:` trailer. Bartosz
  Golaszewski suggested `a7f8dedb4be2` in review, independently matching
  the history. Intervening QCA2066 changes cover capabilities, firmware
  handling, and board ID. The omission remains visible at `HEAD`.
  [Reviewer’s reply](https://lore.kernel.org/all/au5qgd73yj54e4xvesadrue
  bszqujclc7ltv4ikrzcbppnbakv@lld7zw5aug3z/)
- **3.3 Record:** Recent file history includes `4e93c65f8782`, which
  guards serial writes during power-off, and `bdea21b3be43`, which logs
  the firmware build version. Neither supplies the missing power-on
  reopen. The candidate was patch 1 of 2.
- **3.4 Record:** Shuai Zhang is a recurring contributor to this driver.
  The path-limited author history includes WCN7850 power control
  (`7b75867803a8`) and QCA restart handling (`fa21e86caba2`). The local
  Bluetooth driver maintainers are Marcel Holtmann and Luiz Augusto von
  Dentz. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:4750)
- **3.5 Record:** All symbols and helpers required by patch 1 exist
  locally. It applies and compiles independently. Patch 2,
  `45e28b01e4d0`, addresses the existing failed-reopen error path that
  patch 1 makes reachable during QCA2066 power-on. That safeguard is
  absent locally.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched v4 patch 1 by exact patch ID. `b4 dig
  -a` returned v4. The cover letter and earlier threads establish v1
  through v4. V1 reopened inside the default path, v2 used a separate
  QCA2066 case, v3 added failed-reopen protection, and v4 reused
  `qca_regulator_init()`. The author explicitly asked reviewers to hold
  v3 for revision. The latest submission I found was v4, with no
  outstanding objection in its thread. [V3 discussion](https://lore.kern
  el.org/all/20261028111839.2148515-1-shuai.zhang@oss.qualcomm.com/) ·
  [V4 cover letter](https://lore.kernel.org/all/20261110092929.234617-1-
  shuai.zhang@oss.qualcomm.com/)
- **4.2 Record:** `b4 dig -w` confirmed that both Bluetooth maintainers,
  Bartosz Golaszewski, `linux-bluetooth`, `linux-arm-msm`, and `linux-
  kernel` received the patch. Golaszewski gave a series-level `Reviewed-
  by`. BlueZ CI reported passes for kernel builds, 32-bit and LLVM
  builds, sparse, warnings, and test-runner setup. [Series review](https
  ://lore.kernel.org/all/yoohpncycrbpxufelwjsa3le5sha5um2jhajprv5qjwbfol
  z2d@kqdywa5qlivb/) · [CI results](https://lore.kernel.org/all/6af2fe30
  .95e3f73a.2f341e.982b@mx.google.com/)
- **4.3 Record:** The author’s submission is the hardware problem report
  I could verify. I found no separate affected-user count, hardware test
  result, or syzbot report.
- **4.4 Record:** V2 review raised the risk of closing the port again
  after a failed reopen. Patch 2 tracks the actual open state and guards
  the serial flush. This is the technical reason to carry the pair. [V2
  review](https://lore.kernel.org/all/CAMRc=Mc_8kt5aU8L_qOxuKCOzVAf5iCQB
  T8TKG5LYjT0QwaE9Q@mail.gmail.com/) · [Patch 2](https://lore.kernel.org
  /all/20261110092929.234617-3-shuai.zhang@oss.qualcomm.com/)
- **4.5 Record:** Searches of the stable archive by subject and
  synchronization symptom found no matching discussion. The retrieved
  review threads contain a suggested `Fixes:` tag and no explicit stable
  nomination.

### Phase 5 — Code semantics

- **5.1 Record:** The nine modified functions are listed in Phase 2. No
  function is added.
- **5.2 Record:** Serdev registers `qca_serdev_probe` and
  `qca_serdev_remove` as callbacks. `qca_setup()` calls
  `qca_check_speeds()`, `qca_power_on()`, `qca_set_speed()`, and
  `qca_uart_setup()`. `qca_regulator_init()` also calls
  `qca_set_speed()`, which calls `qca_set_baudrate()` for an operating-
  speed change. Callers of `qca_power_off()` include setup-error
  recovery, protocol close, HCI shutdown, and removal. [Driver
  setup](/home/sasha/linux-cve/drivers/bluetooth/hci_qca.c:1911)
- **5.3 Record:** The significant callees are the serdev open/close
  operations, the power and GPIO helpers, `hci_uart_set_flow_control()`,
  and the controller version/build-info commands. The flow-control
  helper explicitly sets both hardware flow control and RTS on serdev.
  [Flow-control implementation](/home/sasha/linux-
  cve/drivers/bluetooth/hci_ldisc.c:335)
- **5.4 Record:** HCI device open reaches `hci_dev_init_sync()` →
  `hci_dev_setup_sync()` → `hci_uart_setup()` → `qca_setup()` →
  `qca_power_on()`. Device registration queues power-on work. Userspace
  can also reach open through `HCIDEVUP`, which checks `CAP_NET_ADMIN`.
  This is a normal controller-initialization path. [HCI
  setup](/home/sasha/linux-cve/net/bluetooth/hci_sync.c:5319) · [UART
  callback](/home/sasha/linux-cve/drivers/bluetooth/hci_serdev.c:178) ·
  [Ioctl permission check](/home/sasha/linux-
  cve/net/bluetooth/hci_sock.c:1136)
- **5.5 Record:** WCN6855 already follows the corresponding power-on,
  speed, setup, probe, and teardown branches. QCA2066 also has existing
  firmware-specific handling. The candidate retains that handling.

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138`. Both the `qcom,qca2066-bt` and `QCOM2066` matches
  exist. The local power-on switch omits QCA2066. The tree also contains
  an Arduino Monza board description with this controller on an enabled
  UART, an enable GPIO, and a sleep clock. [Local match
  table](/home/sasha/linux-cve/drivers/bluetooth/hci_qca.c:2782) ·
  [Board description](/home/sasha/linux-
  cve/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts:566)
- **6.2 Record:** `git apply --check` passed with line offsets only. In
  an isolated copy of v7.3.6, the candidate compiled with QCA UART
  support enabled. The companion then applied cleanly and the combined
  driver objects compiled.
- **6.3 Record:** The path-limited history search and direct inspection
  found no equivalent fix. Local `qca_setup()` still retries by closing
  and opening serdev, and local `hci_uart_flush()` still flushes the
  serial device before checking `HCI_UART_PROTO_READY`. [Retry
  path](/home/sasha/linux-cve/drivers/bluetooth/hci_qca.c:2058) · [Flush
  path](/home/sasha/linux-cve/drivers/bluetooth/hci_serdev.c:94)

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** by affected population. The change is
  specific to the Qualcomm Bluetooth UART driver and QCA2066.
- **7.2 Record:** The subsystem is active. The last 20 local
  `drivers/bluetooth/` commits include QCA firmware handling, USB packet
  ordering, and multiple driver fixes. The QCA2066 omission itself dates
  to the original device support.

### Phase 8 — Impact and risk

- **8.1 Record:** Users of UART-attached QCA2066 controllers with
  `CONFIG_BT_HCIUART_QCA` are affected. That option depends on HCI UART
  and serdev support. [Driver Kconfig](/home/sasha/linux-
  cve/drivers/bluetooth/Kconfig:241)
- **8.2 Record:** The trigger is controller initialization after power-
  on. The driver takes the affected branch whenever it runs that
  sequence for QCA2066. How often this produces observable errors on
  hardware is unverified. The direct userspace power-up path examined
  requires `CAP_NET_ADMIN`.
- **8.3 Record:** **MEDIUM for the documented symptom.** The author
  reports loss of UART synchronization during bring-up. Setup can retry
  and ultimately return an error, making Bluetooth unavailable if
  initialization fails. The number of devices that exhaust retries is
  unknown.
- **8.4 Record:** **High benefit for the affected hardware, low-to-
  moderate regression risk.** The fix reaches a real board configuration
  and the changes are limited to one SoC. The companion addresses the
  concrete error-path concern. Remaining hardware uncertainties are the
  shorter baud-rate delay, sleep-clock behavior, and firmware response
  to the new build-info request.

### Phase 9 — Decision

- **9.1 Record:** The evidence for backporting is the reported hardware
  failure, the verified omission in v7.3.6, an existing helper that
  performs the required sequence, series review, passing CI, and
  successful local application and compilation. The evidence for caution
  is the additional QCA2066 behavior changed alongside the reopen and
  the need to cover reopen failure. Hardware success rate and firmware
  coverage remain unverified.
- **9.2 Record:** The six requested stable criteria are assessed below.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The sequence reaches the
documented reopen helper. Series review, upstream CI, and local object
builds passed. Physical QCA2066 validation is unverified. |
| Fixes a real user-affecting bug | PASS | The author reports RX/TX
synchronization errors. The local driver follows the identified faulty
path. |
| Important issue | PASS | Reliable Bluetooth controller bring-up is a
functional hardware requirement. |
| Small and contained | PASS | 14 added lines across two Qualcomm
Bluetooth files, all gated on QCA2066. |
| No new feature or API | PASS | It selects existing driver behavior for
supported hardware. |
| Applies to this tree | PASS | Candidate and companion applied in
sequence without edits and compiled on v7.3.6. |

- **9.3 Record:** The hardware-workaround exception applies. QCA2066
  already has a driver, match entries, and an in-tree board user.
- **9.4 Record:** Include the candidate for this checkout and carry
  `45e28b01e4d0` immediately afterward so a failed reopen is handled
  safely.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Resolved the exact non-merge commit on `origin/master`. Read its
complete message and trailers and compared them with the supplied
candidate. |
| 2 | Inspected the per-file numstat, every diff hunk, and the
surrounding functions. Counted 14 added code lines and 84 unchanged
context lines in the standard three-line-context diff. |
| 3 | Ran targeted blame on power-on, firmware setup, and QCA2066 device
data. Inspected the introduction, later chipset reordering, author
history, file history, and maintainer entries. Ancestry checks verified
the introduction in v6.7-rc1, v6.7, and local `HEAD`. |
| 4 | Ran `b4 dig` with the default lookup, `-a`, `-w`, and `-m`.
Retrieved and read v1–v4, review replies, and CI results. Direct web
fetches failed, but `b4` retrieved the threads. A stable-list control
query returned messages, while the candidate-specific stable queries
returned no matches. |
| 5 | Semcode was unavailable. Traced function references, callback
registration, flow control, HCI setup, teardown, and the userspace
permission check directly in source. |
| 6 | Verified the tag, Makefile version, match tables, board DTS,
missing power-on case, and clean patch application. Initial builds of
the isolated source copy lacked build-support files. After adding those
files from the same `HEAD`, the candidate’s two objects compiled, then
all three objects touched by the pair compiled. The reviewed checkout’s
driver files remained unchanged. |
| 7 | Read the Bluetooth entries in `MAINTAINERS` and the 20 most recent
local commits under `drivers/bluetooth/`. |
| 8 | Checked the Kconfig dependencies, board wiring, setup retry path,
firmware-query error return, sleep-clock handling, and companion’s port-
state guards. Physical QCA2066 behavior, failure frequency, and
affected-user count remain **unverified**. |
| 9 | Compared those results with the checked-out stable rules,
including their explicit hardware-quirk provision. |

**YES**

 drivers/bluetooth/btqca.c   |  1 +
 drivers/bluetooth/hci_qca.c | 13 +++++++++++++
 2 files changed, 14 insertions(+)

diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
index 60735b70d89ad..9f54e33e4250f 100644
--- a/drivers/bluetooth/btqca.c
+++ b/drivers/bluetooth/btqca.c
@@ -983,6 +983,7 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 	switch (soc_type) {
 	case QCA_WCN3991:
 	case QCA_WCN6750:
+	case QCA_QCA2066:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		/* get fw build info */
diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index fda05b0403b0c..d693e28427251 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1387,6 +1387,7 @@ static int qca_set_baudrate(struct hci_dev *hdev, uint8_t baudrate)
 	case QCA_WCN3991:
 	case QCA_WCN3998:
 	case QCA_WCN6750:
+	case QCA_QCA2066:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		usleep_range(1000, 10000);
@@ -1474,6 +1475,7 @@ static int qca_check_speeds(struct hci_uart *hu)
 	case QCA_WCN3991:
 	case QCA_WCN3998:
 	case QCA_WCN6750:
+	case QCA_QCA2066:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (!qca_get_speed(hu, QCA_INIT_SPEED) &&
@@ -1517,6 +1519,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3991:
 		case QCA_WCN3998:
 		case QCA_WCN6750:
+		case QCA_QCA2066:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			hci_uart_set_flow_control(hu, true);
@@ -1552,6 +1555,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3991:
 		case QCA_WCN3998:
 		case QCA_WCN6750:
+		case QCA_QCA2066:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			hci_uart_set_flow_control(hu, false);
@@ -1889,6 +1893,7 @@ static int qca_power_on(struct hci_dev *hdev)
 	case QCA_WCN3991:
 	case QCA_WCN3998:
 	case QCA_WCN6750:
+	case QCA_QCA2066:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		ret = qca_regulator_init(hu);
@@ -2011,6 +2016,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3991:
 	case QCA_WCN3998:
 	case QCA_WCN6750:
+	case QCA_QCA2066:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (qcadev && qcadev->bdaddr_property_broken)
@@ -2044,6 +2050,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3991:
 	case QCA_WCN3998:
 	case QCA_WCN6750:
+	case QCA_QCA2066:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		break;
@@ -2306,6 +2313,7 @@ static void qca_power_off(struct hci_uart *hu)
 		break;
 
 	case QCA_WCN6750:
+	case QCA_QCA2066:
 	case QCA_WCN6855:
 		gpiod_set_value_cansleep(qcadev->bt_en, 0);
 		msleep(100);
@@ -2460,6 +2468,7 @@ static int qca_serdev_probe(struct serdev_device *serdev)
 	case QCA_WCN3991:
 	case QCA_WCN3998:
 	case QCA_WCN6750:
+	case QCA_QCA2066:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		qcadev->bt_power = devm_kzalloc(&serdev->dev,
@@ -2479,6 +2488,7 @@ static int qca_serdev_probe(struct serdev_device *serdev)
 	case QCA_WCN3991:
 	case QCA_WCN3998:
 	case QCA_WCN6750:
+	case QCA_QCA2066:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (!device_property_present(&serdev->dev, "enable-gpios")) {
@@ -2522,6 +2532,7 @@ static int qca_serdev_probe(struct serdev_device *serdev)
 
 		if (!qcadev->bt_en &&
 		    (data->soc_type == QCA_WCN6750 ||
+		     data->soc_type == QCA_QCA2066 ||
 		     data->soc_type == QCA_WCN6855 ||
 		     data->soc_type == QCA_WCN7850))
 			power_ctrl_enabled = false;
@@ -2530,6 +2541,7 @@ static int qca_serdev_probe(struct serdev_device *serdev)
 					       GPIOD_IN);
 		if (IS_ERR(qcadev->sw_ctrl) &&
 		    (data->soc_type == QCA_WCN6750 ||
+		     data->soc_type == QCA_QCA2066 ||
 		     data->soc_type == QCA_WCN6855 ||
 		     data->soc_type == QCA_WCN7850)) {
 			dev_err(&serdev->dev, "failed to acquire SW_CTRL gpio\n");
@@ -2614,6 +2626,7 @@ static void qca_serdev_remove(struct serdev_device *serdev)
 	case QCA_WCN3991:
 	case QCA_WCN3998:
 	case QCA_WCN6750:
+	case QCA_QCA2066:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (power->vregs_on)
-- 
2.53.0

