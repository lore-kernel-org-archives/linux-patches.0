Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873386;
	b=Dx7lIp5yCp3Rw0TOa4f+2OMe/N7iJ0b3GyFg8AXpejoAY4yzjZgmaKS1krNKE6yUoNJB
	 g8A+161IPhuv5WuIeZ0KjRi4od64CtiZ85GebhC7V/jnCZp3abVT0cqdAHdwi5O5q47pT
	 vwwJEcn3YpDS4rCBwLsGK/zFx9JRLi7TTfzbnFZG8Dp1t1cCwko0omFth9O4iZ1jLXqn0
	 EFGAlHKBcDySx8ktdB6mFKNPnK6iXjiDlxWsGCFEGUW8nalXs1ibJDzEviJMKr+secILl
	 CDjhhaE0yq/+2dcX9ZZpOv33B+ZUio7HSE8tqbMx+uLFVxzPqrNxooMVHINHJtI5qcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=jaZgOtKXoseioQJo97pGsBsA1Uti1tSm9NhES90bMZw=;
	b=rAzw7nScxFBm2TF3YjMLbq8SycOR7qhntjMWpViyIA9NTkGY7aokJl1X7r/f3+t3P/p5
	 fHVzx69DaZsCNoApX1g/JrQUTCDVaISQCkGMy8VdF1+D77Q6sY2X7UD2uizlqxJjgaNCu
	 a+LbU/7RZaESP+MXHFo5OmIM6tr/vyLW4vrnvNOT3iiTVNzLmvRXJXFKgF19j+jaPpOjo
	 ne9k/nqlc7OjLlQ0OTGn5m3RTXhXTNNJeGolsSlApocoqMsolhxoTl0IjPYyosneuV2zS
	 Sr5APwz4yKxIqf9ABafeigTIZWX/8E3yKacSGvsk2XGeRpKHzoYv0qm/NdPzGLveZhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsdDG2m2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB98606DA7A;
	Mon, 21 Dec 2026 17:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsdDG2m2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8E871F000E8;
	Mon, 21 Dec 2026 17:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873386;
	bh=jaZgOtKXoseioQJo97pGsBsA1Uti1tSm9NhES90bMZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CsdDG2m2dXmzVLiuvitOKVkl4zkI8DeBFYLD3SRBLt9Msc7zFUu4DUfFyi7fKdZ1o
	 Wsin+cZoM4swkC7UibA0uyBiOEGJCgNbUS20I/6q+/XtXarJemiXQkhJ1yCbf9WL/4
	 EyUig3LDe4jVqSEFocn08A84hVxJtXmI5luF0YLBDXE5J+CjcPJrgli6xBcVJx/5cR
	 VNOkyJR0l/SDBf5jUD2PR/Ngw+xK29CM3zeUDWLw5GIA3wziOcB79YBMojXwymYmaJ
	 DIOnJ0178WJTOdY7C/JYveZb/Jr8d65SVGIbTR5RQjS1jXwNhmqF+Zt3o1SgC7GeX2
	 sb/1N0hs+MkPg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	syzbot+8bd4574e8c52c48c2595@syzkaller.appspotmail.com,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] wifi: mac80211: mesh: don't send peering close in listen
Date: Mon, 21 Dec 2026 11:50:18 -0500
Message-ID: <20261221171316.1184659-103-sashal@kernel.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit 930336208fe2c7fd1ef283f9899ae3674224d40b ]

In listen state, nothing has been sent, so there's no
need to send a WLAN_SP_MESH_PEERING_CLOSE frame. Also,
in case the station just failed to insert, e.g. due
to a missing channel context, it might not be possible
to transmit the frame at all, leading to a warning.

Reported-by: syzbot+8bd4574e8c52c48c2595@syzkaller.appspotmail.com
Link: https://patch.msgid.link/20260922144838.b1b35f44b069.I80ab9ad25eb48d291807ca968fcba6b64d8fb6ab@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Recommendation: **YES** for 7.3.6. This is a one-condition syzbot fix,
it applies cleanly, and nothing in mainline has had to fix it since.

**What it fixes.** `mesh_plink_deactivate()` always transmits a
`WLAN_SP_MESH_PEERING_CLOSE` frame when the kernel runs mesh peering
(`!user_mpm`), even if the peer is still in LISTEN. In LISTEN this node
has sent nothing to the peer, so there is nothing to close. The peering
state machine itself sends no frame for a close event in LISTEN
(`mesh_plink.c:882-886`). Sending one can also fail: if the station is
torn down while the interface has no channel context,
`ieee80211_tx_skb_tid()` hits `WARN_ON(!chanctx_conf)`. The fix records
whether the peer was in LISTEN (under `plink_lock`, before
`__mesh_plink_deactivate()` changes the state to BLOCKED) and sends the
close only if it wasn't.

**Is the bug real?** Yes. syzbot reported it in August 2025 on 6.17-rc1
and found a C reproducer in December 2025 on a 6.19 merge-window kernel.
Both traces show the same path, reachable from userspace by taking the
interface down:

`ioctl(SIOCSIFFLAGS)` → `ieee80211_stop` → `ieee80211_do_stop` →
`sta_info_flush` → `cleanup_single_sta` → `mesh_sta_cleanup` →
`mesh_plink_deactivate` → `mesh_plink_frame_tx` → WARN in
`ieee80211_tx_skb_tid`

The commit message also names a second trigger: a failed station insert
(`sta_info_insert_finish()` → `out_cleanup` → `cleanup_single_sta()`).
New mesh stations start in LISTEN (`__mesh_sta_info_alloc()`), so the
fix covers that path too. I could not confirm exactly how a mesh station
outlives its channel context: `ieee80211_leave_mesh()` flushes stations
before releasing the channel, and nl80211 refuses NEW_STATION until the
mesh has started. The reproducer shows that it happens anyway.

**Severity.** Medium. The result is a WARN plus a dropped frame, not a
crash or corruption. It does panic systems booted with `panic_on_warn`,
which is how syzbot and some hardened setups run.

**Fit for this tree:**
- The tree is v7.3.6, and the function being patched is identical to
  mainline before the fix.
- The unconditional close dates from efc401f49adf9 ("mac80211: use
  common cleanup for user/!user_mpm", v4.8), so the bug is present here.
- `git apply --check` of the upstream patch on 7.3.6 succeeds.
- The patch adds 3 lines and changes 1, in one function. It has no
  prerequisites and isn't part of a series. It's from the mac80211
  maintainer and was merged for v7.4-rc1.
- Nothing in mainline (`origin/master`, 2026-11-27) carries a Fixes: tag
  for it.

**Risk.** Very low. The only behaviour change is that no close frame
goes out for a LISTEN peer. That peer has received nothing from this
node and has no link instance for it, and the LISTEN llid hasn't been
allocated yet. Timer deletion, mesh path flush and `synchronize_net()`
are unchanged. With `user_mpm` set nothing is sent either way.

Not verified: the syzbot dashboard's current status; whether 7.3.6
reproduces the WARN in exactly the syzbot way; any stable-list
discussion (the lore search timed out). b4 found only the patch itself,
with no replies. None of these change the decision, since the fixed code
path is identical here.

**YES**

 net/mac80211/mesh_plink.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/mesh_plink.c b/net/mac80211/mesh_plink.c
index 268857467f292..6ce3ae3fb39bd 100644
--- a/net/mac80211/mesh_plink.c
+++ b/net/mac80211/mesh_plink.c
@@ -399,11 +399,13 @@ u64 mesh_plink_deactivate(struct sta_info *sta)
 {
 	struct ieee80211_sub_if_data *sdata = sta->sdata;
 	u64 changed;
+	bool send_close;
 
 	spin_lock_bh(&sta->mesh->plink_lock);
+	send_close = sta->mesh->plink_state != NL80211_PLINK_LISTEN;
 	changed = __mesh_plink_deactivate(sta);
 
-	if (!sdata->u.mesh.user_mpm) {
+	if (!sdata->u.mesh.user_mpm && send_close) {
 		sta->mesh->reason = WLAN_REASON_MESH_PEER_CANCELED;
 		mesh_plink_frame_tx(sdata, sta, WLAN_SP_MESH_PEERING_CLOSE,
 				    sta->sta.addr, sta->mesh->llid,
-- 
2.53.0

