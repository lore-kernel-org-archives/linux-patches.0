Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435025;
	b=3uNMGoROEAFfVVm1MvmJBXoBcrzDUbCYXa0rUK1NSdHejqy9xhLzlFAvO1Dc0NxfXnKg
	 6+ighXHY5qygEkBUqgqUqniKMRY8IbkorpPITaSCgRdKqKPCohTO7vZAwSGQNGzlMruEr
	 hYvf0EtCapeQeRlF03Z82pJu35MRnQJeCEJ732fQnVnuR6N5HoFUbI7xLOjrQK+14G/Ii
	 0kAQ5bNN9LXJ5eqP3cl8MwhJdwxwAqctMENHoDreQk3S4rXlhRIG7my+g7sQUCwQBAK5k
	 0uQvoRw8IfAERiagJxanAJx8g6gTR/qSnAhZiOYi98pT3SHveRyf4oY2WgRq0ays1dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435025;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LSiwSj8VgzL31ULk99ip7e78zo3u/QStLHrFqENyYog=;
	b=Ggb4zeET8jQFwYJiITtRsH2Kt9MXjTfgy9weCDB1AV0W7vOCmb58z3PDWCBhczoDngv2
	 u10nDbUqxDkj80arLn/70JrJ48ATk8KFZ5G1j+uPECqa9eU6ULtAdVsDRwU0IvBoBzp+E
	 9VgK8Fu2pDoqMfPxpIVX5Crk0iwTuCbVnz15fBFp2O7Okn4lqUw8Kz2fBP8602eUJNNZ3
	 oa3NPkD9h6OkkumAy4VIfND05mSfdDOng9gM4H41zYtT82stkRYuRhD7vvxOQggJsjQzW
	 aGG5KH0rFLh0x8xHUnb6QM1urA5pU2YkTzi2ph4wN3kmukksFj05SUh/qM0zA02H2mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CRZwVOkV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7847606A327;
	Wed, 16 Dec 2026 15:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CRZwVOkV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F390C1F01574;
	Wed, 16 Dec 2026 15:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435025;
	bh=LSiwSj8VgzL31ULk99ip7e78zo3u/QStLHrFqENyYog=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CRZwVOkVBsI8jnfsAK1kIjMy+x5Bzsq9qhVjaW63rD0o+g5lkjg+rvi1DvZ0feCMK
	 lg08HkqnNAhoj2xPjr4DucYRMXNgqUxclb7hWHNk+d6veXmi1e49xJKw98gXbenY5V
	 L5Sa4cI2p673kOhfV+FVy8eGz4kAtHGuEN4fggaU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zakaria Belkadi <zakaria.belkadi@inria.fr>,
	Mike Christie <michael.christie@oracle.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 7.3 0553/1124] scsi: target: core: Reject emulated data-in commands with a data-out buffer
Date: Wed, 16 Dec 2026 15:44:54 +0100
Message-ID: <20261216145356.379492622@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zakaria Belkadi <zakaria.belkadi@inria.fr>

commit 5024fac61bb1733f07a930ccfda9526be45fc849 upstream.

Some SCSI commands are answered by the target core itself, for example
INQUIRY, MODE SENSE and READ CAPACITY. Their handlers copy the reply into
the command's data buffer. They do not check whether that buffer was
submitted as data-in or data-out.

With vhost-scsi, the guest chooses the direction, and the host takes the
pages of a data-out buffer for reading only (no FOLL_WRITE). A guest can
therefore send INQUIRY with a data-out buffer, and the host writes the
reply into pages it was only allowed to read.

Fail such a command before the handler touches the buffer. The check is
added to every handler that writes a reply. pscsi_complete_cmd() cannot
return an error, so it skips its MODE SENSE fix-up instead. Handlers that
only read the buffer (MODE SELECT, UNMAP, ...) are not changed.

This is analogous to CVE-2026-99587, which was fixed for libata by commit
a4845f077415 ("ata: libata-scsi: reject data-in commands with a data-out
buffer").

Tested on v7.4-rc3 with a vhost-scsi LUN. Before the patch, the INQUIRY
succeeds and the buffer is overwritten. After the patch, it fails with
CHECK CONDITION and the buffer is unchanged. Normal use of the LUN still
works.

Cc: stable@vger.kernel.org
Fixes: 05d1c7c0d0db ("target: Make all control CDBs scatter-gather")
Signed-off-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>
Reviewed-by: Mike Christie <michael.christie@oracle.com>
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/target/target_core_alua.c  |    8 ++++++++
 drivers/target/target_core_pr.c    |    4 ++++
 drivers/target/target_core_pscsi.c |    5 +++--
 drivers/target/target_core_sbc.c   |    8 ++++++++
 drivers/target/target_core_spc.c   |   24 ++++++++++++++++++++++++
 drivers/target/target_core_xcopy.c |    4 ++++
 6 files changed, 51 insertions(+), 2 deletions(-)

--- a/drivers/target/target_core_alua.c
+++ b/drivers/target/target_core_alua.c
@@ -63,6 +63,10 @@ target_emulate_report_referrals(struct s
 	unsigned char *buf;
 	u32 rd_len = 0, off;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	if (cmd->data_length < 4) {
 		pr_warn("REPORT REFERRALS allocation length %u too"
 			" small\n", cmd->data_length);
@@ -144,6 +148,10 @@ target_emulate_report_target_port_groups
 	u32 rd_len = 0, off;
 	int ext_hdr = (cmd->t_task_cdb[1] & 0x20);
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	/*
 	 * Skip over RESERVED area to first Target port group descriptor
 	 * depending on the PARAMETER DATA FORMAT type..
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -4167,6 +4167,10 @@ target_scsi3_emulate_pr_in(struct se_cmd
 	u8 sa = cmd->t_task_cdb[1] & 0x1f;
 	sense_reason_t ret;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	/*
 	 * Following spc2r20 5.5.1 Reservations overview:
 	 *
--- a/drivers/target/target_core_pscsi.c
+++ b/drivers/target/target_core_pscsi.c
@@ -600,9 +600,10 @@ static void pscsi_complete_cmd(struct se
 
 	/*
 	 * Hack to make sure that Write-Protect modepage is set if R/O mode is
-	 * forced.
+	 * forced. A data-out buffer may contain pages taken without write
+	 * access: leave it alone.
 	 */
-	if (!cmd->data_length)
+	if (!cmd->data_length || cmd->data_direction == DMA_TO_DEVICE)
 		goto after_mode_sense;
 
 	if (((cdb[0] == MODE_SENSE) || (cdb[0] == MODE_SENSE_10)) &&
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -38,6 +38,10 @@ sbc_emulate_readcapacity(struct se_cmd *
 	unsigned char buf[8];
 	u32 blocks;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	/*
 	 * SBC-2 says:
 	 *   If the PMI bit is set to zero and the LOGICAL BLOCK
@@ -82,6 +86,10 @@ sbc_emulate_readcapacity_16(struct se_cm
 	unsigned char buf[32];
 	unsigned long long blocks = dev->transport->get_blocks(dev);
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	memset(buf, 0, sizeof(buf));
 	put_unaligned_be64(blocks, &buf[0]);
 	put_unaligned_be32(dev->dev_attrib.block_size, &buf[8]);
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -769,6 +769,10 @@ spc_emulate_inquiry(struct se_cmd *cmd)
 	int p;
 	int len = 0;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	buf = kzalloc(SE_INQUIRY_BUF, GFP_KERNEL);
 	if (!buf) {
 		pr_err("Unable to allocate response buffer for INQUIRY\n");
@@ -1060,6 +1064,10 @@ static sense_reason_t spc_emulate_modese
 	int ret;
 	int i;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	memset(buf, 0, SE_MODE_PAGE_BUF);
 
 	/*
@@ -1238,6 +1246,10 @@ static sense_reason_t spc_emulate_reques
 	unsigned char buf[SE_SENSE_BUF];
 	bool desc_format = target_sense_desc_format(cmd->se_dev);
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	memset(buf, 0, SE_SENSE_BUF);
 
 	if (cdb[1] & 0x01) {
@@ -1273,6 +1285,10 @@ sense_reason_t spc_emulate_report_luns(s
 	u32 lun_count = 0, offset = 8;
 	__be32 len;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	buf = transport_kmap_data_sg(cmd);
 	if (cmd->data_length && !buf)
 		return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
@@ -2273,6 +2289,10 @@ spc_emulate_report_supp_op_codes(struct
 	if (!cmd->se_dev->dev_attrib.emulate_rsoc)
 		return TCM_UNSUPPORTED_SCSI_OPCODE;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	rbuf = transport_kmap_data_sg(cmd);
 	if (cmd->data_length && !rbuf) {
 		ret = TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
@@ -2382,6 +2402,10 @@ spc_emulate_report_id_info(struct se_cmd
 	u8 *cdb = cmd->t_task_cdb;
 	sense_reason_t rc;
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	switch ((cdb[10] >> 1)) {
 	case 2:
 		rc = spc_fill_pd_text_id_info(cmd, cdb);
--- a/drivers/target/target_core_xcopy.c
+++ b/drivers/target/target_core_xcopy.c
@@ -1016,6 +1016,10 @@ sense_reason_t target_do_receive_copy_re
 		return TCM_UNSUPPORTED_SCSI_OPCODE;
 	}
 
+	/* A data-out buffer may contain pages taken without write access. */
+	if (se_cmd->data_direction == DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	pr_debug("Entering target_do_receive_copy_results: SA: 0x%02x, List ID:"
 		" 0x%02x, AL: %u\n", sa, list_id, se_cmd->data_length);
 


