Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874367;
	b=BKmMCI24JGbc0SpJRwKppzRidMdmOGMyai7fxC4hWM2RR9G7ozZENF10tNeTFKls0lAR
	 Vvep2z9jgQzBiohdArCp6dMgOv2/BNRtm082locTmfwg7IVF/PwJEvOHX3TRslG3V5T1K
	 PZJbj4ojK6jGGLeLDQ/niDvNL/pIr3IXEqvV5nKsi+61HdO9Ki+ELWuqZACdCcNm+xOWs
	 YJUthrLcNrTQx4gmreDXVxORuPh+ivI6tmUGr/FqPCy5UEZAaQI7aZYB5kPyHL3lmlpMV
	 sWPS47Lsd1ISDZNx7d6wYS3iq4tetPTtieBWOHbBAXprYV6RRkcv/FmJcmC5CqaAA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874367;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ZC4+1Nkh8zNBgw2nLesWJKZv+8ptwD0td7yqOM6pZB8=;
	b=ow/dA8I800JdgxyIfqGF3kLXldtn45T42aOdb+8dMLREBWJ9b2gs21+CjR6TXWp0/k/R
	 RrBjZjv7SwVwLkoh7Ku8D4lywLl12Yk/IMrXncYAAgrKHV7WPUR7cGUXZ/pSiCPOnu82H
	 9Hv2pxzZcsfACJlDgv0WyDNL4RPQwYeQXWoeQg1EPYcVCzsquf0FV0ZNjwJx2nSzcTwfP
	 663+YaLET46a4tIhVkTkRt/QdF4LEtuJk+oBbSuXNJbJx0cpSmmFzSeVxe7UEPyXJZAYp
	 SLlLzSPnh1aKxcni0SVH8ghDBN8bIlsoLx20CHjHWDllr4aHtF8JerlJ4CZavyupBOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGmRgpVV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F061607BAB4;
	Mon, 21 Dec 2026 17:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGmRgpVV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ECD31F000DD;
	Mon, 21 Dec 2026 17:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874366;
	bh=ZC4+1Nkh8zNBgw2nLesWJKZv+8ptwD0td7yqOM6pZB8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GGmRgpVVXIYK9LbeFkSIwruRf07ttYn+PUTzDGd1Tb7H9O2+a66tRUNBUEgSbn95Z
	 r3e6Ro7Pa2AVrPUwAYyUKJxIU1+ga3otbxE/YeubQTQeMarVLv+R4tF9F+9ITfTpGy
	 AaDUXMg9wS0NL6A8/iGrpsMv3T3VMQVqV9/SWpv9ivBRSrk0D3lkldKTf8e3UzyDTq
	 UOiioCFkEfYfsOsxe3DyASQ/f0kQcFVgzWViEhn+MQMjqWEHV8w+PLPnHCsJF2jSdw
	 E7TnGFfVjDWQJdj7CTv4xV9MV4SAPv5tKV0GfpHwc3IrYdhjvrR4Qc+uuZWrAmLtko
	 mdz3YLJDxotlA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Aniket Randive <aniket.randive@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Praveen Talari <praveen.talari@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	agross@kernel.org,
	andersson@kernel.org,
	jirislaby@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] serial: qcom-geni: Avoid double-free of PM domain list
Date: Mon, 21 Dec 2026 11:58:58 -0500
Message-ID: <20261221171316.1184659-623-sashal@kernel.org>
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

From: Aniket Randive <aniket.randive@oss.qualcomm.com>

[ Upstream commit 4a86249c87ec07c0fa89671c39f7b3c1075394fc ]

The SA8255P UART variants attach PM domains through
devm_pm_domain_attach_list(), which registers a devres cleanup action
to detach and free the PM domain list automatically on probe failure
or device removal.

Remove the manual dev_pm_domain_detach_list() calls from the probe
error path and remove callback. These calls can operate on memory
that has already been freed by the devres-managed cleanup, resulting
in a potential double-free. Also remove the unused pm_domain.h header.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Aniket Randive <aniket.randive@oss.qualcomm.com>
Reviewed-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Link: https://patch.msgid.link/20260901-probe_cleanup_uart-v1-1-0bc2b00c970e@oss.qualcomm.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `4a86249c87ec` to the checked-out v7.3.6 tree.** On SA8255P
UART probe failure and device removal, the driver frees a PM-domain list
that the driver core still owns. The core subsequently passes the freed
pointer to the same detach routine. The patch removes both manual calls,
applies cleanly, and builds for ARM64 with the UART and console enabled.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `serial: qcom-geni`. The action is **avoid**. The stated
intent is to prevent duplicate release of the PM-domain list. |
| 1.2 Tags | `Suggested-by` Konrad Dybcio
`<konrad.dybcio@oss.qualcomm.com>`. `Signed-off-by` Aniket Randive
`<aniket.randive@oss.qualcomm.com>` and Greg Kroah-Hartman
`<gregkh@linuxfoundation.org>`. `Reviewed-by` Praveen Talari
`<praveen.talari@oss.qualcomm.com>`, Konrad Dybcio
`<konrad.dybcio@oss.qualcomm.com>`, and Abel Vesa
`<abel.vesa@oss.qualcomm.com>`. One `Link` points to the [original submi
ssion](https://patch.msgid.link/20260901-probe_cleanup_uart-v1-1-
0bc2b00c970e@oss.qualcomm.com). No `Fixes`, `Reported-by`, `Tested-by`,
`Acked-by`, or stable `Cc` trailer appears. |
| 1.3 Body | The author identifies duplicate cleanup after managed
attachment. The message supplies no affected release, crash trace, or
reproducer. The ordinary ordering verified in this checkout is **manual
detach first, devres detach second**. |
| 1.4 Hidden fix | The double-free is the explicit purpose of the
commit. Removing the unused header follows from deleting its two call
sites. |

### Phase 2 — Diff and ownership

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/tty/serial/qcom_geni_serial.c`,
with **0 additions and 4 deletions** across three hunks. The affected
functions are `qcom_geni_serial_probe()` and
`qcom_geni_serial_remove()`. |
| 2.2 Hunk behavior | The first hunk drops `<linux/pm_domain.h>`. The
second drops the manual detach at the probe `error` label. The third
drops the manual detach and an adjacent blank line at the end of remove.
The probe still returns its original error. |
| 2.3 Mechanism | After successful attachment,
`devm_pm_domain_attach_list()` registers the **list pointer itself** as
the cleanup action’s argument. Each manual detach frees `list->pd_devs`
and `list`. The registered action still holds that pointer. Its next
detach reads `list->num_pds` from freed memory and can reach a second
free. [Managed attachment](/home/sasha/linux-
cve/drivers/base/power/common.c:329) · [Detach
implementation](/home/sasha/linux-cve/drivers/base/power/common.c:377) |
| 2.4 Quality | The patch leaves one owner responsible for release
throughout both lifecycles. Successful SA8255P resource initialization
requires successful managed attachment. The generic UART variants use a
different initializer that does not allocate this list. The deletions
therefore introduce no missing detach in the paths examined. [GENI
initialization](/home/sasha/linux-cve/drivers/soc/qcom/qcom-geni-
se.c:1166) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both local detach lines blame to `5a425dcd533b4`, “Use
common GENI resource initialisation helpers.” Its parent used unmanaged
`dev_pm_domain_attach_list()`, for which manual detach was appropriate.
The commit switched both SA8255P variants to the managed helper and
retained both detaches. Ancestry places the regression in the v7.3
development cycle, by v7.3-rc1. |
| 3.2 Introducing commit | There is no `Fixes` trailer to follow.
Inspection independently identified `5a425dcd533b4` as the ownership
change and `f1a325d281279` as the introduction of the managed GENI
helper. Both are ancestors of local `HEAD`. |
| 3.3 File history | Intervening local changes include runtime-PM, baud-
rate, and console fixes. Both detach calls survive at `HEAD`. The
upstream parent also has `37d7703dbd6ab`, a separate port-ID cleanup
touching nearby code. |
| 3.4 Author | Path-limited author history identifies Aniket Randive as
a repeat GENI UART contributor, including fixes for port-ID handling,
close timeout, and debug-console probing. `MAINTAINERS` lists Greg
Kroah-Hartman and Jiri Slaby for TTY/serial, and Konrad Dybcio among the
Qualcomm maintainers. |
| 3.5 Prerequisites | The managed helper and the UART conversion are
present. `37d7703dbd6ab` is absent from local ancestry, and the
candidate applies and compiles without it. No additional prerequisite
was found. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the upstream commit by
patch ID. It found one revision, a standalone v1 dated September 1,
2026. The five-message thread contains three human review endorsements.
An automated reply raised pre-existing runtime-PM, port-ID, and wake-IRQ
concerns. No reviewer objected to removing the two detaches or requested
stable inclusion in that thread. [Patch and
replies](https://lore.kernel.org/linux-serial/20260901-
probe_cleanup_uart-v1-1-0bc2b00c970e@oss.qualcomm.com/T/) |
| 4.2 Recipients | `b4 dig -w` identified Greg Kroah-Hartman, Jiri
Slaby, Konrad Dybcio, Praveen Talari, Naresh Maramaina, and the `linux-
serial`, `linux-arm-msm`, and `linux-kernel` lists. Praveen also
authored the commit that introduced the ownership mismatch. |
| 4.3 Bug report | The issue surfaced during review of the port-ID
patch. Konrad identified the duplicate detach and suggested removing the
manual calls. This was a code-review finding. I found no field crash,
sanitizer report, hardware test, or affected-user count in the examined
threads. [Konrad’s review](https://lore.kernel.org/linux-
serial/5bb31efb-3855-41e7-b011-1a5a94fee59f@oss.qualcomm.com/) |
| 4.4 Related patches | Aniket explained that the PM-domain bug already
existed independently of the port-ID changes. Praveen and Konrad agreed
to handle it in a separate patch. This agrees with the clean local
application without the port-ID commit. [Author’s
explanation](https://lore.kernel.org/linux-
serial/5be318fd-5413-4d6e-a8c0-f1b1eb35393a@oss.qualcomm.com/) |
| 4.5 Stable discussion | Subject- and helper-specific stable archive
searches returned no matching discussion. I found no independent stable
nomination or technical objection in those searches. |

### Phase 5 — Call paths

| Step | Record: |
|---|---|
| 5.1 Functions | The patch changes the probe and remove callbacks. Both
are registered on `qcom_geni_serial_platform_driver`. [Driver
registration](/home/sasha/linux-
cve/drivers/tty/serial/qcom_geni_serial.c:2220) |
| 5.2 Callers | The platform bus invokes the callbacks through
`platform_probe()` and `platform_remove()`. They run during device
binding and removal. [Platform callbacks](/home/sasha/linux-
cve/drivers/base/platform.c:1481) |
| 5.3 Callees | Probe selects `geni_se_domain_attach()` for the SA8255P
entries. The helper attaches the `power` and `perf` domains. After a
later failure, such as `uart_add_one_port()` returning an error, probe
enters the affected cleanup. Remove calls `uart_remove_one_port()`,
handles RX DMA cleanup, then reaches the other manual detach.
[Probe](/home/sasha/linux-
cve/drivers/tty/serial/qcom_geni_serial.c:1921) ·
[Remove](/home/sasha/linux-
cve/drivers/tty/serial/qcom_geni_serial.c:2038) |
| 5.4 Reachability | A failed driver probe returns to `really_probe()`,
whose failure path calls `device_unbind_cleanup()` and
`devres_release_all()`. On ordinary unbind, `__device_release_driver()`
calls `device_remove()` before `device_unbind_cleanup()`. In both cases
devres invokes the saved detach action after the driver’s manual
release. Administrative device unbind is a verified userspace route.
[Probe failure](/home/sasha/linux-cve/drivers/base/dd.c:707) · [Removal
order](/home/sasha/linux-cve/drivers/base/dd.c:1357) · [Managed
cleanup](/home/sasha/linux-cve/drivers/base/dd.c:594) |
| 5.5 Siblings | The local GENI I²C and SPI drivers also select
`geni_se_domain_attach()`. Neither driver contains a manual
`dev_pm_domain_detach_list()` call. [I²C](/home/sasha/linux-
cve/drivers/i2c/busses/i2c-qcom-geni.c:1334) · [SPI](/home/sasha/linux-
cve/drivers/spi/spi-geni-qcom.c:1232) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138e`. The checked-out source contains the managed attachment
and both manual releases. [Probe-error detach](/home/sasha/linux-
cve/drivers/tty/serial/qcom_geni_serial.c:2034) · [Remove
detach](/home/sasha/linux-
cve/drivers/tty/serial/qcom_geni_serial.c:2059) |
| 6.2 Backport difficulty | `git apply --check --verbose` succeeded. The
two function hunks moved by 31 and 30 lines. Applying the patch to an
isolated copy with zero fuzz produced exactly the four expected
deletions. The patched ARM64 driver object compiled with GENI UART and
console support enabled. |
| 6.3 Equivalent fix | The local file history and current ownership
paths show no equivalent fix. Both manual calls still coexist with the
registered cleanup action. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, in the requested classification. The
defect is in a platform-specific Qualcomm serial driver. The patch
changes neither serial core nor PM core. |
| 7.2 Activity | The most recent 20 local serial-subsystem commits
include active fixes across multiple drivers. The GENI file history also
shows recent console and runtime-PM changes. Blame identifies the
specific regression despite that surrounding activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Devices matching the SA8255P-compatible GENI UART or
debug UART, with `CONFIG_SERIAL_QCOM_GENI` enabled. The debug-console
match additionally requires `CONFIG_SERIAL_QCOM_GENI_CONSOLE`.
[Kconfig](/home/sasha/linux-cve/drivers/tty/serial/Kconfig:916) ·
[Device matches](/home/sasha/linux-
cve/drivers/tty/serial/qcom_geni_serial.c:2197) |
| 8.2 Trigger | Successful PM-domain attachment followed by a probe
error reaching the cleanup label, or removal of a successfully bound
port. The duplicate release requires no timing race. The sysfs unbind
attribute is owner-write-only (`0200`). I found no ordinary unprivileged
TTY I/O path to these callbacks. Field frequency is unknown. [Unbind
permissions](/home/sasha/linux-cve/drivers/base/bus.c:235) |
| 8.3 Severity | **HIGH.** The second invocation dereferences freed
kernel memory and can free it again. A particular crash outcome on
hardware remains unverified. |
| 8.4 Trade-off | **High benefit for affected devices, low regression
risk.** Four deletions restore single ownership on two reachable
teardown paths. The managed action retains everything required to detach
the domains and free the list. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** Evidence for backporting includes a verified local
ownership regression, two reachable cleanup paths, three human reviews,
clean application, and a successful ARM64 build. The limitation is
runtime evidence. Neither a hardware teardown test nor failure frequency
was established. The recommendation rests on the local release sequence.

**9.2 Record:** Applying the requested checklist against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) gives the following results.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Ownership and cleanup order
verified in source. Patched ARM64 object compile-tested, including
console support. Hardware execution remains unverified. |
| Fixes a real user-affecting bug | PASS | Removal of a bound affected
UART reaches duplicate cleanup. A post-attachment probe failure can
reach it as well. |
| Important issue | PASS | Kernel use-after-free and potential double-
free. |
| Small and contained | PASS | One driver file, four deletions, two
callbacks. |
| No new feature or API | PASS | The patch only removes code. |
| Applies to this checkout | PASS | Direct applicability check, zero-
fuzz application, and ARM64 compilation succeeded. |

**9.3 Record:** No exception category is needed. This qualifies as a
driver memory-safety fix.

**9.4 Record:** Backport the upstream patch as written to the checked-
out tree. It removes both duplicate releases without requiring the
neighboring port-ID change.

### Verification

- **Phases 1–2.** Located the exact upstream commit by a path-limited
  subject search. `git show`, `--numstat`, the pre- and post-image
  blobs, and `git diff --check` confirmed the message, trailers, three
  hunks, and four deletions. Read the local attach, action-registration,
  and detach implementations to establish pointer identity and both
  frees.
- **Phase 3.** Ran line-limited blame on both detaches, the header, and
  the common helper. Inspected the introducing diffs, release-boundary
  ancestry, local and upstream file histories, path-limited author and
  helper searches, and `MAINTAINERS`. The helper conversion is in local
  ancestry. The neighboring port-ID fix is outside it.
- **Phase 4.** Ran `b4 dig -c 4a86249c87ec` and its `-a`, `-w`, and `-m`
  modes. Read the complete five-message thread and the earlier port-ID
  discussion. Direct web and HTTP archive requests failed, including
  HTTP 403 responses. The `b4` and `liblore` archive paths recovered the
  original correspondence. Targeted stable queries returned no match.
- **Phase 5.** Semcode was unavailable. Used source searches and
  function-body reads to trace driver registration, platform dispatch,
  managed attachment, both cleanup paths, devres action execution, and
  administrative unbind. Compared the GENI I²C and SPI call sites.
- **Phase 6.** Verified the tag, HEAD SHA, Makefile version, working
  driver against `HEAD`, recent file history, and patch applicability. A
  temporary build initially hit a filesystem space error. The retry
  completed in an isolated build directory. `file` identified the result
  as an AArch64 relocatable object. `nm` found both callbacks and the
  managed GENI helper reference, with no reference to
  `dev_pm_domain_detach_list`. A direct line diff confirmed the exact
  four deletions.
- **Phases 7–8.** Checked the path-limited serial history, Kconfig,
  Makefile, device-tree binding, match table, error branches, and unbind
  permissions. These establish the affected configuration and reachable
  lifecycle events. Hardware crash behavior, field frequency, and an
  unprivileged trigger remain unverified.
- **Phase 9.** Compared those results with the checked-out
  `Documentation/process/stable-kernel-rules.rst`. The worktree driver
  remained identical to `HEAD` throughout verification.

**YES**

 drivers/tty/serial/qcom_geni_serial.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index dbb1bb7160cc1..81a250538df13 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -20,7 +20,6 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/panic_notifier.h>
-#include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -2031,7 +2030,6 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
 				 DMA_RX_BUF_SIZE, DMA_FROM_DEVICE);
 		port->rx_dma_addr = 0;
 	}
-	dev_pm_domain_detach_list(port->se.pd_list);
 	return ret;
 }
 
@@ -2055,8 +2053,6 @@ static void qcom_geni_serial_remove(struct platform_device *pdev)
 				 DMA_RX_BUF_SIZE, DMA_FROM_DEVICE);
 		port->rx_dma_addr = 0;
 	}
-
-	dev_pm_domain_detach_list(port->se.pd_list);
 }
 
 static int __maybe_unused qcom_geni_serial_runtime_suspend(struct device *dev)
-- 
2.53.0

