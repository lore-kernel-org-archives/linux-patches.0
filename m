Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874454;
	b=QsmxAa5HKIqeGHmSBbPXiaYOxUBKLTeqE6yc4VoYhOtyyohnDE+t35DWi2KxeHmBiAR9
	 SIqCm5OZEsFCi1GNwW3uzKGrgnj5rN8uIJLAtj2xEeeTJOdilTxaYNoXJOXOGl3PZkYM3
	 cjFM1Sb80Wf8VUsTG3AD3PRd0jjG7ReqYWwwQxo8/VVp5uIrUY2ekHIE3sMGCkd7/X0H7
	 XqAJ02g/AwSfg6CqqkJQNYx1kGWyQQprgsmj5pSnrq8Sn1aWvgB6xTXNLWEdHmIIcug8J
	 n51PMp/njiTy5K34WZmhBgr1AyoNWdkpGE0wy62NZvrq4Yf//x0X4Q6vXafBieSyrdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=2FS+4OQw0nXvgN1wbVgrbvNI+mHY5Wd9Z9WG/HIgr8E=;
	b=HFh7t9UAx11UD3Ux2ejIbDL0RF+Nq4VrkAlTXiNYDjkjcMF1OFETCl59d3Euf4cLY7Xz
	 AXlnvVdR9iyd5WrLgfKICXLWMs0NAV5i7e/vj1MziTQ83ubZe6GFctMazVT0V0OSyBcVb
	 JpZ/t89aW0uLPX+7Kx6wOzU475QDrFcm6ShiCsiVVqqzfGb4o9XWYiPhc6+JTS9Byn9YG
	 BQY0k6nWQIAQjXHd5RzolBY/4hvi9DQT4yZXco/UTVj0ottAZxzQG3ylBIxFyTRqlCmlj
	 TAv5vnm0BcMeHeF5Jj+2/JsbmrUPQEf37Vd9eQ3f/tFpVGwwS+6qhhEcJFQy5R2Ny+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCMJktob;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD5161193AB;
	Mon, 21 Dec 2026 17:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCMJktob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 747C11F008B5;
	Mon, 21 Dec 2026 17:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874454;
	bh=2FS+4OQw0nXvgN1wbVgrbvNI+mHY5Wd9Z9WG/HIgr8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aCMJktoba9730UDGUVWAaWVgSihPixFtYDQLcqqSEBR0FhcwqJ0nJ3F3NsrWeqb09
	 VeEXncpHpp+YyOh1IcT5BSR3oY1IUpESpeCZ3D/eKD/YxNuPx5buSJTU2LtiKZqjdf
	 GVznBIaaFuUXwye5S7f7h5f5VcufbTPYypHr+IOaCIKvmZPSCDcnIHUG+Vq+7VLqpj
	 xneLy4SlbVvOiFofANJdxvZ3+jX06nzlKtcVYUlel2SBL8eItJMcyIGHBbFQ5C2ayF
	 8faKrn1qevKMYDMuWpAazTPzSLnr9JSAspSQzZdrCp32KFkuKgrHcJjOTcU4XfXqi9
	 YSV7WjBQ5M+rw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Georgi Djakov <djakov@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] interconnect: Add kernel-doc for devm_of_icc_get(), icc_enable() and icc_disable()
Date: Mon, 21 Dec 2026 11:59:48 -0500
Message-ID: <20261221171316.1184659-673-sashal@kernel.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit 77cac270e34c5f013074ff5a03dea39209df6737 ]

Documentation/driver-api/interconnect.rst lists devm_of_icc_get(),
icc_enable() and icc_disable() in its kernel-doc directive for
drivers/interconnect/core.c, but none of the three functions has a
kernel-doc comment. The directive silently produces nothing for them, so
the consumer API section of the rendered documentation never shows
them.

Add kernel-doc comments in the style of the neighbouring functions.

Assisted-by: LLM
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Link: https://patch.msgid.link/20260912115456.89169-1-kmehltretter@gmail.com
Signed-off-by: Georgi Djakov <djakov@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `77cac270e34c` to the checked-out Linux v7.3.6 tree.** I
built the interconnect manual page before and after applying the patch
to a temporary copy. Before the patch, only **7 of the 10** requested
core API entries appeared. Afterward, **all 10** appeared. Both builds
completed without warnings. The patch applies cleanly and adds only the
three missing kernel-doc comments. [Local consumer API
directive](/home/sasha/linux-cve/Documentation/driver-
api/interconnect.rst:100)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `interconnect`. Action `Add`. The stated
intent is to document three existing consumer functions. |
| 1.2 Tags | `Assisted-by: LLM` · `Signed-off-by: Karl Mehltretter
<kmehltretter@gmail.com>` · `Link:
https://patch.msgid.link/20260912115456.89169-1-kmehltretter@gmail.com`
· `Signed-off-by: Georgi Djakov <djakov@kernel.org>`. These are the
complete commit trailers. A separate review endorsement is recorded in
Phase 4. |
| 1.3 Body | The consumer manual explicitly requests three functions
whose definitions lack kernel-doc comments. The author reports that the
generator silently omits their entries. The message identifies no
affected release, crash, or build failure. The local HTML test
reproduced the stated symptom. |
| 1.4 Hidden fix | This is an explicit documentation fix. Every added
line belongs to one of the three comment blocks. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/interconnect/core.c`, **+32/−0**,
in two hunks. The comments precede `devm_of_icc_get()`, `icc_enable()`,
and `icc_disable()`. |
| 2.2 Before and after | Hunk 1 supplies the getter’s ownership,
cleanup, and return contract. Hunk 2 documents both bandwidth helpers,
including what happens to a disabled request and what each function
returns for a NULL path. These additions give Sphinx three function
entries. |
| 2.3 Mechanism | The getter registers successful paths with devres,
whose release callback calls `icc_put()`. The enable and disable
wrappers change each request’s `enabled` flag and reapply its stored
average and peak bandwidth. Aggregation uses zero bandwidth for disabled
requests. `__icc_enable(NULL, …)` returns zero before touching any
request. [Managed getter](/home/sasha/linux-
cve/drivers/interconnect/core.c:421) · [Enable and disable
implementation](/home/sasha/linux-cve/drivers/interconnect/core.c:768) ·
[Aggregation](/home/sasha/linux-cve/drivers/interconnect/core.c:271) |
| 2.4 Quality | The wording matches the implementation, including the
getter’s NULL result for a missing `interconnects` property and the
disabled-configuration stub. The patch changes no executable statements,
declarations, or exports. [Named lookup](/home/sasha/linux-
cve/drivers/interconnect/core.c:577) · [Consumer API and
stubs](/home/sasha/linux-cve/include/linux/interconnect.h) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `e145d9a184f2` introduced the managed
getter and `7d374b209083` introduced enable and disable. Both first
appeared in v5.8. The specific manual defect dates to **v7.1**, when
`97b5266dac80` added the directive that requests all three entries. All
three introducing commits are ancestors of local `HEAD`. |
| 3.2 Fixes tag | The commit has no `Fixes:` trailer. Blame and the diff
of `97b5266dac80` independently identify when the manual began
requesting the missing entries. |
| 3.3 Related history | Recent changes include `7562778563ad` in
managed-resource handling and `771ed1b12942` adding the by-index getter.
Neither supplies these comments. The candidate is a standalone patch. |
| 3.4 Author | The path-limited author history through the candidate
returned this patch alone for Karl Mehltretter under
`drivers/interconnect/`. The local `MAINTAINERS` entry lists final
signatory Georgi Djakov as interconnect maintainer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:13616) |
| 3.5 Prerequisites | The local `core.c` and the candidate’s parent have
the **same Git blob**, `4aa991a541018`. The directive and all three APIs
exist locally. No prerequisite or adaptation is needed. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched v2 by patch ID. It
found v1 on September 7 and v2 on September 12, 2026. On v1, Kuan-Wei
Chiu requested a description of `path` that covered its different
acquisition methods and an explicit zero return for NULL. V2
incorporated both points. Chiu then supplied `Reviewed-by: Kuan-Wei Chiu
<visitorckw@gmail.com>`. Neither retrieved thread contained a NAK or
stable nomination. [V1
review](https://lore.kernel.org/all/ap54tQSLFZs4N_KU@google.com/) · [V2
review](https://lore.kernel.org/all/arFmABi5mn12bF4S@google.com/) |
| 4.2 Recipients | `b4 dig -w` identified Karl Mehltretter, Georgi
Djakov, Kuan-Wei Chiu, `linux-pm@vger.kernel.org`, and `linux-
kernel@vger.kernel.org`. Both the listed maintainer and subsystem list
were included. [Original submission](https://patch.msgid.link/2026091211
5456.89169-1-kmehltretter@gmail.com) |
| 4.3 Bug report | The `Link:` points to the patch submission. The
retrieved threads document the omission but give no separate incident
report or affected-user count. |
| 4.4 Series | Each revision contained one patch. V2 was the latest
revision found and matched the commit. |
| 4.5 Stable discussion | The stable-archive subject search returned “No
results found.” A broader search surfaced an unrelated release thread. I
found no stable-specific rationale in either direction. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The three named functions gain documentation. No
function body changes. |
| 5.2 Callers | The managed getter has direct callers in driver probe
and initialization paths, including Qualcomm QSPI, PCIe, UFS, and Tegra
display. Direct enable and disable callers include the interconnect bulk
wrappers, KUnit, Qualcomm GENI, PCIe and QSPI, and both Qualcomm DWC3
implementations. QSPI alone provides a concrete use of all three APIs.
[QSPI probe](/home/sasha/linux-cve/drivers/spi/spi-qcom-qspi.c:701) ·
[QSPI runtime PM](/home/sasha/linux-cve/drivers/spi/spi-qcom-qspi.c:832)
|
| 5.3 Callees | `devm_of_icc_get()` calls `devres_alloc()` and
`of_icc_get()`, then registers or frees the devres record. Both
bandwidth wrappers call `__icc_enable()`, which calls `icc_set_bw()` for
a valid path. |
| 5.4 Reachability | The affected path is the documentation build.
Sphinx reads the `:functions:` list, extracts comments from `core.c`,
and emits the function entries. Building the page reproduced the defect
without invoking a driver or syscall. [Sphinx directive
implementation](/home/sasha/linux-
cve/Documentation/sphinx/kerneldoc.py:138) |
| 5.5 Analogues | Neighboring `of_icc_get()` and `of_icc_get_by_index()`
already document their return conventions. The bulk enable and disable
helpers also have kernel-doc. The separate `devm_of_icc_get_by_index()`
lacks a comment but is outside this directive’s requested list. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local defect | `git describe --exact-match HEAD` returned `v7.3.6`
at `1a0388846138`. Its directive names all three functions, and its
unpatched HTML omits exactly those three. |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` succeeded against the checkout. Applying the patch to a
scratch copy produced a `core.c` byte-identical to the candidate’s
postimage. |
| 6.3 Equivalent fixes | The local file history and baseline HTML
confirm that the three requested entries still need this fix. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** subsystem. The interconnect framework
exposes bandwidth requests to consumer drivers. This defect affects the
driver API reference. [Interconnect manual](/home/sasha/linux-
cve/Documentation/driver-api/interconnect.rst:93) |
| 7.2 Activity | The latest 20 local interconnect history entries
include core fixes, provider changes, and hardware-specific work. The
exact `core.c` preimage match resolves the applicability question
despite that activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Readers of the v7.3.6 interconnect consumer
reference, particularly driver authors looking up path ownership, NULL
handling, or bandwidth restoration. |
| 8.2 Trigger | Rendering the consumer page from this checkout
reproduces the omission. It requires no particular hardware, kernel
configuration, timing, or runtime trigger. |
| 8.3 Severity | **LOW.** Three requested reference entries disappear
silently. The unpatched page build exits successfully. |
| 8.4 Risk and benefit | The benefit is modest and measured: the page
gains exactly the three entries it requests. Regression risk is very low
because the patch adds only comments, their contents match the
implementation, and the patched page renders successfully. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** reproducible omission, verified correction,
accurate API descriptions, independent review, identical preimage, clean
application. **Against:** low severity and a benefit confined to
documentation readers. **Unverified:** the number of affected readers
and whether anyone encountered this outside the retrieved threads.
Neither is needed to establish the defect. |
| 9.2 Stable criteria | **1. PASS** — checked against code and tested in
rendered HTML. **2. PASS** — readers lose three explicitly requested
entries. **3. FAIL** — low-severity documentation issue. **4. PASS** —
32 added lines in one file. **5. PASS** — existing APIs only. **6.
PASS** — exact patch applies locally. |
| 9.3 Exception | The requested **documentation-fix exception** applies.
This restores missing API contracts and provides a concrete reader
benefit under the local stable rules. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:6) |
| 9.4 Decision | Include the patch in this tree. The successful before-
and-after test establishes the benefit, and the backport requires no
code adjustment. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the worktree, release tag, Makefile version, and
`HEAD`. Located the candidate with a path-limited subject search and
read its full message and trailers. Initial sandbox startup failed
because `/tmp` had exhausted its inodes. The checkout checks succeeded
on retry. The worktree-specific memory directory was absent, and the
shared project indexes yielded no candidate-specific match. |
| 2 | Read `git show --numstat --patch`, both changed regions, getter
and bandwidth implementations, aggregation logic, disabled-config stubs,
and driver-core unbind cleanup. Confirmed +32/−0 and the documented
behavior. |
| 3 | Ran line-limited blame on the functions and directive, inspected
the introducing commits, and checked ancestry against release tags and
`HEAD`. Reviewed path-limited recent, author, and subject history,
`MAINTAINERS`, and the preimage blob IDs. |
| 4 | Ran `b4 dig -c` with the default lookup, `-a`, `-w`, and `-m`.
Direct browser archive requests failed, but direct archive downloads and
b4 returned both revision threads. Read the review replies and checked
the stable archive’s search responses. |
| 5 | Semcode was unavailable. Used `git grep` with enclosing function
context, then read the QSPI call paths, bulk APIs, neighboring comments,
and Sphinx directive implementation. |
| 6 | Ran the clean-apply check and two focused Sphinx HTML builds using
the local page and kernel-doc extension. Initial scratch patch attempts
failed to produce a verified postimage and were discarded. The
successful run verified the postimage byte for byte and counted the HTML
function anchors: **7/10 before, 10/10 after**, zero diagnostics in both
builds. The checked source and manual files remained clean. |
| 7 | Read the subsystem’s maintainer entry and its 20 most recent path-
limited history entries. |
| 8 | Assessed impact from the observed HTML omission and risk from the
complete comment-only diff. Testing covered the affected manual page. No
runtime test was needed for the documentation verdict. |
| 9 | Compared the verified results with the checkout’s stable rules and
the requested documentation exception. Confirmed upstream ancestry and
completion of the verification commands. |

**YES**

 drivers/interconnect/core.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 4aa991a541018..802f07e806d5a 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -423,6 +423,17 @@ static void devm_icc_release(struct device *dev, void *res)
 	icc_put(*(struct icc_path **)res);
 }
 
+/**
+ * devm_of_icc_get() - get a path handle from a DT node based on name
+ * @dev: device pointer for the consumer device
+ * @name: interconnect path name
+ *
+ * This function is the resource managed version of of_icc_get(). The path
+ * is released with icc_put() automatically when @dev is unbound.
+ *
+ * Return: icc_path pointer on success or ERR_PTR() on error. NULL is returned
+ * when the API is disabled or the "interconnects" DT property is missing.
+ */
 struct icc_path *devm_of_icc_get(struct device *dev, const char *name)
 {
 	struct icc_path **ptr, *path;
@@ -786,12 +797,33 @@ static int __icc_enable(struct icc_path *path, bool enable)
 			  path->reqs[0].peak_bw);
 }
 
+/**
+ * icc_enable() - enable a path
+ * @path: interconnect path
+ *
+ * Mark all requests on the path as enabled and reapply the bandwidth that
+ * was last set with icc_set_bw().
+ * Passing a NULL @path is a no-op and returns 0.
+ *
+ * Return: 0 on success, or an appropriate error code otherwise.
+ */
 int icc_enable(struct icc_path *path)
 {
 	return __icc_enable(path, true);
 }
 EXPORT_SYMBOL_GPL(icc_enable);
 
+/**
+ * icc_disable() - disable a path
+ * @path: interconnect path
+ *
+ * Mark all requests on the path as disabled, so that they no longer count
+ * towards the aggregated bandwidth, and reapply the constraints. The
+ * requested bandwidth is kept and restored by icc_enable().
+ * Passing a NULL @path is a no-op and returns 0.
+ *
+ * Return: 0 on success, or an appropriate error code otherwise.
+ */
 int icc_disable(struct icc_path *path)
 {
 	return __icc_enable(path, false);
-- 
2.53.0

