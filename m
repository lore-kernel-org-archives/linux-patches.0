Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873388;
	b=WAFKgBVAYxT/1rV1pP0AvrmeaaqBYkR6E3d28GSXBZR0kYWhRbghBw2J/bWap0qWe+p+
	 I07SgmvhhlRkwNSlDFlJICchGB0aai/o3fzpg524C8xkRbZ9Zz3zdjjHIca7pb1j4T7R0
	 qxMAIMZVPAtbRH9XfCsvBK+tvXQ//04oUJACs+EwXntOqcW2Qm1TNgo1yhL8uUilyhNFN
	 qiwTDZoR3c3im9K6nGV3jxL/+ePhxiaXFR2F+AphnQpmtUE4PcS2pUCl61K8Ln9T38q0L
	 vwXP1QjNomBjlIcUJxt6K0m4wQRY6cg5Z1JTGyUNgiAz5mAay0sm/czqPeYBmOJ+xDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873388;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=deBA9UMRH4Ij8OSKzhk6MGlh3d0DBsR6+Ayr90cNjdo=;
	b=NWlTCzNbu0tybYEXfgw4N0+9urEg5wjpxBHHa6cyuRU17t/G5cpkZhdGj2U6tfzPY5yS
	 HihbXHfn4rXmkhlW3JcQ59cmuOwPn5hzJs2uEzNMQTDJnRilfG/eC9foD3+vjFUVvluH4
	 phfMcbNZyHcZY2DuOBDnTP+E9v0VZNqHGTilKmOxis6eJSbGJ0lLc+0pgdaZEXs77NYaE
	 SehFzOQYOC0Stc5qhaEL4jk7OrRMIbN1Ya8YHVu8fJkbHj+GQIQTVOn8EL1y289Yzbs22
	 JKLM2rplhQz3+v5N2Vp+yhSeyHD7b96HcaQyXk2PITzh3lCNFw3WRsT51wJiNwU0qiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arA6ykHP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF6A6079603;
	Mon, 21 Dec 2026 17:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arA6ykHP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A7951F00AC4;
	Mon, 21 Dec 2026 17:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873387;
	bh=deBA9UMRH4Ij8OSKzhk6MGlh3d0DBsR6+Ayr90cNjdo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=arA6ykHP8R3MqpPhkl5RkkhN1jeZ165kk+ARgPAUKe74ETiZEH+9jH94Pi3a9+Wiq
	 Bdb9mFjelVJdWT7oSyEzcJEcmIYJ0Oxxasy63vNAokmcLOwLHbhxmgHH1yS8dkFPQF
	 apVQi9lrykhr4Y1XsKTt4hrg39I3bbK4TqorT7C9orMVTuczX5NrLcRKMcMuKefqdn
	 rdZR2Gg8TxYRtsrK/JDL4UFw4Om0Ho5d00ujoe3criNCp627fBprRalN6QhmXGhfVa
	 9LeTRizOSE1Kr/OnoVJpOyYlfZO2IjbrUrBXtqZodc9IfaDDfzdn4y+UrK4gdV0BkP
	 6zjydD77GaD0Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>,
	benh@kernel.crashing.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] macintosh: ans-lcd: use get_user() for reading user bytes
Date: Mon, 21 Dec 2026 11:50:19 -0500
Message-ID: <20261221171316.1184659-104-sashal@kernel.org>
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

From: Linus Torvalds <torvalds@linux-foundation.org>

[ Upstream commit 7170bd79ca52afbe1e0258f3080401385a6b3c49 ]

anslcd_write() checks the user buffer with access_ok() and then reads it
one byte at a time with __get_user(), writing each byte to the LCD in
between.  The ANSLCD_SENDCTRL ioctl does the same with the ioctl
argument, but with no access_ok() at all, so on architectures where
__get_user() does not check the address it will read from any address it
is given.

Use get_user() in both places.  The ignored return values stay as they
were: a fault still reads as zero, which ends the SENDCTRL loop.

This is part of getting rid of __get_user() and __put_user() entirely.

Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: macintosh: ans-lcd: use get_user() for reading user bytes
(upstream 7170bd79ca52a)

**Tree:** v7.3.6 (`git describe HEAD`, Makefile 7/3/6).

### Phase 1: Commit message
- **1.1** Subsystem `macintosh: ans-lcd:`. The verb is "use get_user()".
  Despite the cleanup wording, it closes an unchecked user-pointer
  dereference.
- **1.2** Tags: the only tag is Linus's `Signed-off-by`. There is no
  Reported-by, Tested-by, Reviewed-by, Link or Fixes tag.
- **1.3** The message says `ANSLCD_SENDCTRL` reads its ioctl argument
  with `__get_user()` and never calls `access_ok()`. On architectures
  where `__get_user()` does not check the address, the kernel will read
  any address it is given. The `write()` path already calls
  `access_ok()`, so changing it is cleanup only. The message also says
  it is "part of getting rid of `__get_user()` and `__put_user()`
  entirely", which makes it one of a long series.
- **1.4** Record: this is a hidden bug fix, a missing `access_ok()` on a
  user-controlled pointer.

### Phase 2: Diff
- **2.1** One file, +3/−3, in `anslcd_write()` and `anslcd_ioctl()`. It
  is a surgical change.
- **2.2** `write`: `access_ok(buf, count)` is already checked, so
  `get_user()` only repeats the range check and behaviour does not
  change. `ioctl SENDCTRL`: before the patch, `arg` was dereferenced
  byte by byte with no range check. After it, a non-user address fails
  `access_ok()`, `ch` is set to 0 and the loop ends.
- **2.3** Category: memory safety / missing `access_ok`. In this tree,
  powerpc `__get_user()` (`arch/powerpc/include/asm/uaccess.h:327-339`)
  does `barrier_nospec`, a KUAP open and the load, with no address
  check. `get_user()` (`:344-351`) adds `access_ok()` and sets x=0 on
  failure. So userspace can make the kernel load bytes from any kernel
  address, including ioremapped MMIO, and write them to the LCD control
  register.
- **2.4** The fix is obviously correct. For valid user pointers
  behaviour is identical. On a fault x is still 0 in both versions (I
  checked `__get_user_size_allowed` at `:248-258`, which sets `x = 0` on
  the fault label), so the "fault ends loop" behaviour is kept.
  Regression risk is close to zero.

### Phase 3: Git history
- **3.1** `git blame`: both `__get_user` sites date to `^1da177e4c3f41`
  (the initial 2.6.12 import), so the bug is in every tree.
- **3.2** There is no Fixes: tag. The buggy code predates git.
- **3.3** The file has had only cosmetic changes since 2019
  (`a486e512d1f3f`, `6ce6ae7c178b9`, `3775026a654c1`). No prerequisites.
- **3.4** Linus wrote it as part of a large `__get_user`/`__put_user`
  removal series. Neighbouring commits include `0c5db8acc6e99`
  (nwflash), `8d1cec6c76705` (/dev/port), `198db29840c4c` (PCI/proc) and
  `95a214f31a3b1` (vringh). Each commit stands alone.
- **3.5** No dependencies. `git diff HEAD 7170bd79ca52a --
  drivers/macintosh/ans-lcd.c` shows exactly the 3-line change, so the
  file in this tree matches the commit's parent.

### Phase 4: Mailing list
- **4.1–4.5** `b4 dig -c 7170bd79ca52a` failed with "Server returned an
  error" on all three match methods. `lei q` for `s:"ans-lcd"
  s:get_user` returned nothing. UNVERIFIED: I found no review discussion
  and no stable nomination.

### Phase 5: Semantics
- **5.1–5.2** Both changed functions are file_operations of the
  `/dev/anslcd` misc device (`anslcd_fops`).
- **5.3** Callees: `out_8()` to the LCD MMIO registers, plus `udelay()`.
- **5.4** The path is `ioctl(fd, ANSLCD_SENDCTRL, arg)` →
  `anslcd_ioctl`, with no `capable()` check on that command. It is
  reachable by anyone who can open `/dev/anslcd`. The miscdevice sets no
  `.mode`, so the devtmpfs default of 0600 (root) applies, and no udev
  rule here widens it.
- **5.5** The sibling series commits fix the same pattern elsewhere.

### Phase 6: This tree
- **6.1** The buggy code is present unchanged in v7.3.6.
- **6.2** The patch applies cleanly.
- **6.3** No other fix for this is in the tree.

### Phase 7: Subsystem
- **7.1** This is a PERIPHERAL driver. `CONFIG_ANSLCD` depends on
  `ADB_CUDA && PPC_PMAC` and serves the front-panel LCD of the Apple
  Network Server. No powerpc defconfig enables it (grep returned no
  matches).
- **7.2** The driver is essentially dormant: its last real change was in
  2019.

### Phase 8: Impact and risk
- **8.1** Only PowerMac/ANS hardware with this driver loaded is
  affected, which is a tiny population.
- **8.2** The trigger is a crafted `SENDCTRL` ioctl with a kernel or
  MMIO address. Opening the device is root-only by default; an
  unprivileged user can trigger it only if the node permissions were
  widened.
- **8.3** Failure mode: the kernel reads arbitrary kernel memory, which
  can include MMIO reads with side effects, and sends it to the LCD
  controller. The data does not come back to the caller. Severity is
  LOW–MEDIUM, but it belongs to the security-relevant "missing
  access_ok" class.
- **8.4** Benefit is small. Risk is essentially none: 3 lines,
  `get_user()` is a strict superset of `__get_user()` for valid
  pointers, and fault semantics are unchanged.

### Phase 9: Synthesis
- **For:**
  - It closes a real unchecked user-pointer dereference that has existed
    since 2.6.12.
  - The fix is trivially correct, applies cleanly and needs nothing
    else.
  - The stable trees routinely take missing-`access_ok` fixes.
- **Against:**
  - The hardware is obsolete and the device node is root-only by
    default.
  - The leaked bytes go to an LCD, not back to userspace.
  - The commit comes from a cleanup series rather than a bug report.
- **Unresolved:** no lore thread found (tooling error).
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Fixes a real bug: PASS (a missing `access_ok()` on an ioctl
     pointer).
  3. Important: PASS, but marginal (security class, limited exposure).
  4. Small and contained: PASS (3 lines).
  5. No new features: PASS.
  6. Applies here: PASS.
- **Exception category:** none.

A user-controlled pointer the kernel dereferences without `access_ok()`
is a security-class bug. The fix cannot regress correct users, so even
with the narrow exposure, backporting it does no harm and is worth
doing.

### Verification
- [Phase 1] Read the full commit message via `git show 7170bd79ca52a`:
  one SoB, no other tags.
- [Phase 2] Read powerpc `__get_user` and `get_user` in this tree:
  `__get_user` has no address check, `get_user` calls `access_ok()` and
  sets x=0 on failure, and `__get_user_size_allowed` sets x=0 on a
  fault.
- [Phase 3] `git blame`: both lines come from `^1da177e4c3f41`. File
  history shows no prerequisites. The series context comes from `git log
  --author=torvalds` around the commit.
- [Phase 4] `b4 dig` and `lei q` failed or returned nothing. UNVERIFIED.
- [Phase 5] Read the driver: `SENDCTRL` has no `capable()` check, the
  miscdevice has no `.mode`, and no udev rule mentions anslcd.
- [Phase 6] `git describe` gives v7.3.6. `git diff HEAD 7170bd79ca52a`
  on the file shows only this commit's change, so it applies cleanly.
- [Phase 7] Kconfig: `depends on ADB_CUDA && PPC_PMAC`. Not set in any
  powerpc defconfig.

**YES**

 drivers/macintosh/ans-lcd.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/macintosh/ans-lcd.c b/drivers/macintosh/ans-lcd.c
index fa904b24a600a..673ff672af8ae 100644
--- a/drivers/macintosh/ans-lcd.c
+++ b/drivers/macintosh/ans-lcd.c
@@ -71,7 +71,7 @@ anslcd_write( struct file * file, const char __user * buf,
 	for ( i = *ppos; count > 0; ++i, ++p, --count ) 
 	{
 		char c;
-		__get_user(c, p);
+		get_user(c, p);
 		anslcd_write_byte_data( c );
 	}
 	mutex_unlock(&anslcd_mutex);
@@ -102,10 +102,10 @@ anslcd_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		break;
 	case ANSLCD_SENDCTRL:
 		temp = (char __user *) arg;
-		__get_user(ch, temp);
+		get_user(ch, temp);
 		for (; ch; temp++) { /* FIXME: This is ugly, but should work, as a \0 byte is not a valid command code */
 			anslcd_write_byte_ctrl ( ch );
-			__get_user(ch, temp);
+			get_user(ch, temp);
 		}
 		break;
 	case ANSLCD_SETSHORTDELAY:
-- 
2.53.0

