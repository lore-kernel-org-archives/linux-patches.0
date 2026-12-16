Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438801;
	b=c+lsxI6l1hhBRuHkBspph9BDprLXv7HscCfxVENgtD/sRonmt0TeYyEP0xFjxQTJpvX4
	 5XB17TjVpnfOWrAvoaTM8lXN+3zPUSJDo8OQ2bXKdBF57qAmSR99QsUyDV0RlX810nGkr
	 FZPDpXMspNIvXLtONeRinDi+3FV6h0lWz0n4hyR+ZoiAMDCsnFawqTP7NH3kQ8vPwrGZa
	 q+eJdJlP3KlMjjtoKJqk38cI9invUbqgmva0mclkBu5/43B4CFuMoO69zCYhgUSNNhGdq
	 3sC+/CB5wbygswpAP0BzI+8SGTUSP9f1wgZVX0QRchteC7darVaYpIk9nHUaTcRCJog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DJigSpnRZKyHjIaMKFVm2QQNxn3QeINDSM7EoRd46cc=;
	b=fwACG8nyO6LpGjzW7LCAc3Td0ie9F5w1jXuO2i7adrcyI4agHCIyuncguoxeoY4s5KN3
	 51HSCSsAcTDBBZem04RllnyQOcQToxpWTV9ADWvnDG26RmjljmEabPuH3bDNd3hd66i9Y
	 yEVFrJlaeF5f0IFFuosqf7TzacVe+D4hzYvrA3dvoC+G40flZnQ+mrsmZj2AMXEnbloZF
	 /qbHVaWBRJYI8HKdU+/B1m093fpkmwQYxdKWG6B8ilESwBZhL4s/I9ii7vcanbqGzTrby
	 bAvlsZHa8PD4UZNeuHRBfle88PPD5oI9ers9UlgsB7tGZh3T3lNKBYP64kNnbzPrIow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PauB1R+B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F01E606A321;
	Wed, 16 Dec 2026 16:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PauB1R+B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42271F00936;
	Wed, 16 Dec 2026 16:33:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438801;
	bh=DJigSpnRZKyHjIaMKFVm2QQNxn3QeINDSM7EoRd46cc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PauB1R+BnpFiFlqzTb9NykRYbFdr4vwLFAC1M1wo//mJOxBc4HfPHVQS3+dYwcHi1
	 OuS4QbB7lrl7UD0ol/uhVRsbCCnIGxLsZHRtrL6jfSO0aT3ChfOxEp84mVEBmGxVpq
	 4HeTG6wKaMTR1CwOwUba4W1kzQqhnM+0DMmEFya8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.18 470/986] scsi: core: Clear cmd->flags for terminal queuing error
Date: Wed, 16 Dec 2026 15:45:29 +0100
Message-ID: <20261216145340.328781670@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: John Garry <john.garry@linux.dev>

commit ef6c90a59d5ca5d2cb3ec02b11b65b3407d36a23 upstream.

If a request can't be queued in scsi_queue_rq(), then we error out with a
blk_status_t code. Such a scenario may be the scsi_device has its transport
offline.

For BLK_STS_RESOURCE or BLK_STS_DEV_RESOURCE, the request may be requeued
in the block layer. For other errors, the block layer ends the request and
so we won't see it again (until recycled).

Normally when a request completes scmd->flags is cleared in
scsi_end_request().

However for the error scenario mentioned above, scsi_end_request() is not
called and so scmd->flags is not cleared. As such, when the request is
recycled we see the old value in scmd->flags.

Fix this issue by clearing scmd->flags in the error scenario mentioned by
calling scsi_cleanup_rq().

Fixes: 54bebe46871d ("scsi: core: Clear flags for scsi_cmnd that did not complete")
Cc: stable@vger.kernel.org # v6.1+
Signed-off-by: John Garry <john.garry@linux.dev>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Link: https://patch.msgid.link/20261130075402.113855-1-john.garry@linux.dev
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/scsi/scsi_lib.c |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

--- a/drivers/scsi/scsi_lib.c
+++ b/drivers/scsi/scsi_lib.c
@@ -1946,8 +1946,7 @@ out_put_budget:
 		break;
 	case BLK_STS_AGAIN:
 		cmd->result = DID_BUS_BUSY << 16;
-		if (req->rq_flags & RQF_DONTPREP)
-			scsi_mq_uninit_cmd(cmd);
+		scsi_cleanup_rq(req);
 		break;
 	default:
 		if (unlikely(!scsi_device_online(sdev)))
@@ -1959,8 +1958,8 @@ out_put_budget:
 		 * we hit an error, as we will never see this command
 		 * again.
 		 */
-		if (req->rq_flags & RQF_DONTPREP)
-			scsi_mq_uninit_cmd(cmd);
+		scsi_cleanup_rq(req);
+
 		scsi_run_queue_async(sdev);
 		break;
 	}


