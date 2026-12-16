Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433094;
	b=XPTkmyoiI02D3FykacMbcZkDhRLUN+civZZrESiVjtypORjGOcys/Zd1+MucOX2t0m/L
	 AM3l5JB8XrcDbqtTcsCZgth8jFHXZ+8WFxyUjm7JpNyWeMMvA1X+XlJyUm93gSkj2cHR6
	 ksUVKcwpwxIZURes8omAxzvAkf8m22G9c6TyzjRn8VrXsxd1VU8JvrLCvFJalPyunwYNg
	 sv1Aj4hzt7S45a5oGGYZ/Rs4c3kF45JlI6I8HNCfPQrj2+Fpb8pEsjBhTX6j5p+hJXEWj
	 Q3k11ldk4w0t96rANHuAmFJi0BaWbUCd87/V+x0SHh4gcn9Xs/04RPIIXpbj4IZvkIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433094;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UDk+rIwhoEQHOsy5NTxWlPKNLoMLl0T84/e455YIZjY=;
	b=Muwhz7dcZL0qytpnblyHZt/A5+h+Dy4x9fDl2yXhR2J70g/TnRZ/raHbX77PdT2ja5Mn
	 tSKj7omlCBfe0tpwi+YgB1cl6WfBldvl1C/qicaMYljOJsEyvsPmYzlf3wNoj6mk66MQi
	 evBlbPa8X3uwMBWxq3idFPGbHiA+mf5aVqWIwOIEz3YpSdp8HorsfSw4fXOxVGET9Q8uB
	 lAiEalh/mIx60xhATaSjnKpTw7RmEVi7vvdRTr7QOYGwvIuPHugnTqEMzpUMtDi1RrnoX
	 sSzqOTB7y2975i1NHXIVUOAlRkQuXwO4238u559qZMTuAlym6th46jUEfFclji49mUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0k09zQ+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415A6606A31D;
	Wed, 16 Dec 2026 14:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0k09zQ+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539EF1F01565;
	Wed, 16 Dec 2026 14:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433093;
	bh=UDk+rIwhoEQHOsy5NTxWlPKNLoMLl0T84/e455YIZjY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0k09zQ+S4XEid2zO3Wq9Zx7Q0cYFDj4TMeLG/TLgsAzOCHHahrMJn3mxZI0Egyxos
	 C9ldjedPEIDW7NPRYe0TyrQ2DCQ/FdA3QC+Cz4P9sK2qfcUv0zF86rRUNjCDMkhg2q
	 WUUSQnyH9fOltcf+3gPQksrhzEz6QdDfo/yx7K5g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0083/1124] bnxt_en: Acknowledge the NQ before completing NAPI
Date: Wed, 16 Dec 2026 15:37:04 +0100
Message-ID: <20261216145344.718387028@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index df8d8292b8142..9530ba978bccc 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3419,7 +3419,14 @@ static int bnxt_poll_p5(struct napi_struct *napi, int budget)
 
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



