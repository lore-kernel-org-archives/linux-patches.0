Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437870;
	b=GiSHlHIcEs6t3beR2xw4YuwJnsByAq5J6hT3Bsqtpvul14K92o44rhs8rJ8aYM2fnbeK
	 IkR44qqf7FtKOWmdo++9IUd0YKhLvcrhcHygK6bBUcB9A2cTsx8ip1hnmW8ZUr/dP/LfK
	 2vfytx1NgazU4zNVu2437j8rlD1wn/2FC56jd4zOZlUeIkL3ho/sSpkeN3G875uMtchdQ
	 rVWs+8Vu76m/U9m5EB4aNivPc7XG6FGNoOsQuk8fsqOs1vAHSDFbolUto490a4DeGm8vX
	 x6N94/QFfipvqkbmYO3HOxUs/6oY56zsIs9UapNQoSzbzytPyr0LlzFcjtIKWlycJUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+3xXaAnCRNaB+ju9xiURBOhhMLUTZ+MEscthhMuhHvs=;
	b=vAS8sEYe3whPvNINTzqX2lxAUaI9D/CfaNX1VMIhR0xYIv3wb8ZJtCKhJR7gqG7I3LcW
	 P4K6XZXeOmk4MiCll3ongZc7s5tXQLQYvSqZQsYeqbiU+tM5qjPw/48WHW/f09YctCOtl
	 OQozGy7UwLq/EgFanM8JFCWOUpXL9xAq+rPq7T0C1YLymHUEp4d1S2m4ZsqGTqqPWdVdA
	 Y6SbORBufKMN3IV5JUX/hHHeMvXpGGpoKmm8hN+J8gb5Eo9x+7SjIoJbQTxJ6araRycZA
	 Hoipq005zaXJ79QHtSsrwWDKfS8wYY9GfdfbJo5BBqYztktn9xMBd1KEGc6WERuV8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DjiXtNrc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157CF606A31D;
	Wed, 16 Dec 2026 16:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DjiXtNrc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66D821F00936;
	Wed, 16 Dec 2026 16:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437869;
	bh=+3xXaAnCRNaB+ju9xiURBOhhMLUTZ+MEscthhMuhHvs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DjiXtNrcDya3vNVcfwBNGowrsJlJEHLBXeUILOjqj9EfVzufCam7thcMnHhCAcQaX
	 hUdr3TD/tJmkt67+uOWLDhzBWvpsX0/IZaA4TOiv6M+gNOneK3Qt4xjsWipJxLpkPR
	 vKGSyecP5+c5BXMWExUCJoLptzdppzPlOXl9x+Zo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 103/986] bnxt_en: Acknowledge the NQ before completing NAPI
Date: Wed, 16 Dec 2026 15:39:22 +0100
Message-ID: <20261216145332.098141067@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 4c6eb1bfbf072..373026630ada7 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3376,7 +3376,14 @@ static int bnxt_poll_p5(struct napi_struct *napi, int budget)
 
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



