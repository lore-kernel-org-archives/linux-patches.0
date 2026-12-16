Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445039;
	b=4OMMAF10lLgf0sJo03PSl4Q6+6H7KjwNnNfRwQGEXkNsRRNty7b3fbaV4SmQUij83pMV
	 P9urLv6YuhREEBZwmaKVCFqxlrLWF3s0Q6mcnAjIXh5BDTAFx8HAio7jzcYtwlBjcimeP
	 eZ9fN7pCFuGyp/1TnAPJGH44ENZPcix5DnTKPnYtU4b4T97U1hv1f/gaEDrBwqRYLkhBW
	 dP/9XFhsIXeM4pF8Eh1xRASiXYLyOavk4VE+70MxmBUNOTaFQmeJskkntPrCuwpVedtGm
	 k7Iurfj20tcnhCkaUd2vH2/HBZUVfy+4ba2OvTNdQj+zBZMtZCUIM0WM0RK89b1PFwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HZtshwmnE0gj2WnA5QzWJPKmmU1NKvlD3Wc2oHFTZ7k=;
	b=G73CJQUFTC/3FE9uz1vyaEun4CmFamgCB4kLxJeG5Khb1JageXlKq1LMlNeWobyKFRPT
	 2PVF1npbuB5h0W8WYrRseoh1xbIn2hy0CmLSZv7QVCZ2BbZdKWiOoKfIogsjjnxIUf8SO
	 rKv1tdtUwGuX8ri2tO9Zq9MEO6Rftw1gCEwoLUamQ8OI7BIvGHJfeFWNkAlzG+0rW5Z+U
	 gZlUa9U5zVjVeuThaYB4ZhMmMP05FaRpQSAQ7IitZtnokSTlzJ2nIsjPg8qpfbLLphIle
	 BsUujE1OQ4gENXzll+XNrl8ZJeToJyLeBQHO6GZEW3yeZrCeakDLdrrpKRhL8DsscCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BUKse8KB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02400606A326;
	Wed, 16 Dec 2026 18:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BUKse8KB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353961F01569;
	Wed, 16 Dec 2026 18:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445038;
	bh=HZtshwmnE0gj2WnA5QzWJPKmmU1NKvlD3Wc2oHFTZ7k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BUKse8KBNjFecYJgzWUpEKiesYdeTgubaw9jhS847zp92eHwmNzBV4u/tEnCf+JCU
	 mhXQfyVWq5g06+3mHwviY6Ul2nuEtRZun2YdWqu45NM80vWLSRpznpallw97IC+LTk
	 g92NV6u7R9GKGnD/gKA3i5qy9xLnTJLMFB8yi4y8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.1 302/540] scsi: core: Clear cmd->flags for terminal queuing error
Date: Wed, 16 Dec 2026 15:49:19 +0100
Message-ID: <20261216145254.590129690@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -1808,8 +1808,7 @@ out_put_budget:
 		break;
 	case BLK_STS_AGAIN:
 		cmd->result = DID_BUS_BUSY << 16;
-		if (req->rq_flags & RQF_DONTPREP)
-			scsi_mq_uninit_cmd(cmd);
+		scsi_cleanup_rq(req);
 		break;
 	default:
 		if (unlikely(!scsi_device_online(sdev)))
@@ -1821,8 +1820,8 @@ out_put_budget:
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


