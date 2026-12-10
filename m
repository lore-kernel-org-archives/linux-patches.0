Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912223;
	b=5kUaufvTkubnHMDqmbpsP5JRMqgljYVe/OzXV1oTYkDUCq5f/5afSaRHTENFjOFT/3YD
	 xfdSuUy68Jp75INsJggHuAsYFEO5DluEmfSoH+Lc8k44P6NkFwerlpssKGG23h41/JtdK
	 1SkbB5+y8vY9XkOmlzoTKOiS2P+sdjxrVaI4xfnS73Y1jcEVmzMAc6u0ezD9I0GwATdW4
	 WSU8KhPZf9J7fPAmvnM6TFqQPDoQrM8TQIFsPIge4cc/2xG8MkgTv0ROt44IyhhidfXWT
	 6ROmQPUzleeaKTPXNCED9EUc0wclmBTcoNCYL0VFk5cN7T7S0Mo+7A4R8sQsS/HTJdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912223;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L3JIO14zScSqQILZub4sXQyasJ/O5JaByvE0PWv5iM0=;
	b=dymphlNkMlbcq0Zuq8JvsDG91QRPClUM5vPpWt7JtW+hyEEb2FL7y08iAGSHS9o1QttZ
	 12LIPW17BjBoWtFzG9W+riyOcdv1AzoHggJbUlKnCucTTd6rsKUHC0KD1qvSj1wr4IMH3
	 2sdKF/YmOaxlkLPL1n2uX3SdoCh/g8TYUHuRxrhpAa47BtAkNfek2Y5c3ud6VeykvYhP6
	 ybjplNgSQn8RJJfG1nnulMRYfYfKEA0G6vc/I+f1Xf7p1Zd+k9zMsBAXP00ZW7SNp/Bbx
	 bCL4w8qc1Xf3mOt27d3Eh5GfPi3wiY9/PLggt06pC3enSiU2xrFcheqpI6dQz3BNWwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AuIo7EZ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D95606A31A;
	Thu, 10 Dec 2026 14:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AuIo7EZ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828A91F00936;
	Thu, 10 Dec 2026 14:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912222;
	bh=L3JIO14zScSqQILZub4sXQyasJ/O5JaByvE0PWv5iM0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AuIo7EZ0XYZ8GtwlQNzvJW38UdVs7b/+jrmRLF01Ave6RfyTcaCWIQdNScOFy4HyI
	 84Prl2m6jQrecHbS2PyLaPnEc0tlpdi0lNBBwj+2y+gXAHmUX8fxKEupYKSZcRtxYN
	 yEON7m6KlQ17cxtX0tn4A/ztZ3V9JPzHbGNIDjQ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sihyeon Park <me@7xz.dev>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 239/588] net/ncsi: bound channel walks by a valid Channel Count
Date: Thu, 10 Dec 2026 14:35:11 +0100
Message-ID: <20261210134038.225925192@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Sihyeon Park <me@7xz.dev>

[ Upstream commit c37dc36c4bfbf145289be686bd5fe8950c66d83e ]

ncsi_probe_channel() and ncsi_suspend_channel() (state
ncsi_dev_state_suspend_gls) walk the channels of a package by
incrementing ndp->channel_probe_id until it equals ndp->channel_count.
channel_count is a single device-wide value, copied unchecked from the
Channel Count field of the most recent Get Capabilities response in
ncsi_rsp_handler_gc(). A controller reporting a value outside the valid
range breaks these walks:

- Channel Count 0: in the suspend_gls state channel_probe_id is already
  1 when it is first compared, so the walk never ends. The driver keeps
  sending Get Link Status to channel IDs 0, 1, 2, ..., a single
  link-down AEN never completes the reconfiguration, and NC-SI does not
  recover when the link returns. A down/up/down flap in that window also
  logs "Wrong NCSI state 0x100 in workqueue" and stops channel
  monitoring. Because the value is not reset between packages, the next
  package's probe also stops after Clear Initial State on channel 0,
  so its version, capabilities and link state are never read.

- Channel Count above NCSI_RESERVED_CHANNEL: the walks send commands to
  channel IDs past the 5-bit channel field. NCSI_TO_CHANNEL() does not
  mask the channel, so channel 31 becomes the reserved channel and
  channel 32 on package 0 goes out as package 1, channel 0. If a second
  package answers that Clear Initial State before it has been added by
  the Select Package response, ncsi_rsp_handler_cis() calls
  ncsi_add_channel() with a NULL package and the kernel oopses.

DSP0222 defines Channel Count as the number of channels the controller
supports, so a conforming controller reports a value from 1 to 31; these
are robustness fixes for non-conforming controllers, firmware bugs and
emulators (libslirp's NC-SI responder, used by QEMU user networking on
the Aspeed machines, reports 0).

Clamp the stored value to [1, NCSI_RESERVED_CHANNEL] and warn when the
controller reports something else: a controller that answered on a
channel has at least one, and channel IDs stop at 0x1e. Also terminate
both walks with ">=" instead of "==", so that a later Get Capabilities
response that lowers channel_count in the middle of a walk cannot make
it run past the new bound.

Tested on QEMU 11.1.3 romulus-bmc (aspeed_g5_defconfig; unpatched: net
tree at e203d8a4751d, patched: af6737b90668, no net/ncsi changes in
between) with a minimal initramfs and a loopback NC-SI controller
emulator with one or two packages of one channel each (pN = Channel
Count reported by package N):

  kernel     count       event   result
  unpatched  p0=33, p1=1  boot    oops: ncsi_add_channel(NULL package)
  patched    p0=33, p1=1  boot    warning; p0 and p1 probed normally
  unpatched  p0=0,  p1=1  boot    p1 channel 0 gets CIS only
  patched    p0=0,  p1=1  boot    warning; p1 gets CIS, GVI, GC, GLS
  unpatched  p0=0         A, B    no recovery (GLS to ch 0,1,2,...)
  patched    p0=0         A, B    recovers; same commands as count 1
  patched    p0=1         A, B    unchanged; ch0 GLS 58 per 60 s

(A) link-down AEN, link-up 15 s later; (B) down, up, down 0.5 s apart,
link-up 15 s later; measured 180 s after the final link-up.

(CIS: Clear Initial State, GVI: Get Version ID, GC: Get Capabilities,
GLS: Get Link Status)

An AI coding assistant (Claude Code) was used to analyze the problem,
reproduce it in QEMU and draft this patch; I reviewed the change and
the test results.

Fixes: e85e271dec02 ("net/ncsi: Fix the multi thread manner of NCSI driver")
Signed-off-by: Sihyeon Park <me@7xz.dev>
Link: https://patch.msgid.link/20261123122732.2971-1-me@7xz.dev
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ncsi/ncsi-manage.c |  4 ++--
 net/ncsi/ncsi-rsp.c    | 12 +++++++++++-
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
index 446e4e3b9553a..8f4ef68e22f07 100644
--- a/net/ncsi/ncsi-manage.c
+++ b/net/ncsi/ncsi-manage.c
@@ -520,7 +520,7 @@ static void ncsi_suspend_channel(struct ncsi_dev_priv *ndp)
 			goto error;
 		ndp->channel_probe_id++;
 
-		if (ndp->channel_probe_id == ndp->channel_count) {
+		if (ndp->channel_probe_id >= ndp->channel_count) {
 			ndp->channel_probe_id = 0;
 			nd->state = ncsi_dev_state_suspend_dcnt;
 		}
@@ -1491,7 +1491,7 @@ static void ncsi_probe_channel(struct ncsi_dev_priv *ndp)
 			ndp->channel_probe_id++;
 		}
 
-		if (ndp->channel_probe_id == ndp->channel_count) {
+		if (ndp->channel_probe_id >= ndp->channel_count) {
 			ndp->channel_probe_id = 0;
 			nd->state = ncsi_dev_state_probe_dp;
 		}
diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
index fbd84bc8026a3..1e5a880d6348b 100644
--- a/net/ncsi/ncsi-rsp.c
+++ b/net/ncsi/ncsi-rsp.c
@@ -830,7 +830,17 @@ static int ncsi_rsp_handler_gc(struct ncsi_request *nr)
 	 */
 	nc->vlan_filter.bitmap = U64_MAX;
 	nc->vlan_filter.n_vids = rsp->vlan_cnt;
-	np->ndp->channel_count = rsp->channel_cnt;
+	/* Channel Count bounds the per-channel walks in ncsi-manage.c, and
+	 * the channel ID is only 5 bits wide with 0x1f reserved. A controller
+	 * that answered on this channel has at least one channel, so keep
+	 * the value in [1, NCSI_RESERVED_CHANNEL].
+	 */
+	if (!rsp->channel_cnt || rsp->channel_cnt > NCSI_RESERVED_CHANNEL)
+		netdev_warn(ndp->ndev.dev,
+			    "NCSI: Package %u reports invalid Channel Count %u\n",
+			    np->id, rsp->channel_cnt);
+	ndp->channel_count = clamp_t(unsigned char, rsp->channel_cnt, 1,
+				     NCSI_RESERVED_CHANNEL);
 
 	return 0;
 }
-- 
2.53.0



