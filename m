Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910586;
	b=N+6oq00uNH+/XjRDTacfbfsrqMn0AIEZTlcdjNGCmwc35I81Pi5OE4t3Yr4X/uJbH3oR
	 sL+n1y+oAWcB2FB3vAmda2BUoWKIxy3WD3bciIhW0zm73nFeDy53m5h2RMy3CBnvvXJCr
	 xatJhRD0nF1SXtnwieFnP82HDz9mT17AqnBveMw7x2Lf0vEo0KSRhcC/iTwkOtpMlVJ+4
	 GFZMdoLhQF6mDBDFmrOi3bbGHsYY0+Sa+t5wSRBs++WE83vaYA11RJFNZCTyuUm3uMln6
	 DTA6iFGP9vxEbu7eyOLwideIBklsUyf4v8by6OJbnY01eE0+CXzTUujEI7zATDZU+OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YVNJGl0Eo4OibecDEz0SY7zcNIpqqy5avVKTCBIZfiU=;
	b=xo5zEArWekHNwShB6hiPiClynTp5IWdnUJ2cVBCVC7hhxHZrAvlx/r9CVkMNSY1CmVRw
	 PmZp8JY7rZg8l5IXuPmNcg3A9ooijtwhlVcd/F03IV+VCdij72H9pBQLeaG3MVZBxVlJi
	 jI6VC67Xff8/WCX/uuzqeIso0vbjWh9CvYuirnDgdgxSBl3Wj/9MwhKYFk4MSSLz8XzXN
	 voCXi6gjNk8cI078jNGhyaCcHIC5uv7onjWec7MXhudd3vA2aQxqK+JqJ51R6kwIcemMT
	 1Qye5MvA+6XpmIs88OdeTtGMJryX91PLZitlY6d0gQ4pvnqwXwFKtEvtmNEiylxPgdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rsQ2Hby1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801F6606A31D;
	Thu, 10 Dec 2026 13:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rsQ2Hby1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DF111F00936;
	Thu, 10 Dec 2026 13:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910586;
	bh=YVNJGl0Eo4OibecDEz0SY7zcNIpqqy5avVKTCBIZfiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rsQ2Hby1ZmIle89Kzs9ogD5yXsdnZMw8eJqy9nQyvSArq2r6j7i9D2oDU2B/sCavS
	 lpgMBKWRkriUFaxWgJLRQfFyOEjJM/zS5HCChk34C+2oiqRVA9tCNy/dfFwfc7WdmQ
	 qcU14xAgvAXSaSG3phF93BEPj5U1lGaj72YwTtUs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+622de7e1f18a30fc404a@syzkaller.appspotmail.com,
	Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 166/509] xfrm: iptfs: force a dst reference before queueing an skb
Date: Thu, 10 Dec 2026 14:35:13 +0100
Message-ID: <20261210134027.760237878@linuxfoundation.org>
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

From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>

[ Upstream commit b88c75488ecc768acadb14e980bbfa087b1dbf38 ]

iptfs_output_collect() is the dst->output hook and runs under the
caller's RCU read lock. It queues the skb and sends it later from the
iptfs hrtimer. The skb may still carry a noref dst, e.g. one set by
__ip_queue_xmit() via skb_dst_set_noref(). Once the RCU section ends,
nothing keeps that dst alive.

When the timer fires, xfrm_output_one() calls skb_dst_force() outside
any RCU section:

  WARNING: include/net/dst.h:326 at xfrm_output_resume+0x41d9/0x64e0
  Call Trace:
   xfrm_output_one net/xfrm/xfrm_output.c:549 [inline]
   xfrm_output_resume+0x41d9/0x64e0 net/xfrm/xfrm_output.c:597
   iptfs_output_queued net/xfrm/xfrm_iptfs.c:2325 [inline]
   iptfs_delay_timer+0x3803/0x4310 net/xfrm/xfrm_iptfs.c:2362
   __run_hrtimer kernel/time/hrtimer.c [inline]
   __hrtimer_run_queues+0x3bc/0xa10 kernel/time/hrtimer.c
   hrtimer_run_softirq+0x1e3/0x2e0 kernel/time/hrtimer.c:2153
   handle_softirqs+0x265/0x8d0 kernel/softirq.c:669

The warning also means the queued skb may point to a dst that has
already been freed.

Take a reference with skb_dst_force() while still under RCU, as other
deferred xmit paths do, and drop the skb if its dst is already gone.

Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress) handling")
Reported-by: syzbot+622de7e1f18a30fc404a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=622de7e1f18a30fc404a
Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_iptfs.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 71bdc8d61015d..907f5fd53ed64 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1915,6 +1915,13 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 			continue;
 		}
 
+		/* The queued skb outlives our RCU section, so pin its dst. */
+		if (!skb_dst_force(skb)) {
+			XFRM_INC_STATS(net, LINUX_MIB_XFRMOUTERROR);
+			kfree_skb(skb);
+			continue;
+		}
+
 		/* Enqueue to send in tunnel */
 		ok = iptfs_enqueue(xtfs, skb);
 		if (!ok)
-- 
2.53.0



