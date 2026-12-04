Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386918;
	b=uvG6kQYmCd0miIXzppdDRMblkqq7hjfuzoxn4pN3BIuYOrcHIZn72ETUA4euLFnLnjm3
	 tfU5AaEZG2q1bi9odRRI/OqRe062bZOBpH0Rx393Zet8M9BbGahEXDWsdXwilv35JnUBz
	 291F8yTf5cO6Z+h+NlA7O1QE7eQqv+pJjQ6w+noofFtYwTDCQmKLbxw1Z2YtfgzdGJ3f/
	 y7LpocGu/Ozw7EGXwN9dazP7LfGUOupfpyarFRdJK48tnmyPwI2IghP0tBtw/JyM9souU
	 3xJ1Z6Wiy214nS/t8J5Qny4rFczDQuzuQETQsf5N+Mws3W12tbcXURm2cbulwjEdCdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ClBjKwjC3y8I8rsFfFoZqWBeGAk6ERljZIVE0SLrnlw=;
	b=JsvahmewyOHLJkTHQ7T9l2HaBphRB6JBOudFfFSpauTcnf+TiFnIYmmGhOEhfU0DLvLO
	 An8+TZJjlJU1INrwcjb/0NO11t52I0vfZ6Pjf/O5lTdpZEHtu7boa5AY7AhCE3+vIiZhH
	 2fI6Mj3TUqIZmNnTfB6so/7sBgRG+XvwJ/0NK54w/cYKotmqAZRAVaYZ2A/7uEFu9Zb/3
	 e6UKaOPXs/jEnwXxysj+Gd/8XiyBZsOZhiOKZeCunPWI5948EqOI6Ian++W8++1CNfJIV
	 9aNuUt8M4K2R96wWRZKXcgkTr7a3kPUASvwU8xTCrOxioi2VoBW3Iqm6MeG5QhaLcLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oCpnWqJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09CC606A322;
	Fri,  4 Dec 2026 12:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oCpnWqJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5FDC1F00897;
	Fri,  4 Dec 2026 12:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386918;
	bh=ClBjKwjC3y8I8rsFfFoZqWBeGAk6ERljZIVE0SLrnlw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oCpnWqJ5imcGBix/9mO+iVuQ1TljLRhgv61EBVdnnInzPNHNdvCS7DsutkrH540zv
	 egarVY18tlJ5DFBwvpqVmxC05vOU8u3wDPFheczCZGH+CYrIO3kzCDfvMrp1vhmR5P
	 JixoFrKhgIKT3dt7zVDnLSJfBK1xJ/Vr/TpAhf7k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+d29af9ef5c96a3f5e96c@syzkaller.appspotmail.com,
	Shuai Liu <847807867@qq.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 1157/1167] xfrm: interface: drop non-IP packets before pskb_inet_may_pull()
Date: Fri,  4 Dec 2026 19:09:44 +0900
Message-ID: <20261204100732.325868271@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
@@ -533,6 +533,14 @@ static netdev_tx_t xfrmi_xmit(struct sk_
 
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
 


