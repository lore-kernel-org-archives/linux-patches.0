Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384281;
	b=io/tA9uRqhhwJ6mXF7kIZJUHIoMF//UBsKC+j3NL1P6CDnw+WsIOc/9apne9senjtPsw
	 FB1IJ+LNj2VVgH4RMNvc4yMYeEla6CBhtTSV6Vp0dLqd3h2NB/MCCXkS04xtWPcWcWwXK
	 5es6agquPYN7B4KNqKk7kiypYeDoBQR7et4GxQIuUvRED5Lm8GNNQTXegtUFF9bXNOBIh
	 9Celi5KIsS4nVgrrlgdMDbE3QgvPFY8SaBn3etByJ49y38GKIoCiEJhf3bkssDwGqExLo
	 FFo1+a7Rq8homXoK8/GxoFWJXLzCe213N7xTQxQFpqRHzXbXTRjb8oSe4UF1L/ewWqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v0kMoYWpGHPk6S0izfN4LuSIabALCXm9fyzWs5NUdpU=;
	b=LqYal/08tp+/RuYeObBUsIoyyvKL/BUWi17miV7XI8yduyV3WiZWSeWKRPO+eDQX7om9
	 VBHKONSHpOKVAt5d3qoIMoNITTWtFyn3JEpdQm8cCTrZ21QVQS8nH0e8+Wsfktpxctzyc
	 50MGO4THZgLmH8RfQBzDGtEU7XeOJigoMwV8DGav4dopc47NDfeA70lRgu+JAJmVcTAFf
	 nQxevHhcc1VELE9adU8K7zly3LXGfCnGL0cLPrj4xPBNCVigYnxnzVyVtBC2sgFZHyAhl
	 yp8+jb2W5k/zJ6SVvzf7qYFgt9klgGF6HGI85W9JbZRIWElWwi3OVl9nokZaNqZiPxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1vewWidh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E348606A32C;
	Fri,  4 Dec 2026 11:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1vewWidh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C949E1F00931;
	Fri,  4 Dec 2026 11:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384281;
	bh=v0kMoYWpGHPk6S0izfN4LuSIabALCXm9fyzWs5NUdpU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1vewWidhUMlUEtrnWBrClBcKofePgp5eoagB/S58eWaeDvj4oLmkNJLIXCyqqFPUH
	 Fq/NtDQaJBAi96kq4vUob4hcSJF7/lL1TeJ8l1QrnLeRt5UJtd6FNHceMkFSmMNJUj
	 wxaaepdLuHLPoLk4YGE9mzHZEjCdpgznH2Gtnb5c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Pylypiv <ipylypiv@google.com>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0085/1167] ata: libata-eh: Retry non-NCQ commands when their sense data asks for it
Date: Fri,  4 Dec 2026 18:51:52 +0900
Message-ID: <20261204100704.303412754@linuxfoundation.org>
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

From: Niklas Cassel <cassel@kernel.org>

[ Upstream commit 597be4104c4045d73979c05307fa5fc778d1dbde ]

When a failed command has valid sense data, ata_eh_analyze_tf() asks
scsi_check_sense() whether the command should be retried, and sets
ATA_QCFLAG_RETRY if it should. ata_eh_link_autopsy() then clears
AC_ERR_DEV and AC_ERR_OTHER from qc->err_mask, relying on that decision.

For an NCQ command, qc->err_mask still has AC_ERR_NCQ, so
ata_eh_finish() honors ATA_QCFLAG_RETRY. For a non-NCQ command, whose
sense data comes from REQUEST SENSE DATA EXT, qc->err_mask is now zero,
and ata_eh_finish() completes the command with scmd->retries set to
scmd->allowed, without looking at ATA_QCFLAG_RETRY. Such a command is
thus never retried, even when its sense data asks for a retry, e.g. a
transient error reported as ABORTED COMMAND.

Make ata_eh_finish() honor ATA_QCFLAG_RETRY for commands with valid
sense data. ata_eh_qc_retry() cannot be used for this: as qc->err_mask
is zero, it increments scmd->allowed, so every retry would allow one
more, and a persistent error would be retried forever. Instead,
complete the command without touching scmd->allowed or scmd->retries,
so that the SCSI midlayer retries it at most scmd->allowed times, like
any other failed command.

Fixes: 3852e3738266 ("libata: evaluate SCSI sense code")
Reviewed-by: Igor Pylypiv <ipylypiv@google.com>
Link: https://lore.kernel.org/r/20261030090047.407906-2-cassel@kernel.org
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-eh.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/ata/libata-eh.c b/drivers/ata/libata-eh.c
index b3dfd882a7dd3..6638ebd46e454 100644
--- a/drivers/ata/libata-eh.c
+++ b/drivers/ata/libata-eh.c
@@ -3960,8 +3960,20 @@ void ata_eh_finish(struct ata_port *ap)
 				ata_eh_qc_complete(qc);
 			}
 		} else {
-			if (qc->flags & ATA_QCFLAG_SENSE_VALID ||
-			    qc->flags & ATA_QCFLAG_EH_SUCCESS_CMD) {
+			if (qc->flags & ATA_QCFLAG_SENSE_VALID &&
+			    qc->flags & ATA_QCFLAG_RETRY) {
+				/*
+				 * The sense data asks for a retry, see
+				 * ata_eh_analyze_tf(). ata_eh_link_autopsy()
+				 * cleared qc->err_mask, so ata_eh_qc_retry()
+				 * would increment scmd->allowed. Leave
+				 * scmd->allowed alone, so that upper layer
+				 * only retries the command if it has not
+				 * already been retried too many times.
+				 */
+				__ata_eh_qc_complete(qc);
+			} else if (qc->flags & ATA_QCFLAG_SENSE_VALID ||
+				   qc->flags & ATA_QCFLAG_EH_SUCCESS_CMD) {
 				ata_eh_qc_complete(qc);
 			} else {
 				/* feed zero TF to sense generation */
-- 
2.53.0



