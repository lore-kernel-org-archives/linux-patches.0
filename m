Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874774;
	b=QxFT0rz/9cSuT693T8fLYfDEE2bqIlLinFfNmPWC6D55c/34ff0nh3Jj96VqyC6nM97A
	 PrLZYQEye/kYECleO6rVZZjCpQF8W0m6XIqlfHTsJ8o0qbwqjZv6toVBuFDE/ttH2cBtQ
	 B8KvqK4yz4swzzTc0I3cKz3ne/f8NuInzMSHyqd8MqmOOTaYvYDvsGj/PgdQhVoibq9xA
	 SyuaVTIU2hRWrwXYyPuRvGUfwUbtjcs4a36lETDKuD/spUh2yzS0DMpOMxl7s0gXVmJgN
	 7NbMKc7evNPF/s7d2nVnovNOrDj82+bJX1o4g8svtsSb7+207BFG9QXgHJ1YsmwhsKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=v7mAketnkPf9yty9flpa0Az4n1O0HIY6FyYVUIou3gg=;
	b=xpmYV3Yo1Soujp9JDmqwtbsURK6e3KTnBGsdwbBUc63Qb6OIin0gFLrZMuAem/ncQkVh
	 ufXxaqv6irXSkaDmHskFNOOfrWDcE6ARKEfbhTGyUMWHgdHySzzRDzw3GaTZalnEe8t+I
	 SC/IjLX5vmuqQ26A0rSuSeNdT5eDiIdmdRpd9VeWytN31c12O8AawScI3L3l7q64+065D
	 u0z1/ZnLd886dD3CQen/bcCkbo3Crr/kBsBE/GwsdoIlxOvkUiHvDo5Y8Qak24ge2sJIp
	 aFYJ0D0+3UeeOVMkswrbFhtDYW2s9YOUguuq4eio54OR18E0am6EUGROK1oTjn95nuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkSn9tp5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40A56148050;
	Mon, 21 Dec 2026 17:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkSn9tp5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 685D61F000DA;
	Mon, 21 Dec 2026 17:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874774;
	bh=v7mAketnkPf9yty9flpa0Az4n1O0HIY6FyYVUIou3gg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hkSn9tp5VqtxzPPUT6RpOmtLZo1yAJVQyklTblFnBMDL9S+X5gT60LbPo4r2dYM8+
	 Mbnt+zvpslcA+Vbeg0RCezRJi42CsATR3z+j4Qhk1Whs351Vu4p583ko12g3RF7ln4
	 fYVgaEAoC13+WwgG+I6gZdr5hKOPO1aK2Sl6MJBg6rJ4HuT0lFhopmohklSGQO3bQq
	 w5S9P5IV9opYUuCgZm8BaOgEsPIO3ictHjPxiPLk8BDTgL0C3EpbUR7E1uQiuZ9BvO
	 UJqjX8qr4t82gglvcYUpNvhQI3YS5QaMP7vmLtjMv5RwtwzyXP/2/UmZoZ/uEW9I4r
	 8ZEp9YVWojZ4w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bob Song <songxiebing@kylinos.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda: Reset response counter when a verb times out
Date: Mon, 21 Dec 2026 12:02:49 -0500
Message-ID: <20261221171316.1184659-854-sashal@kernel.org>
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

From: Bob Song <songxiebing@kylinos.cn>

[ Upstream commit 51ee6ce2418cb41698f1bfb9fc2f08d0e274c68e ]

On some controllers the HDA link reports a verb timeout and the driver
falls back to polling mode.  After that, every subsequent verb sent to
that codec address keeps timing out (roughly one second per verb), while
the hardware itself looks perfectly healthy: the RIRB write pointer keeps
advancing, interrupts are still delivered, and verbs that carry no reply
payload -- notably writes -- still take effect on the codec.

The reason is that bus->rirb.cmds[addr] is incremented for every verb and
only decremented in snd_hdac_bus_update_rirb() when a matching RIRB
response is read, without any rollback for a response that never arrives.
A controller that cannot fall back to the single-command mode
(chip->fallback_to_single_cmd == 0, e.g. the ACPI platform, Tegra and CIX
controllers) returns an error right away and never performs the bus reset
that would reinitialize CORB/RIRB and clear the counter, so a single lost
response leaves bus->rirb.cmds[addr] non-zero forever.  Each following
verb then still gets one response that only brings the count back to the
stale baseline of 1, and snd_hdac_bus_get_response() keeps timing out even
though the codec answers normally.

Handle it in the core helper snd_hdac_bus_exec_verb_unlocked(): whenever
get_response() reports an error, reset the pending counter for the codec
address, so a late response is simply treated as a spurious response and
the following verbs recover.  Doing it here covers all HD-audio
controllers instead of relying on each controller's fallback setting.

Add a small helper snd_hdac_bus_reset_response_counter() for this.

Signed-off-by: Bob Song <songxiebing@kylinos.cn>
Link: https://patch.msgid.link/20261010082724.1653199-1-songxiebing@kylinos.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Verdict: backport ALSA: hda: Reset response counter when a verb times
out (mainline 51ee6ce2418cb) to v7.3.6

**Bug and impact.** Every verb sent through CORB/RIRB increments
`bus->rirb.cmds[addr]`. The counter only goes down when a matching RIRB
response arrives, and nothing rolls it back when a response is lost.
Only the Intel controller sets `fallback_to_single_cmd`, so on every
other HDA controller (Tegra, ACPI, CIX and the rest) a timeout returns
`-EIO` with no bus reset. One lost response then leaves the counter
stuck at 1 or more for good. Every later verb to that codec waits out
the full 1 second in `snd_hdac_bus_get_response_rirb()`, even though the
codec answers normally. Audio on that codec stays degraded or unusable
until reboot. This is a lasting, user-visible failure on real platforms,
including NVIDIA Tegra.

**The fix.** It adds a 3-line helper that zeroes `bus->rirb.cmds[addr]`
under `reg_lock`, and calls it in the two error paths of
`snd_hdac_bus_exec_verb_unlocked()`. A response that arrives late is
then logged as "spurious" by the existing rate-limited message and
dropped.

**Stable rules check:**
1. Obviously correct and tested: PASS. Small and easy to read; Takashi
   Iwai applied it after v1→v3 review, and v3 is the version that went
   in.
2. Real bug: PASS. A permanent per-codec timeout after one lost
   response.
3. Important: PASS. HDA audio stops working properly, with about 1 s of
   stall per verb.
4. Small and contained: PASS. About 25 lines across 3 files in
   `sound/hda/core`.
5. No new features or APIs: PASS. The helper is internal (declared in
   `local.h`, not exported).
6. Applies to this tree: PASS. It applies cleanly.

**Risks:**
- If a response comes back late, right after the next verb is issued,
  that next verb could read the stale value. This is minor compared with
  the current state, where the codec is broken until reboot.
- On Intel, the timeout path already resets the bus or switches to
  single_cmd mode. Zeroing the counter there just repeats work the reset
  already does, so it changes nothing.

### Phase notes
- **Phase 1:** Subject "ALSA: hda: Reset response counter…" is an
  implicit fix. Tags: author SoB, Link (v3), maintainer SoB from Takashi
  Iwai. No Reported-by or Fixes tag. The body explains the mechanism
  (counter increments with no rollback, no bus reset when fallback is
  off) and the symptom (about 1 s timeout per verb, permanently). It is
  a real bug fix.
- **Phase 2:** In `bus.c`, the error branches of both `get_response()`
  calls now reset the counter. In `controller.c`, the new helper
  `snd_hdac_bus_reset_response_counter()` bounds-checks `addr` and takes
  `reg_lock` with irqs disabled, the same locking that
  `get_response_rirb` uses. Bug class: state/accounting logic leading to
  a lasting hang-like failure. Fix quality is good; it is minimal.
- **Phase 3:** The counter logic dates back to the original hdac core
  and is present in 7.3.6. No prerequisites: `guard()` locking is
  already in this tree (39f374ce54ca2). Mainline has no follow-up or
  revert after 51ee6ce2418cb. The fix is standalone. The author is an
  occasional contributor; the maintainer applied it.
- **Phase 4:** `b4 dig -a` shows v1 (2026-10-09), v2 and v3
  (2026-10-10); the applied commit is v3, the latest. I did not read the
  full review thread or check the stable list.
- **Phase 5:** Caller is `codec_exec_verb()` in
  `sound/hda/common/codec.c:51`, which every HDA codec access goes
  through. It runs on the normal path (probe, mixer, jack, PM),
  reachable through ordinary audio use. `rirb.cmds[addr]` is decremented
  only in `snd_hdac_bus_update_rirb()` and zeroed only in
  `snd_hdac_bus_init_cmd_io()`, which confirms the commit message's
  analysis.
- **Phase 6:** The tree is v7.3.6 and the buggy code is present
  unchanged (`bus.c:104-133`, `controller.c:243`, `:290-293`). `git
  apply --check` of the mainline patch: CLEAN. No equivalent fix is
  already in the tree.
- **Phase 7:** `sound/hda` is an IMPORTANT subsystem, since HDA audio is
  on most x86 and many ARM platforms. It is actively maintained.
- **Phase 8:** Affected: all non-Intel HDA controllers, plus Intel
  during transient conditions. Trigger: any single lost RIRB response.
  Severity: HIGH, because audio on that codec stays broken. Benefit is
  high and risk is low.

### Verification
- [Phase 6] `git describe HEAD` gave v7.3.6. Read `bus.c:100-133` and
  `controller.c:225-360`; the code is unchanged from the patch's
  preimage.
- [Phase 2/5] `grep fallback_to_single_cmd` finds it set only in
  `sound/hda/controllers/intel.c:1826`. `azx_rirb_get_response()`
  returns `-EIO` with no reset when it is 0 (`common/controller.c:805`).
- [Phase 5] Caller confirmed: `sound/hda/common/codec.c:51`.
- [Phase 3] `git log origin/master` in `~/linux`: commit 51ee6ce2418cb
  is upstream, with no later fix or revert touching these files.
- [Phase 4] `b4 dig -a`: v1, v2 and v3 exist; the applied version is v3.
- [Phase 6] `git apply --check` of the upstream patch on 7.3.6: clean.
- UNVERIFIED: I did not read the reviewer comments on v1/v2, how often
  responses are lost on non-Intel hardware in practice, or the stable
  list history.

**YES**

 sound/hda/core/bus.c        |  6 +++++-
 sound/hda/core/controller.c | 19 +++++++++++++++++++
 sound/hda/core/local.h      |  2 ++
 3 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/sound/hda/core/bus.c b/sound/hda/core/bus.c
index 5ccfa0b6c7ca9..1c570b4c1588e 100644
--- a/sound/hda/core/bus.c
+++ b/sound/hda/core/bus.c
@@ -121,11 +121,15 @@ int snd_hdac_bus_exec_verb_unlocked(struct hdac_bus *bus, unsigned int addr,
 			break;
 		/* process pending verbs */
 		err = bus->ops->get_response(bus, addr, &tmp);
-		if (err)
+		if (err) {
+			snd_hdac_bus_reset_response_counter(bus, addr);
 			break;
+		}
 	}
 	if (!err && res) {
 		err = bus->ops->get_response(bus, addr, res);
+		if (err)
+			snd_hdac_bus_reset_response_counter(bus, addr);
 		trace_hda_get_response(bus, addr, *res);
 	}
 	return err;
diff --git a/sound/hda/core/controller.c b/sound/hda/core/controller.c
index b37ae60621581..cd236a54d8591 100644
--- a/sound/hda/core/controller.c
+++ b/sound/hda/core/controller.c
@@ -396,6 +396,25 @@ int snd_hdac_bus_get_response(struct hdac_bus *bus, unsigned int addr,
 }
 EXPORT_SYMBOL_GPL(snd_hdac_bus_get_response);
 
+/**
+ * snd_hdac_bus_reset_response_counter - reset the pending response count
+ * @bus: HD-audio core bus
+ * @addr: codec address
+ *
+ * Drop the number of commands that are still waiting for a response from
+ * the given codec address.  This is called when a verb is known to be dead,
+ * e.g. after a response timeout, so that a lost response won't leave the
+ * counter non-zero forever and block all later verbs to the same codec.
+ */
+void snd_hdac_bus_reset_response_counter(struct hdac_bus *bus, unsigned int addr)
+{
+	if (addr >= HDA_MAX_CODECS)
+		return;
+
+	guard(spinlock_irq)(&bus->reg_lock);
+	bus->rirb.cmds[addr] = 0;
+}
+
 #define HDAC_MAX_CAPS 10
 /**
  * snd_hdac_bus_parse_capabilities - parse capability structure
diff --git a/sound/hda/core/local.h b/sound/hda/core/local.h
index 5f03b203c4163..b9e58395decb0 100644
--- a/sound/hda/core/local.h
+++ b/sound/hda/core/local.h
@@ -16,6 +16,8 @@ int snd_hdac_bus_add_device(struct hdac_bus *bus, struct hdac_device *codec);
 void snd_hdac_bus_remove_device(struct hdac_bus *bus,
 				struct hdac_device *codec);
 void snd_hdac_bus_queue_event(struct hdac_bus *bus, u32 res, u32 res_ex);
+void snd_hdac_bus_reset_response_counter(struct hdac_bus *bus,
+					 unsigned int addr);
 int snd_hdac_bus_exec_verb(struct hdac_bus *bus, unsigned int addr,
 			   unsigned int cmd, unsigned int *res);
 
-- 
2.53.0

