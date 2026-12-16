Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440618;
	b=fNEX4qst9w2vldeA1+G+jxwiklaoiUIgoURM4wStKTdJbWRfvzDdj9HJ7GQEvRmRXgzg
	 FInXWIuFGjvNqjcDfgHs9V2EOP898N5EMDQFHUxSFlkWySx4UEmdHX4uSS9Ogvl8wS7BP
	 OEvDDqvoG6lm28/lSiqe4oGwFhr7sPL5DET0JuLeXTBic52ihbI3iJuHFVnNj9jPH9OuO
	 2UctEotq5Uo6YzeKEmJaG0YgsQ/qmbdWLlGM5ZZ/p3EFtav8pKLKIPe0mEtrywYEmDoUu
	 cuKCW9txRJfcUrn1YXU+2aKNuR1yBCmyL7y2LVeKWGv2paPjOpiMxOYRwe/hPaKue3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NEdakb39WX9BZHC0U/uwDS5ib6rNX5Jj5fh7rYUUbLg=;
	b=H6jtYdzaDylgYoNhXJpu53R5PYGcjoLkQwg277+PqBFgY0nDsLXerDinucHWFpIL8aOX
	 XOxqHmYeF6hErEiPg4EQhVKJ0k8f+p5Taf6veGGoNStAtir3yuRo0jlzFkGXUAuuNnGk7
	 Rab2vwQBkQf+s2H0bclJlpIkA2L0iwsSDGTJZpzf01tBKIu8djWR15UCSbpdSBKf8QcU0
	 F9FapbJ4KzOhkCG/L3lVIeY5awBuxAmVmY+8qSb+B6V4yspEgu5lvQTpK9LYoirzMpEEl
	 M/tUK0sGR8BeJeUY7nAwJ/XsD7rniLf4VxSZHev66zVp5S7mLS9WvMXDmZ7dexOrBFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xlLGH7eE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC648606A31D;
	Wed, 16 Dec 2026 17:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xlLGH7eE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B0271F01562;
	Wed, 16 Dec 2026 17:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440618;
	bh=NEdakb39WX9BZHC0U/uwDS5ib6rNX5Jj5fh7rYUUbLg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xlLGH7eEQUtJl2AjxUUpr+n7zr+dBZRRhbdjWplNfyge2XEMxUqSO5y7G2ePxfm1z
	 VH37OohJveczuqyD74Mh1hh8K8j9eolpCxfEkq8DvBg18SvWfK1U+xMHPpaPX2LE9v
	 G5NfFaIre88RxRaF+viJviolddlOyx4vvA9SdZPk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 132/747] bnxt_en: Acknowledge the NQ before completing NAPI
Date: Wed, 16 Dec 2026 15:43:22 +0100
Message-ID: <20261216145309.233908719@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 41a974c4833e0..9fa9470716a62 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3230,7 +3230,14 @@ static int bnxt_poll_p5(struct napi_struct *napi, int budget)
 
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



