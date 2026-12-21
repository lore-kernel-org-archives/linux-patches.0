Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873494;
	b=1ThqiAmy2bZc2cZcig/1AbeKve0wl01xsuWXbkO/Dl8sXBiNPMBnrUjh/PNPo4wSDgU+
	 JUXD2YoDjBj8nG/nI7PL6Qf6kFBxAQ83TerWT5bsaiCIGdvr4/RzB3qR+7Ux4KPA3r9LY
	 jZUgzycLb2WTfjuJgkIuU0Kylm4Uor9HNAqLKAgbGgCOCdcR8l3jc4DsZDYuR5ulGVR3y
	 eqAJO+fu6onbTxZAQSOE+fqIMZz74WkO2+s1mgxz6/uijwMTFVGaTpGugzYe4Qqd9huCd
	 QkouPgpi2OIj/j2+I6cVJlpwWdHSvmJ0EoOwZBLkZA+zPchLu09ORKnolISguD8SqUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=/E+35tDKq0vJTJ5lK6EUb80LIDQ+3W/le3aUDylgj1A=;
	b=2OvwaR7CebA2qAHzcRhWUYpI+9NifCLEOl2mT5EjuqobnwVS8OI6MHgrRga3n+J4GuEk
	 NaO+N9cpMf8Z/EpPGHV+9pMuIpabltTgtSfBtzJXw3FaoUtzNz6K3ZPGRvpuLR8Vaoi4K
	 Dwfsv/kWWbA6qhcGdj+pDOkoiTwTjzr5O2Uf5wFCHPMy97KTAkdZMDY/PVKImYrAO7LoS
	 cP6h910BM7t19Jd818njHNm/zoxwTKscyHcvmPSo8HaZkYsh67fS8wtUuk9GjHPoQarT2
	 oV8mu+TNaWYToFGFNxe5XhvqPfPCELdhPr6Ex2F0/am8ePMY9QW56AZsHtvdeMWUX3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhyPQbOq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F6F6073B4D;
	Mon, 21 Dec 2026 17:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhyPQbOq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 875B81F00ACA;
	Mon, 21 Dec 2026 17:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873494;
	bh=/E+35tDKq0vJTJ5lK6EUb80LIDQ+3W/le3aUDylgj1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZhyPQbOq+cvefHTfaLTZqfFMGBP6tp/giqFr/jlzdmW9+f7tWVHXN2GBO9Ug5e1EN
	 7MYnch7lpoZL0wskL9XzG4GpH/5pPYSplwY7MUnt4m4tOia3yNvjX0DUrcUvJvvffq
	 QCz6dYxGu26+lY8593v5w6i2eOfxfeKqrfS55eZC76igF55ntyi2njE4l0UV651CT2
	 FnoSfmqTO/9ZCidXfThGF/GXEQpq9/y2kJduk8bGmi/H8nQQEK5QROeXfHj3SB15pP
	 dymjPT4P+jqdvEsdLgIpp8KtOGH/T3Qm0K2NALHhK8MnKCIw4deN5dxxq6UsWlSG3d
	 HCpjevQ4g2wDw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jonas Rebmann <jre@pengutronix.de>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] spi: spidev_test: rewrite unescape() to stay in bounds
Date: Mon, 21 Dec 2026 11:51:15 -0500
Message-ID: <20261221171316.1184659-160-sashal@kernel.org>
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

[ Upstream commit c79bbeadabc07e9a4c68ca16a3744a2264d6fbae ]

unescape() could read the source buffer out of bounds for inputs like
"\\x" and could write the destination buffer out of bounds due to lack
of checking against the len parameter.

For better readability and consistency, rewrite it as a simplified
version of unescape_string() in string_helpers.h. This includes
rearranging src and dst parameters.

Signed-off-by: Jonas Rebmann <jre@pengutronix.de>
Link: https://patch.msgid.link/20260924-spi-sun4i-spidev_test-v7-13-126e31a07fdc@pengutronix.de
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c79bbeadabc07` to the checked-out v7.3.6 tree.** Its
`spidev_test` utility still reads past the end of an incomplete
hexadecimal escape and ignores the output-buffer length. The fix works
independently of the other patches in its series. A three-way file merge
succeeded, the resulting utility compiled, and its corrected parser
passed 65 sanitizer-backed checks.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | The subsystem is `spi: spidev_test`. The verb is “rewrite,” and
the stated purpose is to keep escape decoding within the source and
destination buffers. |
| 1.2 | The complete trailers are `Signed-off-by: Jonas Rebmann
<jre@pengutronix.de>`, `Link:` to the [v7
submission](https://patch.msgid.link/20260924-spi-
sun4i-spidev_test-v7-13-126e31a07fdc@pengutronix.de), and `Signed-off-
by: Mark Brown <broonie@kernel.org>`. There are no reporter, tester,
reviewer, acknowledgement, `Fixes`, or stable trailers. |
| 1.3 | The author identifies two defects: incomplete input can make the
decoder read beyond the source, and the decoder never checks `len`
before writing. The body gives an example but no crash trace, affected
release, or field report. |
| 1.4 | This is an explicit bounds fix. The readability changes are
secondary. The new loop enforces a limit that the old function accepted
as an argument but never used. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 | One file changes, `tools/spi/spidev_test.c`, with 21 insertions
and 17 deletions. The affected functions are `unescape()` and
`transfer_escaped_string()`. |
| 2.2 | Hunk 1 includes `<ctype.h>`. Hunk 2 validates both hexadecimal
digits before consuming an escape, checks capacity for each output byte,
and returns the number written. Hunk 3 updates the sole caller for the
new source-first argument order. All three changes concern command-line
data parsing. |
| 2.3 | The old code assumes `%2x` consumed two digits. A one-digit
conversion can succeed, and end-of-input can return `EOF`, which passes
the old `if (!match)` check. The unconditional four-byte advance can
therefore take the next loop test past the source terminator. The caller
allocates `strlen(str)` bytes, sufficient for ordinary decoding, but the
old loop has no write limit if it continues past the input. [Local
decoder](/home/sasha/linux-cve/tools/spi/spidev_test.c:95) |
| 2.4 | The new digit checks short-circuit at the terminator, and both
output paths respect capacity. There is a compatibility change worth
recording: malformed escapes can now be sent literally. Two literal
backslashes followed by `x41` also produce different bytes. The old
parser emitted a backslash and `A`, while the new parser preserves all
five input bytes. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces the unchecked loop, four-byte advance, and writes
to `30061915be6e3`, which added terminal input in 2015. Ancestry checks
place it in v4.1-rc1 and v4.1, after v4.0. Commit `a20874f78be63` later
added the incomplete `sscanf()` return check. Both are ancestors of
local `HEAD`. |
| 3.2 | The candidate has no `Fixes:` target to follow. Inspection of
`30061915be6e3` independently confirmed the origin. |
| 3.3 | The similarly titled `0278b34bf15f8` fixed a different defect by
changing `strlen(str + 1)` to `strlen(str)` in the caller. It left the
decoder untouched. Upstream history places the candidate last in a
series that also changed transfers, buffer selection, and diagnostics. |
| 3.4 | Jonas Rebmann previously added word-delay support to this
utility in `3ec83a377a995` and authored several patches in the series.
The listed SPI maintainer is Mark Brown, who signed off on this commit.
[SPI maintainership](/home/sasha/linux-cve/MAINTAINERS:25838) |
| 3.5 | No earlier series patch is a functional prerequisite. The
candidate uses standard C library operations, and its exact decoder
compiled and passed tests in the local utility without the preceding
changes. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the v7 submission by patch ID. The series ran
from v1 through v7, with the bounds fix introduced in v2. Comparing the
archived revisions showed the same edited lines across v2–v7 despite
surrounding context changes. The v7 patch had zero direct replies. Mark
Brown’s series-level reply identified the commit by hash. [Original
patch](https://lkml.iu.edu/2609.3/01485.html) · [v2 cover
letter](https://lkml.iu.edu/2609.2/02168.html) · [Maintainer
reply](https://lists.openwall.net/linux-kernel/2026/09/25/697) |
| 4.2 | `b4 dig -w` listed Mark Brown, Jonas Rebmann, Marc Kleine-Budde,
`linux-spi@vger.kernel.org`, `linux-kernel@vger.kernel.org`, and
`kernel@pengutronix.de`. Brown’s sign-off and reply establish maintainer
involvement. No independent test or review trailer was recorded. |
| 4.3 | The commit link leads to the patch submission. The v2 cover
letter attributes discovery of the pre-existing issue to Sashiko. I
found no separate user crash report, sanitizer report, or affected-user
count for this defect. [Author’s
account](https://lkml.iu.edu/2609.2/02168.html) |
| 4.4 | The submission was patch 13/13. The preceding patches add such
things as compare mode, split transfers, and diagnostics. The parser
backport needs none of them. [Series and patch
list](https://patchew.org/linux/20260924-spi-
sun4i-spidev._5Ftest-v7-0-126e31a07fdc%40pengutronix.de/) |
| 4.5 | I found no stable nomination, objection, or reason to withhold
this candidate in the archives searched. The broader stable-list search
returned nine messages, all concerning the separate 2016 allocation fix.
[Stable-list archive results](https://lore-
kernel.gnuweeb.org/stable/?q=spidev_test+unescape) |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | `unescape()` implements the decoder. `transfer_escaped_string()`
is the only other modified function. |
| 5.2 | Within the local utility, `main()` calls
`transfer_escaped_string()` when `input_tx` is set. That function is the
only caller of `unescape()`. Both run in the userspace process.
[Dispatch](/home/sasha/linux-cve/tools/spi/spidev_test.c:506) |
| 5.3 | The caller allocates TX and RX buffers, decodes into TX, passes
the returned byte count to `transfer()`, and frees both buffers.
`transfer()` uses that count for `SPI_IOC_MESSAGE(1)`. [Allocation and
call](/home/sasha/linux-cve/tools/spi/spidev_test.c:340) · [Transfer
ioctl](/home/sasha/linux-cve/tools/spi/spidev_test.c:152) |
| 5.4 | The reachable option is **`-p`**. `parse_opts()` takes its value
from `optarg`. The program then opens and configures the device before
invoking the decoder. The `-i` file-input path bypasses it. [Option
parsing](/home/sasha/linux-cve/tools/spi/spidev_test.c:308) · [Device
setup](/home/sasha/linux-cve/tools/spi/spidev_test.c:455) |
| 5.5 | A search of `tools/spi` found no sibling decoder with this
pattern. The kernel has a separate `string_unescape()` implementation.
The candidate borrows its structure without introducing a dependency on
it. [Kernel helper](/home/sasha/linux-cve/lib/string_helpers.c:324) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `HEAD` is `1a0388846138e`, tagged **v7.3.6**. Its tracked source
contains the ignored `len`, incomplete conversion check, and fixed four-
byte advance. |
| 6.2 | **Minor context adjustment.** Default `git apply --check` failed
on the adjacent `transfer()` declaration. With two context lines, the
caller hunk still encountered a different RX-allocation block. With one
context line, all hunks applied. A separate three-way file merge
succeeded without conflicts and produced the byte-identical full file
used for the build and tests. |
| 6.3 | The 2016 allocation correction is present. Inspection of the
current parser and path-limited history found no equivalent decoder fix.
|

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** for this change. The affected component is the
userspace SPI testing utility. The patch touches no SPI core, driver, or
UAPI file. |
| 7.2 | The local `tools/spi` history shows occasional changes over
several years. The most recent local change to `spidev_test.c` was word-
delay support in 2024. The driver subsystem has continued to receive
fixes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is people running this utility with
command-line TX data and access to a spidev device. |
| 8.2 | The trigger is input-dependent and deterministic at the parser
level. On the normal CLI path, an unprivileged user can reach it if
device permissions allow opening and configuring the device. The utility
has no explicit root check. Field frequency is unknown. |
| 8.3 | **MEDIUM overall severity.** The verified defect is an out-of-
bounds read in the utility, with possible further reads and writes
because the output loop is unbounded. A process crash or corruption is a
possible consequence. A kernel crash, privilege escalation, and a field
occurrence were not established. |
| 8.4 | **Moderate benefit, low regression risk.** This removes a
concrete memory error from a reachable path with one private helper
change. The principal trade-off is that existing invocations using
malformed or overlapping escapes can transmit different bytes. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 | **For:** the defect exists locally, the failure follows from the
code and verified conversion behavior, and the isolated backport builds
and passes bounds tests. **Against:** the affected population is narrow
and some command-line inputs change meaning. **Unresolved:** field
incidence and physical-device testing. |
| 9.2 | The six requested criteria are assessed below against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:6). |
| 9.3 | No exception category applies. This qualifies as a memory-safety
bug fix. |
| 9.4 | Backport the parser fix on its own to v7.3.6. The tested three-
way result resolves the contextual differences without importing any
series features. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Source lookahead and
destination writes are bounded. The patched decoder passed 65
ASan/UBSan-backed checks. |
| 2. Fixes a real bug affecting users | PASS | The local `-p` path
reaches the faulty decoder with user-supplied text. |
| 3. Important issue | PASS | An out-of-bounds access with possible
process-memory corruption warrants fixing in a shipped utility. |
| 4. Small and contained | PASS | One file, +21/−17, with 69 lines in
the default unified diff including context and headers. |
| 5. No new feature or API | PASS | The signature change is private, and
the patch updates its sole caller. |
| 6. Applies to the local tree | PASS | The three-way result matched the
compiled and tested backport byte for byte. |

### Verification

- **Phase 1.** Read the Makefile version, exact release tag, Git commit
  body, and trailers. Initial sandbox commands failed before execution
  because `/tmp` had exhausted its inodes. The checkout checks succeeded
  on retry. The matching project directory had no `memory/` index.
- **Phase 2.** Inspected the unified diff, `--numstat`, and both local
  function bodies. Checked the host C library’s `%2x` results for empty,
  single-digit, nonhexadecimal, and two-digit inputs. The returns were
  `EOF`, `1`, `0`, and `1`, respectively.
- **Phase 3.** Ran line-limited blame, inspected the introducing and
  allocation-fix diffs, and checked ancestry against `HEAD` and the
  release boundary. Reviewed path-limited file, author, and decoder
  history and the SPI `MAINTAINERS` entry. Confirmed the candidate is in
  `origin/master`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, and `-w`. Compared raw archived
  patch revisions, read the cover letters and maintainer replies, and
  checked the v7 thread and stable-list searches. Direct lore queries
  encountered HTTP 403/503 responses. The public-inbox mirror and
  mailing-list archives supplied the discussion and search results.
- **Phase 5.** Semcode was unavailable. `git grep` and source inspection
  established the callers, option dispatch, allocations, ioctl, and
  separate file-input path. Searched neighboring SPI tools and inspected
  the kernel string helper.
- **Phase 6.** Checked default and reduced-context application, then
  compared an independent three-way merge with the context-adjusted
  file. Built the full utility using this checkout’s SPI UAPI headers.
  The temporary patched copy’s decoder matched upstream byte for byte.
  The tracked source still matched `HEAD` afterward.
- **Phase 7.** Read the SPI subsystem entry and compared the last 20
  path-limited commits for `tools/spi` and `drivers/spi`.
- **Phase 8.** Checked CLI device setup and privilege checks. Ran the
  corrected parser under AddressSanitizer and UndefinedBehaviorSanitizer
  on plain text, valid binary escapes, incomplete and unrecognized
  escapes, adjacent backslashes, and destination capacities from zero
  through one beyond input length. All 65 output, length, and buffer
  checks passed.
- **Phase 9.** Compared the measured diff, local applicability, test
  results, and user impact against the checkout’s stable rules.
  **Unverified:** no physical SPI transfer was tested because no
  `/dev/spidev*` device was available. The verdict does not rely on a
  field crash, exploit, or estimate of affected users.

**YES**

 tools/spi/spidev_test.c | 38 +++++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/tools/spi/spidev_test.c b/tools/spi/spidev_test.c
index b16fb381a4c8d..d3b2d33b8ae45 100644
--- a/tools/spi/spidev_test.c
+++ b/tools/spi/spidev_test.c
@@ -13,6 +13,7 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <ctype.h>
 #include <errno.h>
 #include <getopt.h>
 #include <fcntl.h>
@@ -96,28 +97,31 @@ static void hex_dump(const void *src, size_t length, size_t line_size,
  *  Unescape - process hexadecimal escape character
  *      converts shell input "\x23" -> 0x23
  */
-static int unescape(char *_dst, char *_src, size_t len)
+static int unescape(char *src, char *dst, size_t size)
 {
-	int ret = 0;
-	int match;
-	char *src = _src;
-	char *dst = _dst;
+	char *out = dst;
 	unsigned int ch;
 
-	while (*src) {
-		if (*src == '\\' && *(src+1) == 'x') {
-			match = sscanf(src + 2, "%2x", &ch);
-			if (!match)
-				pabort("malformed input string");
+	while (*src && size--) {
+		if (src[0] == '\\' && src[1] != '\0') {
+			src++;
+
+			if (src[0] == 'x' &&
+			    isxdigit((unsigned char)src[1]) &&
+			    isxdigit((unsigned char)src[2]) &&
+			    sscanf(&src[1], "%2x", &ch)) {
+				*out++ = (unsigned char)ch;
+				src += 3;
+				continue;
+			}
 
-			src += 4;
-			*dst++ = (unsigned char)ch;
-		} else {
-			*dst++ = *src++;
+			*out++ = '\\';
+			if (!size--)
+				break;
 		}
-		ret++;
+		*out++ = *src++;
 	}
-	return ret;
+	return out - dst;
 }
 
 static void transfer(int fd, uint8_t const *tx, uint8_t const *rx, size_t len)
@@ -355,7 +359,7 @@ static void transfer_escaped_string(int fd, char *str)
 	if (!rx)
 		pabort("can't allocate rx buffer");
 
-	size = unescape((char *)tx, str, size);
+	size = unescape(str, (char *)tx, size);
 	transfer(fd, tx, rx, size);
 	free(rx);
 	free(tx);
-- 
2.53.0

