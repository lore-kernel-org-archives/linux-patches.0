Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873791;
	b=rvZn0vDaZeJyiNpM3vkmLVJp+EChTNScCI1F44qkN5/TyWAmPQnRwVhLjcN2c1rAQEXK
	 Tde3vZXwlYrEKk9IZX8V3yEfed9eRZLz9l2UDx5oEJzvp4yWyz0c/aZkbUMRu2QljMFZb
	 13HT7M9am7HCLdiWiJb5cmVc5ak3+QqmQtZGDy4OPJTxmjQTo+i5KONYpP5FxOdqbzrgh
	 qg1pULFIbmhcXPcHaKv7A1GtvzEP5tLMRtO4vF8ogJb+bR1X+dZ5EUgR0EWmeb/4klizm
	 LnoU4DaJWzie5stNNlVJDM4DnTpSRa73exyZdu8DFi9ziE2vEnnYmVcTEIG7cpnAOXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873791;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7HWKGEOWA5rqZFHMhEcHbNzEZjkURaaSp6TTgZdYA54=;
	b=D3Oxk1ltS/HgWuVK0z7lpvYpAeCwWgdB4EWaJzPmodbaxRtElBHuGAUXM+q8Wuy8NUk9
	 eZtPZqmK7wW0PrzelpP/jZocOwW8zu3pCEaIY7YexnbxHqZlkaEuao/Tdpf5/OOZAdwgm
	 cxzxkztdBFI4LMpmYSpdjbbwCS7H1ICBozYUMJ6CcR51O5Fo+KcUMySkWbOwHhk8hN3Sv
	 44CT4tzakDN4/4tvKIqobNN7k6nGZs9A955KFEUjmnm05fzfpdj2ThAqghYOptLnle5e/
	 7f/piIl/cdyxuaIvPmIhF8EajKrlz4QQFmt0agHB6l4dAJiemFO9HxcSv6/DkaHQ1Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VL/LlNbu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF799607204C;
	Mon, 21 Dec 2026 17:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VL/LlNbu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D9F11F000DA;
	Mon, 21 Dec 2026 17:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873791;
	bh=7HWKGEOWA5rqZFHMhEcHbNzEZjkURaaSp6TTgZdYA54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VL/LlNbuey/KDMPI+7nxGHoVASDTR+x+Fes1xTYlsqL19nAHj+H5VWEakhbbKRX4K
	 OZ4cNgaU/3l7fF5GLbAQ1F4YctJQqKcSi6/tAILTyjWbV9cN3Pjf+ORiKVS8pAekDb
	 XSKy71vPkGtPz1n93FHF730t1LfH2fjMKoUVDO+6yvbM6gQGH/Gvl9ftmRCjzNHLGP
	 rWQydue0qFIWuxclZPMEGsb6OIQLE0D+N/dpxQflr0oVtEkITKxanXKW4Dn0aifeXF
	 7gQjP7C8pLknRP8lF4nPm9oRn7kbihGidmUITRmEipsQhjFbHEAFmRTp06a82DMeuU
	 KXvUD3G99FjqA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Heyang Tan <thy15333007817@163.com>,
	Jeff Chen <jeff.chen_1@nxp.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: nxpwifi: bound histogram debugfs output
Date: Mon, 21 Dec 2026 11:53:59 -0500
Message-ID: <20261221171316.1184659-324-sashal@kernel.org>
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

From: Heyang Tan <thy15333007817@163.com>

[ Upstream commit 5033daff1534a586536ee6e7f70f6886122464c5 ]

nxpwifi_histogram_read() writes histogram entries to a PAGE_SIZE buffer.
Each entry is formatted with sprintf(), so enough populated buckets can
write past the allocation.

Use scnprintf() with the remaining buffer space when formatting the
histogram.

Assisted-by: LLM
Signed-off-by: Heyang Tan <thy15333007817@163.com>
Reviewed-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `5033daff1534a` to the checked-out Linux v7.3.6 tree.** Its
histogram reader contains the exact nine unbounded writes the patch
replaces. A sufficiently large report can overwrite kernel memory before
the read returns. The patch applies cleanly, and I compiled the patched
object against this checkout. The functional trade-off is that an
oversized report ends at `PAGE_SIZE - 1` bytes and can stop partway
through a line.

### Phase 1 · Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: nxpwifi`. The verb is **bound**. The
stated intent is to keep histogram output inside its allocated page. |
| 1.2 Tags | `Assisted-by: LLM` · `Signed-off-by: Heyang Tan
<thy15333007817@163.com>` · `Reviewed-by: Jeff Chen
<jeff.chen_1@nxp.com>` · `Signed-off-by: Jeff Chen
<jeff.chen_1@nxp.com>`. These are all the trailers. |
| 1.3 Body | The author identifies a one-page allocation followed by
repeated `sprintf()` calls. Enough populated buckets produce an out-of-
bounds write. The message gives no affected version, crash trace, or
observed failure. |
| 1.4 Hidden fix | The message explicitly describes a memory-safety bug.
“Bound” refers to enforcing the allocation limit on every append. |

### Phase 2 · Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`drivers/net/wireless/nxp/nxpwifi/debugfs.c`, with 17 insertions and 12
deletions in `nxpwifi_histogram_read()`. |
| 2.2 Before and after | The single hunk converts nine append sites.
Four print the sample count, rate legend, and either the 11ac legend or
a newline. Five print the base rates, 11ac rates, SNR, noise floor, and
signal strength. Each now supplies the remaining page capacity to
`scnprintf()`. All are on the normal read path. |
| 2.3 Mechanism | The reader formats the report **before**
`simple_read_from_buffer()` applies the caller’s byte count. A short
read therefore offers no protection. A static calculation from the local
format string and array size gives 6,556 bytes for the signal-strength
table alone if all its counters are one. The checkout’s configured page
size is 4,096 bytes. This is a capacity calculation, not a hardware
observation. |
| 2.4 Quality | With `r` bytes remaining, the kernel’s `scnprintf()`
advances the cursor by at most `r - 1`. Once only the terminator fits,
subsequent calls advance by zero. This bounds both the writes and the
length passed to the copy helper. Reports that fit retain their
formatting. [Local reader](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/debugfs.c:193) · [Formatter
implementation](/home/sasha/linux-cve/lib/vsprintf.c:3011) |

### Phase 3 · Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Every original append and the page allocation trace to
Jeff Chen’s `73b01e57ed3e3`, “wifi: nxp: add nxpwifi driver for IW61x.”
Ancestry checks place its first mainline release in v7.3. It is present
in local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow.
Inspection of the blame-identified commit confirms it added the driver
and reader together. No later commit on the path to local `HEAD` changed
this file. |
| 3.3 File history | The local file history contains only the driver
introduction. On the candidate’s upstream history, the histogram change
is the next commit touching this file. It was submitted as patch 1 of 2.
|
| 3.4 Author | The NXP wireless path search found this candidate as
Heyang Tan’s only commit through the candidate revision and no commits
by Tan on local `HEAD`. `MAINTAINERS` lists reviewer Jeff Chen as the
driver maintainer and Francesco Dolcini as a reviewer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:19769) |
| 3.5 Prerequisites | The patch needs only the existing reader and
`scnprintf()`, which the same file already uses. It applies
independently of patch 2. |

### Phase 4 · Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the committed diff by
patch ID to v3 1/2. It found v2 and v3, and the newer-revision check
found no later submission. On v2, Dolcini requested separate fixes and
clearer commit messages, and questioned the lack of runtime testing. On
v3, Chen reviewed the bounded formatter and suggested `seq_file` as a
longer-term option. I found no v3 objection or stable nomination in the
thread. [v2 discussion](https://lore.kernel.org/linux-
wireless/20260918131537.904-1-thy15333007817@163.com/) · [v3
review](https://lore.kernel.org/linux-
wireless/arDmCFfgOGThdGxX@nxpwireless-Inspiron-14-Plus-7440/) |
| 4.2 Recipients | `b4 dig -w` identified Heyang Tan, Jeff Chen,
Francesco Dolcini, Johannes Berg, `linux-wireless`, and `linux-kernel`.
Chen supplied the `Reviewed-by`. [Original
patch](https://lore.kernel.org/linux-
wireless/20260919040253.590-2-thy15333007817@163.com/) |
| 4.3 Bug report and testing | There is no linked incident or named
reporter. The author reported an x86-64 build with `CONFIG_NXPWIFI=m`,
`CONFIG_CFG80211=m`, and `CONFIG_DEBUG_FS=y`. In v2 the author
explicitly said they lacked hardware and had no KASAN reproduction. The
number of affected users is unknown. [Testing
record](https://lore.kernel.org/linux-
wireless/20260919040253.590-1-thy15333007817@163.com/) · [Author’s
runtime-test disclosure](https://lore.kernel.org/linux-
wireless/20260918131537.904-1-thy15333007817@163.com/) |
| 4.4 Series | Patch 2 bounds a separate debug-info formatter also used
for firmware dumps. The histogram reader does not call that helper.
[Companion patch](https://lore.kernel.org/linux-
wireless/20260919044439.1042-1-thy15333007817@163.com/) |
| 4.5 Stable discussion | Searches by subject and reader name yielded no
matching stable-list discussion. Direct archive access failed, and the
b4 archive searches returned 404. A separate stable discussion or
objection remains unverified. |

### Phase 5 · Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `nxpwifi_histogram_read()` is the sole
function changed. |
| 5.2 Callers | `NXPWIFI_DFS_FILE_OPS(histogram)` installs it as the
file’s `.read` callback. `nxpwifi_add_virtual_intf()` calls
`nxpwifi_dev_debugfs_init()` after network-device registration to create
the per-interface file. [File operations and
registration](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/debugfs.c:998) · [Interface
setup](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/cfg80211.c:2516) |
| 5.3 Callees | The reader calls `get_zeroed_page()`, reads atomic
counters, formats them, calls `simple_read_from_buffer()`, and frees the
page. The copy helper trusts the available length supplied by the
reader. [Copy helper](/home/sasha/linux-cve/fs/libfs.c:1143) |
| 5.4 Reachability | Receive processing feeds the counters through
`nxpwifi_hist_data_add()` and `nxpwifi_hist_data_set()`. A userspace
read of the accessible histogram file invokes the formatter through VFS
and debugfs, in the reader’s process context. [Receive
path](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/sta_rx.c:149) · [Counter
updates](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/util.c:1080) |
| 5.5 Similar patterns | The same file already uses remaining-capacity
`scnprintf()` in `nxpwifi_rdeeprom_read()`. The neighboring
`nxpwifi_debug_read()` uses the separate helper discussed in patch 2.
[Existing bounded append](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/debugfs.c:624) |

### Phase 6 · Local applicability

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138e`. The local `debugfs.c` blob is `ccaf0eae37e3d`,
identical to the upstream patch’s preimage. All nine unbounded sites are
present. |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` succeeded. I also compiled the patched `debugfs.o` against
this checkout’s configured x86-64 headers in a temporary directory. No
source adjustment was needed. |
| 6.3 Equivalent fixes | The unchanged preimage, the local file history,
and inspection of the reader confirm that this checkout has no
equivalent bound. |

### Phase 7 · Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in the requested classification. The
affected code is a diagnostic read in the NXP IW61x wireless driver. |
| 7.2 Activity | The last 20 local NXP wireless path commits include
fixes to SDIO timeouts, beacon parsing, and error handling. The driver
is actively maintained, while the histogram reader dates unchanged to
its introduction. |

### Phase 8 · Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using the supported NXP hardware with
`CONFIG_NXPWIFI` and `CONFIG_DEBUG_FS` can expose the file. The
checkout’s `.config` enables debugfs and leaves NXPWIFI disabled. The
verdict covers users who enable this supported driver in the same source
tree. [Driver Kconfig](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/Kconfig:2) · [Build
rule](/home/sasha/linux-
cve/drivers/net/wireless/nxp/nxpwifi/Makefile:33) |
| 8.2 Trigger and access | An authorized reader opens the histogram
after enough counters have accumulated to produce an oversized report.
The file is `0644`, but the debugfs root defaults to `0700`.
Unprivileged reachability depends on mount and directory permissions.
Trigger frequency on hardware is unknown. [Debugfs access
rules](/home/sasha/linux-cve/Documentation/filesystems/debugfs.rst:25) |
| 8.3 Severity | **CRITICAL consequence** under the supplied rubric.
Exceeding the allocation writes into adjacent kernel memory. The
evidence establishes the write mechanism. No observed panic or privilege
escalation was verified. |
| 8.4 Trade-off | **High benefit for affected systems, low backport
risk.** The fix removes a kernel memory overwrite from a supported
diagnostic operation. Its cost is truncation of oversized diagnostics,
potentially mid-line. The diff introduces no locking, allocation, or
interface change. |

### Phase 9 · Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence balance | The decisive evidence is the exact local
preimage, a verifiable capacity mismatch, complete coverage of the
append sites, maintainer review, and successful application and
compilation. The limitations are restricted default access, loss of
trailing diagnostic text, and absence of hardware runtime testing. |
| 9.2 Stable rules | All six criteria pass as detailed below. [Local
stable-kernel rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:8) |
| 9.3 Exceptions | None needed. This qualifies as a kernel memory-
corruption fix. |
| 9.4 Decision | Backport the histogram patch independently to this
checkout. |

| Stable criterion | Assessment |
|---|---|
| Obviously correct and tested | **PASS.** The formatter’s return
contract proves the cursor bound. The author reported a build, and the
patched object compiled locally. Hardware runtime coverage remains
unverified. |
| Fixes a real user-facing bug | **PASS.** The registered read callback
can format more text than its allocation holds. |
| Fixes an important issue | **PASS.** The failure is an out-of-bounds
kernel write. |
| Small and contained | **PASS.** One function, one file, 17 insertions
and 12 deletions. |
| No new feature or API | **PASS.** The change bounds existing output. |
| Applies to the local tree | **PASS.** Exact preimage match, clean
apply check, successful object build. |

### Verification

- **Phase 1.** Located the exact subject in the path-limited upstream
  history and read the full commit and trailers. Confirmed
  `5033daff1534a` is an ancestor of `origin/master`.
- **Phase 2.** Compared the pre- and post-change blobs, counted nine
  formatter substitutions, and checked `get_zeroed_page()`,
  `vscnprintf()`, and `simple_read_from_buffer()`. Calculated the
  illustrative 6,556-byte output from the local format and array size.
  Verified `CONFIG_PAGE_SHIFT=12`.
- **Phase 3.** Ran line-range blame, inspected `73b01e57ed3e3`, and
  checked release and `HEAD` ancestry. Read the file, function-name,
  subsystem, and author histories with path limits. Compared the
  maintainer entry with the review trailer.
- **Phase 4.** Ran `b4 dig`, `-a`, `-w`, and `-m`. Read the v2 and v3
  mailboxes and checked for newer revisions. Direct web retrieval failed
  and direct HTTP queries returned 403. The b4 retrieval succeeded for
  the review threads. An initial archive API query failed to initialize;
  the corrected stable-list queries returned 404.
- **Phase 5.** Semcode was unavailable. Source searches and manual
  inspection confirmed the file-operation macro expansion, interface
  registration, VFS/debugfs read dispatch, RX counter updates, and
  nearby formatting patterns.
- **Phase 6.** Confirmed `v7.3.6` with `git describe HEAD`, `make
  kernelversion`, and the Makefile. Compared blob IDs, checked the local
  file history, and ran the apply and whitespace checks. Kbuild produced
  an x86-64 `debugfs.o`; `nm` confirmed the histogram reader and
  `scnprintf` reference. The driver source had no working-tree changes
  afterward.
- **Phase 7.** Read the driver Kconfig, Makefile, maintainer entry, and
  last 20 local NXP wireless commits to establish scope and activity.
- **Phase 8.** Checked the local configuration, debugfs file and root
  modes, histogram dimensions, and order of formatting and copying.
  **Unverified** items are field incidence, hardware runtime behavior,
  and any crash or exploit outcome.
- **Phase 9.** Compared those results with the checked-out stable rules.
  The decision rests on local code, verified formatter semantics, and
  clean applicability.

**YES**

 drivers/net/wireless/nxp/nxpwifi/debugfs.c | 29 +++++++++++++---------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/debugfs.c b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
index 1ec4ab17b914c..cd6e73a215f0c 100644
--- a/drivers/net/wireless/nxp/nxpwifi/debugfs.c
+++ b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
@@ -211,25 +211,26 @@ nxpwifi_histogram_read(struct file *file, char __user *ubuf,
 
 	phist_data = priv->hist_data;
 
-	p += sprintf(p, "\n"
+	p += scnprintf(p, PAGE_SIZE - (p - (char *)page), "\n"
 		     "total samples = %d\n",
 		     atomic_read(&phist_data->num_samples));
 
-	p += sprintf(p,
+	p += scnprintf(p, PAGE_SIZE - (p - (char *)page),
 		     "rx rates (in Mbps): 0=1M   1=2M 2=5.5M  3=11M   4=6M   5=9M  6=12M\n"
 		     "7=18M  8=24M  9=36M  10=48M  11=54M 12-27=MCS0-15(BW20) 28-43=MCS0-15(BW40)\n");
 
 	if (ISSUPP_11ACENABLED(priv->adapter->fw_cap_info)) {
-		p += sprintf(p,
+		p += scnprintf(p, PAGE_SIZE - (p - (char *)page),
 			     "44-53=MCS0-9(VHT:BW20) 54-63=MCS0-9(VHT:BW40) 64-73=MCS0-9(VHT:BW80)\n\n");
 	} else {
-		p += sprintf(p, "\n");
+		p += scnprintf(p, PAGE_SIZE - (p - (char *)page), "\n");
 	}
 
 	for (i = 0; i < NXPWIFI_MAX_RX_RATES; i++) {
 		value = atomic_read(&phist_data->rx_rate[i]);
 		if (value)
-			p += sprintf(p, "rx_rate[%02d] = %d\n", i, value);
+			p += scnprintf(p, PAGE_SIZE - (p - (char *)page),
+				       "rx_rate[%02d] = %d\n", i, value);
 	}
 
 	if (ISSUPP_11ACENABLED(priv->adapter->fw_cap_info)) {
@@ -237,27 +238,31 @@ nxpwifi_histogram_read(struct file *file, char __user *ubuf,
 		     i++) {
 			value = atomic_read(&phist_data->rx_rate[i]);
 			if (value)
-				p += sprintf(p, "rx_rate[%02d] = %d\n",
-					   i, value);
+				p += scnprintf(p, PAGE_SIZE - (p - (char *)page),
+					       "rx_rate[%02d] = %d\n",
+					       i, value);
 		}
 	}
 
 	for (i = 0; i < NXPWIFI_MAX_SNR; i++) {
 		value =  atomic_read(&phist_data->snr[i]);
 		if (value)
-			p += sprintf(p, "snr[%02ddB] = %d\n", i, value);
+			p += scnprintf(p, PAGE_SIZE - (p - (char *)page),
+				       "snr[%02ddB] = %d\n", i, value);
 	}
 	for (i = 0; i < NXPWIFI_MAX_NOISE_FLR; i++) {
 		value = atomic_read(&phist_data->noise_flr[i]);
 		if (value)
-			p += sprintf(p, "noise_flr[%02ddBm] = %d\n",
-				     (int)(i - 128), value);
+			p += scnprintf(p, PAGE_SIZE - (p - (char *)page),
+				       "noise_flr[%02ddBm] = %d\n",
+				       (int)(i - 128), value);
 	}
 	for (i = 0; i < NXPWIFI_MAX_SIG_STRENGTH; i++) {
 		value = atomic_read(&phist_data->sig_str[i]);
 		if (value)
-			p += sprintf(p, "sig_strength[-%02ddBm] = %d\n",
-				i, value);
+			p += scnprintf(p, PAGE_SIZE - (p - (char *)page),
+				       "sig_strength[-%02ddBm] = %d\n",
+				       i, value);
 	}
 
 	ret = simple_read_from_buffer(ubuf, count, ppos, (char *)page,
-- 
2.53.0

