Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387051;
	b=z2IxFvjUxz84YVCZMvgWFRDQrYwZttLvkiYxuWMj25GQCRck2dRyuFRjrbdXonFlSYhC
	 1AwnmgcVcjuCZ517k7ry6HhqDgSr+xOJgVTJr7UB5rfd1pc4z+q2HVVke3DDjFuHXNhwy
	 lY3MouesgYs3EKK+O1TMVI7n8I6PV6mcnxV46cVePw1oJnzc+N71ug3s9evbxW8WBlhLS
	 /JjASp8BvVe6xLN5ClHDoMvp4/TDCYIj13yZU0LvFI9HACbulSx4J9CznEiGJ4AlD4u5x
	 5LXEeFLD26tPrvFaW844V0ZGGBENsV6G1t6jN37L/Zl5CFzktd3aqBr4ZwIK+vOj5NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tI2XzorPHeHu3y4a7TLjCc81NC3ldWZ4S/5I+eDy2kQ=;
	b=yNEryu3bqhAXPYCB9jEhe5GIGrFVBwKJ8K7Zs6vFqXf/1Rksn35+BfrahySvZLEF6y4r
	 p1bss+NwaqlHHg6mcPecPEXDikKT04C4hhonTkkAdE8YxF/5hCB03KYfNSYXUlubSivUl
	 UuH00ky01AE6ZkZNJfVB1zbIpKzvqjWuEN9ug3Fr9M7S3sbGHD77P6Oq2XaFNAMxObiJC
	 xCxoOr/M+qkCLphi3ChajmSX38ty1guGAiMTUb6upCdg4Q6Wd8N7kD+fwJloJVna688Jy
	 biFtCwC6uPDG+QJrox0WPaKfOx2F9Fhj0o+9KB4dhoPMgvwhB6QdR4AJK9vizZ1Xy+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OwF6SbU1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFDF606A32C;
	Fri,  4 Dec 2026 12:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OwF6SbU1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34C1B1F000CE;
	Fri,  4 Dec 2026 12:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387051;
	bh=tI2XzorPHeHu3y4a7TLjCc81NC3ldWZ4S/5I+eDy2kQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OwF6SbU16t9b/cx4TTMVZaNfh2d5zPirbAbogVF3O1FzKqu9Ar1I+aVaYFbMvD4st
	 JSOK5gc3mVbnacc03BwgqlBEjU2qfzHw2QyjDDFRRQg87PoVIArrX5hS3NionkN2AG
	 oEQCrXT1/Aqh9w8Y3HBHgthHoawypThVybzd2aHk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jason Zhang <jdz@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0114/1059] ipv4: Call rt_add_uncached_list() if !do_cache in ip_route_input_slow().
Date: Fri,  4 Dec 2026 18:54:05 +0900
Message-ID: <20261204100647.170332283@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit 4019af3afd72864ec6abbfde2d76e416a64456c2 ]

Since the cited commit, ip_route_input_slow() could call
rt_dst_alloc() with vrf in the local_input: path.

If res->fi != NULL and one of the following is true,

  - a non-zero itag from fib_validate_source_reason()
    (realms/classid)
  - RTN_BROADCAST with BC_FORWARDING enabled

do_cache is set to false.

Then, the route is not added to rt_uncached_list, so the
route cannot be removed from rt_flush_dev().

If the route is cached in sk->sk_rx_dst, removing the
vrf device gets stuck. [0]

Let's call rt_add_uncached_list() if !do_cache in
ip_route_input_slow().

[0]:
unregister_netdevice: waiting for vrf0 to become free. Usage count = 2
ref_tracker: netdev@000000008b304ac4 has 1/1 users at
     dst_alloc+0x14b/0x490
     ip_route_input_rcu+0x1540/0x2530
     ip_route_input_noref+0x5a/0x90
     ip_rcv_finish_core+0x4b0/0x1140
     ip_rcv_finish+0xe6/0x190
     ip_rcv+0x6c/0x130
     __netif_receive_skb+0x121/0x300
     process_backlog+0x2df/0x5e0
     __napi_poll+0x8c/0x380
     net_rx_action+0x43c/0xab0
     handle_softirqs+0x19f/0x520
     do_softirq+0x46/0x60
     __local_bh_enable_ip+0x79/0x80
     __dev_queue_xmit+0x1b0e/0x24c0
     ip_finish_output2+0x8b2/0xcd0
     ip_output+0xf2/0x1e0

Fixes: f5a0aab84b74 ("net: ipv4: dst for local input routes should use l3mdev if relevant")
Reported-by: Jason Zhang <jdz@google.com>
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261101064418.2055158-4-kuniyu@google.com
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/route.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/route.c b/net/ipv4/route.c
index dd3ab1b5fdfe4..fa2d3f4490a6d 100644
--- a/net/ipv4/route.c
+++ b/net/ipv4/route.c
@@ -2460,6 +2460,8 @@ out:	return err;
 
 		if (unlikely(!rt_cache_route(nhc, rth)))
 			rt_add_uncached_list(rth);
+	} else {
+		rt_add_uncached_list(rth);
 	}
 	skb_dst_set(skb, &rth->dst);
 	err = 0;
-- 
2.53.0



