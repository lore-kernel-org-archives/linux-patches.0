Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443301;
	b=lqacf/tkkVnJ2jdoHsM1crd8iara8cyiPY4idYayoHzV4MXOWemPr75Vx1JremT/ib7c
	 f9KWE78/3RBSwBOWIiyItMxNRY0LiidVOWCH7QVvY2nZSeDMxAXBKtM4VCsOPZM3CTCdy
	 /6gIrAoQcSwfftajtgs8uyb+6NR9FiTfHy3NXps5gSPZlvwZILte7DpRVWEpme5eLV6ZW
	 4HS7x8+7Air4hAsZ5SQ5YRCFz/w9qRP7Jp++A0W3GqjNpRhKZrFXhT/5tk1QRjryJrtqf
	 pjqLOkOiiqWRF74DrgUsAXYhqstWn/mgu/Yf+vEcYgOHvLTRmzFRkLPQr+E1lTvdVMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443301;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5S61gdPrZoEcWSnIK/sUuCRfHhNe/XlxrePNhmDrVSU=;
	b=mSvmM7iiAJm83RyPjcxLd/ZQfL+Wh4Fk0cPdslom9N84NPzH2vOgAV96weICbIp/94Ws
	 zDIy+O4Fgd9pA9UUPplJ1mEzUZOFf2P2LmEKKitk9xxYkisnzGL0g1D4tO7jyEamQu4rl
	 KFkLJH07quKMOLIMse64/Gu9mGD9OxHyEMHIfcUq+PJRVhy71v530A8cBmyKacXHc5h/S
	 cljwgRn+iyIQUyABlrgcSsYrdCKpP99v9QoiiP+lYSg4iohqyUP2ccvgFZ6XPjJmkLbPx
	 zYm71w0hP9kfTCedUGoLcpOXOjjqqFcqDQ/XFCUCvufJxrWXqsZ00r1QOOOkPcRuh1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RrFIxNl1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62A0606A320;
	Wed, 16 Dec 2026 17:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RrFIxNl1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014C11F00936;
	Wed, 16 Dec 2026 17:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443301;
	bh=5S61gdPrZoEcWSnIK/sUuCRfHhNe/XlxrePNhmDrVSU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RrFIxNl1hVTX0kqJng1RVf3pwwbt8K75r/QlZnBQf3oWTZpefvXJYRd/6XZ+C7WnD
	 3+cSUC2eJ8a9Rztn1U9Wi8t6pjZgl+2S57uidcEQ3zKOhUzN/398XYWkssMCW234d8
	 tFynmmNOE0QjzUIdGLWMXQ2uDiXqkH5CClWcSsP8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.6 338/631] scsi: core: Clear cmd->flags for terminal queuing error
Date: Wed, 16 Dec 2026 15:48:34 +0100
Message-ID: <20261216145303.096608100@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1827,8 +1827,7 @@ out_put_budget:
 		break;
 	case BLK_STS_AGAIN:
 		cmd->result = DID_BUS_BUSY << 16;
-		if (req->rq_flags & RQF_DONTPREP)
-			scsi_mq_uninit_cmd(cmd);
+		scsi_cleanup_rq(req);
 		break;
 	default:
 		if (unlikely(!scsi_device_online(sdev)))
@@ -1840,8 +1839,8 @@ out_put_budget:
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


