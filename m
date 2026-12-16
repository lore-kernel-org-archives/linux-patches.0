Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443366;
	b=rGaw+rrDqQ6p34uCNEnKqRnDPQBMY4gqwMMK3JgZDKbneb/7q5jLyeoLUAR+hGs9Nl6X
	 8MVECIEg1HMDYm0TU7rTKMyIjHItBYHQEBDIn81Hh6A4rjrvqLR7roXMjYkrBFgL7Ka2V
	 WyP/uewfs07SXRYIwqBpImDRlxq7pLb84kjxbbf+DQZ4Iiq3r9uUpg/1Q3tgmcwjgq4bh
	 t1J1X9lJWSTyr3myaXTJHKkJmo2K+raosWABSUl1QnVl902ykQsG6gB5xs/wy7zAzbAgY
	 l6tKEQsWfv694JE8UcCB8JWEj6KQy15tcGPvQ//oYQdsJeSNyYINS9fWO3N0pmkFoiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yOlqG3kAp9BaT/Xwl4BbPG4o/jY/9rGziDdnUbXC4YM=;
	b=Bud4Rg1F+Gqpk3xNnNRMmyiWdVDVamburevNCpF0eqN4KIvRjcGCXBHvwAebxnJOiyiW
	 KnJyYrOocM4az6CcnRyLEfu1ptOwIPqEfDk6Nb3XwkRXH82XUPX99iA8EJNGS1zpj+Dus
	 n6dlQmb98kcQFd2fgWwGhOQdiuI6RXcnnj4y8NfothL75LCAILjocBwmRnSAEvKQ7denQ
	 gS4SMwWlGaqOImqoUUbIpb3cNofq1ys7Y9Y0lkw51lToOYyh3XRkOi4rHHcA33T9v9szI
	 Fu3TcZHQMskeTvhheQAs1yhcWti2ua+SXkplAWbtG5IPW2vEyyug7SqwDlpGmJgTnJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lWtlJ+gg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A631D606A320;
	Wed, 16 Dec 2026 17:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lWtlJ+gg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0008C1F00936;
	Wed, 16 Dec 2026 17:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443366;
	bh=yOlqG3kAp9BaT/Xwl4BbPG4o/jY/9rGziDdnUbXC4YM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lWtlJ+ggRThATT589doDzsQis4q1O+wBfTGKBBxtkDRMZVP/HjzwqQHOXrEYD+J3/
	 jx/Fhz49r2zS3tHKty00BQTuoTms8RNoQKcHe4yP8804i8NUz9NnL6qNewZ56wAY9x
	 3wggOJPWwk+z4rc0nmJ+9U7asZn9qKomK3f5OeTM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	TencentOS Corvus AI <corvus@tencent.com>,
	Jun Yang <junvyyang@tencent.com>,
	Xin Long <lucien.xin@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 323/631] sctp: preserve stream scheduler across outq teardown
Date: Wed, 16 Dec 2026 15:48:19 +0100
Message-ID: <20261216145302.698390032@linuxfoundation.org>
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


