Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916335;
	b=GWn2JmF4iIdDZn9EJoU643rk9htfOJ5ONoXZWI5noCfup/jMkhHBIpufYAPLSTeKwVNQ
	 RGIi/hPTxdxaXPJhaCQYw4KVo3tAaxGJDLv8iAr81vL3yE4a6d5AI00KUepOwbm8fz5o7
	 DhR4chj/lBX6rhn4cie1T0PBS+vMPIPRNC64adgQ+3CGDwrYlM6Rs1Iv7++iIhbEwvqqa
	 lkzWGsCLcn7sG974WQnB2o4i+u7ON7bM33Kk4MsyI5hOR8YRzHKJDwiHs+MxpU1ZTYiPS
	 5+7n25cpFHICKSsQVLq3KChikhxrtnE2ri5kHqG5eZwixWdePy1cZsZekD4gS2zAVbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uU6YLlhi/f1ttedCSEy/adbyTQjEHi+o11K/cExp0eg=;
	b=B5z8NsEWQ5KKqrKPcXeuBkB9JY1Z4t7A7xeClRobszV4aNEilzTQE/8ksytHkBwyKPW3
	 Wf0Ix+5aqFnx31O9LjTUcLP1IKMQvK/eTr2TCGNSC+VERe6ybuWkp0mcywgv5iUcpDIFS
	 1Jg/dIUYnOGnCypNnrJSOvrc45IPxqM3sZScLGeW+2yk2UjtROGImsS/++8z36SXcrmFc
	 qqYCPwNKFnNeYvpbQo1/QC6/p9MAW7P4kULnxbhdnSZtPFYICgVls15Et2cv0ZDWa0ngJ
	 Y2X+qbkzB5K5NkWW+jAAdE0GeJZJnn46Z6fY8V1DD/2RiCoS+yE5AoNyoLG/PgpvpWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OVEmXMsL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7C1606A31A;
	Thu, 10 Dec 2026 15:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OVEmXMsL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7EF1F0092B;
	Thu, 10 Dec 2026 15:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916335;
	bh=uU6YLlhi/f1ttedCSEy/adbyTQjEHi+o11K/cExp0eg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OVEmXMsLGFAUn4/fhRMa1+oiAQfvNWxHrjPSHq2GLkfYZNT7+6vNcy25Lu9XbLdez
	 sKgEGkTuJ160FIh2JLqNDUXVSgMwodE9VF4a0eKnx30dYO9TjcnRnoemLu8r7JEa0j
	 NnThOA3x4qOKvlkVbdGhnxysZZxEaAXLAhj89XPw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Mahlkuch <kmahlkuc@linux.ibm.com>,
	Hannes Reinecke <hare@kernel.org>,
	Paul Ely <pely@broadcom.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 339/502] scsi: lpfc: Fix race conditions in ELS retry handling
Date: Thu, 10 Dec 2026 14:38:07 +0100
Message-ID: <20261210134032.164624081@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Kyle Mahlkuch <kmahlkuc@linux.ibm.com>

[ Upstream commit 7470a1f2a84d68d177560b78388e640771b6b94a ]

This patch addresses a race condition in the lpfc driver's ELS retry event
handling that can lead to a use-after-free in the
lpfc_cancel_retry_delay_tmo(), where the NLP_DELAY_TMO flag is cleared
before acquiring the lock to check if the retry event is queued. This
creates a window where the timer can be rescheduled and fire, causing both
the cancel path and the worker thread to release the same reference,
resulting in a double-put and use-after-free.

Moved capture ndlp and clear evt_arg1 under hbalock while dequeuing
LPFC_EVT_ELS_RETRY in lpfc_work_list_done().

Signed-off-by: Kyle Mahlkuch <kmahlkuc@linux.ibm.com>
Fixes: e47c9093531d ("[SCSI] lpfc 8.2.5 : Correct ndlp referencing issues")
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Paul Ely <pely@broadcom.com>
Link: https://patch.msgid.link/dcea48dd-f76c-4bb0-9275-c12ef9bd78a2@linux.ibm.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
[ sashal: Retained the mask-based clear of NLP_NPR_2B_DISC under nlp->lock in place of test_and_clear_bit(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/lpfc/lpfc_els.c     | 29 +++++++++++++++++++++++------
 drivers/scsi/lpfc/lpfc_hbadisc.c | 11 ++++++++++-
 2 files changed, 33 insertions(+), 7 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
index 3611d4d7ddc5b..bc09bf13ed977 100644
--- a/drivers/scsi/lpfc/lpfc_els.c
+++ b/drivers/scsi/lpfc/lpfc_els.c
@@ -4331,7 +4331,10 @@ lpfc_issue_els_edc(struct lpfc_vport *vport, uint8_t retry)
 void
 lpfc_cancel_retry_delay_tmo(struct lpfc_vport *vport, struct lpfc_nodelist *nlp)
 {
-	struct lpfc_work_evt *evtp;
+	struct lpfc_hba *phba = vport->phba;
+	struct lpfc_work_evt *evtp = &nlp->els_retry_evt;
+	struct lpfc_nodelist *arg_ndlp = NULL;
+	unsigned long flags;
 
 	if (!(nlp->nlp_flag & NLP_DELAY_TMO))
 		return;
@@ -4340,12 +4343,26 @@ lpfc_cancel_retry_delay_tmo(struct lpfc_vport *vport, struct lpfc_nodelist *nlp)
 	spin_unlock_irq(&nlp->lock);
 	del_timer_sync(&nlp->nlp_delayfunc);
 	nlp->nlp_last_elscmd = 0;
-	if (!list_empty(&nlp->els_retry_evt.evt_listp)) {
-		list_del_init(&nlp->els_retry_evt.evt_listp);
-		/* Decrement nlp reference count held for the delayed retry */
-		evtp = &nlp->els_retry_evt;
-		lpfc_nlp_put((struct lpfc_nodelist *)evtp->evt_arg1);
+
+	/*
+	 * If retry event is queued, remove it under lock and consume
+	 * its payload to prevent double-put. The event holds a reference
+	 * to the nodelist that must be released exactly once.
+	 */
+	spin_lock_irqsave(&phba->hbalock, flags);
+	if (!list_empty(&evtp->evt_listp)) {
+		list_del_init(&evtp->evt_listp);
+		/* Take local copy and clear to prevent reuse */
+		arg_ndlp = (struct lpfc_nodelist *)evtp->evt_arg1;
+		evtp->evt_arg1 = NULL;
+		smp_wmb(); /* Ensure NULL visible before unlock */
 	}
+	spin_unlock_irqrestore(&phba->hbalock, flags);
+
+	/* Drop the event-held reference outside the lock */
+	if (arg_ndlp)
+		lpfc_nlp_put(arg_ndlp);
+
 	if (nlp->nlp_flag & NLP_NPR_2B_DISC) {
 		spin_lock_irq(&nlp->lock);
 		nlp->nlp_flag &= ~NLP_NPR_2B_DISC;
diff --git a/drivers/scsi/lpfc/lpfc_hbadisc.c b/drivers/scsi/lpfc/lpfc_hbadisc.c
index 4f531164ad323..bbda9b0a77218 100644
--- a/drivers/scsi/lpfc/lpfc_hbadisc.c
+++ b/drivers/scsi/lpfc/lpfc_hbadisc.c
@@ -827,12 +827,21 @@ lpfc_work_list_done(struct lpfc_hba *phba)
 	while (!list_empty(&phba->work_list)) {
 		list_remove_head((&phba->work_list), evtp, typeof(*evtp),
 				 evt_listp);
+		/*
+		 * The ELS retry event can be requeued by lpfc_els_retry_delay()
+		 * as soon as hbalock is dropped. Consume the payload within the
+		 * hbalock to prevent reuse or double-put.
+		 */
+		if (evtp->evt == LPFC_EVT_ELS_RETRY) {
+			ndlp = (struct lpfc_nodelist *)(evtp->evt_arg1);
+			evtp->evt_arg1 = NULL;
+		}
 		spin_unlock_irq(&phba->hbalock);
 		hba_pci_err = test_bit(HBA_PCI_ERR, &phba->bit_flags);
 		free_evt = 1;
 		switch (evtp->evt) {
 		case LPFC_EVT_ELS_RETRY:
-			ndlp = (struct lpfc_nodelist *) (evtp->evt_arg1);
+			/* ndlp was already captured under hbalock */
 			if (!hba_pci_err) {
 				lpfc_els_retry_delay_handler(ndlp);
 				free_evt = 0; /* evt is part of ndlp */
-- 
2.53.0



