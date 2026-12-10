Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914638;
	b=OV6mirY5XnLffc4pDFAXQ2BPxsqqYvzy9Ooli3Emfyksw/sBP3uJalUb/GpvFw8vEM2f
	 YKYKrdKG689OSc5XmtSGkYPOaoO9BOCbdu95+/5Nu4x4GC6AjQVyZHfD4YyhMwpO/3NyC
	 gj49lp8OieJW3Aw3P1uxm9tfDBLWDtDUwkFMeH+GDHtEosJ49agHOeYjTcazCkP0MhJx/
	 fa5gQCOsqSc6EqhtVZuGytCrqXesIdOUUvfQgykOwzqBHEqlq0PFiWfdcfJrYbQAkUsuz
	 yNlf1+pPfbrvBpHRf3Prfizi6Y454YoGRYsWfd0RX3Gyh7Bxt3V7mORZpDzEYjJN21Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+66VQNw4V5PT01xFqqWLfgqQXMZm/phhYtPrVvh5SUY=;
	b=xqwin9kndn10FyWQCPh59uJkaor9CgWUTZNn6CFSjC7T8wfSgPxRm6kzmxZv27J3p5qH
	 q81eo/9JH4IRbWgyl5dORlYXu/pud6cx8uV3IqX8pB1Hgi1W+YTIZxMWqBsN7B1pyfMBT
	 xegQLTGuh/3aCC/FV0dLECT05K2h+Q8TAGD2dIf8UEVc3Tck8B9xHGuenOb479Landd/o
	 WQiVSwv52rmFfreQ8+X6shsF7DxHda0effDlwU9kX+EYHytiDtuVwvwz8/SUtbNJL/GfM
	 hLsltWTTK74WkdA9Q5ab/QNHeuL797E4ar6ISvkSotmmDP1NPijaOgohSO+f83wEJkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CH5QVh4U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA56606A31A;
	Thu, 10 Dec 2026 14:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CH5QVh4U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8556B1F0092B;
	Thu, 10 Dec 2026 14:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914638;
	bh=+66VQNw4V5PT01xFqqWLfgqQXMZm/phhYtPrVvh5SUY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CH5QVh4UfmKqxr08U3YkxX34mMxGibHq4Yy0I+QJRlJ92FxuN5bPktOv9VMTLykzR
	 RLVAlVpgoNRMzDUGavNQW2Tm+nblcmjZAS0iNL69UPdWudOg6cTII9XNe7EpjiSoh9
	 2rgQPT57Eo8wX0qD2bPJNMUKhUXipkx1suA+XnDI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jia Jia <physicalmtea@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 338/592] vhost-scsi: do not count PI bytes in the data length
Date: Thu, 10 Dec 2026 14:36:49 +0100
Message-ID: <20261210134040.970233411@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jia Jia <physicalmtea@gmail.com>

[ Upstream commit 1f5bc40e33d8b3e5e3b89047956099b0c19f1d3d ]

vhost_scsi_handle_vq() moves pi_bytesout or pi_bytesin into the
protection sgl and subtracts those bytes from exp_data_len.  The length
passed to TCM is still exp_data_len + prot_bytes.

prot_bytes comes from virtio_scsi_cmd_req_pi.  With
VIRTIO_SCSI_F_T10_PI negotiated, vhost reads that header and does not
check that the CDB is a READ or WRITE.  sbc_check_prot() replaces
data_length from the CDB only when the protect field is non-zero.
target_cmd_size_check() leaves a write's data_length unchanged when the
CDB size is smaller, so a command that does not get that replacement
keeps a data_length larger than the data sgl.

The KASAN report is a MODE SELECT whose header had pi_bytesout set.
The data sgl held only the parameter list.  spc_emulate_modeselect()
walked data_length and read the next physical page.

Pass the data sgl length.  Protected READ and WRITE still take their
length from the CDB in sbc_check_prot().

KASAN reports:

  BUG: KASAN: use-after-free in spc_emulate_modeselect+0x145/0x380 [target_core_mod]
  Read of size 1

  spc_emulate_modeselect
  __target_execute_cmd
  target_execute_cmd
  vhost_scsi_write_pending
  transport_generic_new_cmd
  __target_submit
  target_queued_submit_work
  process_one_work
  worker_thread
  kthread
  ret_from_fork
  ret_from_fork_asm

Fixes: 9f977ef7b671 ("vhost-scsi: Include prot_bytes into expected data transfer length")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261012103954.136698-1-physicalmtea@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/scsi.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index fd9b4f2845244..b8ab7f6642da1 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1293,9 +1293,17 @@ vhost_scsi_handle_vq(struct vhost_scsi *vs, struct vhost_virtqueue *vq)
 		 * vhost_scsi_queue_data_in() and vhost_scsi_queue_status()
 		 */
 		cmd->tvc_vq_desc = vc.head;
+		/*
+		 * vhost_scsi_mapal() maps the PI bytes into cmd->prot_table.
+		 * It maps the remaining exp_data_len bytes into cmd->table,
+		 * which is the data SGL passed to the target core.  Its
+		 * expected length must therefore exclude prot_bytes.
+		 *
+		 * sbc_check_prot() derives the data length for protected READ
+		 * and WRITE commands from the CDB.
+		 */
 		vhost_scsi_target_queue_cmd(nexus, cmd, cdb, lun, task_attr,
-					    data_direction,
-					    exp_data_len + prot_bytes);
+					    data_direction, exp_data_len);
 		ret = 0;
 err:
 		/*
-- 
2.53.0



