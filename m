Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433532;
	b=wVFBsIY1+Hgc5vwk+jJIetGuwajjU9vX3LG8/uljFJfjJEqtY6CZB4/syd0pJLfJK1fw
	 i8KaDDRngbmhAd15U4SpoBIXnyZHl2q/lQKHP7U1oYr04PkpJCf6Ng7kQ/JHWi3jM9sRA
	 y1M0U32OTBQwWB0/tHwcugnUeUqbun6D7nI0HACXH8hOVvW/2+RFzjeGq+L+7zy+DcobJ
	 Ej0vhC+sjsJuJpD9QB3GQkamSXRiIiLWQrPmLptOmlAvPFtbsHEdCcTqBuG4w1kI6eE2j
	 Rh2q4eY4doJEtYHGUEQimgdsy/mHMc6Hbw0Le53Y/ehOyhheI1+R10F3XwDvlA1RFfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1lqnfkNrY/YInjY+ES98DUvRkhxZyIYcbZNmcPDyo2U=;
	b=hoa3ee+tk6KRy3nW8as/m8qRxsrQK5FjlHIDVQhluy38xWrUZA3ynMax9ciAiVzdLC9X
	 6xJUwa5+TZYl+rmxNHKOpnTF8dFmY736ci9upgIdp2KsdQ5r3THHIRrija+BtMumFNJoS
	 GH8QYuWbDSdmQHi3HmxiEcoWMIOLRcehbbzkaw6uperX4+XyO0YkJH4u/39Dp2vsRypek
	 D7fr1hKxSYN3qQCIsNLhTeND7UZzlTJp78tgTua5s+CBcv0CSS+aH6ds05mWpfKdkwB5b
	 tJWpegNtOOa/ImRFJ8tBzVN85Z1Vo1/oo4pJMuqYkjuGNu+/rbtQ6Zy836mB4WNm9YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O6JNrBH1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD89606A31D;
	Wed, 16 Dec 2026 15:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O6JNrBH1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEC6A1F00936;
	Wed, 16 Dec 2026 15:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433532;
	bh=1lqnfkNrY/YInjY+ES98DUvRkhxZyIYcbZNmcPDyo2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O6JNrBH1D1X2mkcy59JueBOFuWbMzBWTyF+PdhUii6ZYQdrEUSjD1TNCWLg/qwhj6
	 UwRJdEwkjaD3CM8Zhn037MUaJujNzNcbbaFoGWVjKXVxZO6wMoftxijUSH/ImhlKCm
	 ZnVwDy5x9FS/MXbrf+IdeyOUG0znsXlGmJXFRVac=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Houghton <jthoughton@google.com>,
	Jens Axboe <axboe@kernel.dk>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0201/1124] scsi: bsg: Dont copy sense data to user memory when canceled
Date: Wed, 16 Dec 2026 15:39:02 +0100
Message-ID: <20261216145347.565946804@linuxfoundation.org>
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

From: James Houghton <jthoughton@google.com>

[ Upstream commit 2b2bb55990cf1d9dbd59ee326d545798061fce97 ]

scsi_bsg_uring_task_cb() copies the sense data to the submitter's
response_addr with copy_to_user(). It runs as io_uring task work, but
io_uring may also run it with tw.cancel set from other contexts when the
submitting task can't run it: from a kworker when the submitting task
has exited (io_tctx_fallback_work()), or from
io_cancel_local_task_work() when a DEFER_TASKRUN ring is torn down.

In a kworker, current->mm is NULL, and the copy does not reliably fail:
the user half of the address space belongs to whatever mm happens to be
lazily loaded, if any, so up to max_response_len bytes of sense data may
be written into an unrelated process.

Don't copy the sense data when the task work is canceled, and complete
the command with -ECANCELED.

Fixes: 7b6d3255e7f8 ("scsi: bsg: add io_uring passthrough handler")
Signed-off-by: James Houghton <jthoughton@google.com>
Reviewed-by: Jens Axboe <axboe@kernel.dk>
Link: https://patch.msgid.link/20261026215226.3713941-2-jthoughton@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/scsi_bsg.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/scsi_bsg.c b/drivers/scsi/scsi_bsg.c
index e4a65d7a23742..3cf1caad02f70 100644
--- a/drivers/scsi/scsi_bsg.c
+++ b/drivers/scsi/scsi_bsg.c
@@ -43,9 +43,17 @@ static void scsi_bsg_uring_task_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 	if (pdu->bio)
 		ret = blk_rq_unmap_user(pdu->bio);
 
+	/*
+	 * If the request is being canceled, e.g. because the submitting task
+	 * has exited, this may run from a kworker or in a different task, so
+	 * don't copy the sense data to the submitter's address.
+	 */
+	if (unlikely(tw.cancel))
+		ret = -ECANCELED;
+
 	if (scsi_status_is_check_condition(scmd->result)) {
 		driver_status = DRIVER_SENSE;
-		if (pdu->response_addr)
+		if (pdu->response_addr && !tw.cancel)
 			sense_len_wr = min_t(unsigned int, pdu->max_response_len,
 					     scmd->sense_len);
 	}
-- 
2.53.0



