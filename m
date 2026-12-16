Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434941;
	b=4CIHYpVh5MOF2YwUHuDfKCQ0wxIeii8geZdovzrF0Jdb+6vZzkUsgQmjWtKPMC9h+H3b
	 6sRHPqo0b8IsyQbM/NDQskagFFRVOQ1nfgFfq5Y5V6BWsmS7parEoqZJEqWWEvA7UiBua
	 VZ/RLx2TFO1Ux4iUuBW0bt0re37C+K5A9lfH6ydNmR7VrjfjQihaqoB7KdHfQpXDxWo8U
	 LB5gyzEUnMarDZ+DhpTjaImhpP7uylh6yW4HWh4Cxcazau1vtPUhD46RxbA/mJneknM3r
	 gvRYYctpiRvUdYD2RE3Rpufy7HhfHMj5/m3xhh9Ne7Xnotu+RauXN4e6WWvu7Pdq70A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434941;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+usgmCpvsUO2ukNylQA1fs7derFBrwXmICYo8gBQQic=;
	b=pITx5wY5j1yoPJiVnhXzSn5YL1I6bKTCZiD2+1cODWGQ37XJxNocurb2F1vFCdDTwsJj
	 EfXpu2wUHrh3tiJspu6Ys24nxx660+Ia5SbD6MNh2xB1u0JJqkPCV6LRzEz+/XhFq9g7z
	 CbguPw3jKbi2OuA5N8LbcEt5bu8N7pSK/ixVpshillOq1Pt85ylrMfsuE80rDp2zwBdzD
	 imd30jHesFzyovPlywmMKJXsQAc2KSQC9cvLe9C6Q0+zLSkAoup7U44IjPTRR6mtLesb8
	 NprUJraexgv+wFZl/VE3RBiqgy4nvZIB6cxNH85SI7arMFrQtBiesB6EO85fd9jx3Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=htr41wRb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6D8606A320;
	Wed, 16 Dec 2026 15:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=htr41wRb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C86581F00936;
	Wed, 16 Dec 2026 15:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434941;
	bh=+usgmCpvsUO2ukNylQA1fs7derFBrwXmICYo8gBQQic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=htr41wRbHyCljPfLQv95vz8VKpnNwLu592as2T0F3Pa/ZB31NIfql7nUpsmCPN8nV
	 erKsySXzB2vlLnOA8rEdaqiJw3bxSvI5VmJn27dlQgFDzRa78IqrycX6yA9BlOSTZV
	 OfNoa3mObDs9HcTMA7DIy+BCtEZFTvUtUsu0T8Lo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	TencentOS Corvus AI <corvus@tencent.com>,
	Jun Yang <junvyyang@tencent.com>,
	Xin Long <lucien.xin@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 7.3 0522/1124] sctp: preserve stream scheduler across outq teardown
Date: Wed, 16 Dec 2026 15:44:23 +0100
Message-ID: <20261216145355.558603184@linuxfoundation.org>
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


