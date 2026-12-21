Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875222;
	b=gmko9641vspKMdR1Ydkx5U57OA2fcFQlceh7GUl2XQlKu1udngZCZD2BAVdllPcoVKgy
	 Pk3VfV8iz9zWhj1tGXIoAAQNjoaQRy64NMmBuTlU+NmYaKof4KY2ZuIx+PF7VcicwoqND
	 5rwYTIa/ogfI+aZqYyoUuRzwWI3wsAce9ev5G3X/TLiNR9fNi9FoNP+ahw6VWWOgSkVPh
	 RsI2KaavMaPlxk8B/prjRhZgQS6aSv1r+5Ec8TJlypxxME4ft6x/RyQzz3D+Ai2QG875b
	 Mzn4I/W+CLLqDLYuCAJvkAQC7UVgQQXLcknXZSdDlvrmA5Za2fOP6d87a2StKCmtSKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=QUeMth/TVnN1GmN2xfNg4ryxjiTmTbtytrqouXpEXss=;
	b=GlRhmYHzHeRlChaj/KeWw4w6pnVCi2yigcKLHXZsHuAX6zZ83fX1Gg+/cbWKsBm0E+c1
	 2gZfZK1Q7nUETZCllWrwvD1WymzgkGz3qhFrZn+wMit4XyJpal+hvhmWmN4v41agifmEd
	 bPW8I5CJf7hJc597q11SHe4j1HE+ZBKheE0RB+3pned2dpOCu2k3I6h6JZq14215GDILe
	 J+sjguA9uEhDp/ZdMkEWwiw7ECevRWfclBYV45v6COos9+67Xl4Zicx9sh7cjH5OG20Lk
	 KVXo0iqq5Vzrao2Mpprr/b0d/+t8dJjgZosMuK7gOEvdC8xHUntrjqIQynEJpHYmV5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjunPE9b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C03608C0D0;
	Mon, 21 Dec 2026 17:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjunPE9b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7500A1F008B5;
	Mon, 21 Dec 2026 17:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875222;
	bh=QUeMth/TVnN1GmN2xfNg4ryxjiTmTbtytrqouXpEXss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TjunPE9bxRZUsFLkhqad6jCfYIGkUS82mz0tEMkAM2QZSYQDUZBlWtPIeJByKIdHA
	 zXg7/zUgUE0RaH622tt5inNrwoBbzjxET1/tQf15tPNKPCP8I/OFgDD84olgLsgoTC
	 xPnhnchsWBa/bHX57qdBLQ41b07WT2IAhZk8+rHWm2Z0UFtQ9Z70nKh8w/1nOoLuvR
	 lVbAg7rk9MXLgVLkpyyXwJ+zTURBZ+vX8tMqg6pNUZb/YTlnsYHYMs8MrRhQ5bZqwy
	 aq/u55XZQ9iYl9nT37hqoeN+uF+CXjX9eHu3VuTBIwNSg8rctdur0tlhDDWk5JeKke
	 1Y3DwG9jgO1JA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: David Engraf <david.engraf@sysgo.com>,
	Tony Lindgren <tony.lindgren@linux.intel.com>,
	Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>,
	Sasha Levin <sashal@kernel.org>,
	senozhatsky@chromium.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] printk: Remove console options before decoding the name
Date: Mon, 21 Dec 2026 12:07:01 -0500
Message-ID: <20261221171316.1184659-1106-sashal@kernel.org>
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

From: David Engraf <david.engraf@sysgo.com>

[ Upstream commit b80fc54890d44cd35360ca122b72224fe78061bf ]

This fixes a regression when a console option includes ':'. Commit
7640f1a44eba ("printk: Add match_devname_and_update_preferred_console()")
introduced console=DEVNAME:0.0 hardware style addressing by looking for a
colon. If the colon is part of an option the name is handled as devname
instead of ttyname.

Fix by handling the options first which will add a NULL terminator to the
string. Note that parsing the options first means that also idx parsing
needs changing. Handle the idx parsing by refactoring the code (thanks to
Petr Mladek).

Signed-off-by: David Engraf <david.engraf@sysgo.com>
Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
Reviewed-by: Petr Mladek <pmladek@suse.com>
Reviewed-by: John Ogness <john.ogness@linutronix.de>
Link: https://patch.msgid.link/20260924070153.250783-2-david.engraf@sysgo.com
[pmladek@suse.com: Updated the commit message as suggested by Tony Lindgren]
Signed-off-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "printk: Remove console options before decoding the name" go to
7.3.6?

**Tree:** v7.3.6 (`git describe HEAD`; Makefile says 7.3.6).
**Upstream commit:** b80fc54890d4. It is in mainline for 7.4; `git
describe --contains` gives next-20261009.

**Recommendation: backport to 7.3.6.** It fixes a regression that has
been in the tree since v6.11. With the old code, a `console=` argument
whose options contain a ':' is ignored without any message, so that
console never becomes preferred. The patch applies cleanly here. For
every input without a ':' in the options, the new parsing gives exactly
the same result as the old one.

The main point against it: no in-tree console driver is known to put a
':' in its options. The reporter hit the bug with their own out-of-tree
hypervisor console.

## Phase 1: Commit message

- **1.1 Record:** Subsystem is `printk`. The verb is "Remove … before
  decoding", which is a parse-order fix. Intent: options containing ':'
  must not cause the name to be parsed as a DEVNAME.
- **1.2 Record:** Tags are listed below. There is no Fixes: tag, no
  Reported-by:, no Tested-by: and no Cc: stable.
  - Signed-off-by: David Engraf (author).
  - Reviewed-by: Tony Lindgren (author of the commit that caused the
    bug), Petr Mladek (printk maintainer), John Ogness.
  - Link:
    patch.msgid.link/20260924070153.250783-2-david.engraf@sysgo.com.
  - Petr Mladek added a note that he edited the commit message, and his
    SoB.
- **1.3 Record:**
  - The bug: 7640f1a44eba ("printk: Add
    match_devname_and_update_preferred_console()") decides a `console=`
    argument is DEVNAME:0.0 style by looking for any ':' in the whole
    string. A ':' inside the options makes the name be treated as a
    devname instead of a tty name.
  - Symptom: the requested console is not selected.
  - The body says the idx refactoring is required by the fix, not a
    separate cleanup.
- **1.4 Record:** The commit message plainly calls it a regression fix,
  so nothing is hidden.

## Phase 2: Diff analysis

- **2.1 Record:** One file, `kernel/printk/printk.c`, +19/−17, all
  inside `console_setup()`. It is a surgical, single-function change.
- **2.2 Record:**
  - **Hunk 1.** Before: the ':' check runs on the full string, options
    included, and `buf` is copied before the options are cut off. After:
    the string is cut at the first ',' first, so the ':' check only sees
    the name part.
  - **Hunk 2.** Before: one loop breaks on a digit (tty case) or a ','
    (devname case), then `*s = 0` runs. After:
    - tty case: the name is truncated at the first digit and idx is
      parsed, as before.
    - devname case: idx = −1, as before.
    - The ',' break became unreachable now that `buf` never contains
      options. Petr Mladek reworked the code because Sashiko had flagged
      exactly that.
- **2.3 Record:** A logic/parse-order bug. A ':' in the options made
  `devname` get set. The name was then copied into `c->devname` with
  `name` = NULL and idx = −1. A devname entry only becomes active when
  `match_devname_and_update_preferred_console()` finds a matching
  serial-core `"%s:%d.%d"` string (`serial_base_bus.c`). A plain name
  like "ttyS0" never matches, so the `console=` entry is silently dead.
- **2.4 Record:** Quality is high. I checked equivalence with a
  userspace copy of the old and new code over 18 inputs:
  - Identical results for every input without a ':' in the options:
    ttyS0, `ttyS0,115200n8`, `0,115200`, tty0, hvc0, ttyAMA0,
    uart8250/uart early forms, `00:04:0.0[,opts]`,
    `serial8250:0.1,9600`, and bare ttyS/tty.
  - Only `ttyS0,foo:bar`, `hvc0,a:b` and `ttyX,1:2` change, from a wrong
    devname to the correct tty name and idx.
  - The code only runs at `__init` time, during command-line parsing.
    Regression risk is minimal.

## Phase 3: Git history

- **3.1 Record:** Blame shows the faulty ':' check came from
  7640f1a44eba (Tony Lindgren, 2024-07-03). The surrounding code dates
  from 2006–2014, plus e0550222e03b (strscpy, 2024).
- **3.2 Record:** There is no Fixes: tag, but the body names
  7640f1a44eba. That commit is in this tree (`merge-base --is-ancestor`
  succeeds) and was merged for v6.11. No intermediate fix exists.
- **3.3 Record:** Recent printk.c changes in 7.3.6 (Postpone kthread
  startup, the console-registration cleanups) don't touch
  `console_setup()`. The fix is standalone, not part of a series.
- **3.4 Record:** The author (David Engraf) contributes occasionally
  across subsystems and is not the printk maintainer. The patch was
  reviewed and applied by Petr Mladek, who is.
- **3.5 Record:** No prerequisites. Every identifier used already exists
  in `console_setup()` in 7.3.6.

## Phase 4: Mailing list

- **4.1 Record:** `b4 dig -a` finds three versions:
  - v1, 2026-09-16: Tony asked for a better code comment.
  - v2, 2026-09-17: Tony gave R-b. Petr relayed Sashiko's note about the
    now-dead ',' check and proposed the idx refactor.
  - v3, 2026-09-24: the version applied. Tony asked for one message
    tweak, which Petr made while committing.
  - No NAKs and no explicit stable nomination.
- **4.2 Record:** Reviewers were the printk maintainer (Petr Mladek),
  John Ogness, and Tony Lindgren (author of the commit that caused the
  bug).
- **4.3 Record:**
  - Tony asked which console the author hit this with. Answer: "a self-
    developed console driver to access our hypervisor".
  - Tony then asked whether any in-tree console drivers are affected.
    The author said he knows of none, but there is no restriction on ':'
    in console options, so it is a bug fix.
  - So the only reported user is out of tree.
- **4.4 Record:** Single patch, not a series.
- **4.5 Record:** A `lei` search of the stable list returned only fuzzy
  matches, i.e. release mails. The 7.3.7-rc2 review shortlog does not
  mention this patch. No stable discussion found.

## Phase 5: Code semantics

- **5.1 Record:** One function modified: `console_setup()`.
- **5.2 Record:** It is registered with `__setup("console=", …)` and
  called once per `console=` argument during early boot.
- **5.3 Record:** Callees are `strchr`, `scnprintf`/`strscpy`,
  `simple_strtoul` and `__add_preferred_console()`. Devname entries are
  matched later through
  `serial_base_match_and_update_preferred_console()` →
  `match_devname_and_update_preferred_console()`.
- **5.4 Record:** It can be triggered only from the kernel command line
  (admin/bootloader), not by unprivileged users.
- **5.5 Record:** The documented `console=` forms (ttyS, ttyUSB,
  DEVNAME:n.n, uart[8250] io/mmio, hvc, brl) don't use ':' in options. A
  grep of tty/netconsole/console code found no driver parsing ':' out of
  console options.

## Phase 6: This tree

- **6.1 Record:** The buggy code is in v7.3.6 at
  `kernel/printk/printk.c:2649-2684`, identical to the upstream parent
  of the fix. The bug has been present since v6.11.
- **6.2 Record:** `git apply --check` of the upstream patch exits 0. It
  applies cleanly.
- **6.3 Record:** No other fix for this bug is in this tree, and there
  are no upstream follow-ups referencing b80fc54890d4.

## Phase 7: Subsystem

- **7.1 Record:** `kernel/printk` is core code, but this path only
  matters at boot, for `console=` parsing.
- **7.2 Record:** printk is actively developed (several for-7.4 merges),
  and the parsing code itself is mature.

## Phase 8: Impact and risk

- **8.1 Record:** Affected: anyone booting with `console=<name>,<options
  containing ':'>`. No known in-tree driver uses such options; out-of-
  tree console drivers do.
- **8.2 Record:** It triggers deterministically on every boot with such
  a command line. Only the boot command line can trigger it, so an
  unprivileged user cannot.
- **8.3 Record:** The requested console is silently not selected, so
  kernel messages and `/dev/console` go elsewhere. This is a functional
  regression in a documented interface, not a crash. Severity is MEDIUM-
  LOW.
- **8.4 Record:** Benefit is low-moderate: it restores pre-6.11
  behaviour for a documented parameter. Risk is very low: 36 lines in
  one `__init` parser, equivalent for every input without a ':' in the
  options. The trade favours backporting.

## Phase 9: Synthesis

**9.1 Evidence**
- *For:*
  - Real regression from 7640f1a44eba, present here since v6.11.
  - Deterministic trigger and a clear mechanism.
  - Reviewed by the printk maintainer, the original author and John
    Ogness; went through three revisions.
  - Clean apply; behaviour verified equivalent for every input without a
    ':' in the options.
- *Against:*
  - The only reported user runs an out-of-tree driver.
  - No in-tree driver is known to hit it.
  - The maintainers didn't tag it Fixes:/stable, and Tony asked "fix or
    feature".
- *Unresolved:* whether any in-tree console takes options with ':'. None
  found in the grep or the docs.

**9.2 Stable rules**
1. Obviously correct and tested: PASS. Three reviewers, and my harness
   shows equivalence.
2. Fixes a real bug: PASS. A user hit the regression, though with an
   out-of-tree driver.
3. Important issue: PASS, weakly. The documented `console=` option is
   silently lost; this is not a crash.
4. Small and contained: PASS. +19/−17 in one function.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS. Clean apply.

**9.3 Exception category:** None.

**9.4 Decision:** It fixes a well-understood regression in a documented
boot parameter with almost no risk. Nothing changes for normal command
lines, and command lines with a ':' in the options work again as they
did before 6.11.

## Verification
- [Phase 1] Read the commit message and tags of b80fc54890d4 in
  `~/linux`: no Fixes:, Reported-by: or Cc: stable; three Reviewed-by.
- [Phase 2] Compiled a userspace copy of the old and new parsing and ran
  18 inputs. Results are identical except where the options contain ':',
  where the old code returns a wrong devname.
- [Phase 2] Read `match_devname_and_update_preferred_console()` and
  `serial_base_match_and_update_preferred_console()`. A devname entry
  only activates on a `"%s:%d.%d"` match, so a misparsed "ttyS0" entry
  never does.
- [Phase 3] `git blame`: the ':' check comes from 7640f1a44eba
  (2024-07-03). `merge-base --is-ancestor` confirms it is in this tree;
  `describe --contains` places it in the v6.11 merge window.
- [Phase 3] `git log -- kernel/printk/printk.c`: no related or
  prerequisite changes. No upstream commits reference b80fc54890d4.
- [Phase 4] `b4 dig -a`: v1 → v2 → v3, and v3 was applied.
- [Phase 4] Read the thread from `b4 dig -m`: R-b from Tony, Petr and
  John; the Sashiko-driven refactor; the out-of-tree hypervisor console;
  no NAKs.
- [Phase 4] `lei` on the stable list: no request or discussion. The
  7.3.7-rc2 shortlog does not mention it.
- [Phase 5] Grepped the `console=` documentation and console drivers: no
  in-tree option format uses ':'.
- [Phase 6] `git describe HEAD` = v7.3.6. `console_setup()` there
  matches the upstream parent, and `git apply --check` exits 0.
- UNVERIFIED: whether any in-tree or common distro setup passes ':' in
  `console=` options. The full-lore `lei` query timed out.

**YES**

 kernel/printk/printk.c | 36 +++++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index a14ab648ee9bc..6566de0a46c46 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -2646,24 +2646,25 @@ static int __init console_setup(char *str)
 	if (_braille_console_setup(&str, &brl_options))
 		return 1;
 
+	/*
+	 * Decode str into name, index and options. Start with options, since
+	 * it might also contain a ':' used for DEVNAME.
+	 */
+	options = strchr(str, ',');
+	if (options)
+		*(options++) = 0;
+
 	/* For a DEVNAME:0.0 style console the character device is unknown early */
 	if (strchr(str, ':'))
 		devname = buf;
 	else
 		ttyname = buf;
 
-	/*
-	 * Decode str into name, index, options.
-	 */
 	if (ttyname && isdigit(str[0]))
 		scnprintf(buf, sizeof(buf), "ttyS%s", str);
 	else
 		strscpy(buf, str);
 
-	options = strchr(str, ',');
-	if (options)
-		*(options++) = 0;
-
 #ifdef __sparc__
 	if (!strcmp(str, "ttya"))
 		strscpy(buf, "ttyS0");
@@ -2671,17 +2672,18 @@ static int __init console_setup(char *str)
 		strscpy(buf, "ttyS1");
 #endif
 
-	for (s = buf; *s; s++)
-		if ((ttyname && isdigit(*s)) || *s == ',')
-			break;
-
-	/* @idx will get defined when devname matches. */
-	if (devname)
-		idx = -1;
-	else
+	if (ttyname) {
+		/* Detect @idx in ttyname and remove it. */
+		for (s = ttyname; *s; s++) {
+			if (isdigit(*s))
+				break;
+		}
 		idx = simple_strtoul(s, NULL, 10);
-
-	*s = 0;
+		*s = 0;
+	} else {
+		/* @idx will get defined when devname matches. */
+		idx = -1;
+	}
 
 	__add_preferred_console(ttyname, idx, devname, options, brl_options, true);
 	return 1;
-- 
2.53.0

