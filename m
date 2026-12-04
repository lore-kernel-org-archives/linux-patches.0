Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379479;
	b=Ci4NX7id5Ime8isJTEUBMMaYSa6gVpQdiR5b+ZdI5APILkVDwcRgIp9T3wo3cvaXoB3b
	 ooJs/x0IoyGHElF6N1Mn9UMYGIo4Vfcm7+4fNJMEMLhu14KeC7Ru1dyfYKZeqCIYLKihR
	 yKSW4F2SVTJAZeLDzXqDaKMKkL1mIEwMCDgNcRWP2cEVWlDntYQW9ZVdwilSn6Gk/mY1a
	 narx5S0tRlGU007xEDeXoJ1t1i10iETDj7yIcPb6rCZtMTs87UzAwcgvELSkvalZLUNIn
	 sgOKH6ktMfKCbZ4LORTJ/7IHIJpV+2s5kwzsqJUdLfRYW3Qi49YHsL6WWymIC26p6sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SK2awJm+evdSA6Dw/GaJ28MsKR2BTgBDFq9bR0eLhT4=;
	b=qvrMivjY7EwGJ5XieJoA/J6HO4xXJEVRcUJ0pW4KF09DfgEydg45XU73FPkq7jQ1wP9V
	 eGgT0qU66s3B3SQnos+PVJvngQDOPrk/mAARblDkiCOgsn9OLXzpzaE1JcNxq4u/bEzL/
	 Ars6q7IjbZ9KTXymO3o/ahXH17ILzw1SyujBOIWCmvS0gSmWA00O2EGx1Hjh5llsBBixf
	 xY9mF5BVJZM+svauSRZn4LUWwkX7Y6mt5RU5S1O6x8x2MlQvmdbu+TnBLx0i1k+aIN7C2
	 Y3FU1QlvinuzzT1I7ZMN1OSR2wn1COOm1EHBwIrzopO9YwAnk5TOohZfT49LoVMOzFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=THZVIqDm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA654606A322;
	Fri,  4 Dec 2026 10:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=THZVIqDm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0DE1F000C2;
	Fri,  4 Dec 2026 10:17:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379479;
	bh=SK2awJm+evdSA6Dw/GaJ28MsKR2BTgBDFq9bR0eLhT4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=THZVIqDmTEAulRwIWJi99GKfqwt0lVjTUEEKEaFWIRXqgcpFdCGTTVTfrgZ7TSOS+
	 8BxjDo4sg1jP6bRsk7gRH4vvG7+adE7TbxtnGcIyn0LJYJXOw0IHjU+xKn0hOhCWGE
	 P1bywpHeZK4/R4r+cn4cLcu08Eh1JwFhZgDHsS4o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Rongzheng Wang <testwrzwrz@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 027/555] xsk: defer software checksum until the skb is complete
Date: Fri,  4 Dec 2026 19:01:10 +0900
Message-ID: <20261204100605.875318999@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Rongzheng Wang <testwrzwrz@gmail.com>

[ Upstream commit f2eddafbfcc004098425fee7c5664adbe29152d7 ]

When XDP_UMEM_TX_SW_CSUM is used with multi-buffer TX, xsk_skb_metadata()
calls skb_checksum_help() while only the first descriptor has been added to
the skb. The checksum therefore covers just the first fragment, and
skb_checksum_help() sets ip_summed to CHECKSUM_NONE, so the remaining
fragments are never included in the checksum.

Move the software checksum calculation to the point where the last
descriptor has been added to the skb.

On a checksum failure the packet is now dropped instead of being returned
to the application for a retry. This path is not reachable with the
existing metadata validation, but the behavior change is intentional.

Fixes: 11614723af26 ("xsk: Add option to calculate TX checksum in SW")
Cc: stable@vger.kernel.org
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Acked-by: Stanislav Fomichev <sdf@fomichev.me>
Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>
Signed-off-by: Rongzheng Wang <testwrzwrz@gmail.com>
Link: https://patch.msgid.link/20261104034809.24545-2-testwrzwrz@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Open-coded the final-descriptor software checksum call in the xmit loop and removed the early one inline, since there is no metadata helper split, and drop uses cancel-reservation semantics. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 1bc966669ec96..028791b80fbbc 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -952,12 +952,6 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 				skb->csum_start = hr + csum_start;
 				skb->csum_offset = csum_offset;
 				skb->ip_summed = CHECKSUM_PARTIAL;
-
-				if (unlikely(xs->pool->tx_sw_csum)) {
-					err = skb_checksum_help(skb);
-					if (err)
-						goto free_err;
-				}
 			}
 		}
 	}
@@ -1052,6 +1046,15 @@ static int __xsk_generic_xmit(struct sock *sk)
 			continue;
 		}
 
+		if (unlikely(xs->pool->tx_sw_csum &&
+			     skb->ip_summed == CHECKSUM_PARTIAL)) {
+			err = skb_checksum_help(skb);
+			if (unlikely(err)) {
+				xsk_drop_skb(skb);
+				goto out;
+			}
+		}
+
 		err = __dev_direct_xmit(skb, xs->queue_id);
 		if  (err == NETDEV_TX_BUSY) {
 			/* Tell user-space to retry the send */
-- 
2.53.0



