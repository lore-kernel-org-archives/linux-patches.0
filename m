Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910366;
	b=2LwLp8w0MQytIQFwJN72l9FDjxOAyMJfrZFll45ErIOL3eO6THhU7Yx6a4EkEG3UNVSc
	 ZZdRzAVmr3QW91hIFTMb+UD767AeJ3Qh0hPJt1JN1uZKhYxCiXB4e8r+xbd43ibId2HKF
	 //kdC/lc66XJKB2rXu6clTPaaOzIZ3SUkBubHn8q6QD3ti6vtkPzF4XUJvnzovF+h44ra
	 q3xQF5pIYgBohNBZBUkGyQZR/ocdfAypD0JWB1CIW74DcCKOPubTOpIx4wTeZDfVCOeXm
	 xhBJA69CkenNylBvuLbRillRuE4fdU0EWwtYg2tb3KJIOxrxGr05n0LsPhtyGAtw7Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jk3Yudwj6bfaB/t0rSUIb7k9PBsCE/noyLluIxMAlMQ=;
	b=w67r1xbZbJxZbgoVfQ+iUtvXG95456SSIR+fEYvGd5XZTD973tnVc67zQc2Y4u81vqlX
	 zw2xmEfRbOiymNM9AJMvdXcurRH48vXXHDZ+7txjD8H33pfdVsXWoTkY4thjr0YRFaTWT
	 PetVE53eR81afp+fr0JIYVxwlsHCmW2uJJlZ6mnWHC7/YzGfVlSz2W3jZ7vTOGlKcBF5l
	 zzaG+qEu+XVs0KBnTUtbc36JsQWgDpVF6q/38WDeHC9SFFM86J0QXd8L5SHNupb7y6Sms
	 xNCvgFLuSPJTeGtov17tIT9HQkBEm5ozjiFHQHyZNNT52aTmsxqPXB7Frup+s5sL3eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Z1W/R4yo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86517606A327;
	Thu, 10 Dec 2026 13:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z1W/R4yo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8D4B1F00936;
	Thu, 10 Dec 2026 13:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910366;
	bh=jk3Yudwj6bfaB/t0rSUIb7k9PBsCE/noyLluIxMAlMQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z1W/R4yo+LqLurO4t1XRbT+OaLK3LKNc7gPw5UFcvHoPcfApxZix+0H/oUch61Nxu
	 E7Uf7bzMc9VEan+IdZGOIh628AfuTTVNBoLJNb2TSqtuZZur54n6tHrIkoGOm9ii/4
	 9GlVnKTWTFQaGTUZpNPh38CcRUAWfrZAh0A/3GvA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	TencentOS Corvus AI <corvus@tencent.com>,
	Jun Yang <junvyyang@tencent.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 088/509] net/sched: act_csum: reject over-long packets before adding the offset
Date: Thu, 10 Dec 2026 14:33:55 +0100
Message-ID: <20261210134025.700277285@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -135,8 +135,14 @@ static void *tcf_csum_skb_nextlayer(stru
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


