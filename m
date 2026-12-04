Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386835;
	b=xCozmPqpLnu8NTes3JtQqpBW0vpQ4VNTbtqF6WM7zIzPIzPJ/XI8FMiDPPmjYGIcHmoQ
	 3c8koFJXSMyMgTq/VloLWxdgtp59DAl7Tses+bAT9gSUXRyTzoFT65BRrTJJY78uwIWlc
	 3wb/UP/b4XQOeUDjHEQYmnsAcO96l8E0MOW0N+ZwcY4R6QNuQFYCnq7/XQm0ushrXGkx8
	 oqOAb1CiZ8IzXcs7KRQChXbdLEvewEzVshJG2l7rA9ZZGl0wVr+Ng5Ho0YnX5l+Y1537C
	 77ybyw8GSZv3JVcsmNnfSsOIKvQ/xCOHXQzpZSKj9HjYrpeTxjmGS/1OV154bhkkslg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ukiYT9UV+n2iFhPEccF+ksJHwTs1STibs5x7dbgoitM=;
	b=Pm3bpoJEeSBWeQzyJDSUPeW/DLkonbj1HAaIGs3kxGgCjsIftHQcU3O4a9/a0vv1gf5r
	 4JecBO7++byefECwo2DWFmLkqMftZcrQCEwKi87iOez50S3kfdH1DV6W85CcA+n4xVaVh
	 HAUueTDHJ2YsMeyu4pm2MPrmnriQlxUeuNzVNmxcZ9i4PX62QWgxfyAtScW+IgRmyYAZ+
	 czZ28gusGIzRK7Ex9LhJ0xcYWehkkzlQ8yuvhW/zTRRLYotZIF0SzlX4QeVBtynjIjZB6
	 l/ohBEmadZ7nOfqMvCI21IsNHxI0qUscVhKRql7TsoG20nHwMPcoAu0sHKC2bXkEX3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fee9yChm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F92606A33B;
	Fri,  4 Dec 2026 12:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fee9yChm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4AFC1F00939;
	Fri,  4 Dec 2026 12:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386835;
	bh=ukiYT9UV+n2iFhPEccF+ksJHwTs1STibs5x7dbgoitM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fee9yChmxji+i9YNDtRgARYlcWevMrkr+0hH6mAWQo2yUf6csUPuR5hq3nx2sEmuM
	 1sbkC116hYQsJLfYEchRDLUK6fgt06D1XnGRK/xG5Qkd/XiQX/pwi5hjHayQyq4T42
	 oVFeB8u3ZByZ7hYPGJjAATETz+cMirrkvrIGwHYk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Breno Leitao <leitao@debian.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 1134/1167] netpoll: fix a use-after-free on shutdown path
Date: Fri,  4 Dec 2026 19:09:21 +0900
Message-ID: <20261204100731.725405281@linuxfoundation.org>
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

From: Breno Leitao <leitao@debian.org>

commit 45f1458a85017a023f138b22ac5c76abd477db42 upstream.

There is a use-after-free error on netpoll, which is clearly detected by
KASAN.

      BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x80
      Read of size 1 at addr ... by task kworker/9:1
      Workqueue: events queue_process
      Call Trace:
       skb_dequeue+0x1e/0xb0
       queue_process+0x2c/0x600
       process_scheduled_works+0x4b6/0x850
       worker_thread+0x414/0x5a0
      Allocated by task 242:
       __netpoll_setup+0x201/0x4a0
       netpoll_setup+0x249/0x550
       enabled_store+0x32f/0x380
      Freed by task 0:
       kfree+0x1b7/0x540
       rcu_core+0x3f8/0x7a0

The problem happens when there is a pending TX worker running in
parallel with the cleanup path.

This is what happens on netpoll shutdown path:

1) __netpoll_cleanup() is called
2) set dev->npinfo to NULL
3) call_rcu() with rcu_cleanup_netpoll_info()
  3.1) rcu_cleanup_netpoll_info() tries to cancel all workers with
       cancel_delayed_work(), but doesn't wait for the worker to finish
4) and kfree(npinfo);

Because 3.1) doesn't really cancel the work, as the comment says "we
can't call cancel_delayed_work_sync here, as we are in softirq", the TX
worker can run after 4).

Tl;DR: queue_process() is not an RCU reader, it reaches npinfo through
the work item via container_of().

Use disable_delayed_work_sync() to ensure the worker is completely
stopped and prevent any future re-arming attempts. Once npinfo is set
to NULL, senders will bail out and not queue new work. The disable flag
ensures any in-flight re-arming attempts also fail silently.

In the future, we can do the cleanup inline here without needing the
npinfo->rcu rcu_head, but that is net-next material.

Cc: stable@vger.kernel.org
Fixes: 38e6bc185d95 ("netpoll: make __netpoll_cleanup non-block")
Reviewed-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
Signed-off-by: Breno Leitao <leitao@debian.org>
Link: https://patch.msgid.link/20260625-netpoll_rcu_fix-v2-1-0748ffac1e98@debian.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.6.y: drain RCU senders before cancelling TX work ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/netpoll.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/net/core/netpoll.c b/net/core/netpoll.c
index a78340bb25ba6..0ac37b93e2b79 100644
--- a/net/core/netpoll.c
+++ b/net/core/netpoll.c
@@ -824,14 +824,6 @@ static void rcu_cleanup_netpoll_info(struct rcu_head *rcu_head)
 			container_of(rcu_head, struct netpoll_info, rcu);
 
 	skb_queue_purge(&npinfo->txq);
-
-	/* we can't call cancel_delayed_work_sync here, as we are in softirq */
-	cancel_delayed_work(&npinfo->tx_work);
-
-	/* clean after last, unfinished work */
-	__skb_queue_purge(&npinfo->txq);
-	/* now cancel it again */
-	cancel_delayed_work(&npinfo->tx_work);
 	kfree(npinfo);
 }
 
@@ -855,6 +847,8 @@ void __netpoll_cleanup(struct netpoll *np)
 			ops->ndo_netpoll_cleanup(np->dev);
 
 		RCU_INIT_POINTER(np->dev->npinfo, NULL);
+		synchronize_rcu();
+		cancel_delayed_work_sync(&npinfo->tx_work);
 		call_rcu(&npinfo->rcu, rcu_cleanup_netpoll_info);
 	}
 
-- 
2.53.0



