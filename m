Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875258;
	b=T4pzx6CsMUEXTedyI8sOU3PBB4CwBR/49D79DZt+pwNscNyM4taSxW0b0LDMgJYnhso7
	 fykqpDH3Sv+GcrSU5bAzoDuEfMXKFgBCkR4XfQ1r+YgtbbBqWkrxQHxc0+BKT9SxjCvH7
	 BogdI7+zzKER+7cWcwQn9+66zzLyc09sMcItQo+DmnvIkBhpCmWNfAnfCjTfgembI0SfO
	 BmkoafPPDPlzllm0BRap8pBYKDCaJJoXax7iOP7QLb8xqW7B5/TW72yrU0itwGvfTcoFG
	 L5T3LTeK2DqtqRDffMrTFh6prNU+zGgDD2GwNC9rpbWeK6gPZrj02emfzDMcHzVUsYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=k8PrhsTkNAGBELILHFbMrSjRu49g+VTPRnqs8W3oV/k=;
	b=xgG/9MUQPmNbqcIdwyAfj2zz/w0Bp4a1Lsp8i+KcZkh6Bsn+nFJCYuofVEoWHa7sXYPs
	 oufxAbXsWtBifWUkqwxUcxo2E/kzJVabkf2fep5Fc5D/ZMFp8JYSI9IIBCaeblSS9Luig
	 QgLoGysWnP5+ZH5YG2Bq2ialbaCaBWqVJOpUulko9Gs21bCP/UEkjmg74HJRHqryo3lKs
	 SBbvRGX5rlCdVlyA/dNNbThVkacN6FuMsL3XPujlPZE8dm4CyVEDKQ/Xn/0NTvslta4ug
	 64JnsGP2RJoyNVlYa21U8wWQuLXJF09RCKgN2RAoQlHG+1a9vX6aercBS4WbGTwezYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lov5LYVX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718E6606BA4E;
	Mon, 21 Dec 2026 17:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lov5LYVX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4871E1F000DB;
	Mon, 21 Dec 2026 17:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875258;
	bh=k8PrhsTkNAGBELILHFbMrSjRu49g+VTPRnqs8W3oV/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lov5LYVXhVI1ZIt2JgoxTyBUAw/klmgPO1X/r38NIlKkXffqdF5iJdkpLnA8tR3Gz
	 sMDYodvJfpYtrp3F+Ib07a/huPlemHkvnvWmLrGuuhRVwvsRI2mGJHiNYV9wRJuFfw
	 ZVUWbhFB+P9pqcXSb82aizwaCeVBG0DssE2ARHLkKWQZoPkIqjAUtF4aj/5FKJ29zi
	 B9Fds6sjKxNG3v+9pCttiER7zE8ruX+V9BYvswLTzQhn21Jt2XPi/Rz50DnsSxn3/Y
	 rrPnYQ+4YSGSyG17TvnabAkt13njt6z8geTVwGf/n4+/nBKQ8wsZoqKCnnR963w9RR
	 kjFdcASRS2RXA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yichong Chen <chenyichong@uniontech.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	djakov@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] interconnect: debugfs: replace writable string helper
Date: Mon, 21 Dec 2026 12:07:18 -0500
Message-ID: <20261221171316.1184659-1123-sashal@kernel.org>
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

From: Yichong Chen <chenyichong@uniontech.com>

[ Upstream commit 493daf5bf2b9e931c93ef9223c840b0a6bb35474 ]

debugfs_create_str() is being made read-only because its generic write
path is hard to make safe without adding more locking to the helper.

Convert the interconnect debugfs client src_node and dst_node entries to
local file operations before removing writable string support from
debugfs_create_str().  Protect the string replacement and path lookup with
the existing debugfs_lock.

The old code duplicated the strings under rcu_read_lock(), so it had to use
GFP_ATOMIC.  The local file operations protect src_node and dst_node with
debugfs_lock instead, so the allocation can use GFP_KERNEL.

Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Link: https://patch.msgid.link/20260807100053.1089834-2-chenyichong@uniontech.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Investigation done. Here is the analysis.

## Phase 1: Commit message

- **1.1 Subject:** `interconnect: debugfs:`, verb "replace". It converts
  the test-client `src_node`/`dst_node` entries away from writable
  `debugfs_create_str()`.
- **1.2 Tags:** Author SoB from Yichong Chen, `Link:` to
  patch.msgid.link/20260807100053.1089834-2, Greg KH SoB. There are no
  Reported-by, Tested-by, Reviewed-by, Fixes or Cc: stable tags.
- **1.3 Body:** This is patch 1 of a 3-patch series. Patch 3 makes
  `debugfs_create_str()` read-only, because concurrent writers on its
  generic write path could free the same old string twice. This patch
  moves interconnect to local fops guarded by `debugfs_lock`, so the
  allocation can be GFP_KERNEL instead of GFP_ATOMIC under RCU.
- **1.4 Hidden fix?** It is a prerequisite and conversion patch. On its
  own it removes this file's use of the racy generic string writer.

## Phase 2: Diff

- **2.1** One file, `drivers/interconnect/debugfs-client.c`, 81 lines
  changed. It adds `icc_node_read()`, `icc_node_write()` and
  `icc_node_fops`, and modifies `icc_get_set()`, `icc_commit_set()` and
  `icc_debugfs_client_init()`.
- **2.2**
  - Read side: it copies the string under the mutex and returns it with
    a trailing newline.
  - Write side: it uses `memdup_user_nul` and `strim`, swaps the pointer
    under the mutex, then frees the old string.
  - `icc_get_set()` drops RCU in favour of `guard(mutex)`. GFP_ATOMIC
    becomes GFP_KERNEL.
  - `icc_commit_set()` converts to `guard(mutex)` with no behaviour
    change.
  - Init uses `debugfs_create_file(..., &icc_node_fops)` instead of
    `debugfs_create_str(..., 0600, ...)`.
- **2.3** Category: API migration plus synchronization. Writes and
  lookups on `src_node`/`dst_node` are now serialized by the existing
  `debugfs_lock`.
- **2.4** The change is straightforward. The `goto out` paths are fine
  with `guard()` because nothing after `out:` needs the unlock any more.
  The regression risk is effectively nil, because the whole block sits
  under `#undef INTERCONNECT_ALLOW_WRITE_DEBUGFS`.

## Phase 3: Git history

- **3.1 Blame:** The `debugfs_create_str("src_node", 0600, ...)` calls
  and the `#undef` gate come from 770c69f037c18 ("interconnect: Add
  debugfs test client"), merged for v6.7 per `git describe --contains`.
  The code is present in this tree.
- **3.2 Fixes:** There is no Fixes: tag. The series' patch 3
  (5ec78be95520) carries `Fixes: 86b5488121db`.
- **3.3 Series status in this tree:**
  - Patch 3, the debugfs read-only change, is **already in v7.3.6** as
    ff52a51ea732c.
  - Patch 2, soundwire, is **already in v7.3.6** as 11a90a27a13ff.
  - Patch 1, this commit (mainline 493daf5bf2b9e), is **missing**.
- **3.4 Author:** Yichong Chen also wrote the two siblings above. Not
  the subsystem maintainer.
- **3.5 Dependencies:** None missing. `git apply --check` of
  493daf5bf2b9e on v7.3.6 succeeds. `kzalloc_obj` is already in the
  context lines, and `guard`, `scoped_guard` and `memdup_user_nul` exist
  in this tree.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` shows v2 (2026-08-06) and v3 (2026-08-07). The
  applied version is v3 1/3, the latest.
- **4.2** The interconnect maintainer (djakov) and the original author
  of this code (quic_mdtipton) were on Cc.
- **4.3** Greg replied "now applied" on 2026-10-01. Danilo Krummrich
  said he had reported the same issue and agreed that read-only is the
  best fix for now; he wants a shared helper later.
- **4.4** Applying patch 3 is only safe once all writable users are
  converted, which is what patches 1 and 2 do.
- **4.5** There were no NAKs and no stable discussion in the thread.

## Phase 5: Code semantics

- **5.1–5.3** `icc_debugfs_client_init()` is called from interconnect
  core debugfs setup. The new fops are reached only through debugfs
  files.
- **5.4** The whole block is compiled only if someone edits the source
  to define `INTERCONNECT_ALLOW_WRITE_DEBUGFS`. No Kconfig enables it.
  When it is enabled, the files are root-only (0600).
- **5.5** The other `debugfs_create_str` users I grepped (arm_scmi, opp,
  sof, plus an i915 generic wrapper) pass read-only modes in the visible
  calls. I did not check the i915 parameter table modes. Interconnect is
  the remaining 0600 caller.

## Phase 6: This tree (v7.3.6)

- **6.1** The code exists here. The important point is that
  ff52a51ea732c in this tree now does `WARN(mode & 0222, ...)` and
  returns without creating the file. With the source gate enabled, the
  interconnect test client therefore:
  - fires two WARNs at init;
  - has no `src_node`/`dst_node` files;
  - can never get a path, so it is unusable.

  This regression was introduced in this stable series by taking patch 3
without patch 1. The ff52a51ea732c commit message's claim that "All
writable in-tree users have been converted" is false in v7.3.6.
- **6.2** It applies cleanly.
- **6.3** No equivalent fix is present.

## Phase 7: Subsystem

Interconnect debugfs test client: peripheral, developer-only (mainly
Qualcomm interconnect bring-up), and low churn.

## Phase 8: Impact and risk

- **8.1** Only developers who enable the test client by editing the
  source are affected.
- **8.2** In such a build the trigger is deterministic at boot.
- **8.3** The failure is two WARN splats and a test client that does not
  work. Severity is low-medium, but it is a regression this tree already
  ships.
- **8.4** Benefit is small but concrete: it completes a partially
  backported series and removes a stable-introduced WARN and breakage.
  Risk is about zero, since default builds do not compile the code at
  all.

## Phase 9: Synthesis

**For:**
- It is the prerequisite (1/3) of a series whose 2/3 and 3/3 are already
  in v7.3.6.
- Without it, the read-only change breaks this file and WARNs when the
  client is enabled.
- It applies cleanly, it is self-contained, the maintainer applied the
  series, and there were no objections.
- Default builds carry no risk.

**Against:**
- The code is compiled out by default, so few users are affected.
- It is described as an API conversion rather than a fix.

**Stable rules:**
1. Obviously correct: PASS.
2. Real bug in this tree: PASS (regression from the partial backport of
   ff52a51ea732c).
3. Important issue: FAIL on raw severity alone (developer-only), but it
   is mitigated by being a stable-introduced regression.
4. Small: PASS (81 lines, one file).
5. No new features or APIs: PASS (file-local fops only).
6. Applies: PASS (clean apply verified).

**Exception category:** none. This is a series-completion and regression
fix for an already-backported commit.

## Verification

- [Phase 1] Read the commit message (mainline 493daf5bf2b9e): only
  author/Greg SoBs and `Link:`.
- [Phase 2] Read the diff: one file, new local fops, `guard(mutex)`
  conversion, GFP_ATOMIC to GFP_KERNEL.
- [Phase 3] `git describe HEAD` = v7.3.6.
- [Phase 3] `git blame`: the 0600 `debugfs_create_str` calls and
  `#undef` gate come from 770c69f037c18, in v6.7 per `git describe
  --contains`.
- [Phase 3] `git merge-base --is-ancestor ff52a51ea732c HEAD`: in tree.
  `git show` confirms the WARN on write bits and the early return.
- [Phase 3] `git log v7.3..HEAD`: soundwire sibling 11a90a27a13ff is in
  tree. The interconnect patch is absent; the file is unchanged here.
- [Phase 3] `git format-patch -1 493daf5bf2b9e | git apply --check`:
  clean, rc=0.
- [Phase 4] `b4 dig -a`: v2 then v3; the applied version is v3 1/3.
- [Phase 4] Thread mbox: Greg "now applied"; Danilo agrees read-only is
  the right fix; djakov and quic_mdtipton on Cc; no NAKs.
- [Phase 5] `grep debugfs_create_str`: interconnect is the remaining
  0600 caller in the calls checked; the i915 parameter table modes were
  not checked.
- [Phase 6] Confirmed `src_node`/`dst_node` still use
  `debugfs_create_str(..., 0600, ...)` at lines 165-166 of the local
  file.
- UNVERIFIED: Whether anyone has hit the WARN in v7.3.6. No report was
  found, and the code is source-gated.

This patch is the missing first part of a series whose other two patches
are already in v7.3.6. Without it, the read-only change already in this
tree breaks the interconnect test client and makes it WARN. The patch
applies cleanly and cannot affect default builds.

**YES**

 drivers/interconnect/debugfs-client.c | 81 +++++++++++++++++++++------
 1 file changed, 64 insertions(+), 17 deletions(-)

diff --git a/drivers/interconnect/debugfs-client.c b/drivers/interconnect/debugfs-client.c
index 91f86d9237a68..238d282303ffa 100644
--- a/drivers/interconnect/debugfs-client.c
+++ b/drivers/interconnect/debugfs-client.c
@@ -5,6 +5,7 @@
 #include <linux/debugfs.h>
 #include <linux/interconnect.h>
 #include <linux/platform_device.h>
+#include <linux/slab.h>
 
 #include "internal.h"
 
@@ -36,6 +37,59 @@ struct debugfs_path {
 	struct list_head list;
 };
 
+static ssize_t icc_node_read(struct file *file, char __user *user_buf,
+			     size_t count, loff_t *ppos)
+{
+	char **node = file->private_data;
+	char *copy;
+	size_t len;
+	ssize_t ret;
+
+	scoped_guard(mutex, &debugfs_lock) {
+		copy = kstrdup(*node ?: "", GFP_KERNEL);
+	}
+	if (!copy)
+		return -ENOMEM;
+
+	len = strlen(copy);
+	copy[len++] = '\n';
+	ret = simple_read_from_buffer(user_buf, count, ppos, copy, len);
+	kfree(copy);
+	return ret;
+}
+
+static ssize_t icc_node_write(struct file *file, const char __user *user_buf,
+			      size_t count, loff_t *ppos)
+{
+	char **node = file->private_data;
+	char *old, *new;
+
+	if (*ppos)
+		return -EINVAL;
+	if (count + 1 > PAGE_SIZE)
+		return -E2BIG;
+
+	new = memdup_user_nul(user_buf, count);
+	if (IS_ERR(new))
+		return PTR_ERR(new);
+	strim(new);
+
+	scoped_guard(mutex, &debugfs_lock) {
+		old = *node;
+		*node = new;
+	}
+
+	kfree(old);
+	return count;
+}
+
+static const struct file_operations icc_node_fops = {
+	.open = simple_open,
+	.read = icc_node_read,
+	.write = icc_node_write,
+	.llseek = default_llseek,
+};
+
 static struct icc_path *get_path(const char *src, const char *dst)
 {
 	struct debugfs_path *path;
@@ -54,26 +108,19 @@ static int icc_get_set(void *data, u64 val)
 	char *src, *dst;
 	int ret = 0;
 
-	mutex_lock(&debugfs_lock);
-
-	rcu_read_lock();
-	src = rcu_dereference(src_node);
-	dst = rcu_dereference(dst_node);
+	guard(mutex)(&debugfs_lock);
 
 	/*
 	 * If we've already looked up a path, then use the existing one instead
 	 * of calling icc_get() again. This allows for updating previous BW
 	 * votes when "get" is written to multiple times for multiple paths.
 	 */
-	cur_path = get_path(src, dst);
-	if (cur_path) {
-		rcu_read_unlock();
+	cur_path = get_path(src_node, dst_node);
+	if (cur_path)
 		goto out;
-	}
 
-	src = kstrdup(src, GFP_ATOMIC);
-	dst = kstrdup(dst, GFP_ATOMIC);
-	rcu_read_unlock();
+	src = kstrdup(src_node, GFP_KERNEL);
+	dst = kstrdup(dst_node, GFP_KERNEL);
 
 	if (!src || !dst) {
 		ret = -ENOMEM;
@@ -105,7 +152,6 @@ static int icc_get_set(void *data, u64 val)
 	kfree(src);
 	kfree(dst);
 out:
-	mutex_unlock(&debugfs_lock);
 	return ret;
 }
 
@@ -115,7 +161,7 @@ static int icc_commit_set(void *data, u64 val)
 {
 	int ret;
 
-	mutex_lock(&debugfs_lock);
+	guard(mutex)(&debugfs_lock);
 
 	if (!cur_path) {
 		ret = -EINVAL;
@@ -130,7 +176,6 @@ static int icc_commit_set(void *data, u64 val)
 	icc_set_tag(cur_path, tag);
 	ret = icc_set_bw(cur_path, avg_bw, peak_bw);
 out:
-	mutex_unlock(&debugfs_lock);
 	return ret;
 }
 
@@ -162,8 +207,10 @@ int icc_debugfs_client_init(struct dentry *icc_dir)
 
 	client_dir = debugfs_create_dir("test_client", icc_dir);
 
-	debugfs_create_str("src_node", 0600, client_dir, &src_node);
-	debugfs_create_str("dst_node", 0600, client_dir, &dst_node);
+	debugfs_create_file("src_node", 0600, client_dir, &src_node,
+			    &icc_node_fops);
+	debugfs_create_file("dst_node", 0600, client_dir, &dst_node,
+			    &icc_node_fops);
 	debugfs_create_file("get", 0200, client_dir, NULL, &icc_get_fops);
 	debugfs_create_u32("avg_bw", 0600, client_dir, &avg_bw);
 	debugfs_create_u32("peak_bw", 0600, client_dir, &peak_bw);
-- 
2.53.0

