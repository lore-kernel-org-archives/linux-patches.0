Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917628;
	b=4k/JGk+e/MmhP4FzyoZ7u5WdDR+dX+aDhbV8fMb6sIcuBHzBbEP/wxtOk6tTcxt/d6y7
	 4VA1s5VI67NifhqVP38cRdqE9N4t6fYNQwc/PPWVDcjQWXzvXDE+PRic1AUyHuGw3ouok
	 jpP2/bbwbPr1bLMk4Fv/ckX6T2vyNlDbLrgUqzflMq4CeEyiIMYnrs957hkuERtPAgC9r
	 mDlmW+e7K1ragtv7G4zBC1VXqxyhmQNs+X56+V8QvyoXTDMTlZkaPB4JY6o8kR+otXQ5i
	 X08649s/g4dlWnAY/Ikvj6adIkTJ5vXfFXfcZl5T2FoRhrrMWDaICElz6khcKXtqNaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917628;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8XTWmzdT8gjGxGVw871Y4T3BM9IK7FkBZP00k1VXrr8=;
	b=l5Aev3oV5loBk46OSdfozk/Ofz2HWw6tHagDzTOo6Vt0m0aGt/PzkuI2rED5CLETnOeF
	 xjx5hLnU8xdeZEgAsQnCN0ciYfBSsbmX0DN+NZGjexeNdAj2DdLZpbtRRA9LVQJAWRe0t
	 Z8u4D/CA6Z4vQLiWy7mqfJypBzd1uEgt5MVRNEX7Fafp6wf0gz3U3vwlAQsy4xWI+pKf4
	 3aG674gWEIOQjudg4VkFDPgthGDkHr6OUoid9z6Hh5JzFWiajz3zGEGBbd8WN7ss51nfK
	 vnHn//srEmwt+yMyfR70PsaVtU9qJEZOe5QJ1mPhtChZdbGycL2r7NXWRskvWdJYcPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mmZhAkRX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4064360A2618;
	Thu, 10 Dec 2026 15:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mmZhAkRX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92C801F00A12;
	Thu, 10 Dec 2026 15:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917628;
	bh=8XTWmzdT8gjGxGVw871Y4T3BM9IK7FkBZP00k1VXrr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mmZhAkRXb3KlbZHX9YsOVnHdJfU7sY8+ZW5nFcP91JrGiD+f6GJXt2L15Cep94w/9
	 3sAy0zU2URD4DZ9ZD7Jglo1gqriEyFDVab8okc5AiOZyJMKDJcItpC528zd17z+c0j
	 zhAvzWQnbpGwV0lfc2844wXQoa9Xu3zNuknQZ3YU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Terrence Adams <tadamsjr@google.com>,
	Bart Van Assche <bvanassche@acm.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 297/443] scsi: pm8001: Offset hardware queue index for MSI-X pre-vector
Date: Thu, 10 Dec 2026 14:38:20 +0100
Message-ID: <20261210134028.004075990@linuxfoundation.org>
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

From: Terrence Adams <tadamsjr@google.com>

[ Upstream commit 3ad578b22f7a34a2391ca8910dfc931b01cc94f6 ]

When MSI-X interrupt vectors are configured in pm8001_setup_msix(), the
driver requests vector affinity with .pre_vectors = 1 to reserve Vector 0
for non-affinitized housekeeping interrupts.

blk_mq_map_hw_queues() maps hardware queues (hwq 0 to nr_hw_queues - 1)
with an offset of 1, mapping hwq 0 to Vector 1, hwq 1 to Vector 2, etc.

However, pm80xx_chip_get_q_index() retrieves the queue index directly from
blk_mq_unique_tag_to_hwq(tag) without adding 1 for the pre-vector
offset. Consequently, commands on hwq 0 are issued with responseQueue 0
(firing unmanaged Vector 0 on CPU 0), while hwq k fires Vector k (the CPU
affinitized to hwq k-1).

This results in 100% of I/O completion interrupts being delivered to the
wrong CPU core, causing heavy cross-CPU IPIs, cache line bouncing, and
increased kernel and IRQ CPU processing overhead.

Define PM8001_PRE_VECTORS for the reserved housekeeping vector and use it
consistently across MSI-X vector allocation, hardware queue setup and
mapping, and queue index lookup. Update pm80xx_chip_get_q_index() to accept
pm8001_ha and add PM8001_PRE_VECTORS to blk_mq_unique_tag_to_hwq() whenever
multi-queue is enabled (number_of_intr > PM8001_PRE_VECTORS), routing
completion interrupts to their affinitized CPU cores.

Note that offsetting completions by PM8001_PRE_VECTORS routes the highest
hardware queue to outbound queue max_q_num - 1, which pm80xx_chip_init()
also programs as the fatal error interrupt vector.  As a result,
process_oq() now reads MSGU_SCRATCH_PAD_1 (and MSGU_SCRATCH_PAD_RSVD_0 when
no fatal error is reported) on every interrupt for that queue, matching the
behavior before commit 42f22fe36d51 ("scsi: pm8001: Expose hardware queues
for pm80xx").

Fixes: 42f22fe36d51 ("scsi: pm8001: Expose hardware queues for pm80xx")
Signed-off-by: Terrence Adams <tadamsjr@google.com>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Link: https://patch.msgid.link/20261118180344.1159617-1-tadamsjr@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
[ sashal: Replaced blk_mq_map_hw_queues() with the older blk_mq_pci_map_queues() and used the scmd/task->uldd_task lookup in place of sas_task_find_rq() in pm80xx_chip_get_q_index(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/pm8001/pm8001_defs.h |  1 +
 drivers/scsi/pm8001/pm8001_init.c | 15 +++++++++------
 drivers/scsi/pm8001/pm80xx_hwi.c  | 15 ++++++++++-----
 3 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/scsi/pm8001/pm8001_defs.h b/drivers/scsi/pm8001/pm8001_defs.h
index ff7b282090792..4119cc40af132 100644
--- a/drivers/scsi/pm8001/pm8001_defs.h
+++ b/drivers/scsi/pm8001/pm8001_defs.h
@@ -178,6 +178,7 @@ enum port_type {
 #define	PM8001_MAX_INB_NUM	 64
 #define	PM8001_MAX_OUTB_NUM	 64
 #define	PM8001_CAN_QUEUE	 508	/* SCSI Queue depth */
+#define	PM8001_PRE_VECTORS	 1	/* non-affinitized housekeeping vector */
 
 /* Inbound/Outbound queue size */
 #define IOMB_SIZE_SPC		64
diff --git a/drivers/scsi/pm8001/pm8001_init.c b/drivers/scsi/pm8001/pm8001_init.c
index 6b913fe79f7c6..c4ccc010735f0 100644
--- a/drivers/scsi/pm8001/pm8001_init.c
+++ b/drivers/scsi/pm8001/pm8001_init.c
@@ -87,8 +87,9 @@ static void pm8001_map_queues(struct Scsi_Host *shost)
 	struct pm8001_hba_info *pm8001_ha = sha->lldd_ha;
 	struct blk_mq_queue_map *qmap = &shost->tag_set.map[HCTX_TYPE_DEFAULT];
 
-	if (pm8001_ha->number_of_intr > 1) {
-		blk_mq_pci_map_queues(qmap, pm8001_ha->pdev, 1);
+	if (pm8001_ha->number_of_intr > PM8001_PRE_VECTORS) {
+		blk_mq_pci_map_queues(qmap, pm8001_ha->pdev,
+				      PM8001_PRE_VECTORS);
 		return;
 	}
 
@@ -952,10 +953,11 @@ static u32 pm8001_setup_msix(struct pm8001_hba_info *pm8001_ha)
 		 * include in the affinity spreading.
 		 */
 		struct irq_affinity desc = {
-			.pre_vectors = 1,
+			.pre_vectors = PM8001_PRE_VECTORS,
 		};
 		rc = pci_alloc_irq_vectors_affinity(
-				pm8001_ha->pdev, 2, PM8001_MAX_MSIX_VEC,
+				pm8001_ha->pdev, PM8001_PRE_VECTORS + 1,
+				PM8001_MAX_MSIX_VEC,
 				PCI_IRQ_MSIX | PCI_IRQ_AFFINITY, &desc);
 	}
 
@@ -1132,8 +1134,9 @@ static int pm8001_pci_probe(struct pci_dev *pdev,
 
 	PM8001_CHIP_DISP->chip_post_init(pm8001_ha);
 
-	if (pm8001_ha->number_of_intr > 1) {
-		shost->nr_hw_queues = pm8001_ha->number_of_intr - 1;
+	if (pm8001_ha->number_of_intr > PM8001_PRE_VECTORS) {
+		shost->nr_hw_queues = pm8001_ha->number_of_intr -
+				      PM8001_PRE_VECTORS;
 		/*
 		 * For now, ensure we're not sent too many commands by setting
 		 * host_tagset. This is also required if we start using request
diff --git a/drivers/scsi/pm8001/pm80xx_hwi.c b/drivers/scsi/pm8001/pm80xx_hwi.c
index 9d17beeea222a..5b97578b2f379 100644
--- a/drivers/scsi/pm8001/pm80xx_hwi.c
+++ b/drivers/scsi/pm8001/pm80xx_hwi.c
@@ -4364,7 +4364,8 @@ static int check_enc_sat_cmd(struct sas_task *task)
 	return ret;
 }
 
-static u32 pm80xx_chip_get_q_index(struct sas_task *task)
+static u32 pm80xx_chip_get_q_index(struct pm8001_hba_info *pm8001_ha,
+				   struct sas_task *task)
 {
 	struct scsi_cmnd *scmd = NULL;
 	u32 blk_tag;
@@ -4383,8 +4384,12 @@ static u32 pm80xx_chip_get_q_index(struct sas_task *task)
 	if (!scmd)
 		return 0;
 
-	blk_tag = blk_mq_unique_tag(scsi_cmd_to_rq(scmd));
-	return blk_mq_unique_tag_to_hwq(blk_tag);
+	if (pm8001_ha->number_of_intr > PM8001_PRE_VECTORS) {
+		blk_tag = blk_mq_unique_tag(scsi_cmd_to_rq(scmd));
+		return blk_mq_unique_tag_to_hwq(blk_tag) + PM8001_PRE_VECTORS;
+	}
+
+	return 0;
 }
 
 /**
@@ -4423,7 +4428,7 @@ static int pm80xx_chip_ssp_io_req(struct pm8001_hba_info *pm8001_ha,
 	ssp_cmd.ssp_iu.efb_prio_attr |= (task->ssp_task.task_attr & 7);
 	memcpy(ssp_cmd.ssp_iu.cdb, task->ssp_task.cmd->cmnd,
 		       task->ssp_task.cmd->cmd_len);
-	q_index = pm80xx_chip_get_q_index(task);
+	q_index = pm80xx_chip_get_q_index(pm8001_ha, task);
 
 	/* Check if encryption is set */
 	if (pm8001_ha->chip->encrypt &&
@@ -4563,7 +4568,7 @@ static int pm80xx_chip_sata_req(struct pm8001_hba_info *pm8001_ha,
 	u32 opc = OPC_INB_SATA_HOST_OPSTART;
 	memset(&sata_cmd, 0, sizeof(sata_cmd));
 
-	q_index = pm80xx_chip_get_q_index(task);
+	q_index = pm80xx_chip_get_q_index(pm8001_ha, task);
 
 	if (task->data_dir == DMA_NONE && !task->ata_task.use_ncq) {
 		ATAP = 0x04; /* no data*/
-- 
2.53.0



