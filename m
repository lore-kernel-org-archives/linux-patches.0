Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917427;
	b=4SH9wV97bAdXiLpBs4Ox6DhwEp1HPAai8Zsqrr33fvIxZvgnjbl60ereSJLz9TFaG0Vu
	 COeGy5GKD5c+E9MCHMEUGTRpw18dtVX0zODfBJnB2I+n41eyyxMO8BMmfJWcLQPqPMryG
	 w2WULthkualDk56rAx2Dbu3Gj/dDLyDQdOEPp5EXKqjIHyWvOmijcVzAyVe6FJDEwtdcm
	 0MogPYuz2PWzy33UPc1vccIjyo7bDMXLBrNLNws80bMLAB/rQ6PNUVdjFGsxZkjimfBSa
	 L3VuOCz/zoznsBpXXVzATSgOXA7EKttg9g9SE31rddXRXEi8i6ALTOwnjMk+m17ewaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qZgqD5fDYV+sb21/X4Rf47b4TRVOcQmfqE1mLdJEphs=;
	b=ohu1JWBLWEr4QvrlTkEpwv74asvSAgwEU/9Qd2x3VfXD5VWPmy8kGTX70yfhALvsdgl4
	 oH6qQm5l76G161rv0qqkb81WPzJDrflOerEct40f2oj4IZ553ejS1pZJKaU0fvECV6CGR
	 sG/+mOEDC+8b+xkktpaE9Gj8ymqkrGQFjRlih0MnHkYkc6SoULSACPMqBQdDz3466pjP3
	 H9OuZD0aB0Y41ESG6m39z5DyHZgatmnO4zmp62ToHNbDH6OK58SaE+NHR9ZK6BsK2s2+s
	 PUt38W1tsHaIXajscjim+EAtTEtzANoAw8qkBcKbTEB396zf+W8v9hHhm6xWMxGWI9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zCJRbwlA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43A5606A32E;
	Thu, 10 Dec 2026 15:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zCJRbwlA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2247E1F0092B;
	Thu, 10 Dec 2026 15:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917427;
	bh=qZgqD5fDYV+sb21/X4Rf47b4TRVOcQmfqE1mLdJEphs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zCJRbwlAjmn/xG1dNFPKSZhXRIBbQ9pp4jhg6DngT0WLoAy2YPGcIgfNpT2/cmEdj
	 WbtqiukhX/OWfcSX2pQEcV0Jygx3//f6RxRm7QtRrBKhsc2X6hpoa+vKudfFsKhJvK
	 YTO7C2e1kxbGlqB4yAbPIfEY3KXA5rfhGwzX65Oo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jia Jia <physicalmtea@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 224/443] vhost-scsi: do not count PI bytes in the data length
Date: Thu, 10 Dec 2026 14:37:07 +0100
Message-ID: <20261210134026.098992927@linuxfoundation.org>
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
[ sashal: Changed the single exp_data_len + prot_bytes argument at the vhost_scsi_get_cmd() call site to exp_data_len, since this tree lacks upstream's vhost_scsi_target_queue_cmd() signature. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/scsi.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 516962d53169f..969389082cc30 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1099,8 +1099,7 @@ vhost_scsi_handle_vq(struct vhost_scsi *vs, struct vhost_virtqueue *vq)
 				goto err;
 		}
 		cmd = vhost_scsi_get_cmd(vq, tpg, cdb, tag, lun, task_attr,
-					 exp_data_len + prot_bytes,
-					 data_direction);
+					 exp_data_len, data_direction);
 		if (IS_ERR(cmd)) {
 			vq_err(vq, "vhost_scsi_get_cmd failed %ld\n",
 			       PTR_ERR(cmd));
-- 
2.53.0



