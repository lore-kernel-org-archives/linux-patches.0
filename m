Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868641;
	b=d20PA0MDE47weM/fX6b3YlLK2k6kJ6gNesIAo5JeVdSCjweax4M8qbojlh61b7N1XTVc
	 5j/Ng8UYPYJZIKJ8a2bZuv8mNkDrBuVqEbF0BjthtcMY8eYRCEKMRlYtMHf5Ljye3RxYB
	 LVQDkBQUoWHTvUJmZDHW2kVivr5NKRsRIBnhbTfCy+9VVr2aAWsgkxWmdadqmgICBn3rW
	 Y62Bb8Ip91V6av8WPV4iEYv2RWTCfLPCIla1jrmu+hvQznQhOMXGwll1Ud9If71jkJSp3
	 QNai77oC1JbC0mcQlHGslmQ0+pnqy/Th4uTqPRL8+4udZLdQD8/TnmO1Ry3LsfQeI0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868641;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RJjyaAffZlkTEYX7TyCMo31FWOjFciD8E+LXohWuMo0=;
	b=RhcOO3OEvF/1eba3i/Cqu5TIoSRsJbjlafrLEoAauVOtz6LyNvcdtsMN9SovAC28m5f/
	 D1jbMulhI1eNBPI35rNE/JI0vwMgz4WDJwe0HPMqnQ8UvZcrNNnWosE1IyBM2TNK4JfzW
	 iJkYyzXTPJaN5wX/M9Cb2D0NH0h/D3synZUY/Tfc8eyb5sZgF6Wkgop5vFvicCWu+7Vfw
	 9eYmIc19B7ZoUaonspYtyfHGI0hq+wZQuQUYo+Bok0C03OdN7q4pVe41tBmvfBSnOGLfZ
	 cZSjrLNuhzooWQBQcq8VW2TV1Jg0wlwEQ1MFEoUv3+FMD8/zK2/C9kzjKEq22qg5Mag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pqpxR6cO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577B9606A31A;
	Mon, 21 Dec 2026 15:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pqpxR6cO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA73F1F000DA;
	Mon, 21 Dec 2026 15:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868641;
	bh=RJjyaAffZlkTEYX7TyCMo31FWOjFciD8E+LXohWuMo0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pqpxR6cO7FB3OO/+K7QbOvBRYAp8tIwCNOemvKls9VefGLLRXfaFmBCOSCisjIsjK
	 W3DxmJnpI5sBiN3JxK9crksw7r2C9FV49Z5U6R2VxwLU3RLnvz/78/WRvitpoCfYHV
	 je1zU69x+Qi46r5kYDJCwXryM6PKjczXKZSCZgxU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xun Ng <tianxun.ng@bytedance.com>,
	Emil Tantilov <emil.s.tantilov@intel.com>,
	Samuel Salin <Samuel.salin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>
Subject: [PATCH 7.3 033/359] idpf: ignore Tx timestamp replies once removal has started
Date: Mon, 21 Dec 2026 16:48:53 +0100
Message-ID: <20261221155106.780562625@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Tian Xun Ng <tianxun.ng@bytedance.com>

commit e2f982de55b0eeeb8df05412f39158c169ea99e2 upstream.

On remove, idpf_vc_core_deinit() keeps the virtchnl transaction manager
up until the vports have been torn down, so mbx_task keeps processing
replies while idpf_ptp_release() frees the Tx timestamp trackers. An
async VIRTCHNL2_OP_PTP_GET_VPORT_TX_TSTAMP reply handled in that window
reaches idpf_ptp_get_tx_tstamp_async_handler(), which reads
vport->tx_tstamp_caps and takes its lock after
idpf_ptp_release_vport_tstamp() may already have freed it.

Once IDPF_REMOVE_IN_PROG is set, wait for a mailbox task that may be
running a callback before releasing anything, and make the Tx timestamp
callback return when the bit is set. Matched replies to synchronous
transactions are not affected, so the vport teardown still receives
them; mbx_task is requeued straight away for that.

The last patch of this series sets IDPF_REMOVE_IN_PROG on shutdown too,
which would otherwise expose shutdown to the same window.

Fixes: 1a49cf814fe1 ("idpf: add Tx timestamp flows")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xun Ng <tianxun.ng@bytedance.com>
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Tested-by: Samuel Salin <Samuel.salin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c     |   12 +++++++++++-
 drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c |    3 ++-
 2 files changed, 13 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -3204,8 +3204,18 @@ void idpf_vc_core_deinit(struct idpf_ada
 
 	/* Avoid transaction timeouts when called during reset */
 	remove_in_prog = test_bit(IDPF_REMOVE_IN_PROG, adapter->flags);
-	if (!remove_in_prog)
+	if (!remove_in_prog) {
 		libie_ctlq_xn_shutdown(adapter->xnm);
+	} else {
+		/* The transaction manager stays up for the teardown below, so
+		 * async replies can still arrive. Wait for a mailbox task that
+		 * may be running an async callback; callbacks that run later
+		 * see IDPF_REMOVE_IN_PROG and leave the state released below
+		 * alone.
+		 */
+		cancel_delayed_work_sync(&adapter->mbx_task);
+		queue_delayed_work(adapter->mbx_wq, &adapter->mbx_task, 0);
+	}
 
 	idpf_ptp_release(adapter);
 	idpf_deinit_task(adapter);
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c
@@ -550,7 +550,8 @@ idpf_ptp_get_tx_tstamp_async_handler(voi
 	u16 num_latches;
 	u32 vport_id;
 
-	if (status)
+	/* The Tx timestamp trackers are released on remove and shutdown */
+	if (status || test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
 		return;
 
 	recv_tx_tstamp_msg = mem->iov_base;


