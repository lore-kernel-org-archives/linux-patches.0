Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873534;
	b=cSuBJ+j6eya6Yc56jByqkI+ai9yWqJzYq3hlGMNa0+/gAca4WH1aywy4ruXbSoyYat8R
	 gYkpKEHWO13FYDJigclFFUP+OOdaXz9KdF3ZbO4d7QtQlmSyCtYyf+a1oNItvKZLUQi7I
	 XnK/2yRwmgJfUoRzTco765DjPUfr1zGXi2G9bS/zHeprgFZSR06DpUWBXpql3kG8fQX7k
	 Q9wdGjNjjxQrHgKO+95vzPPhLnPTMDP5JD5wPTsAQfEz5GKrBvfFldQy1tQyaiJnVFu5+
	 3CwhlfMoiVF2GQbn16Y1EUzZAkc8xLFItpH/kP1nnDvYyAklk46TH2rJEg0DnmiLxUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=5dGn+G2O3+Ax+fWj5GXrGO4R69w0S0kXUdZ0FQKZRYE=;
	b=yrcrwZ2JWDaOsLVt7tJ4UetAOqKU9GbKB9nfIAlzbTaWsSMkVhRoDJwG4lFk/5Ygr6tZ
	 q5fugMWd0chLGH4WomBy1GqrE5WH76ngS/A0Q4tE2p2LIbag4qiNhTc9nQzSi9bBSZnPf
	 lGJamhNBnbs1ogwG99Rc2jDSebcMuhVnlsLI0m0QVbxWkg0PGStvQiakOpCQD0Y6LDNGy
	 BoipFUnUyUin9+kotJd0sEae4TVvwkWqFis7itR+bDOlOMuQuTW9BHs67VK1RVyAQ/pUj
	 7PLn9E7iuVLdpj/9Ir4UccCskJGdQ3KVEupPu8MHNrnsHuV9gGcJ4oMP4tVAb1ZZqrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdFPbJkY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB46606BA52;
	Mon, 21 Dec 2026 17:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdFPbJkY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885131F000DE;
	Mon, 21 Dec 2026 17:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873534;
	bh=5dGn+G2O3+Ax+fWj5GXrGO4R69w0S0kXUdZ0FQKZRYE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MdFPbJkY7Q2Fdmsf0158ytNzWjD0t6+gU7W0UuqjQuyRyBkTrrKUrfyc6cuFOQpVr
	 vCdLC5H+ke2/LpbGkAvFU00FVJWlBphdyjVZhSB3LhBfgiBRejT4vfdwGXjS0O4HjZ
	 Nl5BYtdm5tXC7SEnKDjnCy0ijc0bMCwhCczMv0E5GJ0QgQv4FC8ZF0vq6c6T3vB9yw
	 m+/NAgsQTQ2nUlW7R4rKyMukD9gWQrE33CxF6idOL/KvBfMDkregR2GM8sFta939gR
	 Ek3OYRxyf66/z+TInDGbGmhRSRLC0doiLuXrR3ZFP8P6+ZaM3i6tkI22magiXd1ADp
	 69PIdQaDZICMw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jonas Rebmann <jre@pengutronix.de>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] spi: spidev_test: allow zero-length transfers
Date: Mon, 21 Dec 2026 11:51:37 -0500
Message-ID: <20261221171316.1184659-182-sashal@kernel.org>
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

From: Jonas Rebmann <jre@pengutronix.de>

[ Upstream commit bd511c42d290807a04a325d584d65b98fd6721d7 ]

SPI drivers may in fact handle zero-length transfers. The behavior so
far was that such transfers would be executed but then result in the
"can't send spi message" error message because the spi_sync() call
returning 0 would be treated as an error while really it simply
indicates that zero bytes were successfully transferred in a message.

Don't treat a return value of zero as indication of an error.

Update hex_dump() to work with empty buffers now printing e.g.

  TX | __ ||

Now including a trailing newline.

Signed-off-by: Jonas Rebmann <jre@pengutronix.de>
Link: https://patch.msgid.link/20260924-spi-sun4i-spidev_test-v7-4-126e31a07fdc@pengutronix.de
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `bd511c42d290` to the checked-out `v7.3.6` tree.** Its
`spidev_test` calls `abort()` after a successful zero-byte SPI message.
I reproduced that failure with both an empty `-p` argument and an empty
input file using a simulated ioctl. With the candidate applied, both
cases exited successfully, and an injected `EIO` still produced the
expected failure. The patch applies cleanly on its own.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `spi: spidev_test`, action **allow**. The stated intent
is to let the SPI test utility complete a successful zero-length
transfer. |
| 1.2 Tags | `Signed-off-by: Jonas Rebmann <jre@pengutronix.de>`,
`Link:` to the v7 submission, and `Signed-off-by: Mark Brown
<broonie@kernel.org>`. These are the complete trailers. [Original
patch](https://patch.msgid.link/20260924-spi-
sun4i-spidev_test-v7-4-126e31a07fdc@pengutronix.de) |
| 1.3 Body | The author describes an executed transfer followed by
`can't send spi message`. The tool mistakes a zero return for failure.
The body also describes the missing newline in an empty hex dump. It
gives no affected release or crash trace. |
| 1.4 Hidden fix | The verb *allow* understates the bug. Existing input
options already submit a zero-length message. The change corrects the
result the utility reports afterward. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `tools/spi/spidev_test.c`, **+5/−1** across
`hex_dump()` and `transfer()`. |
| 2.2 Hunk behavior | `hex_dump()` previously printed only the prefix
for an empty buffer. It now completes the line with `__ \|\|` and a
newline. In `transfer()`, the post-ioctl error check changes from `ret <
1` to `ret < 0`. |
| 2.3 Mechanism | This is a return-value interpretation bug. In the
local driver, `spi_sync()` returns a status. After successful
processing, `spidev_message()` returns the sum of the requested transfer
lengths to userspace. For one zero-length transfer, that sum is zero.
[Driver return path](/home/sasha/linux-cve/drivers/spi/spidev.c:301) |
| 2.4 Quality | The new comparison agrees with the driver. The
formatting branch reads no buffer data at length zero. Both hunks are
confined to the userspace utility. [Local error
check](/home/sasha/linux-cve/tools/spi/spidev_test.c:152) · [Local dump
loop](/home/sasha/linux-cve/tools/spi/spidev_test.c:63) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `95b1ed2ac7ff`, first released in v2.6.34, introduced `ret
< 1` while correcting a false error on **one-byte** transfers. The tool
then used a fixed payload. `30061915be6e` added variable command-line
input, and `b78ce7ed5409` introduced the dump loop. Both first appeared
in v4.1. |
| 3.2 Fixes target | The candidate has no `Fixes:` trailer. I checked
the commits identified by blame directly. Both the return-value check
and dump loop are present in this checkout. |
| 3.3 Related history | This was patch 4 of 13. The preceding changes
cover tool headers, usage text, and `--size` handling. The local file
history also contains `35386dfd13b7`, which improved nonempty dump
output. |
| 3.4 Author | Jonas Rebmann previously contributed the utility’s word-
delay support and i.MX SPI changes. The local `MAINTAINERS` entry names
committer Mark Brown as SPI maintainer and explicitly covers
`tools/spi/`. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:25838) |
| 3.5 Dependencies | Predecessor `df79e49bd7d7` makes explicit `-S 0`
enter the size-controlled path upstream. That commit matters for that
particular invocation. The local empty-string and empty-file paths reach
`transfer()` independently, and the candidate passed both tests without
its predecessors. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched v7 patch 04/13 by
patch ID and found series revisions v1–v7. Patch 4 in v5 proposed
rejecting empty input. In v6 the author changed it to honor successful
transfers, and v7 retained that behavior. I found no objection or stable
nomination specific to patch 4 in the retrieved v7 thread. [v5
proposal](https://patch.msgid.link/20260923-spi-
sun4i-spidev_test-v5-4-25861c17426d@pengutronix.de) · [v7 change
history](https://patch.msgid.link/20260924-spi-
sun4i-spidev_test-v7-0-126e31a07fdc@pengutronix.de) |
| 4.2 Review | Original recipients included Jonas Rebmann, Mark Brown,
Marc Kleine-Budde, the SPI and kernel mailing lists, and the Pengutronix
kernel list. Brown acknowledged applying the series upstream. The commit
carries no individual `Reviewed-by:` or `Tested-by:` trailer.
[Maintainer reply](https://patch.msgid.link/179028361909.149798.47224437
28698354015.b4-ty@b4) |
| 4.3 Bug report | The linked message is the patch submission. The v5
author explicitly identified empty files and empty strings. The archive
searches did not establish an independent reporter or a count of
affected users. |
| 4.4 Series context | The series also added comparison, buffer-
selection, and multi-transfer options. Patch 4 introduces none of those
options. Brown’s discussion of reversed rate labels concerned patch 8.
[Series cover letter](https://patch.msgid.link/20260924-spi-
sun4i-spidev_test-v7-0-126e31a07fdc@pengutronix.de) |
| 4.5 Stable discussion | The stable-list subject search returned no
match for `spidev_test` and `zero-length`. A broader diagnostic search
found a Qualcomm controller timeout with the same error prefix, a
distinct failure. I found no stable-specific technical objection or
nomination for this bug. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The modified functions are `transfer()` and
`hex_dump()`, both local to the userspace executable. |
| 5.2 Callers | `transfer()` is called by `transfer_escaped_string()`,
`transfer_file()`, `transfer_buf()`, and directly by `main()` for the
default payload. `hex_dump()` is called by `transfer()` for verbose
output and by `transfer_buf()` on a loopback comparison failure. |
| 5.3 Callees | `transfer()` issues `SPI_IOC_MESSAGE(1)`, calls
`pabort()` on failure, and handles optional dumping and file output.
`pabort()` calls `abort()`. `hex_dump()` formats output with `printf()`.
[Transfer function](/home/sasha/linux-cve/tools/spi/spidev_test.c:119) ·
[Abort helper](/home/sasha/linux-cve/tools/spi/spidev_test.c:28) |
| 5.4 Reachability | `main()` dispatches `-p ''` to
`transfer_escaped_string()` and an empty `-i` file to `transfer_file()`.
Both can submit one descriptor with `len == 0`. Both paths check
`malloc(0)` and reach the ioctl when it returns a non-null pointer, as
it did on the test host. [Input dispatch](/home/sasha/linux-
cve/tools/spi/spidev_test.c:506) |
| 5.5 Similar patterns | The sibling `spidev_fdx` utility already checks
its message ioctl with `status < 0`. The kernel SPI loopback test also
explicitly includes zero in its transfer-length list. [Sibling
utility](/home/sasha/linux-cve/tools/spi/spidev_fdx.c:68) · [Loopback
test lengths](/home/sasha/linux-cve/drivers/spi/spi-test.h:120) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The checkout contains both the `ret < 1` check and the
prefix-only empty dump. |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted both
hunks with a one-line offset. The exact patch also applied with zero
fuzz to a temporary copy of the local source, which compiled and passed
the behavioral checks. |
| 6.3 Equivalent fix | The local source still exhibits the bug, and a
path-limited history search found no zero-length fix. The before-patch
run independently confirmed the false abort. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. The affected
executable is an SPI diagnostic utility. The patch touches no kernel
execution path. |
| 7.2 Activity | SPI driver development is active in this tree. The last
20 SPI changes include controller fixes for DMA, chip select, and
interrupts. The latest local change to `spidev_test.c` was word-delay
support in November 2024. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of `spidev_test` with a bound spidev device and
permission to open its node read/write. The driver is controlled by
`CONFIG_SPI_SPIDEV`. [Driver configuration](/home/sasha/linux-
cve/drivers/spi/Kconfig:1368) |
| 8.2 Trigger | A successful zero-byte message reaches the faulty check
deterministically. A user with device access can trigger it through the
existing CLI. On this checkout, `-S 0` selects the default **32-byte**
payload, so the verified zero-length inputs are an empty string and an
empty file. Deployment frequency is unknown. |
| 8.3 Severity | **MEDIUM**, scoped to the utility. It reports a
successful device operation as failed and terminates with `SIGABRT`.
This prevents an otherwise valid diagnostic run from completing. |
| 8.4 Trade-off | The benefit is narrow and demonstrated. Regression
risk is very low. A one-byte transfer produced identical output before
and after, and an injected ioctl error still aborted. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the reproducible false
abort, the local driver’s unambiguous return contract, the independent
empty-input paths, and the clean standalone application. The limiting
factors are the narrow diagnostic use case and unknown prevalence.
Physical-controller behavior and the number of affected users remain
unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Driver return semantics,
before-and-after CLI runs, and an injected error control. |
| Fixes a real user-visible bug | **PASS** | Both existing empty-input
forms caused a false failure and `SIGABRT`. |
| Important enough for stable | **PASS** | A shipped diagnostic aborts
after a successful operation. This is a functional failure under the
local rules’ real-user-bug criterion. [Stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |
| Small and contained | **PASS** | Five insertions and one deletion in
one userspace source file. |
| No new feature or API | **PASS** | Existing inputs, ioctl, and driver
contract are sufficient. |
| Applies to this tree | **PASS** | Clean apply, successful compile, and
passing isolated tests against `v7.3.6` source. |

**9.3 Record:** No exception category applies. This qualifies as an
ordinary correctness fix.

**9.4 Record:** The demonstrated process abort and the low risk of
correcting the return check justify taking this commit by itself.

### Verification

- **Phase 1.** Located the upstream commit with a file-scoped subject
  search and checked its author, committer, body, and trailers using
  `git show`.
- **Phase 2.** Checked `--numstat`, read both diff hunks, and traced
  `spi_sync()` through `spidev_sync_unlocked()` to `spidev_message()`’s
  final `status = total`.
- **Phase 3.** Ran line-limited blame, inspected the blamed commits,
  checked release boundaries with `git merge-base --is-ancestor`, and
  reviewed path-limited file, author, and function history. Compared the
  preceding `--size` change with local `main()`.
- **Phase 4.** Ran `b4 dig` normally and with `-a`, `-w`, and `-m`. Read
  the matched thread and queried the public SPI and stable archives with
  `lei`. Direct web retrieval failed, and direct HTTP returned 403. The
  mail tools retrieved the submissions and replies. Initial `lei`
  attempts hit an unsupported option and a full `/tmp` inode table.
  Corrected queries completed using workspace temporary storage.
- **Phase 5.** Semcode was unavailable. Used `git grep` and source reads
  to enumerate callers, inspect CLI dispatch and allocation checks, and
  compare the sibling utility, SPI core, and loopback test. The loopback
  length definitions are in `drivers/spi/spi-test.h`.
- **Phase 6.** Verified the tag, Makefile version, source state,
  ancestry, file history, and clean patch application. Initial sandbox
  startup failed because `/tmp` had exhausted its inodes. The local
  checks completed outside that sandbox. No tracked source was modified.
- **Phase 7.** Checked the SPI `MAINTAINERS` entry and compared the
  latest file changes with the last 20 path-limited SPI subsystem
  commits.
- **Phase 8.** Compiled original and patched copies with the checkout’s
  SPI UAPI headers and a link-time ioctl stub. Both empty-input tests
  changed from `SIGABRT` to exit 0 with newline-terminated TX and RX
  dumps. One-byte success and injected `EIO` behaved consistently. An
  initial control expected the wrong default length. The observed
  32-byte value matched the source, and the corrected suite passed.
  **Unverified:** physical SPI execution, because the host exposed no
  `/dev/spidev*` node.
- **Phase 9.** Read the checkout’s stable rules and weighed the verified
  utility failure, patch scope, test results, and applicability. The
  decision does not depend on hardware coverage, deployment frequency,
  or stable-list nomination.

**YES**

 tools/spi/spidev_test.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/spi/spidev_test.c b/tools/spi/spidev_test.c
index f2135d619a0bb..b16fb381a4c8d 100644
--- a/tools/spi/spidev_test.c
+++ b/tools/spi/spidev_test.c
@@ -69,6 +69,10 @@ static void hex_dump(const void *src, size_t length, size_t line_size,
 	unsigned char c;
 
 	printf("%s | ", prefix);
+
+	if (length == 0)
+		printf("__ ||\n");
+
 	while (length-- > 0) {
 		printf("%02X ", *address++);
 		if (!(++i % line_size) || (length == 0 && i % line_size)) {
@@ -150,7 +154,7 @@ static void transfer(int fd, uint8_t const *tx, uint8_t const *rx, size_t len)
 	}
 
 	ret = ioctl(fd, SPI_IOC_MESSAGE(1), &tr);
-	if (ret < 1)
+	if (ret < 0)
 		pabort("can't send spi message");
 
 	if (verbose)
-- 
2.53.0

