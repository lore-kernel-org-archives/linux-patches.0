Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873578;
	b=Bbdj21lXuYg40hIMftfQQFFvMEe3DF4UaonPdQ+VcKX3fcXdrP0NAFSe/hL7m3eT9Nfd
	 uZ9t1hDhM6f6fT2plMOCJslKGp71OfO2a5o2HUEiLok6diDcapEKwoy3759a1kRnIxZxR
	 ZqkYRN0Wb0fhL4wOUVGo+f/arAq8BgjrjwAPG4x0GyyZ+whZBD3pSA6yxzTevo4xkvzx8
	 3ZqAuILYxGZyobQrSO9OCsLg9O9N+ikqJXK+np4EZpoT+DiCCVWpTvyE0zhsAo4eAfOXw
	 pS47u/hF0+T7Vfs/lu20kVz2FWgrwntMKHJ2YBX/iatajf7FujzLiMZK1alIENo5XKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873578;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=zHsftVLaKV48+FirKxu9jEaaaecsiZtSqqDyrP6Pf7w=;
	b=u1ntZO6HO2iNrES6p4RKTGo43zYqwYquRZ6NQdfnz2epdiLq6dl6RnGqNVScUktsiJ5P
	 71T+TgLfgAT9QyfpWyRvbGktjyGvkUlc6b0m5HA8XSMjVFE9wDzwFxBOX5oKYdm585L1m
	 VIvsyv5pLjejyhZ0Fh9USLX6zN5fgqs2ocSpmoRMQjC325WxSveJDYbCtf9sQfH62ZKHX
	 Mi9SKGjklabDSpI7dk2zx+DqVmTOyGbuKAO0x2ITpHq704wxGE6eyLJKoPSumAY8NadGB
	 utDXwYb0sA1Q0eJ4Zm/Ysfy076l+VSjoqtxSQefz6gDkeh9YILzkog+OTnwjv+RJxGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sna96hpG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BAE609315A;
	Mon, 21 Dec 2026 17:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sna96hpG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3DB1F008B3;
	Mon, 21 Dec 2026 17:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873578;
	bh=zHsftVLaKV48+FirKxu9jEaaaecsiZtSqqDyrP6Pf7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sna96hpGt0rIWtsJ26SHT3WhBC3wPgwWrcM8By3dLvLqZNx7cuAgBfEa9D60G916E
	 pVKEAVlYUyXbj3EjNNJvX3fyyGH6okv8sw8wwIoLn0GI6Avw7PpdaKzB+48u4Wz5Uo
	 rk/UmzsZkQhf7jnX8EriivkhoD9lQhbV2y1GobatnyX9KXmsTEkfNyMiwkB3XvCMHm
	 xjoI2QA/M7d9dnKpcX9vxEL/ydT/+P2uJuDv6esX1tuPTbGNsLAOD8RrxPZUtzhDzz
	 KYMecU9pHmKoIzSMFuXh1orjtMoQApm0f3Grau0wGQ4bZrBX9IZykHAwNcQBm14fkw
	 x31s++3JD/xHg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Sasha Levin <sashal@kernel.org>,
	stefanr@s5r6.in-berlin.de,
	linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] firewire: cdev: use kzalloc_flex() to allocate structure with byte array
Date: Mon, 21 Dec 2026 11:51:59 -0500
Message-ID: <20261221171316.1184659-204-sashal@kernel.org>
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

From: Takashi Sakamoto <o-takashi@sakamocchi.jp>

[ Upstream commit 8487a3a876eea696f1eaf4b477d2e9cc336bc436 ]

Some event structures have a trailing flexible array member of bytes to
store event-specific data. Use kzalloc_flex() to allocate the structure
together with storage for the flexible array member.

Link: https://lore.kernel.org/r/20260928125718.50974-4-o-takashi@sakamocchi.jp
Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport analysis: firewire: cdev: use kzalloc_flex() to allocate
structure with byte array

**Tree:** v7.3.6 (`git describe HEAD`). **Upstream:** mainline
8487a3a876eea, patch 3/3 of Takashi Sakamoto's series. Patches 1/3 and
2/3 are b1790574d374a (cdev) and a core-transaction.c conversion.

The commit is worded as an API cleanup, but it closes a real bug. The
old `kmalloc()` in `iso_callback()` copies 4 bytes of uninitialized
kernel heap to userspace with every isochronous interrupt event, on
every 64-bit architecture.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `firewire: cdev:`. Verb "use". It reads as
  an API conversion with no claimed fix.
- **1.2 Tags.** There is one `Link:` to the patch posting and the
  author's own SoB. The author is the FireWire maintainer. There are no
  Reported-by, Tested-by, Reviewed-by, Fixes or Cc: stable tags.
- **1.3 Body.** It says the event structures end in a byte flexible
  array and that `kzalloc_flex()` allocates them. No bug, symptom or
  version is mentioned.
- **1.4 Hidden fix?** Yes. Switching `kmalloc` to `kzalloc` zeroes the
  bytes that `iso_callback()` never writes. Phase 2 shows that some of
  those bytes reach userspace.

## Phase 2: Diff analysis

- **2.1 Inventory.** One line changed in `drivers/firewire/core-cdev.c`,
  in `iso_callback()`. It is a single-line surgical change.
- **2.2 Before and after.**
  - Before: `kmalloc(sizeof(*e) + header_length)`. The code fills
    `interrupt.{type,closure,cycle,header_length}` and `memcpy`s
    `header_length` bytes into `interrupt.header`.
  - `queue_event()` then queues `&e->interrupt` with size
    `sizeof(e->interrupt) + header_length`, and `dequeue_event()` copies
    that to userspace with `copy_to_user()`.
  - After: the buffer is allocated zeroed.
- **2.3 Bug mechanism: uninitialized data, a kernel heap infoleak.**
  - `struct fw_cdev_event_iso_interrupt` is `{__u64 closure; __u32 type;
    __u32 cycle; __u32 header_length; __u32 header[];}`.
  - I compiled a check against this tree's uapi header on x86_64:
    `sizeof` is 24, `offsetof(header)` is 20, `sizeof(*e)` is 72 and
    `interrupt` sits at offset 48.
  - The bytes written are 0 to 20+header_length. The bytes copied to
    userspace are 0 to 24+header_length.
  - So the last 4 bytes copied out are uninitialized slab memory. They
    still lie inside the allocation (48+24+hl = 72+hl), so this is an
    infoleak, not an OOB read.
  - This happens on every ISO interrupt event on any 64-bit arch where
    `__u64` is 8-byte aligned. On i386 `sizeof` is 20, so there is no
    padding.
  - Stefan Richter fixed the same bug class, with Cc: stable, in
    790198f74c9d1 ("fix user memory corruption (i386 userland on amd64
    kernel)"). That one leaked 4 bytes of stack through the padding of
    `fw_cdev_event_bus_reset`.
- **2.4 Quality.** The change is obviously safe as far as zeroing goes.
  There is one wrinkle:
  - `header` is a `__u32[]` and `header_length` counts bytes. So
    `kzalloc_flex(*e, interrupt.header, header_length)` allocates `72 +
    4*header_length`, four times the header storage actually needed.
  - Patch 2/3 of the same series uses `DIV_ROUND_UP(len, sizeof(u32))`
    correctly; this patch does not. The subject's "byte array" is wrong.
  - The over-allocation is wasteful but harmless. `header_length` is at
    most `header_storage_size`, which is `PAGE_SIZE` for cdev contexts.
    With 4K pages the worst case is about 16.4K (an order-3 page
    allocation) instead of about 4.2K, using GFP_KERNEL in workqueue
    context.
  - Mainline and linux-next (FETCH_HEAD of 2026-11-27) still carry it
    unchanged.

## Phase 3: Git history

- **3.1 Blame.** The `memcpy`/`queue_event` sizing comes from
  97c18b7fd6df4a (Stefan Richter, 2009). The `kmalloc` line was last
  touched by f62ec13e8b696 (2024), which only changed GFP_ATOMIC to
  GFP_KERNEL. So the leak has existed for over 15 years and is present
  in this tree.
- **3.2 Fixes: tag.** There isn't one.
- **3.3 File history.** Recent upstream changes are iso_resource
  refactors, the mutex conversion and patch 2/3 (b1790574d374a). None of
  them is a prerequisite; this hunk only touches `iso_callback()`.
- **3.4 Author.** Takashi Sakamoto is the FireWire maintainer and
  applied the series himself.
- **3.5 Dependencies.** It needs `kzalloc_flex()`, which is present in
  this tree (`include/linux/slab.h:1159`). `git apply --check` succeeds
  with offset -18.

## Phase 4: Mailing list

- **4.1** The series is posted at
  20260928125718.50974-1-o-takashi@sakamocchi.jp (b4 and lei). It is v1
  only. The single reply is the author's "Applied to for-next branch."
- **4.2** It went to linux1394-devel and LKML. There are no reviewers.
- **4.3** No bug report exists; nobody noticed the leak in the thread.
- **4.4** The three patches are independent of each other.
- **4.5** There is no stable discussion. A lei subject search was too
  broad to be useful.

## Phase 5: Code semantics

- **Function modified:** `iso_callback()`.
- **Callers:** it is registered via `fw_iso_context_create(...,
  iso_callback, client)` in `ioctl_create_iso_context()` for IT/IR
  contexts. ohci's `flush_iso_completions()` invokes it for every
  interrupt packet, on header-buffer overflow, and on
  `FW_CDEV_IOC_FLUSH_ISO`.
- **Reachability:** any process that can open a `/dev/fw*` node can
  create an iso context and `read()` events. That is often a udev-
  granted group such as video/audio on FireWire A/V devices.
- **Similar patterns:** the mc variant (`iso_interrupt_mc_event`, 16
  bytes) has no padding.

## Phase 6: This tree

- **6.1** The buggy code is present and identical.
- **6.2** The patch applies cleanly.
- **6.3** There is no earlier fix for this.

## Phase 7: Subsystem

`drivers/firewire` is a peripheral subsystem with a moderately active
maintainer.

## Phase 8: Impact and risk

- **8.1 Who is affected:** users of FireWire hardware on 64-bit kernels.
- **8.2 Trigger:** normal use. Every ISO interrupt event leaks 4 bytes,
  continuously during streaming. An unprivileged user with access to a
  device node can trigger it. Kernels built with `init_on_alloc=1` are
  already immune.
- **8.3 Severity:** a kernel heap infoleak to userspace. Repeated 4-byte
  samples can expose heap contents such as pointer fragments. Rated
  MEDIUM-HIGH, as a security hardening fix.
- **8.4 Risk:** very low; it is one line. The only side effect is the 4x
  over-allocation of the header part, which mainline shares.

## Phase 9: Synthesis

**For backporting:**
- It fixes a real, long-standing copy of uninitialized heap to
  userspace.
- The same bug class was fixed and sent to stable before
  (790198f74c9d1).
- It is a one-liner from the maintainer, applies cleanly, and its helper
  exists in this tree.

**Against:**
- The commit message does not identify the bug.
- It over-allocates the header by 4x, which is wasteful but harmless.
- It needs FireWire hardware.

**Stable rules:**
1. Obviously correct: PASS. Zeroing cannot break anything, and the over-
   allocation is benign.
2. Real bug: PASS. The 4-byte padding leak is verified by struct layout.
3. Important: PASS. It is a kernel-to-user infoleak.
4. Small: PASS. One line.
5. No new features: PASS.
6. Applies: PASS. Clean apply, offset -18.

**Exception category:** none.

Upstream should be told about the over-allocation: the count should be
`DIV_ROUND_UP(header_length, sizeof(u32))`. A follow-up carrying a
Fixes: tag would then flow to stable as well. That isn't a reason to
hold back the leak fix.

## Verification
- [Phase 1] Read the full commit (mainline 8487a3a876eea): only Link:
  and SoB tags.
- [Phase 2] Compiled a layout check against
  `include/uapi/linux/firewire-cdev.h` on x86_64: sizeof 24, header
  offset 20, `sizeof(*e)` 72, interrupt offset 48. This confirms 4
  uninitialized bytes go out via `queue_event()`/`dequeue_event()`. The
  i386 build failed (no multilib), so the i386 size of 20 is from the
  uapi comment and 790198f74c9d1, not compiled.
- [Phase 2] Read `__alloc_flex`/`struct_size_t` in `slab.h`: the size is
  `sizeof(*e) + count*sizeof(__u32)`, which confirms the 4x over-
  allocation.
- [Phase 3] `git blame`: the sizing dates from 97c18b7fd6df4a (2009);
  f62ec13e8b696 only changed the GFP flag.
- [Phase 3] `git show 790198f74c9d1`: the same 4-byte padding leak
  class, Cc: stable.
- [Phase 3] `git apply --check` on v7.3.6 succeeds (hunk offset -18).
  `kzalloc_flex` is defined in this tree.
- [Phase 4] lei thread on the cover msgid: 5 messages, no review,
  maintainer "Applied to for-next".
- [Phase 4] b4 am showed patch 2/3 uses DIV_ROUND_UP and patch 3/3 does
  not.
- [Phase 5] `header_storage_size` is `PAGE_SIZE` via
  `fw_iso_context_create()`, and ohci flushes before overflow, so
  `header_length` ≤ `PAGE_SIZE`.
- [Phase 6] linux-next FETCH_HEAD still has `kzalloc_flex(*e,
  interrupt.header, header_length)`, so there is no follow-up yet.
- UNVERIFIED: no runtime or KMSAN reproduction (needs FireWire
  hardware). The leak conclusion rests on the struct-layout check and
  reading the code.

I couldn't delete my scratch directory `/tmp/szchk-fw` (a safety check
blocked the `rm`). It only holds the downloaded mbox files and the
layout test, so you can remove it yourself.

**YES**

 drivers/firewire/core-cdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index d00bb11706249..84a2bb3b95983 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -1010,7 +1010,7 @@ static void iso_callback(struct fw_iso_context *context, u32 cycle,
 	struct client *client = data;
 	struct iso_interrupt_event *e;
 
-	e = kmalloc(sizeof(*e) + header_length, GFP_KERNEL);
+	e = kzalloc_flex(*e, interrupt.header, header_length);
 	if (e == NULL)
 		return;
 
-- 
2.53.0

