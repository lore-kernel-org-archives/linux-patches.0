Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444424;
	b=1Wjf47Wsl5itXwE27Mnt5oEhx/QCO89fIohkg7Fte+e9/CGekabCGozwTREbBQ6gBg6j
	 vyEaTLeRbQ4NZr9ixuqrov1t1Mbavu7KLlq33/Vl2NoihdoviT2uzG/rgMqeQg8qAb+Z/
	 1Ly92wusr0N5a6MbfIW60e/5gj6nKFs3Og775mROrMp5XAmrLnuoVYpDH8ntOZ2w+QP80
	 kSro1N//fqX1su35lNeebjxwKv4IxhDLfQ1ta0A8Grjr2hqv6YxQttiBIXYqwOdyTP6TN
	 VtYXKjn8K3dKQtM7l2CPJM7+zmFQUSJ90+lgL2y6UawE3WQXFz+5jyVocJXJkylcddA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=d1bLOgFMGG8Cqz+Of+0P4QQbkRCBtKw+cISJlnrUNeU=;
	b=quAbJ3cpyQO3u7dMRY0B4xJydvEfsCq+fe9cWYahRgnRMzjUqxDPp1pbYgH7QM/MiUPQ
	 fwgGCrUGpDDNU82TrUZhmlvKP7QhQwZIYgXkZLoQZscvjG0YZykPqqMk6vKw1RCuZFVRw
	 tGYONw4Ze2p7Kzx0KpsFd4bu1Oj12TrugVZAdPKzI+CRMdwDoRflzSTqJVMFavf2BQSJt
	 t8A5BeSwso143uHB9IxvmGRJUeVcbve5+kP/ZOZWMPYl6z8u/GgWk4tSihfUZVtrMIzww
	 VPXF7wsnStt5uwN5te0TZrRrLiPqgIrcipGaTA7yRj1LfbUj/jtbRU0GEFqLmfWH37A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RV7YQ6Ca;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15CF606A332;
	Wed, 16 Dec 2026 18:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RV7YQ6Ca
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17A7B1F01562;
	Wed, 16 Dec 2026 18:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444424;
	bh=d1bLOgFMGG8Cqz+Of+0P4QQbkRCBtKw+cISJlnrUNeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RV7YQ6CasMarN+tDXfOk3dkBsaxaXwbam8vtq6ANb/g0pD8zPShXyFf+vZpmn0AWi
	 UKFa7+JTFKKcxmwVHTe8KD2EmurMv0oABVRBPKhHZ5wkvZq6VRe9llV6d9hYQxdAw2
	 zdF28FeH1uio7Q+ztyMCnvoeARuu5CPGwmWrMuzo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 104/540] bnxt_en: Acknowledge the NQ before completing NAPI
Date: Wed, 16 Dec 2026 15:46:01 +0100
Message-ID: <20261216145248.933136604@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Björn Töpel <bjorn@kernel.org>

[ Upstream commit bde171e8b8ed1479aec7df741595b15e53c77e35 ]

On P5 and newer chips, NAPI tells the device how far it read the NQ
with a doorbell. Currently, a poll that finds the NQ empty does so
only with the IRQ re-arm, after napi_complete_done() returns true. It
returns false while busy polling or deferring IRQs, so a NAPI that
completes without re-arming never frees the notifications it reads.
Once the NQ is full, the device stops notifying of RX and TX
completions. TX times out, the reset fails to free and allocate rings,
and the device stays down.

Acknowledge what was read before completing NAPI, while the poll still
owns it. In IRQ mode the re-arm follows with the same index.

Found from the console logs of a BCM57504 in real use. Normal traffic
with deferred IRQs, e.g napi_defer_hard_irqs 100, gro_flush_timeout
200000, lost the device in 19 seconds at 0.1 Mpps of 1500B UDP to one
queue. Also seen on the WIP AF_XDP series running preferred busy
polling. Both pass with this patch.

Fixes: 0fcec9854ab4 ("bnxt_en: Add new NAPI poll function for 57500 chips.")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
Reviewed-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
Link: https://patch.msgid.link/20261203112343.3524699-1-bjorn@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 502acd122d9c4..ccb6c88703d97 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -2877,7 +2877,14 @@ static int bnxt_poll_p5(struct napi_struct *napi, int budget)
 
 			__bnxt_poll_cqs_done(bp, bnapi, DBR_TYPE_CQ_ARMALL,
 					     budget);
-			cpr->cp_raw_cons = raw_cons;
+			/* Busy polling and deferred IRQs keep the NQ disarmed.
+			 * Free what was read while the NAPI is still ours, or
+			 * the NQ fills up and the device stops notifying.
+			 */
+			if (raw_cons != cpr->cp_raw_cons) {
+				cpr->cp_raw_cons = raw_cons;
+				BNXT_DB_NQ_P5(&cpr->cp_db, raw_cons);
+			}
 			if (napi_complete_done(napi, work_done))
 				BNXT_DB_NQ_ARM_P5(&cpr->cp_db,
 						  cpr->cp_raw_cons);
-- 
2.53.0



