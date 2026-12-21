Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870115;
	b=TqfPpFXYogtDqcvDtSwSkfGnxLLbzblGkcNDwG/A45ohH7julbPMUCs5wr6BbtlbkeCr
	 7Cu3vuJCOA3ZMKBoRvrEYYidUlnI/bRHY0+nk/mW3Y6/l1RguyA0mNFe/pRpSCii8tT+n
	 YCiexdE2EzWZou9ZdXcSPJrcHrMrtoQlm0/TqrLNOr9WbZ96CsKgIOXI1uZNqje17GbDH
	 yt42O2Yn1YsLmhK3RlU0bjPp21BOBFvJstsbJo5bJYZTEmN+KaK8//YvEpkdhlySo3xrM
	 AXUXd2XuwivwNaVYT47hWGzhrB7vxEcJGYU8zUNohMHSpUdpu8sk1P288bCDtGHrKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870115;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c2KqbpJoG7awR8JSAz/tCIjPoiRJp/99BxHCoFVPKmg=;
	b=IB4tCqaJXvOSKPdKG7fn0BPTaRtF6jIKgH+dVKaVATzoW7yUKo76EVJnEgApY58JZ9Ue
	 Fa4wSVjDo6Ma3flGEeIHyjpK0axpmbT3ysat4OWNak5WWZVT7edOHt/zw/UOLqgub3Inn
	 bo0dXLCZmkL1FnFnB6s6n3981cWQI1EgVbWFH9d/2XW4FcGAx6FR8dGeXBWWQG0UUs3ZO
	 VrOSA4jQVo9uauhLDRoIFyGZGAqdQnCrc1E0NbgwyAjLD0HUwEMsZTTHX4DKLUkRgQlwq
	 bR/XYS1dTK16yWO5QbZnMISjrKTeInCBM2xzsGocfg/yyloxE3gVptwlCx6iazkthtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fVIhagz3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31435606A334;
	Mon, 21 Dec 2026 16:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fVIhagz3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9093D1F000D9;
	Mon, 21 Dec 2026 16:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870115;
	bh=c2KqbpJoG7awR8JSAz/tCIjPoiRJp/99BxHCoFVPKmg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fVIhagz3Zk69RruOb9OyXKv4GFKh4Glb/dtfuidXe2t6pYEyHJH6FZXeV/YnmPzE3
	 PbrkcaAUwx9SQlwWDBBz8WJMdktQyoHVUBMXb/sbNKLatyKDqe06VdfKPnIgeBx36V
	 UKIYLiWLwABqv1do+n0f6YEnuYp/kZ05PsS+ZzDE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xun Ng <tianxun.ng@bytedance.com>,
	Emil Tantilov <emil.s.tantilov@intel.com>,
	Samuel Salin <Samuel.salin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 306/336] idpf: ignore Tx timestamp replies once removal has started
Date: Mon, 21 Dec 2026 16:54:07 +0100
Message-ID: <20261221155110.489384419@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tian Xun Ng <tianxun.ng@bytedance.com>

[ Upstream commit e2f982de55b0eeeb8df05412f39158c169ea99e2 ]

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
[ sashal: Adapted the changes to IDPF's pre-libie control queue API with its int-returning timestamp callback. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c     |   12 +++++++++++-
 drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c |    4 ++++
 2 files changed, 15 insertions(+), 1 deletion(-)

--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -3609,8 +3609,18 @@ void idpf_vc_core_deinit(struct idpf_ada
 
 	/* Avoid transaction timeouts when called during reset */
 	remove_in_prog = test_bit(IDPF_REMOVE_IN_PROG, adapter->flags);
-	if (!remove_in_prog)
+	if (!remove_in_prog) {
 		idpf_vc_xn_shutdown(adapter->vcxn_mngr);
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
@@ -556,6 +556,10 @@ idpf_ptp_get_tx_tstamp_async_handler(str
 	u32 vport_id;
 	int err = 0;
 
+	/* The Tx timestamp trackers are released on remove and shutdown */
+	if (test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
+		return 0;
+
 	recv_tx_tstamp_msg = ctlq_msg->ctx.indirect.payload->va;
 	vport_id = le32_to_cpu(recv_tx_tstamp_msg->vport_id);
 


