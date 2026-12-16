Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435029;
	b=xIVOrx15tp8ZGIkkLu06AH+EwiVc8hSqOBBqbJo9n8ANZW9Xj4PL0EiOZ+KK2K/8uhqf
	 AOQbrg09hSoH53tUe7Q6UIrhmnOvjVRzEqaRWy4PRr+GQED/+gYQzF9XpxeBRe6HVTbfC
	 T/TtvgWtJpEbV5MPTGOpZ/qVp9/QU2T3EEO7MnjSrBfLe83d1jNTwGoqn/G4G5m+pHPeE
	 N/RO9k/S6E3aWlRVpnAXcPH0MtqIlqv0R1mpcu8pE6o3KmQkXBUn/sdcaKAcPBOeR5UGR
	 zVZxoQXmfgGcU/ILAaodRbKL7qSTwkX7sv+GNq+Pnt03UBlNqAFTGcBhjaPutKAXoMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oZNfjT7nC3jujCQ2Ozyd4Orsk8AkJQel8NdwBsA9Vf4=;
	b=Zmbdeo1ZRDRvVpE647H82eUWJrMMsNkiOZntSbkb001xKIMW1UPFR1M1pJXrS4Jv/WgJ
	 /3IfsDcq1zy710eY5grIZKYCNnpRRTHGv5Ee6vHumVPTTDSuOCXTAO3A0/LqUpTdPpNEu
	 cwfF9c9dObmtMgp8zkjoB8upSLUMpYw35hszNTgP2s6rT4iDEAYVPdSYGFcZisNYBcY5B
	 30ZrqjMsf8bS+JkZV4t0CSrLCKHay60Pgaa3yuwZVeNw8TOy+tk1Rvgk6ZlAJSt8ECqod
	 ncclOZ6vieVo2V0plkDM7/kGcMOJVKuScFGgzU4bLswvjJ57wAGN4nwrFONWXHwXpFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G3NrBive;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077A6606A329;
	Wed, 16 Dec 2026 15:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G3NrBive
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7E371F01562;
	Wed, 16 Dec 2026 15:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435028;
	bh=oZNfjT7nC3jujCQ2Ozyd4Orsk8AkJQel8NdwBsA9Vf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G3NrBive251bdWJkCvhjJRLZ9oxAAWAt9KXUCbwXuvmYYXzb51mDCC9/0dJaaUjji
	 Cmxx8Oa8LZoyTxABpFmPXUohV2iWW3yj/FLwGYxr8nYSJeZBKsIoW8wXxDfORjNuXv
	 IYsuwiRlTZx8hW7RxhgGtv2Gao07GK7Oiramr2AQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 7.3 0554/1124] scsi: core: Clear cmd->flags for terminal queuing error
Date: Wed, 16 Dec 2026 15:44:55 +0100
Message-ID: <20261216145356.405696506@linuxfoundation.org>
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
@@ -1952,8 +1952,7 @@ out_put_budget:
 		break;
 	case BLK_STS_AGAIN:
 		cmd->result = DID_BUS_BUSY << 16;
-		if (req->rq_flags & RQF_DONTPREP)
-			scsi_mq_uninit_cmd(cmd);
+		scsi_cleanup_rq(req);
 		break;
 	default:
 		if (unlikely(!scsi_device_online(sdev)))
@@ -1965,8 +1964,8 @@ out_put_budget:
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


