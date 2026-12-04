Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382885;
	b=DL/0SQP3PSADnvzHyB736FxMB8H16AD+lVJJbfSxmb1cuX/QwDDH5NPlDlIyR4PZnxIC
	 YOxtMfERLrlM6hg+2nOjA0n2CgonN5qMefj+jjda/U1xiq4udxw6pXy8vYKSbWADs+Ndd
	 Yz9Fxv5xmTAfma1luveRYDlZSnqSzVnk8+bcKOCJakDwOTo+kZT1WykLa3tga/hD2LHF8
	 xjcrhLRpb/oqLV7JSt9mXLOaX4h0ygvoqI61Bd50ysVFTTj7QmRukNfAGVt/tQEpgQtp4
	 i8VNOjE/5NFaA7Go5Isg+LewDku0+L2sdv5S70AOc9yWfphLP72C4+Nu/keRKtT9EYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382885;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W4jYfhHEqntcx4niNJBrE8fKzX1qniO/PNLWifUSgLc=;
	b=X1bPQDH9JfNWb06cxkgJpDfVw+uhEbbgl6bl9kdFVSVrJx9p4GJvFh4DUUvxcaNynWbr
	 XhyaoWFPS5fv787mUpOug6XMJQJ3EOUxrWhNotLPVcvi5UnQXn+s3EKtE3EZFEYCGHjlv
	 gXc4MU+hNQZbjOV+tRTN1k86jfPo8w8CQOU5WQ/kzstsgLbScNYMp67CGjpeHRmpzf4KG
	 ml7MxfcJvX44lKWafNNG7UbpagIcxJo5TfEboVsa4//c1LFOHXu1WWEVc0BqeVF4AEBjX
	 pgOhW2M/jv3xLXIF3BxaDtnLOGRTJ+uciWjsPMqLCbTLYG36yDyNOkUO7b113ixOFIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WhMiwzsj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8796E606A334;
	Fri,  4 Dec 2026 11:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WhMiwzsj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B71101F00A0A;
	Fri,  4 Dec 2026 11:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382885;
	bh=W4jYfhHEqntcx4niNJBrE8fKzX1qniO/PNLWifUSgLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WhMiwzsjDb+kHGpDEccgfD5uxI/Ff4Zy+WDNTkO+5C2Dtl0bSDDBLVk7j2JvNe4UT
	 B/gyS5ib5PMfqG16lXKGI7n+h7xhaC5HFlGy0l9rRHyE77J2xVpqxB5EE5xsxOx224
	 fQaz7hpVxj/8ewSfbDg6zZF1sJ+UYTYUnohR5xqM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+d29af9ef5c96a3f5e96c@syzkaller.appspotmail.com,
	Shuai Liu <847807867@qq.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 637/703] xfrm: interface: drop non-IP packets before pskb_inet_may_pull()
Date: Fri,  4 Dec 2026 19:08:56 +0900
Message-ID: <20261204100644.730864415@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Shuai Liu <847807867@qq.com>

commit e509726660dd06ce107437aecf7c106c9d3fc1e7 upstream.

AF_XDP sockets bound to an xfrm interface submit skbs with
skb->protocol unset (0) and skb->network_header still 0 from the
__alloc_skb() zero-initialization; skb_reserve() only moves data
NET_SKB_PAD bytes into the headroom.

Since commit 86de3a1118a16 ("xfrm: interface: validate the IP header
on xmit"), xfrmi_xmit() calls pskb_inet_may_pull() unconditionally.
For such a skb, pskb_inet_may_pull_reason() selects nhlen = 0 for the
unknown protocol and pskb_may_pull_reason() receives
len = skb_network_offset(skb) = network_header - data = -64, which as
unsigned int exceeds INT_MAX and trips the
DEBUG_NET_WARN_ON_ONCE(len > INT_MAX) in pskb_may_pull_reason():

  WARNING: ./include/linux/skbuff.h:2856 at pskb_may_pull_reason [inline]
  WARNING: ./include/linux/skbuff.h:3286 at pskb_network_may_pull_reason [inline]
  WARNING: ./include/net/ip_tunnels.h:483 at pskb_inet_may_pull_reason [inline]
  WARNING: ./include/net/ip_tunnels.h:488 at pskb_inet_may_pull [inline]
  WARNING: ./include/net/ip_tunnels.h:488 at xfrmi_xmit+0x1844/0x1eb0
    net/xfrm/xfrm_interface_core.c:534
  RIP: 0010:pskb_may_pull_reason include/linux/skbuff.h:2856 [inline]
  Call Trace:
   __dev_direct_xmit+0x4b6/0x730 net/core/dev.c:5164
   __xsk_generic_xmit net/xdp/xsk.c:1288 [inline]
   xsk_generic_xmit+0x27d8/0x47a0 net/xdp/xsk.c:1344
   xsk_poll+0x326/0x670 net/xdp/xsk.c:1472

The packet is dropped by the pull returning PKT_TOO_SMALL and hitting
the default case afterwards anyway, so the only visible effect is the
warning; reject unknown protocols before the pull to restore the
pre-86de3a1118a16 behavior of dropping them silently via the switch
default.

Reported-by: syzbot+d29af9ef5c96a3f5e96c@syzkaller.appspotmail.com
Closes: https://syzbot.org/bug?extid=d29af9ef5c96a3f5e96c
Fixes: 86de3a1118a16 ("xfrm: interface: validate the IP header on xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Shuai Liu <847807867@qq.com>
Acked-by: Steffen Klassert <steffen.klassert@secunet.com>
Link: https://patch.msgid.link/tencent_46F20906773869221623F9FA26275C133107@qq.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/xfrm/xfrm_interface_core.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -531,6 +531,14 @@ static netdev_tx_t xfrmi_xmit(struct sk_
 
 	memset(&fl, 0, sizeof(fl));
 
+	switch (skb->protocol) {
+	case htons(ETH_P_IPV6):
+	case htons(ETH_P_IP):
+		break;
+	default:
+		goto tx_err;
+	}
+
 	if (!pskb_inet_may_pull(skb))
 		goto tx_err;
 


