Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442562;
	b=DmpLWsjml7fkhL3q9Oq6VpPB8T6oHX6+G/M5L1Sa61Mry5l8hJF2PUXn9ElCYU9/416m
	 CuVKqsrDH3043RhM8AaGYY2aXOC3YA3lW9G5kQjS8InsVxygZvJIDWqJUP2+rfzffm2wj
	 l2F6LEZsA+EfTiY9aTWmzbtW47ZFeFLXT/2NoodU+MaAGeorVDdKuapNYCWFWd5umL4lH
	 VkvbnvRGz9Aky+P4olwH0qUlViqf3qtN7LKTBuO9tSwwpMPeNjgOJYOJ5KQe1gmm4NA+0
	 OzX6U9Ifi8K3VwJZ2ql0yD5FWC/Hs+4ei/rvAfz9fWUgUcfhZJR94J5tT+xPcpWlxiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442562;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iU2G9j+Bgj4q6ojDZYhcVes9D9SXUOUDU2EHSc/Sikc=;
	b=H0GRhLaMuW3KKRnoE39djc6FRPooDZ+zKRF8DB2FKDkoa2xro4W0qWH4PfLmdFu3LRlT
	 fRRMtw+pkloZrVMOrfH6aEQh9EUao8Rh21SyFItmNKypWVm8nZJCGKhz4NJvuf27z76BP
	 RGEEI/0DZYkDWCo1ELvWyxfnBSZF9xU5EL4eO8CQKxVJQ1kK/+E3XcBLOnUDzsSmSBtze
	 R83DKQRhTizu6w2m/9Q7NkTQWkqU087QEUFg4FdaxP/Y1niez9QNcWD8cfLpAlOv+4VS8
	 yGDAzLUAcdihhbRrKjpATS6GN8KQCZAZSRIH8g1k7HstW1Pr2cPRtlFBlPQixnbA/9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ReQbIlgY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE43606A320;
	Wed, 16 Dec 2026 17:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ReQbIlgY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613791F00936;
	Wed, 16 Dec 2026 17:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442562;
	bh=iU2G9j+Bgj4q6ojDZYhcVes9D9SXUOUDU2EHSc/Sikc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ReQbIlgY5Yskz7wnXorJ7C0c/nCHBhlvRUOdmkYr6go+wAQwfWVAJB7E6AP27Drm8
	 LveAG8I7WbCEtgw44x7vCy5Go2fgZtlupjMShLupexgMex91mPqNq9tDZt7h/Ih9Jz
	 LeLeftGaxMKXaDGH+A2CFuu5QaDpM7M8tLsXgjvQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 042/631] Revert "xprtrdma: Fix ep kref imbalance on ADDR_CHANGE"
Date: Wed, 16 Dec 2026 15:43:38 +0100
Message-ID: <20261216145255.087110016@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

This reverts commit a562485c359d0b20a99d466b042af9c2f7ff3326.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sunrpc/xprtrdma/verbs.c | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/net/sunrpc/xprtrdma/verbs.c b/net/sunrpc/xprtrdma/verbs.c
index 056c3c7f6efe8..650798c02c1ea 100644
--- a/net/sunrpc/xprtrdma/verbs.c
+++ b/net/sunrpc/xprtrdma/verbs.c
@@ -256,17 +256,8 @@ rpcrdma_cm_event_handler(struct rdma_cm_id *id, struct rdma_cm_event *event)
 		}
 		return 0;
 	case RDMA_CM_EVENT_ADDR_CHANGE:
-		switch (xchg(&ep->re_connect_status, -ENODEV)) {
-		case 0:
-			goto wake_connect_worker;
-		case 1:
-			/* The later DISCONNECTED event balances the
-			 * ESTABLISHED get; do not put here.
-			 */
-			rpcrdma_force_disconnect(ep);
-			return 0;
-		}
-		return 0;
+		ep->re_connect_status = -ENODEV;
+		goto disconnected;
 	case RDMA_CM_EVENT_ESTABLISHED:
 		rpcrdma_ep_get(ep);
 		ep->re_connect_status = 1;
-- 
2.53.0



