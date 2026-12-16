Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441430;
	b=MzDi9iQKWaO/7/k6OHlVs+wzT9CmsJ5pxdKiwCEqZMzCPIvy34zIziHSjlTIbOD3q0GN
	 5Ay6uHLQIvR5Vjf3MIBbvThtyLP6d346hMN0r2lEz4dCQD3Wr6fyIdsTuFyxaDGaKi055
	 c+bAmQcL+9N0vE4rZXOrDaRjh55zKNcT+lkd5dXFYB5j+qesM6jezQZ/qaGaxCsy20aPK
	 RmJId/Kpsag5hDMveo4OlBwjYRXL2siFyvUGLxc/ex1vjwNrttgjlM2zT/rYjSzPh5/IN
	 htM2Yy6GN7XkCbq/xdlLo//MgmeVtehD1UZue5s3RRVt6iLPaUBVOBXEyKSOnZez/Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R10nz9PbMwDJkTC5XuDz27TqGpH2GHFar9JkYw1fsKI=;
	b=pjmwoZtQt5Q5ePJwE5fpEojuW09TaVy3OSR0V65ILFgJcNPrB4Y5xbh558aQJhvq60fa
	 uPxnQvsilqFNBmVIdv+azPtj3TNH6F2VLWZPxS+g/ZWaLaML3L/vvcq7/L009Y/fHuEx1
	 77GVtTBjhPx9cIEAssRk5mstNf/ad1qkxr3zNY+cGJvFWuhVvaSVzJlz/bHCqgVP6T+b9
	 xLBtEb0S5aaQXnnKYDE12ZhYV1vRxKs2oiK5NXfwHXd6YjoFsCaxEpjP9tGHyQdbyogKQ
	 uy4r/2/BJC0ypwW6E27HcGWy7uxnBRgyKRqAixjBGoW3vYREDj/C2f8SMDcIEwqtECA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WGTBPQgf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14859606A321;
	Wed, 16 Dec 2026 17:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WGTBPQgf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FD1E1F00936;
	Wed, 16 Dec 2026 17:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441429;
	bh=R10nz9PbMwDJkTC5XuDz27TqGpH2GHFar9JkYw1fsKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WGTBPQgfvfQkF3h2EvSmFHsWuIrWwhq/othKNpJpQK54qf6/v9H99JqqSVyfeuieL
	 lxhDnctI1r9mTv0+42gIb8g7ND5GHRwNTH4NFxxWmyWEoAE7ElxV21LLPkTTkN4F5z
	 r9ZcP/Vtd+k/SdUGPeAYpAVNGmx3wINqukQeFAOw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.12 420/747] scsi: core: Clear cmd->flags for terminal queuing error
Date: Wed, 16 Dec 2026 15:48:10 +0100
Message-ID: <20261216145317.380062619@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -1912,8 +1912,7 @@ out_put_budget:
 		break;
 	case BLK_STS_AGAIN:
 		cmd->result = DID_BUS_BUSY << 16;
-		if (req->rq_flags & RQF_DONTPREP)
-			scsi_mq_uninit_cmd(cmd);
+		scsi_cleanup_rq(req);
 		break;
 	default:
 		if (unlikely(!scsi_device_online(sdev)))
@@ -1925,8 +1924,8 @@ out_put_budget:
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


