Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917382;
	b=UKufD6PqmtSCPHPm/Y0/mH/mTGFtgkbzYlpkO52nWQISKzM4+WmmpQktbarY9+z6+i6T
	 UHd2w6UrNCgJlW6AMBRU0KTiV6BMEVLLZDrPabseGwBed4BjiMbhB8EWTsdoaGwp/j8rb
	 BNzDiAWUkLFh7KNwLW8NpFItiJoPr6Putk8hxrq+1bqkciUhGbxYZebQHtNOO3DZqsyrz
	 MIqajW0Qywclqr/RWdKutT8tfQqDiuHbuvI7RKAM715f0leRGm3Xpl2fZeBjvc+4Y2Dfq
	 gqeoJbOekyZSaGme4S1EAcVYUUGR1rQoOD0/l9hP9oAsNCDYJTUYsoZTbImi/Gh4Lbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5WmDpZBCM7gV8j0L+9AePy+96f9+cDo2yVg0EkgAju8=;
	b=BYmZqYb34waON/Yvj+VHJ43YeeEj9F7I8YrUu02f+iBhWoQHF39RJDWGdYzNoWDLLwop
	 UtDr1hvVzcjVkSnSJE5nO6tRerWur5RNamrbc2O3phDEmjjcSUUyfQp+b0ouMM79SqD/o
	 aj8w4trGAkcVmSjeBQ+4T1GCzCfKH+p/DnnG295XsUCNZiQuNQbpoGhXhnEwrnAxno/P5
	 q1z05OYGDjeWhnTZnO9DoAX5bAs0lI1xQZrQqUuLc5+QnPEUshA5H7sYC7mJo3y0yjMk1
	 RVicplaBW7ugsItMAxjP024sA6MDbFL7dbmJlQPvn8rgTi4Iyv/hsHGztTxvM4gau3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="AcJ/CUvd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB734606A336;
	Thu, 10 Dec 2026 15:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AcJ/CUvd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 129861F00A04;
	Thu, 10 Dec 2026 15:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917382;
	bh=5WmDpZBCM7gV8j0L+9AePy+96f9+cDo2yVg0EkgAju8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AcJ/CUvdE3+Lsjx7IIm3eJXrW3hgzAzXoZYZ+ulimrD8LGCWhjFAhi6MMdUYX+FPc
	 Gkx/OLnS4i6L5hoj3GdDmyTxfiXKaiXdBnYZMfOdUOQp6wHaQ6o2ECBCXsNTvYSqmc
	 uWOZ5JwO68RGmz6CLWvr1dSwBP4qTESlA0qm70hs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Pylypiv <ipylypiv@google.com>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 210/443] ata: libata-eh: Retry non-NCQ commands when their sense data asks for it
Date: Thu, 10 Dec 2026 14:36:53 +0100
Message-ID: <20261210134025.722045411@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
[ sashal: Dropped the ATA_QCFLAG_EH_SUCCESS_CMD term, which doesn't exist in this tree, so the old SENSE_VALID condition becomes an else-if after the new SENSE_VALID && RETRY branch. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-eh.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/ata/libata-eh.c b/drivers/ata/libata-eh.c
index 21cb05e50c26a..764b5985d2077 100644
--- a/drivers/ata/libata-eh.c
+++ b/drivers/ata/libata-eh.c
@@ -3860,7 +3860,19 @@ void ata_eh_finish(struct ata_port *ap)
 			else
 				ata_eh_qc_complete(qc);
 		} else {
-			if (qc->flags & ATA_QCFLAG_SENSE_VALID) {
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
+			} else if (qc->flags & ATA_QCFLAG_SENSE_VALID) {
 				ata_eh_qc_complete(qc);
 			} else {
 				/* feed zero TF to sense generation */
-- 
2.53.0



