Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917156;
	b=Bk6+rgtxiWLrGn5K1NApzARw7AVSFOFmJTAhiF8uYFdghy4PVYGDdlHHyuulYqfWW+EL
	 hXYZ4dy8ChhWhKe9KOhKXtNKenHkvMjdnJ7xbQ5IWcBJYzcel43z37dc6EDChxh2eaNNt
	 NyOx0+Mdzi3DJrSBJMVG/1QAk27/PSalRnAL263M4NvBrorP8Yi/onH1Vq1b1pS5BK54S
	 6DenuaK0T7FF9OgwHlJCBYkPwVPRF17mC6nfp9lcqqzPpAJFu5EOWi+u1Ae/8bkSuMZU1
	 bYjCRAdESUhx4E8XVRSSNcrcHMAU1qwX0Hiby/IXFagRPmzzl5E2SG7QsGa/aqw18RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917156;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OXLZD8/lj1Qc8XmVhr8cMNENfLhgINhC9FDR2uEblMo=;
	b=M83GeEdUGpxw+flTteqoHufSX6Tq86VEE+7WPMnAvBRfBN301CmVSjGsnme9tt71VYIa
	 BGTpT9Lcrok8j4pH7QjaYpMLuHf0jJFjazr2kmgnKoqnIaiVbsww8GgcjhOVw1n1WH00h
	 +4eOEbonfQoSL71LqxfRgxa2dg8AiFrSNdfnj4O7WHLQHHJ1FocWvy5zbmhjewtCOyT/B
	 61DxkPBtKnvDZw7KwQJEWQmqfQq+lkmgJnLSZXSqtYFIwd9xpu1Z+QvTyZZ/QmFEbIoPP
	 J9tCA8Yt9V693MJkkUiMbNR+KSvgnlj7+SzF69FJo6SPSvSWfVXM2WXU8Rw/M7Xfjgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U30xdsw3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B51606A31A;
	Thu, 10 Dec 2026 15:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U30xdsw3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03C451F00A13;
	Thu, 10 Dec 2026 15:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917156;
	bh=OXLZD8/lj1Qc8XmVhr8cMNENfLhgINhC9FDR2uEblMo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U30xdsw3/rQGnEyAAuDPgPVtCdi1KMwonY1mURBozIiveiMhws+FouihLxOa1rVVO
	 mxGOLaeCZut5+O/2YQNTX/pj4XjcSqhdleIfiQuXEzATm3A+3MNIXCz4PB6Rzt5pyT
	 kZPEIHADv6gOy165jZG3njxPGrrmEFuGWm+tBIO8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	TencentOS Corvus AI <corvus@tencent.com>,
	Jun Yang <junvyyang@tencent.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 103/443] net/sched: act_csum: reject over-long packets before adding the offset
Date: Thu, 10 Dec 2026 14:35:06 +0100
Message-ID: <20261210134022.756212618@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jun Yang <junvyyang@tencent.com>

commit f544de87c3ee77f84e857c269ed6ee99226fe66e upstream.

tcf_csum_skb_nextlayer() validates the claimed packet length @ipl by
calling pskb_may_pull(skb, ipl + ntkoff), where @ntkoff is the offset of
the network header from skb->data and @ipl is taken from the packet
itself.

For IPv6 the action honours the jumbo payload option, so @ipl is derived
from an attacker controlled 32-bit value and can be made to wrap when
@ntkoff is added:

  ipl = 0xFFFFFFF2, ntkoff = 14  ->  ipl + ntkoff = 0

pskb_may_pull(skb, 0) then succeeds and the ipl < hl check is also
defeated, so tcf_csum_ipv6_udp() hands the packet's own (u16) UDPLITE
length to csum_partial(), which reads up to 65535 bytes from an skb that
is only a few dozen bytes long.  The ICMPv6, TCP and SCTP branches pass
ipl - ihl, which is negative as an int, so they do not read.

Reject any @ipl that does not fit in the skb before adding @ntkoff.

BUG: KASAN: slab-use-after-free in do_csum (lib/checksum.c:64)
Read of size 4 at addr ffff88803506ed88 by task act_csum/9648

Call Trace:
 do_csum (lib/checksum.c:64)
 csum_partial (lib/checksum.c:119)
 tcf_csum_ipv6_udp (net/sched/act_csum.c:346)
 tcf_csum_act (net/sched/act_csum.c:601)
 tcf_action_exec (net/sched/act_api.c:1149)
 mall_classify (net/sched/cls_matchall.c:42)
 tcf_classify (net/sched/cls_api.c:1875)
 tc_run (net/core/dev.c:4635)
 __dev_queue_xmit (net/core/dev.c:5034)

Fixes: eb4d40654505 ("net/sched: add ACT_CSUM action to update packets checksums")
Cc: stable@kernel.org
Reported-by: TencentOS Corvus AI <corvus@tencent.com>
Signed-off-by: Jun Yang <junvyyang@tencent.com>
Link: https://patch.msgid.link/20261125071432.53293-1-juny24602@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/sched/act_csum.c |   10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

--- a/net/sched/act_csum.c
+++ b/net/sched/act_csum.c
@@ -133,8 +133,14 @@ static void *tcf_csum_skb_nextlayer(stru
 				    unsigned int ihl, unsigned int ipl,
 				    unsigned int jhl)
 {
-	int ntkoff = skb_network_offset(skb);
-	int hl = ihl + jhl;
+	unsigned int ntkoff = skb_network_offset(skb);
+	unsigned int hl = ihl + jhl;
+
+	/* @ipl comes from the packet and may exceed the skb; reject it before
+	 * adding @ntkoff, which would otherwise wrap.
+	 */
+	if (ntkoff > skb->len || ipl > skb->len - ntkoff)
+		return NULL;
 
 	if (!pskb_may_pull(skb, ipl + ntkoff) || (ipl < hl) ||
 	    skb_try_make_writable(skb, hl + ntkoff))


