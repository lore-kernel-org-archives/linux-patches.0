Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438734;
	b=milZN+qMpRzvX3v3+fvuezDE9hRee6jqws9QiroovF2TJpVIeVDX5LsnlLDQOnQa5WT4
	 I2J7y8kZx2CDSWxDU1gPBimlNvNXjG7Xn2WI4/J+6HnfbdTO1zoPwKbCLwjf/3vsLQx9o
	 6q8bTGM++Hlgsy5yLBufIJgYJJD+Lilq8ADwIhgHPdufngGjlvTvrd+YndJn6S2RD8C5R
	 fblyGE7y0GkIwne2Jco9izMeQ3R3jW6sci2vLYIRcHZYmJupEHDLdjjKtl1t0la4RMGD7
	 Opp6zMcnKcepBMED8XNtP4jFZhKb3uPPsQFxkl5SfhmFONH1/g07iRMkLEjZvdFzjvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438734;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qh+VAagwqbZwGIaJ+MMibfdwJn4N2jq1Z7qvI2uWBZo=;
	b=YAjS9ksJD0/EAawwd/9fY+Z7JMeMOfG6BHIY4twn4fEnIyKiKMXFjqm/iDRbeEQ/au8X
	 Lo77wW2uge515vLZU9V1cpQq9nV+1rwCI6KEnlnEIVBp99aq/siB5Lp7nhqV/X42a7bip
	 BzIo1GoGIk3926PVLwTgsqx795n6A2G2GerR+QCPWFBvhS/U/Wa4coL3caDxmzN2MoeBc
	 AVap1hrQS3i3Z+jUZ89JZQw5VkifuXl4Hsa5/jVOrsHXYWBLzsuB3r2HPuy2bjDPnpVVo
	 QmsYUnklKlPlm5CdgQoeIAW9WEHM528dNxDSPazww8/J0F7Dk6KdwHCOUvn7KWuq8rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O3cdfBDS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18376606A31D;
	Wed, 16 Dec 2026 16:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O3cdfBDS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AEAE1F01562;
	Wed, 16 Dec 2026 16:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438733;
	bh=Qh+VAagwqbZwGIaJ+MMibfdwJn4N2jq1Z7qvI2uWBZo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O3cdfBDSP1RmHC0uT66cIuvwvfB2vPgC+NN91lhFe9aiCobCIdYeDyrAUtC6a8Blx
	 yn5NE3aS2UZgn0yigWSSAgk8yT4e9Z33o40Mt4dtjN40oZqhXT3IrY0Iztqn4ptGBc
	 bu2zz3Hon+mTuLHPv9pgY3GqHNNXz+/39OiJHdto=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	TencentOS Corvus AI <corvus@tencent.com>,
	Jun Yang <junvyyang@tencent.com>,
	Xin Long <lucien.xin@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 449/986] sctp: preserve stream scheduler across outq teardown
Date: Wed, 16 Dec 2026 15:45:08 +0100
Message-ID: <20261216145339.857945871@linuxfoundation.org>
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


