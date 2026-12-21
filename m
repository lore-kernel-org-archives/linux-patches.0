Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873499;
	b=VEaJjcrdbEV8usIBoDlVOBl4xpwdGxMZO9TYGZBTaFOIZawxaoHXw+10U87hHF2oeo6w
	 UneWhyVsKVgvFCXHldc2cE/wKdXEL7XcvVtG4hJeQGvJ8Pz2lFUZUaluPhgLude9fOF8c
	 dHQU5j1co5EwHIMgkV39D5oPTTYV9y8sqqekPY0TRT428ILp82ONRi2TG29uGSDKZEy2B
	 Wg+0okgApvhPeI08hxzzmHwEGryQGmk7WlTjqGajuDF8l0GZJX1qy1xPZluAFWdUHZ3jk
	 OoW2fmjvE2wYsz/IOIR4WgQlmH/6EqOjjepCttZKNL6+f0gkxTy8Dplk/+9Sw0azVfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=vS/QX2fg6qSyRDLIeJ8XSUm8nJwPvDEJQVsKr4nq1Is=;
	b=fSA1Dbfe3RQS1qAGrWQIlaIAfD5P5O44qcXcYCPojLt0q6vUPkG6ndyll4KFfh5Wu9pO
	 YQwVRvqiepgBk/wwhDIOaF12x7j0XSK3aP7LhAc5na9KzDhh4/llXLpR/GIO5X0v6pg6J
	 eU9ED+rHXiux7a6qm+RW2j8PzKq0QXh1RJ8mjvu0ErrlsrIf6hc+MXnVe9mc107IvNOJ9
	 ny3eTVIl/ASkjl9wX6wm5/PEnYvRlfV/I8leQzEiszHLkTPcp9ZH6V1XJzFf5hoV19xwV
	 c4Q2pNiiGMSh3QS6pOM/VgVLhLi7KEW8JqG66C9MYawULHVqLb5/Q6HOgnsBTOpioHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeCM8LQM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0118C60726D0;
	Mon, 21 Dec 2026 17:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeCM8LQM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42B771F000DE;
	Mon, 21 Dec 2026 17:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873498;
	bh=vS/QX2fg6qSyRDLIeJ8XSUm8nJwPvDEJQVsKr4nq1Is=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XeCM8LQMZOONOTacwTvqitNgOazsxaY6z24NJbWNTOWyp5DJ6SsX9y7Y6hTmwJRZa
	 vmo8e/CTd1ISeSPCEgO/H8dnmr4UGrIbBToXpKHxKHh9xcA7WHNLb5ePMs/22oKZif
	 5F12hRdHkU/dV/LCtkJ6zlpNbeHdAhFeu/l7UgFlmipGKvJ2Q7NCqOaMWDmEq6QCyQ
	 BAZkaPj1EXsxQUgH2D+6lMcArR02DrTCMdnqRtYh4Xd+PjUEl+ZLO/LCsS5eFaQxyx
	 vJI+RgzI1CvwKo5VgZC7nMSOYtKWllbGKoVzAu38rBX3RSREZ32x4COMTT2XRKxW6S
	 JzhWSwPC0vZLA==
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
Subject: [PATCH AUTOSEL 7.3] wifi: nxpwifi: bound debug info output
Date: Mon, 21 Dec 2026 11:51:17 -0500
Message-ID: <20261221171316.1184659-162-sashal@kernel.org>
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

[ Upstream commit 93a443bb4e91183101f2a5faf826c41293aedcce ]

nxpwifi_debug_read() provides a PAGE_SIZE buffer to
nxpwifi_debug_info_to_buffer(), which formats debug state with
unbounded sprintf() calls. The same helper is also used for the firmware
dump.

Pass the output size to the helper and use scnprintf() while formatting.
Clamp the debug table counts and window size to the backing array lengths
before accessing them.

Assisted-by: LLM
Signed-off-by: Heyang Tan <thy15333007817@163.com>
Reviewed-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `93a443bb4e911` to the checked-out Linux v7.3.6 tree.** Its
`nxpwifi` debug reader allocates one page, but the formatter can produce
more than 4,096 bytes from data that fits its declared arrays. The patch
bounds both the writes and the length passed to userspace. It applies
independently and the patched driver compiled against this checkout. The
evidence establishes the capacity mismatch by inspection and arithmetic.
Hardware reproduction remains unverified.

### Phase 1 · Commit message

- **1.1 Record:** Subsystem `wifi: nxpwifi`. Action `bound`. The stated
  intent is to keep formatted debug information within the caller’s
  buffer.
- **1.2 Record:** The complete trailers are `Assisted-by: LLM`, `Signed-
  off-by: Heyang Tan <thy15333007817@163.com>`, `Reviewed-by: Jeff Chen
  <jeff.chen_1@nxp.com>`, and `Signed-off-by: Jeff Chen
  <jeff.chen_1@nxp.com>`. There are no `Fixes`, `Reported-by`, `Tested-
  by`, `Acked-by`, `Link`, or stable `Cc` trailers.
- **1.3 Record:** The body identifies the one-page allocation, unbounded
  `sprintf()` calls, and a second caller in the firmware-dump path. It
  describes passing capacity and clamping array traversal. It gives no
  affected version, observed crash, or stack trace.
- **1.4 Record:** This is an explicit memory-bounds fix. The word
  “debug” describes the interface. The writes themselves happen in
  kernel memory.

### Phase 2 · Diff and correctness

- **2.1 Record:** All four files are in
  `drivers/net/wireless/nxp/nxpwifi/`. `debugfs.c` changes by +1/−1,
  `main.c` by +4/−1, `util.c` by +25/−18, and `util.h` by +1/−0. Total
  **+31/−20**, confined to one formatter, its two callers, and its
  declaration.
- **2.2 Record:** `nxpwifi_debug_read()` passes `PAGE_SIZE`.
  `nxpwifi_drv_info_dump()` passes the remaining dump capacity after its
  prefix. The first `util.c` hunk introduces the capacity argument, byte
  counter, table-count clamps, and bounded field-name write. The second
  bounds the remaining scalar and table output, clamps each RX window
  traversal, and returns the bytes stored. `util.h` updates the
  prototype. These are diagnostic output paths.
- **2.3 Record:** The primary bug is an out-of-bounds write. A
  conservative count from the local field names, format strings, and
  array dimensions gives **at least 4,141 bytes** for the fixed fields
  and a full in-range RX snapshot, before TX output or the terminating
  NUL. The configured page is 4,096 bytes. The old reader also passes
  the resulting excessive length to `simple_read_from_buffer()`.
  [Formatter](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/util.c:222) · [Array
  dimensions](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/cfg.h:464) ·
  [Reader](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/debugfs.c:286)
- **2.4 Record:** For a positive capacity, `scnprintf()` returns at most
  the remaining capacity minus one. Accumulating that return value keeps
  every subsequent write and the final read length within the page.
  Oversized diagnostics can therefore truncate. One limitation matters
  for the firmware caller. Its prefix includes unbounded writes, and it
  still appends a footer with `sprintf()` after the helper. The patch
  protects the helper given a valid remaining capacity. Exhaustion of
  the 2 MiB firmware buffer was not established. [Formatting
  semantics](/home/sasha/linux-cve/lib/vsprintf.c:3011) · [Firmware
  caller and footer](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/main.c:1114)

### Phase 3 · Git history

- **3.1 Record:** Blame attributes the formatter and original calls to
  `73b01e57ed3e3`, *wifi: nxp: add nxpwifi driver for IW61x*. Ancestry
  places it after v7.2 and in v7.3-rc1, v7.3, and this checkout. Its
  first final release was v7.3.
- **3.2 Record:** There is no `Fixes` target to follow. Blame and
  ancestry independently identify the introducing commit.
- **3.3 Record:** Recent local changes in these files include
  allocation-helper conversion, firmware-init error handling, station-
  list protection, and channel-statistics initialization. Upstream, the
  candidate immediately follows `5033daff1534a`, the histogram debugfs
  fix. That commit changes a separate read handler.
- **3.4 Record:** The path-limited author search found three upstream
  `nxpwifi` commits by Heyang Tan, covering histogram output, debug-info
  output, and monitor RX header validation. `MAINTAINERS` lists Jeff
  Chen as the driver maintainer and Francesco Dolcini as reviewer. Chen
  reviewed this patch. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:19769)
- **3.5 Record:** The helper-name history search found the candidate.
  All required functions and array definitions exist locally. The
  independent apply check and build both succeeded with the histogram
  patch absent.

### Phase 4 · Mailing-list evidence

- **4.1 Record:** `b4 dig` matched v3 patch 2/2 by exact patch ID. Its
  revision search found a combined v2 and split v3. Dolcini requested
  separate patches and clearer commit messages, questioned the lack of
  runtime testing, and said he had not reviewed the code. Chen
  subsequently gave v3 his `Reviewed-by`. I found no later revision, v3
  objection, or stable nomination in the retrieved discussion. [Original
  submission](https://lore.kernel.org/linux-
  wireless/20260919044439.1042-1-thy15333007817@163.com/) · [v2
  feedback](https://lists.openwall.net/linux-kernel/2026/09/18/2068) ·
  [v3 review](https://lists.openwall.net/linux-kernel/2026/09/21/877)
- **4.2 Record:** `b4 dig -w` confirmed the submission included Chen,
  Dolcini, Johannes Berg’s address, `linux-wireless`, and `linux-
  kernel`. Chen’s reply verifies his review.
- **4.3 Record:** The author reported an x86-64 build with the driver,
  cfg80211, and debugfs enabled. In v2, the author explicitly described
  the output-size estimate as static and reported having no hardware or
  KASAN reproduction. I found no independent incident report or
  affected-user count. [Author’s testing
  statement](https://lists.openwall.net/linux-kernel/2026/09/18/1903) ·
  [v3 cover letter](https://lists.openwall.net/linux-
  kernel/2026/09/19/315)
- **4.4 Record:** Patch 1/2 bounds histogram output. Patch 2/2 fixes the
  shared debug-info formatter. They are independently applicable.
- **4.5 Record:** Targeted stable-archive searches for the subject and
  helper found no matching discussion. The broader `nxpwifi` control
  search returned results. This establishes what the searches found,
  without ruling out discussion under different wording.

### Phase 5 · Callers, callees, and reachability

- **5.1 Record:** The changed functions are `nxpwifi_debug_read()`,
  `nxpwifi_drv_info_dump()`, and `nxpwifi_debug_info_to_buffer()`. The
  header repeats the formatter declaration.
- **5.2 Record:** The per-interface debugfs file operations dispatch
  reads to `nxpwifi_debug_read()`. The SDIO device-dump worker calls
  `nxpwifi_drv_info_dump()`. Both call the formatter. [File operations
  and registration](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/debugfs.c:998) · [SDIO
  worker](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/sdio.c:2109)
- **5.3 Record:** The debug reader allocates a page, gets a snapshot,
  formats it, copies the requested data, and frees the page. The dump
  caller formats a snapshot into its existing allocation. The snapshot
  getters already cap the number of TX and RX entries. The formatter’s
  new clamps independently bound its reads. The RX snapshot producer has
  its own window-copy loop outside this diff. [Snapshot
  getters](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/11n.c:633)
- **5.4 Record:** Userspace can reach the formatter by reading the
  registered debug file when permissions allow. The driver also queues
  SDIO dump work from its coredump callback and command-timeout path.
  Formatting occurs in the worker on that path. [Coredump
  callback](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/sdio.c:446) · [Timeout
  path](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/cmdevt.c:921)
- **5.5 Record:** The local histogram reader uses the same one-page
  allocation and unbounded formatting pattern. Its separate upstream fix
  corroborates the series split. [Histogram reader](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/debugfs.c:193)

### Phase 6 · Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138e`. The local reader and both formatter calls still have
  the original three-argument interface and unbounded implementation.
- **6.2 Record:** `git apply --verbose --check` accepted every hunk. The
  debugfs hunk moved five lines. No source adjustment was needed. I
  applied the patch to a temporary copy of the v7.3.6 driver and
  compiled the combined `nxpwifi.o`. Its symbol table contains all three
  changed functions.
- **6.3 Record:** The candidate is not an ancestor of `HEAD`. Local file
  history and direct source inspection also found no equivalent fix. The
  latter check rules out the possibility that the bounds were already
  present under a different commit ID.

### Phase 7 · Subsystem context

- **7.1 Record:** **PERIPHERAL**, in the requested classification. This
  is the NXP IW61x wireless driver. The affected paths produce driver
  diagnostics.
- **7.2 Record:** The driver is actively maintained. Its 20 most recent
  local history entries include fixes to SDIO timeouts, RX reorder
  lifetime, firmware error handling, and beacon parsing.

### Phase 8 · Impact and risk

- **8.1 Record:** Exposure is driver- and configuration-specific. The
  debugfs object is built with `CONFIG_DEBUG_FS`. The firmware-dump
  caller is in the SDIO path. [Driver Makefile](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/Makefile) · [Driver
  Kconfig](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/Kconfig)
- **8.2 Record:** The page overrun requires a debug read whose formatted
  snapshot exceeds the allocation. Frequency on deployed hardware is
  unknown. The file is created with mode `0644`, while the default
  debugfs mount root is `0700`. Unprivileged reachability depends on
  effective mount and directory permissions. [File
  mode](/home/sasha/linux-
  cve/drivers/net/wireless/nxp/nxpwifi/debugfs.c:998) · [Default mount
  mode](/home/sasha/linux-cve/fs/debugfs/inode.c:33)
- **8.3 Record:** **CRITICAL consequence if triggered** under the
  requested severity scale. The formatter writes beyond a kernel
  allocation. A field crash, privilege escalation, or disclosure was not
  verified.
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** The patch removes the demonstrated page-capacity mismatch. Its
  observable trade-off is truncation of long diagnostics. Inspection
  found no change to packet handling, locking, or userspace interfaces.

### Phase 9 · Stable decision

- **9.1 Record:** The case for backporting rests on the local unbounded
  write, the independent size calculation, maintainer review, clean
  application, and successful compilation. The limitations are the
  absence of hardware runtime testing, unknown incidence, and the
  firmware caller’s separate unbounded formatting.
- **9.2 Record:** The six requested checks are below. The local rules
  also contain a literal 100-line limit *with context*. The default
  three-line-context diff has 111 hunk-body lines, including 60
  unchanged lines. That is a size-guideline exception to weigh alongside
  the 51 changed lines and narrow functional scope. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Verified byte-accounting
invariant, maintainer review, author build, and independent local object
build. Testing was compile-only. |
| Fixes a real user-facing bug | PASS | The debug read formats a
variable-length snapshot into one fixed page. |
| Important issue | PASS | Oversized output writes beyond kernel memory
allocated for the read. |
| Small and contained | PASS on scope | +31/−20 in one driver. The
literal default-diff count with context exceeds 100. |
| No new feature or API | PASS | The added parameter is private to the
driver. |
| Applies to the local tree | PASS | All hunks applied unchanged and the
patched driver object compiled. |

- **9.3 Record:** No device-ID, quirk, DT, build-fix, or documentation
  exception applies. The technical basis is the memory-corruption fix.
- **9.4 Record:** The verified one-page overflow risk outweighs
  diagnostic truncation and the context-line overage. The firmware-path
  limitation does not diminish the protection established for the
  debugfs reader.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject with path-limited Git searches. Read the
commit object, author, body, and trailers. |
| 2 | Checked `git show`, per-file `--numstat`, all five hunks, and
local `scnprintf()` semantics. Counted 47 fixed fields and the RX text
from the local formats and dimensions. The conservative totals were 923
+ 3,218 = 4,141 bytes. Verified the checkout’s 4 KiB page configuration.
|
| 3 | Ran line-limited blame on all four files, release-tag ancestry
checks, and path-limited file, author, and helper-name history searches.
Compared the parent histogram diff and checked the maintainer listing. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`, and read the v2 and
v3 mailboxes. This `b4` requires separate `-a` and `-m` invocations.
Direct archive web fetches failed, but `b4` retrieved the
correspondence. Checked the stable archive with targeted queries and a
positive control. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source
inspection to trace file registration, both callers, snapshot producers,
SDIO work scheduling, and the sibling histogram formatter. |
| 6 | Checked `HEAD`, release metadata, ancestry, file history, worktree
differences, and forward patch application. Built the patched x86-64
`nxpwifi.o` in a temporary directory. `file` and `nm` verified the
object and changed symbols. |
| 7 | Read driver Kconfig, Makefile, `MAINTAINERS`, SDIO device
matching, and 20 path-limited driver history entries. |
| 8 | Verified access modes, copy length, firmware allocation size, and
footer placement. **Unverified:** hardware reproduction, deployment
frequency, actual crashes, and exhaustion of the firmware buffer. |
| 9 | Read the checkout’s stable rules and counted the default diff’s
changed and context lines. The recommendation uses the verified local
bounds defect and build result. |

**YES**

 drivers/net/wireless/nxp/nxpwifi/debugfs.c |  2 +-
 drivers/net/wireless/nxp/nxpwifi/main.c    |  5 ++-
 drivers/net/wireless/nxp/nxpwifi/util.c    | 43 +++++++++++++---------
 drivers/net/wireless/nxp/nxpwifi/util.h    |  1 +
 4 files changed, 31 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/debugfs.c b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
index ccaf0eae37e3d..1ec4ab17b914c 100644
--- a/drivers/net/wireless/nxp/nxpwifi/debugfs.c
+++ b/drivers/net/wireless/nxp/nxpwifi/debugfs.c
@@ -299,7 +299,7 @@ nxpwifi_debug_read(struct file *file, char __user *ubuf,
 	if (ret)
 		goto free_and_exit;
 
-	p += nxpwifi_debug_info_to_buffer(priv, p, &info);
+	p += nxpwifi_debug_info_to_buffer(priv, p, PAGE_SIZE, &info);
 
 	ret = simple_read_from_buffer(ubuf, count, ppos, (char *)page,
 				      (unsigned long)p - page);
diff --git a/drivers/net/wireless/nxp/nxpwifi/main.c b/drivers/net/wireless/nxp/nxpwifi/main.c
index 8eefd57e92c93..505eee9e56700 100644
--- a/drivers/net/wireless/nxp/nxpwifi/main.c
+++ b/drivers/net/wireless/nxp/nxpwifi/main.c
@@ -1119,7 +1119,10 @@ void nxpwifi_drv_info_dump(struct nxpwifi_adapter *adapter)
 				continue;
 			priv = adapter->priv[i];
 			nxpwifi_get_debug_info(priv, debug_info);
-			p += nxpwifi_debug_info_to_buffer(priv, p, debug_info);
+			p += nxpwifi_debug_info_to_buffer(priv, p,
+					  NXPWIFI_FW_DUMP_SIZE -
+					  (p - (char *)adapter->devdump_data),
+					  debug_info);
 			break;
 		}
 		kfree(debug_info);
diff --git a/drivers/net/wireless/nxp/nxpwifi/util.c b/drivers/net/wireless/nxp/nxpwifi/util.c
index ae8444a141058..cf94fba22f791 100644
--- a/drivers/net/wireless/nxp/nxpwifi/util.c
+++ b/drivers/net/wireless/nxp/nxpwifi/util.c
@@ -220,19 +220,24 @@ int nxpwifi_get_debug_info(struct nxpwifi_private *priv,
 }
 
 int nxpwifi_debug_info_to_buffer(struct nxpwifi_private *priv, char *buf,
+				 size_t buf_size,
 				 struct nxpwifi_debug_info *info)
 {
-	char *p = buf;
+	size_t used = 0;
 	struct nxpwifi_debug_data *d = &items[0];
 	size_t size, addr;
 	long val;
+	u32 tx_tbl_num, rx_tbl_num, win_size;
 	int i, j;
 
 	if (!info)
 		return 0;
 
+	tx_tbl_num = min_t(u32, info->tx_tbl_num, ARRAY_SIZE(info->tx_tbl));
+	rx_tbl_num = min_t(u32, info->rx_tbl_num, ARRAY_SIZE(info->rx_tbl));
+
 	for (i = 0; i < num_of_items; i++) {
-		p += sprintf(p, "%s=", d[i].name);
+		used += scnprintf(buf + used, buf_size - used, "%s=", d[i].name);
 
 		size = d[i].size / d[i].num;
 
@@ -260,41 +265,43 @@ int nxpwifi_debug_info_to_buffer(struct nxpwifi_private *priv, char *buf,
 				break;
 			}
 
-			p += sprintf(p, "%#lx ", val);
+			used += scnprintf(buf + used, buf_size - used, "%#lx ", val);
 			addr += size;
 		}
 
-		p += sprintf(p, "\n");
+		used += scnprintf(buf + used, buf_size - used, "\n");
 	}
 
-	if (info->tx_tbl_num) {
-		p += sprintf(p, "Tx BA stream table:\n");
-		for (i = 0; i < info->tx_tbl_num; i++)
-			p += sprintf(p, "tid = %d, ra = %pM\n",
+	if (tx_tbl_num) {
+		used += scnprintf(buf + used, buf_size - used, "Tx BA stream table:\n");
+		for (i = 0; i < tx_tbl_num; i++)
+			used += scnprintf(buf + used, buf_size - used, "tid = %d, ra = %pM\n",
 				     info->tx_tbl[i].tid, info->tx_tbl[i].ra);
 	}
 
-	if (info->rx_tbl_num) {
-		p += sprintf(p, "Rx reorder table:\n");
-		for (i = 0; i < info->rx_tbl_num; i++) {
-			p += sprintf(p, "tid = %d, ta = %pM, ",
+	if (rx_tbl_num) {
+		used += scnprintf(buf + used, buf_size - used, "Rx reorder table:\n");
+		for (i = 0; i < rx_tbl_num; i++) {
+			used += scnprintf(buf + used, buf_size - used, "tid = %d, ta = %pM, ",
 				     info->rx_tbl[i].tid,
 				     info->rx_tbl[i].ta);
-			p += sprintf(p, "start_win = %d, ",
+			used += scnprintf(buf + used, buf_size - used, "start_win = %d, ",
 				     info->rx_tbl[i].start_win);
-			p += sprintf(p, "win_size = %d, buffer: ",
+			used += scnprintf(buf + used, buf_size - used, "win_size = %d, buffer: ",
 				     info->rx_tbl[i].win_size);
 
-			for (j = 0; j < info->rx_tbl[i].win_size; j++)
-				p += sprintf(p, "%c ",
+			win_size = min_t(u32, info->rx_tbl[i].win_size,
+					 ARRAY_SIZE(info->rx_tbl[i].buffer));
+			for (j = 0; j < win_size; j++)
+				used += scnprintf(buf + used, buf_size - used, "%c ",
 					     info->rx_tbl[i].buffer[j] ?
 					     '1' : '0');
 
-			p += sprintf(p, "\n");
+			used += scnprintf(buf + used, buf_size - used, "\n");
 		}
 	}
 
-	return p - buf;
+	return used;
 }
 
 bool nxpwifi_is_channel_setting_allowable(struct nxpwifi_private *priv,
diff --git a/drivers/net/wireless/nxp/nxpwifi/util.h b/drivers/net/wireless/nxp/nxpwifi/util.h
index 1a47c8c5b5302..a0ec722e6da5b 100644
--- a/drivers/net/wireless/nxp/nxpwifi/util.h
+++ b/drivers/net/wireless/nxp/nxpwifi/util.h
@@ -82,6 +82,7 @@ static inline dma_addr_t NXPWIFI_SKB_DMA_ADDR(struct sk_buff *skb)
 }
 
 int nxpwifi_debug_info_to_buffer(struct nxpwifi_private *priv, char *buf,
+				 size_t buf_size,
 				 struct nxpwifi_debug_info *info);
 
 static inline void le16_unaligned_add_cpu(__le16 *var, u16 val)
-- 
2.53.0

