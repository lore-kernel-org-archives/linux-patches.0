Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442632;
	b=3G2tD7K6xfA+mlF0IpfEf1gixVrXTSte0sCdH80O/POAbSV3mAswvkCVwpF/F5iAnElE
	 Es9MvakHTMOvflOKAZ5PMgzJ0ab5D9eOOiGgL5tJ8CNFy5w9YAcOS6yJjA0Kg6xV/Hdzg
	 PYMVqsM+WfQ3Ty6eSRuXKTH9tOKFAqtT9Wx1hLJSSb4OTxn6cuIZEQW6045cQmk1wGP+Y
	 PnsRU/9eCDGM/tOpNipRJz4pMCcUCfeUS1wDrKmmGTQO/dNQ3MKBzBs1wqeQK/BcnEsFp
	 jSTU/55GWbEQ1VM4y9pEMBsw0RDo8/VqEKNTX6Ie8ZC4VRY93BmYibP3afr4OJdNNGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qU8zJQszMfYVKF9aOGCHrsBXLLmHZ4vS970KdJt2tqw=;
	b=qMEfa9cskvLSb7SumaAh1FS3uubB3bRFgsR3k1slyV8a0wlqtiIhkp23Nl3dLp5jF6aX
	 rPNpou/+UOcfYGX10PrYhJhN2J2EXjhRVf00N6CKdXVMDKhmns65qW1yPtamepYGlAVha
	 VuXBrUtASqBiAcgVXN5qd5u3Cl7KSNmhm4Qw8I/jdUsYRuA4ix8kLuAUu1o3epVWJb/Nd
	 4qIsupdy3hWUsZr+wVdEjRRyoPgIGsZdy2goK6zXW3se4CYF3uWKPQRfNDoMbzbTMp7hY
	 9bV7ajysS5O1yhI64NVZVSYxjfaGjuZoaS9HambQNTL2fptoKorzR3BoZ5jqIHPWVNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SXMrdRMo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7562A606A31D;
	Wed, 16 Dec 2026 17:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SXMrdRMo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CABCD1F00936;
	Wed, 16 Dec 2026 17:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442632;
	bh=qU8zJQszMfYVKF9aOGCHrsBXLLmHZ4vS970KdJt2tqw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SXMrdRMoEfcNKR5Zvkd6O8XE3P+NogqRZizbKx0vX2ShN7TE/Azr33GxiLA7YGxsE
	 J09HljmSlHEz4M3A1qj9u20/rO2z2DkGwJSCVq3KRlaGx6Oq9FCJnO0VkDwtTdFAOf
	 KiAvoigQfAOfQkr4EYlFGl+ylh3OMgK0Don1+t8Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 104/631] bnxt_en: Acknowledge the NQ before completing NAPI
Date: Wed, 16 Dec 2026 15:44:40 +0100
Message-ID: <20261216145256.847588359@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 34f20cf2ed8a2..6b1d8396304a2 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -2862,7 +2862,14 @@ static int bnxt_poll_p5(struct napi_struct *napi, int budget)
 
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



