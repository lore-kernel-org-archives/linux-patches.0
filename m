Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875141;
	b=yf+hjsknR5jY7JHTG3Brh/J95WThW4ihIZhuBGwCVFYOAJ7pOPw10aUOxTEoqStZEA1J
	 wH9iyxQQvSSmC9NS+mNVbyU7QIJfUyvzPr6JARKcupB/7gJqTjzVNb33gysObTwLZMY0f
	 Fbr8g3+z/lTwYmn2099/s3TIz+angUBkxktEgPcNOyxvYw60CCrg78XeuntFLccjiNGiV
	 G/adcJ1hZ/Wlv2h0b4flNPiA+hpVH/WFKv0ax8eAHZ6LnWesb48NH7MPHpAAdZHBnBwlz
	 nhq6etPnSdzccpL8U1a1eCR/it4Nqf41b6TKcMZHSFVXavTXoCXRvPKuVq1KuHoa+bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=YHg41wCNoCSkwgTKTmd1f4sxAfYc8HT1PGeej75zj/Y=;
	b=MdJqNqiYWOLcd4RJuEufclpIhndT7aGLI1RYcC72a9wJCclTl7X2S6wQx4OdD4dkzhZK
	 49NCnuUWenzKntlvH7vca6m0xViUuyzYmAuytKtRxMDpULeu+2GTfw+K6XNAe1oyyAZgH
	 DK+yl8uzbHrOTVlDzHTlHSleYvwdyVdP9hEybJoTSvfn6kGNMSD/RUQPEVq5msqmnQ5W3
	 P4IuCWH/EGZtGWO8U6Q8G0qEWye7uhNHvglvW2M83AEQtUWEEoWax0m7WsyWeAhqISgSQ
	 IQvTxS5t9AtW6J5s44AWGCmJOopbopwOVL4YkOVwgEOY7LQxwrx+4V/dc4BMJbUImHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EErafI3Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728E5608A243;
	Mon, 21 Dec 2026 17:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EErafI3Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 175471F00AC4;
	Mon, 21 Dec 2026 17:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875141;
	bh=YHg41wCNoCSkwgTKTmd1f4sxAfYc8HT1PGeej75zj/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EErafI3YB9m8JepJ0baplD1JZk4f8GraMsnZAfaIBYvX6rRHw1Q7p33UIY7nYABdB
	 H4Mg5bNhIa1NFNcxY5ln903ukmFD1lDrUQoknxibc19gKPHP2KwVxiptp/spAooleT
	 Obi77/KaEt7FAxFa/5JBk1NMSj4f/429eKzeRTdQuaA6DPkaOweYD+HXxpnrpEK9+k
	 LZ8plqs8ZAwybNBcbx7D2MfDQDcmx4EFtP4xVqz8V0fpE7MZWlgURTyw3QM1lpg8C4
	 c4/q0Cg6ll8X36W9nELuS2GSJEXULY+0aiJw9OaYNpC8dQNULJmOVkIouBu+a4CuPg
	 +a62yAsaVThHg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dmitry Antipov <dmantipov@yandex.ru>,
	Sashiko <sashiko-bot@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	erazor_de@users.sourceforge.net,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] HID: roccat: fix device access in roccat_release()
Date: Mon, 21 Dec 2026 12:06:19 -0500
Message-ID: <20261221171316.1184659-1064-sashal@kernel.org>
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

From: Dmitry Antipov <dmantipov@yandex.ru>

[ Upstream commit b0a42af46363b65d6e5018d971189c4882d689c3 ]

In roccat_release(), access the device using file-specific
reader data rather than global array, thus preventing the
case when original device was disconnected and a new device
has connected using the same slot indexed by minor number.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20260902094551.200587-1-dmantipov@yandex.ru?part=2
Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I found enough to decide: the fix applies cleanly here, the HID
maintainer took it on its own, and the author has already sent it to
stable for older trees. Writing up the analysis.

## Phase 1: Commit message forensics

**Step 1.1:** Subsystem is `HID: roccat:`. The verb is "fix". The
claimed intent: `roccat_release()` should find the device through the
file's reader rather than through the global `devices[]` array.

**Step 1.2:** Tags:
- Reported-by: Sashiko (sashiko-bot, an AI review bot)
- Link: the sashiko.dev review of the v1 series, part 2
- Signed-off-by: Dmitry Antipov (author) and Benjamin Tissoires (HID
  maintainer)
- No Fixes:, Cc: stable, Tested-by or Reviewed-by.

**Step 1.3:** The bug: when a device is unplugged while its file is open
and a new device takes the same minor slot, `release()` works on the new
device. The commit text does not mention that, without slot reuse,
`devices[minor]` is NULL after a disconnect. Release then takes the
`-ENODEV` path, which leaks the reader and the whole `roccat_device` and
prints a `pr_emerg`. I confirmed that from the code (Phase 2).

**Step 1.4:** It is labelled as a fix. In practice it also fixes a
memory leak that happens every time a device is unplugged while open.

## Phase 2: Diff analysis

**Step 2.1:** One file, `drivers/hid/hid-roccat.c`, +4/−9, all in
`roccat_release()`. A small, surgical change.

**Step 2.2:** Before the fix, release took `devices_lock` and looked up
`devices[iminor]`:
- If the slot was NULL: `pr_emerg`, return `-ENODEV`. The reader was not
  removed or freed, and `open` was never decremented.
- Otherwise it used whatever device was in the slot.

After the fix:
- It uses `reader->device`, which `roccat_open()` always sets.
- It does `list_del` under `readers_lock` and frees the reader.
- It then takes `devices_lock` to decrement `open`, and either does
  `hid_hw_close` or calls `roccat_free_device()`.

**Step 2.3:** This is a logic and lifetime bug, with a resource leak as
a side effect. Since 2010, `roccat_disconnect()` has set `devices[minor]
= NULL` (commit e6fa47af5542d only moved that line). So the `else
roccat_free_device()` branch in release could never run, and every
"unplug while open, then close" leaked the device and the reader. If the
slot is reused, the closing file instead decrements the **new** device's
`open` count, unlinks its reader while holding the new device's lock,
and can call `hid_hw_close` on the new device while it is still open. A
reachable sequence follows from the code:

1. A is open, then unplugged.
2. B plugs in at the same minor, and B is opened (`open = 1`).
3. A's file is closed, which drops B's `open` to 0.
4. B is unplugged. Disconnect sees `open == 0` and frees B while B's
   file is still open.
5. Any read or poll on B's file is then a use-after-free.

**Step 2.4:** The fix is obviously correct:
- `reader->device` is always valid while the file is open, because
  `open` is at least 1 for this reader, so neither disconnect nor
  another release can free the device.
- There is no new lock nesting: `readers_lock` is taken and dropped
  before `devices_lock`.
- `exist` and `open` are still read and changed under `devices_lock`,
  the same lock `disconnect` uses.
- The free path now runs only for a device that is no longer in
  `devices[]`, so open, ioctl and report_event cannot reach it.

Regression risk is very low.

## Phase 3: Git history

**Step 3.1:** Blame shows the lookup in `roccat_release()` comes from
206f5f2fcb5ff (2010, the original driver). The `devices[minor] = NULL`
in disconnect came with e6fa47af5542d (v2.6.39). The bug is present in
every tree.

**Step 3.2:** There is no Fixes: tag. In effect it fixes 206f5f2fcb5f,
which is in this tree.

**Step 3.3:** Related commits:
- d76994443eed0 (locking in connect/disconnect) and bbff0ccbff360 (free
  buffered reports) are already in this tree.
- Mainline later added 6569d814fa493 (atomic `exist`), be90794d15c6b
  (kref) and 8343dd786b472 (poll locking). None of them has a Fixes: tag
  pointing at this commit.

**Step 3.4:** Dmitry Antipov wrote the whole roccat hardening series.
Benjamin Tissoires, the HID maintainer, applied this patch.

**Step 3.5:** No prerequisites. `git apply --check` on v7.3.6 succeeds,
and the surrounding code is the same as in mainline.

## Phase 4: Mailing list

**Step 4.1:** `b4 dig -a` shows v1 to v6 of the series. The applied
version is v5 2/3 (20260929065743.134635-3). Benjamin applied only 2/3
("I took this one") and dropped 1/3 because of Sashiko concerns about
that patch. Applying this one by itself shows the maintainer considers
it standalone.

**Step 4.2:** The Sashiko review of v1 2/2 flagged "[Critical] Pre-
existing logic flaw: `roccat_release()` incorrectly looks up the device
via the global `devices` array … can corrupt the readers list and
incorrectly alter the open count of the new device". Jiri Kosina
replied: "I believe the issues that Sashiko pointed out with 2/2 are
real". Sashiko's review of this patch (v2 2/4) found only pre-existing
issues and nothing new.

**Step 4.3:** The syzbot reports (d632e93ffcd1452bc61e,
c492a9e154f81127551f) are KASAN use-after-frees in `roccat_open` and
`roccat_disconnect`. All their crashes were on kernels without
d76994443eed0, and the linux-next retest on 2026-10-04 showed no crash.
So they are not attributable to this commit, and this tree already has
d769.

**Step 4.4:** It is part of a series, but it stands alone. The later
kref and atomic patches are separate hardening.

**Step 4.5:** The author posted "[PATCH 5.10/6.1/6.12 1/4] HID: roccat:
fix device access in roccat_release()" to stable on 2026-11-24, as the
first patch of their stable series.

## Phase 5: Semantic analysis

- `roccat_release()` is the `.release` file operation for
  `/dev/roccat*`. It runs on every close.
- Ten roccat sub-drivers use `roccat_connect()` and
  `roccat_disconnect()`; disconnect runs from each driver's remove on
  unplug.
- Triggers: unplug while open (common for roccat-tools' event daemon, or
  USB reset), or replug at the same minor. uhid can also create these
  devices.
- The same lookup-by-minor pattern is still in `roccat_ioctl`, but there
  it is harmless because it does not change any state.

## Phase 6: Local tree

- The tree is v7.3.6.
- The buggy code is present, with exactly the pre-image of the patch.
- The patch applies cleanly.
- The fix is not in this tree. It first appears in mainline in v7.4-rc1,
  so newer trees have it.

## Phase 7: Subsystem

HID driver for Roccat peripherals. Peripheral criticality, but the
hardware is widely used consumer gear. The subsystem has been actively
hardened recently.

## Phase 8: Impact and risk

**Who is affected:** users of Roccat devices.

**Trigger:** unplugging the device while its char device is open, a
common action, with or without replug.

**Failure modes:**
- A memory leak of `roccat_device` (up to 16 buffered reports) plus a
  KERN_EMERG console message on each such unplug.
- When the slot is reused: corrupted open counts, unbalanced
  `hid_hw_close`, and a possible use-after-free of the second device.

Severity is medium to high.

**Risk:** 11 changed lines and obviously correct. Very low risk with
clear benefit.

## Phase 9: Synthesis

**For backporting:**
- Fixes a real lifetime bug that has existed since 2010: a leak, plus
  wrong-device state changes that can lead to a use-after-free.
- Tiny.
- Applied by the maintainer as a standalone patch.
- Another HID maintainer (Jiri Kosina) agreed the issue is real.
- The author has already sent it to stable for older trees.
- Applies cleanly here.

**Against:** the report came from an AI review rather than a user crash
report, and there is no Tested-by.

**Stable rules:**
1. Obviously correct: PASS.
2. Fixes a real bug: PASS.
3. Important: PASS (leak on a common path, potential use-after-free).
4. Small: PASS (+4/−9).
5. No new features: PASS.
6. Applies to this tree: PASS.

**Exception categories:** none apply.

## Verification
- [Phase 1] Read the commit message and tags with `git log -1
  b0a42af46363b`. Reported-by is Sashiko; there is no Fixes: tag.
- [Phase 2] Read `drivers/hid/hid-roccat.c` in v7.3.6. Disconnect sets
  `devices[minor] = NULL`, so the release lookup returns NULL (leak and
  `pr_emerg`) or a reused slot.
- [Phase 3] `git blame`: the release code dates from 206f5f2fcb5ff
  (2010) and the NULL assignment from e6fa47af5542d (v2.6.39).
- [Phase 3] `git merge-base --is-ancestor`: d76994443eed0 and
  bbff0ccbff360 are in this tree; b0a42af46363b is not. b0a42af46363b is
  first in v7.4-rc1.
- [Phase 3] There are no Fixes: references to b0a42af in `origin/master`
  under `drivers/hid/`.
- [Phase 4] `b4 dig -a`: series v1 to v6. The v5 thread shows Benjamin
  applying only 2/3.
- [Phase 4] v1 thread: Sashiko's "Critical pre-existing" finding and
  Jiri Kosina's "issues … are real".
- [Phase 4] syzbot pages: the crash kernels 93f51579e7df and
  f6e7b42bf05b lack d769.
- [Phase 4] lei: found the author's posting "[PATCH 5.10/6.1/6.12 1/4]"
  of this fix to stable@ (2026-11-24).
- [Phase 6] `git apply --check` on v7.3.6: applies cleanly.
- UNVERIFIED: I did not compile or runtime-test the patch on this tree.
  The change uses only existing symbols.

The fix is small and obviously correct. It closes a leak that has
existed since 2010, plus wrong-device refcounting on slot reuse, in code
present in this tree, and it applies cleanly.

**YES**

 drivers/hid/hid-roccat.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/hid/hid-roccat.c b/drivers/hid/hid-roccat.c
index 5deb6da8d4f74..b3e69c79c4b43 100644
--- a/drivers/hid/hid-roccat.c
+++ b/drivers/hid/hid-roccat.c
@@ -211,24 +211,19 @@ static int roccat_open(struct inode *inode, struct file *file)
 
 static int roccat_release(struct inode *inode, struct file *file)
 {
-	unsigned int minor = iminor(inode);
 	struct roccat_reader *reader = file->private_data;
-	struct roccat_device *device;
-
-	mutex_lock(&devices_lock);
+	struct roccat_device *device = reader->device;
 
-	device = devices[minor];
-	if (!device) {
-		mutex_unlock(&devices_lock);
-		pr_emerg("roccat device with minor %d doesn't exist\n", minor);
+	if (WARN_ON(!device))
 		return -ENODEV;
-	}
 
 	mutex_lock(&device->readers_lock);
 	list_del(&reader->node);
 	mutex_unlock(&device->readers_lock);
 	kfree(reader);
 
+	mutex_lock(&devices_lock);
+
 	if (!--device->open) {
 		/* removing last reader */
 		if (device->exist) {
-- 
2.53.0

