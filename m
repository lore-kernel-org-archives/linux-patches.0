Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381295;
	b=h0Y7BwHs1p1ss2uUD+j2opUNobT/k3weSREjw0jZe9EJp8w2B0O7p2XRm4JM+ljqOpd0
	 LHS1j8Jxd7Beufp++txe7YghxApoTgXyE59dn1Krru59HOz4SLQVXcLiiCLbHAskTVzxI
	 RpdqLbEzFGyT9TwtJksVxGOwVF9NPSThZ6jWaU+1JrDespCcO93JPLk4WGzo9MfdxDNhV
	 nviUVQoZGq23BaTBAEO7DGe63lFq0PzAMPqWQ3LHugrDzT0JC0dES8nZEOeLMZWWmEHae
	 n+eWT25ULVURH2cYNhluzwvcGXQ3EJ3pcvGvnUWjCWmM1Cv7SNILtORxHjvHN5UlTAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381295;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7bXMCBmAf4OzRElvVKB1nCy2P29cfEbZpGST1NuxN9E=;
	b=si0f4kaSAxMqTXCtpkMUEwapcR9Ddv5tbOGfErpGzEc2yNPLoUANRwfZ5yY6GZN6N1Qf
	 FWNKtmJJBSlBoJDS1zQTEXd7kGK1mAYgpMzjVfbit/O7MXFez5jEP8H0hViHPXRoeJx5Y
	 bsBgURX5E5pRm48HsN67ihbDBZNpZAyKEGa2LKt0JaEH9NcmlFnrJeXUMNz1XLod+kFuI
	 tVWLoOG0Cj1MnYr5pSIo6jeaApWIQely40mz5pxjrObH9zGCKRsbJ60TPuY+3AJXFr1/+
	 4LfoHwdkp4kNRvVYnW7m1DHhdPjUzKkY8OGo0DZ5rMGBjsS7o54QHyrASfQrsKylcGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iyMdu0ZU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC71606A333;
	Fri,  4 Dec 2026 10:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iyMdu0ZU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DEA01F000C2;
	Fri,  4 Dec 2026 10:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381294;
	bh=7bXMCBmAf4OzRElvVKB1nCy2P29cfEbZpGST1NuxN9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iyMdu0ZUgaMTDcs75Fi593lnoxlpV1HGulIjqKsuOwac92F9CFytAPks8+fSatyqK
	 WlpzXxjNbdrEp7JSEgXP51teqGeJELZ6veQPUv10SZfj3WNrSK1Y83q94kl0vOdE+f
	 HILWLgx0+SycGNprQd+3AfDeCqc89SAqrLCCcNvM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 642/742] nvmet-fcloop: free the LS request when delivery fails
Date: Fri,  4 Dec 2026 19:08:26 +0900
Message-ID: <20261204100652.147678822@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit 8c1f99419b6cc51892e259497c8e10a5d079621a upstream.

fcloop_h2t_ls_req() allocates a fcloop_lsreq from lsreq_cache and hands
it to nvmet_fc_rcv_ls_req().  That function only takes ownership on
success and returns an error without invoking any completion callback
when the target port is shutting down, the LS payload is too large, or
the target has no free LS request slot.  The error is returned as-is, so
the fcloop_lsreq is leaked; every failed LS during a target port
teardown or an LS slot exhaustion loses one slab object.

The target-to-host direction already frees the request when
nvme_fc_rcv_ls_req() fails.  Do the same here.

Fixes: 772042dd38ee ("nvmet-fcloop: allocate/free fcloop_lsreq directly")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/fcloop.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -379,6 +379,8 @@ fcloop_h2t_ls_req(struct nvme_fc_local_p
 	ret = nvmet_fc_rcv_ls_req(rport->targetport, rport,
 				  &tls_req->ls_rsp,
 				  lsreq->rqstaddr, lsreq->rqstlen);
+	if (ret)
+		kmem_cache_free(lsreq_cache, tls_req);
 
 	return ret;
 }


