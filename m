Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874573;
	b=jHrQNDyq/f7lb8bhzpUF7OwERMHqIl5YTIl+7e7zTSjmYZVt0Nkul+e/kj3HqT1AfXpo
	 oWnLVoJyQ0yuFXOX2Oq09+puJ1IvJY1anoADC9rFF3JF06O38dJdejIk2z5Q28dbk5FGm
	 PkpFCVxFbaZm1QQMQYJp6behaaJ5nNUoofFa+XnWkPiJ/mJSm+qEvhFj10BpYO2JJEPY8
	 2aq0uLXmpojlmdP8CI1/GjZZo2VUXQUsejfR9tyzmNo2Rf8U0zfBwZwjZa9kxGHJztK4w
	 So659sZe5ZNUki5RGnt8/YoCAU18OLnc1ZjhGIGvKbnlQWUR4YyGmsJ3LTBsf90hFmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874573;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SSCNQ3zSWdL4kfS7B/Svju9hPf60BWCS/LCynhvp2s0=;
	b=1bj4Gp0VPFenPj+JKqW/zSioku76lLU6YkxHOU+PuvSF7B3viu0qM1UVZlGwvisKn2dw
	 iyKOrUSeAhE9YiBHSwd2SLjDey6b4/yh2+HA5Dm4MeHr70Evl0FfoCawfqDu+GzW5I+CO
	 Rnl0Mp5Iednwdpkuxlbx0ona8w74FlQyACI16jKYJ24LkrrgtDO/wigyxRcJTX8iHp/7Q
	 eYW3I0CAju68cLt4KIZ2gaGEgPNWBFOTO9obPWqdhdqLsW18jJZY+XyYvI1eI1oVA7Kd8
	 NzfUxBtUwAObqW3XUVcUNPbOX9VmipXpUCrpZJUvwJDYGZGtYfdDIcFeFnL/QVaQWxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTLtmoPQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0579612CC59;
	Mon, 21 Dec 2026 17:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTLtmoPQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD37E1F000D9;
	Mon, 21 Dec 2026 17:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874573;
	bh=SSCNQ3zSWdL4kfS7B/Svju9hPf60BWCS/LCynhvp2s0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CTLtmoPQPBzl/iyYGbFWnYqPD5Z+OGkXeH+YI9kDqb2o1qeur/JKELmnPrrJsXD9r
	 gEVlG98dJiL1qqjvDSiIn90nAfbNI/Tjs3awPiDSI89AFxdMAhiyz8/5JnEwY1qBoT
	 BMBY4fDoXdV5k9mONcIMlxCTzbGQuZoki+IdRz/cKAYsMDGdDGPlweESeG4kkD1U2j
	 rZLRfQ2s6eXW+YnOGnCfi4+kESViHteH87SFQumxjXxVVWl6VaX5nqzNo9hvOv4Hti
	 vaJEWqhEjRC82IEpPTCRWL2Fk9QmLxrtCY3R72rlYLFwK1Zt6fgP7BMF2e0qrQTCXz
	 wucjd4nxREEbA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pengpeng Hou <hppiscas@163.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	aspriel@gmail.com,
	franky.lin@broadcom.com,
	hante.meuleman@broadcom.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	brcm80211-dev-list.pdl@broadcom.com,
	SHA-cyfmac-dev-list@infineon.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: brcmfmac: bound NVRAM comment parsing
Date: Mon, 21 Dec 2026 12:00:58 -0500
Message-ID: <20261221171316.1184659-743-sashal@kernel.org>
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

From: Pengpeng Hou <hppiscas@163.com>

[ Upstream commit 3ffb0de666c6dc3831a16ad33f9c9fd8a9310dcb ]

The NVRAM comment handler searches for a newline with strchr() even
though its input is a firmware buffer with an explicit length. A comment
at the end of an unterminated buffer can make the search read past that
input.

Keep the input extent in the parser and use bounded searches for newline
and NUL. Preserve the full input length: the capped size used to
allocate the output is not a bound on the input, which may contain more
than 64KiB of comments. Leave the outer parsing limit unchanged.

The issue was found by our static-analysis tool.

Assisted-by: gpt 5
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>
Link: https://patch.msgid.link/20260920034414.16948-1-hppiscas@163.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out tree is **Linux v7.3.6** at `1a0388846138`. Its brcmfmac
driver passes a firmware buffer and its byte count to the NVRAM parser,
but the comment handler searches beyond that count when it cannot find a
terminator. Commit `3ffb0de666c6` fixes the read, applies cleanly, and
preserves settings that follow long comments. The patched object
compiled, and five focused parser tests passed.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `wifi: brcmfmac`. Action verb `bound`. The patch
limits comment parsing to the bytes supplied by the firmware loader. |
| 1.2 | The commit contains `Assisted-by: gpt 5`, `Signed-off-by:
Pengpeng Hou <hppiscas@163.com>`, `Acked-by: Arend van Spriel
<arend.vanspriel@broadcom.com>`, `Link:
https://patch.msgid.link/20260920034414.16948-1-hppiscas@163.com`, and
`Signed-off-by: Johannes Berg <johannes.berg@intel.com>`. It contains no
`Reported-by`, `Tested-by`, `Reviewed-by`, `Fixes`, or stable `Cc`
trailer. The submitted email has two additional trailers, verified in
Phase 4. |
| 1.3 | The author reports a static-analysis finding. A trailing comment
can lack both newline and NUL within the supplied extent. `strchr()` has
no length argument, so the search can read past the input. The message
gives no affected release, crash trace, or field report. |
| 1.4 | This is an explicit memory-safety fix. The distinction between
input length and output allocation size also matters for compatibility
with existing NVRAM files. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file,
`drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c`, with **9
additions and 4 deletions**. The patch changes the private
`nvram_parser` structure, `brcmf_init_nvram_parser()`, and
`brcmf_nvram_handle_comment()`. |
| 2.2 | Hunks 1 and 2 document and add `size_t data_len`. Hunk 3 makes
the input pointers const and replaces the two `strchr()` calls with
`strnchr()` for newline and `memchr()` for NUL, both limited to
`data_len - pos`. Hunk 4 saves the original input length during
initialization, before the output allocation is capped. |
| 2.3 | The bug is an out-of-bounds **read**. The outer loop checks `pos
< data_len` before dispatch. That validates the starting byte but cannot
bound a `strchr()` scan starting there. The same loop guard makes the
new remaining-length subtraction valid. |
| 2.4 | The delimiter behavior is preserved. `strnchr()` stops at an
earlier NUL, so a later newline cannot cause the parser to skip the next
entry. If neither delimiter is in range, the handler returns `END`.
Output allocation, the outer loop, and the public interface are
unchanged. [Local handler](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c:172) ·
[Parser loop](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c:411) ·
[Kernel `strnchr()`](/home/sasha/linux-cve/lib/string.c:384) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | `3e99b08ab53c` introduced the unbounded newline search in the
v3.16 development cycle. Blame on the current lines points to
`279b4cb7bc14`, which retained that search and added the NUL fallback in
the v4.2 cycle. Both commits are ancestors of local `HEAD`. |
| 3.2 | The commit has no `Fixes` trailer. The mailing-list submission
names `3e99b08ab53c` (“brcmfmac: enhance nvram processing”). Its diff
confirms the origin. The later NUL-handling change accommodated another
delimiter while leaving both searches unbounded. |
| 3.3 | Recent file history includes optional-firmware warning handling
(`368f5098ed0b`) and NVRAM load-path cleanup (`b662bc503d95`). The
candidate and local tree have identical pre-change file contents. No
intervening refactor is needed. |
| 3.4 | Pengpeng Hou also authored `304950a467d8`, a separate brcmfmac
bounds check. `MAINTAINERS` lists Arend van Spriel, who acknowledged
this patch, as the Broadcom brcm80211 maintainer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:5369) |
| 3.5 | The local kernel declares and exports both replacement helpers.
The submitted fix is a standalone patch, and the application and
compilation checks found no missing prerequisite. |

### Phase 4 — Mailing-list review

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched v2 by patch ID. Its `-a` output listed v2
alone, but the v2 changelog linked v1, and I retrieved both threads.
Arend identified a concrete regression in v1: using the 64,000-byte
output cap as the input limit would discard settings after long
comments. He requested the original input length and a stable Cc. V2
addressed the concern and received his ack. The subject search found no
later revision or outstanding objection. [v1 review]‌(https://lore.kerne
l.org/all/20260914200336.1742565-1-arend.vanspriel@broadcom.com/) · [v2
acknowledgment](https://lore.kernel.org/all/20261004094545.1324258-1-
arend.vanspriel@broadcom.com/) |
| 4.2 | `b4 dig -w` confirmed that v2 went to Arend, linux-wireless,
both Broadcom lists, linux-kernel, and stable. Arend’s reply verifies
that the driver maintainer reviewed the change. |
| 4.3 | The linked submission attributes discovery to static analysis.
The retrieved discussions contained no separate incident report,
sanitizer trace, hardware test result, or affected-user count. [Original
v2 submission](https://lore.kernel.org/all/20260920034414.16948-1-
hppiscas@163.com/) |
| 4.4 | V1 and v2 are revisions of one patch. V2 uses `size_t`,
preserves the full input extent and outer loop, and respects an embedded
NUL when searching for newline. No companion patch was identified. |
| 4.5 | The stable archive search returned the maintainer’s request to
copy stable, the v2 submission, and the acknowledgment. The v2 email
carries `Fixes: 3e99b08ab53c` and `Cc: stable@vger.kernel.org`. The
technical basis for backporting is independently present in this
checkout. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The two modified functions are `brcmf_init_nvram_parser()` and
`brcmf_nvram_handle_comment()`. |
| 5.2 | `brcmf_fw_nvram_strip()` calls the initializer directly and
invokes the comment handler through `nv_parser_states[COMMENT]`. Its
caller is `brcmf_fw_request_nvram_done()`. This runs during firmware
processing, including the firmware-loader workqueue callback. |
| 5.3 | The initializer clears parser state and allocates output with
`kzalloc(..., GFP_KERNEL)`. The changed handler searches the input and
updates parser position and line state. It adds no allocation, locking,
or I/O. |
| 5.4 | PCIe and SDIO probe paths create `BRCMF_FW_TYPE_NVRAM` requests.
Firmware completion dispatches those requests to
`brcmf_fw_request_nvram_done()`, which passes `fw->data` and `fw->size`
to the parser. The direct file loader reads the file’s byte count
without guaranteeing a trailing NUL. This establishes device-probe
reachability. Direct unprivileged control was not established. [PCIe
request](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c:2256) ·
[SDIO request](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c:4442) ·
[Firmware handoff](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c:553) ·
[File allocation](/home/sasha/linux-cve/fs/kernel_read_file.c:80) |
| 5.5 | A driver-directory search found the two `strchr()` calls in this
handler. The nearby EFI country-code searches already pass `data_len` to
`strnstr()`. |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` gives `v7.3.6`, confirmed by the Makefile.
The unbounded searches are present at lines 177 and 179 of local
`firmware.c`. |
| 6.2 | Local `HEAD` and the candidate’s parent both have file blob
`22ff326f1924a32043e6765c39d8bae24066035a`. `git apply --check --index`
passed. The patched `firmware.o` compiled against the local v7.3.6 build
tree without backport adjustments. |
| 6.3 | Local source inspection rules out an equivalent fix. The path-
limited history search found the earlier NUL fallback, which still uses
`strchr()`. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT, driver-specific.** This is firmware initialization
for the Broadcom FullMAC WLAN driver. Exposure depends on the driver and
relevant bus support. [Driver Kconfig](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/Kconfig:1) |
| 7.2 | The last 20 local brcmfmac commits show active maintenance,
including DMA, P2P teardown, and SDIO fixes. The comment search itself
dates to v3.16. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The verified population is systems loading NVRAM through
brcmfmac’s PCIe or SDIO paths. The supplied checkout’s `.config` has
`CONFIG_BRCMFMAC` disabled, so that particular configuration does not
execute the driver. The source tree supports affected configurations. |
| 8.2 | The handler must process a comment with no newline or NUL left
inside the supplied extent. Trigger frequency and unprivileged
reachability are unverified. |
| 8.3 | **HIGH for memory safety.** The code establishes a kernel read
beyond the firmware input. The evidence does not establish a field
crash, data disclosure, or privilege escalation. |
| 8.4 | **Benefit outweighs low regression risk.** The fix removes the
invalid read from a verified device-initialization path. Focused testing
confirmed newline and NUL handling, termination at the input boundary,
and retention of a setting after a 70,000-byte comment. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For backporting:** a longstanding, source-confirmed over-read,
an exact preimage match, maintainer review, a successful object build,
and passing parser tests. **Limitations:** exposure is driver-specific,
hardware validation was not performed, and field impact is unquantified.
|
| 9.2 | **1. Correct and tested — PASS.** Code inspection, object
compilation, and five host-side tests of the patched parser. **2. Real
bug — PASS.** The loader supplies a byte extent that the old handler
fails to honor. **3. Important issue — PASS.** Kernel out-of-bounds
read. **4. Small and contained — PASS.** One driver file, +9/−4. **5. No
new feature or API — PASS.** Private parser state only. **6. Applies
locally — PASS.** Exact preimage and successful application check.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:10) |
| 9.3 | No exception category is needed. This qualifies as a direct
memory-safety correction. |
| 9.4 | Backport `3ffb0de666c6` to this v7.3.6 tree as written. |

### Verification

- **Phase 1.** Read the upstream commit object and compared its subject,
  body, author, link, and trailers with the supplied candidate.
- **Phase 2.** Checked `git show --numstat` and all four diff hunks.
  Read the local parser loop, allocation calculation, and kernel
  implementations of `strchr()`, `strnchr()`, and `memchr()`.
- **Phase 3.** Ran line-limited blame, inspected both historical diffs,
  and used `git merge-base --is-ancestor` against the bracketing release
  tags and local `HEAD`. Checked path-limited file, function, and author
  histories, helper declarations and exports, and `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read
  the v2 mailbox and the linked v1 mailbox. Direct web access failed and
  direct Atom requests returned HTTP 403. Configured archive searches
  through `liblore` succeeded for both the general and stable archives
  and confirmed the review findings.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  source inspection to trace the state table, callers, bus request
  types, firmware-worker callback, direct file read, and nearby string
  searches.
- **Phase 6.** Checked the Git tag, Makefile version, file blob IDs,
  clean application against the index, and local history for an
  equivalent fix. Kbuild produced the patched x86-64 `firmware.o` in a
  temporary directory. The checked-out driver source was unchanged.
- **Phase 7.** Read driver Kconfig, `.config`, the maintainer entry, and
  the last 20 path-limited driver commits.
- **Phase 8.** Ran the patched parser state machine and local bounded-
  search implementations in a host harness with AddressSanitizer and
  UndefinedBehaviorSanitizer. All five cases passed: empty input,
  newline, embedded NUL before a later newline, a bounded input ending
  within a comment, and a valid setting after a long comment. These
  tests covered parser behavior; no hardware or full-kernel runtime test
  was performed.
- **Phase 9.** Compared the source, application check, test results, and
  review evidence with the checkout’s stable rules. The decision does
  not depend on an assumed crash, exploit, or number of affected users.

**YES**

 .../wireless/broadcom/brcm80211/brcmfmac/firmware.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
index 22ff326f1924a..a2ee7b43aa210 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c
@@ -37,6 +37,7 @@ enum nvram_parser_state {
  *
  * @state: current parser state.
  * @data: input buffer being parsed.
+ * @data_len: size of the input buffer, including comments.
  * @nvram: output buffer with parse result.
  * @nvram_len: length of parse result.
  * @line: current line.
@@ -51,6 +52,7 @@ enum nvram_parser_state {
 struct nvram_parser {
 	enum nvram_parser_state state;
 	const u8 *data;
+	size_t data_len;
 	u8 *nvram;
 	u32 nvram_len;
 	u32 line;
@@ -171,12 +173,14 @@ brcmf_nvram_handle_value(struct nvram_parser *nvp)
 static enum nvram_parser_state
 brcmf_nvram_handle_comment(struct nvram_parser *nvp)
 {
-	char *eoc, *sol;
+	const char *eoc, *sol;
+	size_t remaining;
 
-	sol = (char *)&nvp->data[nvp->pos];
-	eoc = strchr(sol, '\n');
+	sol = (const char *)&nvp->data[nvp->pos];
+	remaining = nvp->data_len - nvp->pos;
+	eoc = strnchr(sol, remaining, '\n');
 	if (!eoc) {
-		eoc = strchr(sol, '\0');
+		eoc = memchr(sol, '\0', remaining);
 		if (!eoc)
 			return END;
 	}
@@ -210,6 +214,7 @@ static int brcmf_init_nvram_parser(struct nvram_parser *nvp,
 
 	memset(nvp, 0, sizeof(*nvp));
 	nvp->data = data;
+	nvp->data_len = data_len;
 	/* Limit size to MAX_NVRAM_SIZE, some files contain lot of comment */
 	if (data_len > BRCMF_FW_MAX_NVRAM_SIZE)
 		size = BRCMF_FW_MAX_NVRAM_SIZE;
-- 
2.53.0

