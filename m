Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441374;
	b=jG/zTFXY199YOgbVoiKK2GnRovs7ypIVhn/kvqIBkK/2IY4vH8dQVd9dCXwpCcE+aa0z
	 cJ5sdENSR6oz3dtVuEus31vh8/guvXOtq7hlfxQGGd96bUb+bN2hl0awKzYfbeX5Uehii
	 ZGqJb1yMby4m0H6sUm7yixvFWYVjSVX5rvB2gcU4o3/Lzk8fBZDeW4x9tX1Jyjg9S2zge
	 49TaPooN8u4DQV982J30+mJovqxpdVMqtgXHhmdMaVQ04J4KH1bB9aV9nMgjAtei2AtFa
	 SYLfdzs++v6oRmYopIKhOmA3ou1uBwfJ7qH6C1nG8qT1Yd5KZCIrssbD0bgYIqPFjqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441374;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qOpWPGevZ/M3jCJ8IkEXIir6y8eRgjUXObXGtLZuFng=;
	b=ZOWC7ep9q4Y5nCIvgGBbQsoa9asOUR9+600PESoMvHQeD5+E3tnqNlZ/KwdHyqlmusfF
	 iLVisQ/1XTrUsRc8Syf1HyU49POP3hxfUnkadz8tixHOltmM5nZNEhmN4Qbh18QEoUTae
	 tNJFZWGZlbLiA2FqFOLVJ9fvmlXaYKoTDQKlI+TxkKGe6bDfL0wA1UEni+GYIVvIcjn1n
	 XxgSNir9VN5KIZIEelrIyhqBT+EI8Bs8bFL8Ptzm7zWdnoAwrt1+b7QYWutIwEbtqfCGd
	 08QwFgWFsj7uYEe5Oqu8yMvMfSpm8aMMl3aVscXxJeOCETuO1HgU2bDcmB/CbIARoLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KtUxGVn5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6C2606A31D;
	Wed, 16 Dec 2026 17:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KtUxGVn5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64BD91F01566;
	Wed, 16 Dec 2026 17:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441373;
	bh=qOpWPGevZ/M3jCJ8IkEXIir6y8eRgjUXObXGtLZuFng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KtUxGVn5yoCi5gbK80D0flY9NsxQ9pbdXp91amJOHyELzGHpDWZufPmPgx5NN+e5H
	 w3OYzc+HWIpjt6IwoqxfOB6FStgEIbJITGcWDZ8zmrc5SUTy0+SJg17s1f0teAFJxB
	 slTwFtEKQ2OPNO69DZiNfxbUpSEyHQWbLzvebalE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	TencentOS Corvus AI <corvus@tencent.com>,
	Jun Yang <junvyyang@tencent.com>,
	Xin Long <lucien.xin@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.12 402/747] sctp: preserve stream scheduler across outq teardown
Date: Wed, 16 Dec 2026 15:47:52 +0100
Message-ID: <20261216145316.886077669@linuxfoundation.org>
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

From: Jun Yang <junvyyang@tencent.com>

commit d1be830de8cbce6122f32ac968ae20591a35043b upstream.

sctp_outq_init() clears the installed scheduler when it reinitializes
an outqueue after teardown. The streams still have scheduler-specific
state that the old scheduler needs to release if the scheduler changes.

Initialize the queue counters and flags individually so that
sctp_sched_set_sched() can use the installed scheduler. A new
association is zero-allocated and starts with the socket's default
scheduler as before.

When the socket default matches the installed scheduler, streams retain
their PRIO priorities and WFQ weights. FC and WFQ also retain fc_length,
including bytes charged for purged chunks. Those chunks were queued on
the stream and the accounting converges as new data flows.

Fixes: 5bbbbe32a431 ("sctp: introduce stream scheduler foundations")
Cc: stable@kernel.org
Reported-by: TencentOS Corvus AI <corvus@tencent.com>
Link: https://lore.kernel.org/r/20261104105507.62743-1-juny24602@gmail.com
Signed-off-by: Jun Yang <junvyyang@tencent.com>
Acked-by: Xin Long <lucien.xin@gmail.com>
Link: https://patch.msgid.link/20261117110459.44083-1-juny24602@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/sctp/outqueue.c |    7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

--- a/net/sctp/outqueue.c
+++ b/net/sctp/outqueue.c
@@ -190,9 +190,12 @@ static inline int sctp_cacc_skip(struct
  */
 void sctp_outq_init(struct sctp_association *asoc, struct sctp_outq *q)
 {
-	memset(q, 0, sizeof(struct sctp_outq));
-
 	q->asoc = asoc;
+	q->out_qlen = 0;
+	q->error = 0;
+	q->outstanding_bytes = 0;
+	q->fast_rtx = 0;
+	q->cork = 0;
 	INIT_LIST_HEAD(&q->out_chunk_list);
 	INIT_LIST_HEAD(&q->control_chunk_list);
 	INIT_LIST_HEAD(&q->retransmit);


