Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915726;
	b=VrKiLYEZZwOSiaiT9HwCLyGoMbeeFEJErYOhD2FBmBET5t4z0jyce4ZCCw8ZDua0bNSR
	 cmkLEBzry/8PVgqyqJqEBpcSpfLYmeRzaQ06l/m6T4OLTZpYAQn9Ikx/eRLI3gcc1xrb1
	 hv+LIJ8jWBmplIW/JuJsXW8sONEhSIKe8MoKFoEI5pOFDdRLmkoF8R/+rnK0OltNfIXQ5
	 AhWcElGLui39fe0waTiws7PCnDHcMFoT6OXm8ZuopQJ2yzV4nlB0fFTri1/Q5UjpoWO0Y
	 g7Rt1rd3DTko2RLLm7DQ7/b37sLUZWn8f5a5x9+B7Xogp4VQ7BMI6srQ3AMaQhwiQRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915726;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8p5+mpCSAzVCd8c7X6vP6UpLS54JOEni4O6OxsmTQRE=;
	b=FqPOrr6tdDcjM0KukZ4GKR27fi1lL0RVChsE0T5V6wRz5BgnqW+RYpr2Nqnakn7OJBjU
	 PDx4+6Rb3gD3uoqqK/z/3C9OHvroriHzZxtr1EdXas5lcnkww8Fw89GJMQzFcx3JJJ19b
	 FK7tRfCoqaLE5whyEuIZ9DgGThelk68EN6xraIFVT2ihCu+ENHl+lFiDlCVgKvZqIIn+x
	 NLemc5/x61ZmNepzLzOmvW9tAXN8V25IupmRJ+BBBUVRDTzpVmRPkmPe+2eYgLmJq+qOE
	 GoCBAgtaksd+DfT4nu/KlrHAZOwFRgXIGg4U2gFQHSE7wc5ztcFqGf0HGFy+SgqkK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="XPoi0J/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4C3606A31A;
	Thu, 10 Dec 2026 15:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XPoi0J/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12D9B1F0092B;
	Thu, 10 Dec 2026 15:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915726;
	bh=8p5+mpCSAzVCd8c7X6vP6UpLS54JOEni4O6OxsmTQRE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XPoi0J/dhI8BZzPRjioNL5SjRyr6b85Q+yvxv8LTtWoW41/RX1rbaEIN3Kt8Oefay
	 Foaenw4KLTy8IImMxeCrSilUGudYUffRandU9PcySdOLij12SvimVXvYRwHiBgC860
	 I0FqZP4I7POpPmUj1JMqnrIRxFNhGhrtyOwNUabc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	TencentOS Corvus AI <corvus@tencent.com>,
	Jun Yang <junvyyang@tencent.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 132/502] net/sched: act_csum: reject over-long packets before adding the offset
Date: Thu, 10 Dec 2026 14:34:40 +0100
Message-ID: <20261210134026.702609764@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -134,8 +134,14 @@ static void *tcf_csum_skb_nextlayer(stru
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


