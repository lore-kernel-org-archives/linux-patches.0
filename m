Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910364;
	b=XcnKUp7Cksszzqu7ojHFiuMtwWZJ4+KOyblP4iAXV99qo956EhHqe+rhnF82XBvW5XOC
	 1JVIgdp4Sqwk7wkjncI/plpDzajjWeSCbJ6F6/21zTkh8h7YpfYIzAQBaZM0pgdsqecDZ
	 K4Vu1uZo9AGUBKxODvw6Gi6b+vHC7oUNZ/UHXWo0JQP9o8CzgBMPH1lojKVYLaAnLElWn
	 ksoI0HKsf2LTJmQgwzggxL//3POJAvO35ZdwumIDWbQZ4KqqW1yHgcux2s3aM8jb+cPEI
	 NYOms4AOMQ3d6CSP38doo8lT2REztmPjT/tHv4PV7ps0C+aW7AB5ju1c9s+nPWFfstg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910364;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b6NS43OZ6AI6S8RNomDQdE8ofYHOkhQInb0nDe5Bj/M=;
	b=kKqHN/6esztFIV+qGIntMp2TS1YRtWKkRKLzv/Nc3BMAnGQv6ZOunVBfzWj4W5k6F2Qv
	 R34Oo7NRCCDFEvyAxWAv4A2M9E7YJ8YCeM+HwWex65gCttAfyIyQymosCusOFSM1nr9co
	 wJZid04FM2iEh108+BZOG9iHC01SmyEuoxiIhaMGIn68Kk+0ID5siztQpcaYpODE//6aJ
	 BwslGZM0s0nE5pL/Vqxt3IT9OmENvD0jGB4V/cPr/tWuyHDkELlOKYT3o9VEzWOpBEo96
	 +e8Q5mrhJlIXjQxxTGSRoFt09JaKjLR89ilGa6v56R4ZLDjoc90plmhuldC334KCp6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=seeqf+YL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1412606A327;
	Thu, 10 Dec 2026 13:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=seeqf+YL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FE881F00936;
	Thu, 10 Dec 2026 13:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910363;
	bh=b6NS43OZ6AI6S8RNomDQdE8ofYHOkhQInb0nDe5Bj/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=seeqf+YLMbJsszUag2t/SpjQBH6mq0rPC5EkFWUcEv4FpzeKaZo6yooWLeBtRxUAP
	 vI9OeRVTvQQRQZvvcn7p2gicdrrcnYSBAO0ekCSOhZZus06ACcnbccQFBkNMWgWm04
	 Nthu62ePmem3+zt/COYvz971cGQvQ6M/HCM0qPjY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 087/509] net/sched: dualpi2: refresh head timestamps after trimming
Date: Thu, 10 Dec 2026 14:33:54 +0100
Message-ID: <20261210134025.673118367@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Zhiqi Zhang <zhiqizhangg@gmail.com>

commit ba7511b9196fc722204d174743ba71c6b70cca36 upstream.

Reducing limit or memory_limit in dualpi2_change() removes packets with
qdisc_dequeue_internal(), bypassing the timestamp refresh performed by
dequeue_packet(). The cached c_head_ts and l_head_ts can therefore refer
to a packet that has already been removed. A drained queue keeps a
nonzero timestamp and reports an increasing delay; a partially trimmed
queue reports the delay of its old head. These stale delays are also
used by the PI2 controller.

Refresh both cached timestamps from the internal queue heads after the
trim loop, while still holding the qdisc tree lock. head_enqueue_time()
returns zero when the corresponding queue is empty.

I identified the issue and reviewed the fix. OpenAI Codex assisted with
root-cause analysis, the fix and changelog, and automated validation.
Local regression checks on arm64 net-tree kernels in QEMU pass three
controls and fail eight trimming checks before the fix; all 11 pass
with the fix. The tests use real AF_PACKET traffic in an isolated
network namespace with HFSC shaping, without fault injection.

Fixes: 8f9516daedd6 ("sched: Add enqueue/dequeue of dualpi2 qdisc")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
Link: https://patch.msgid.link/d6273ba14831fb2e63413a0c532ccc716512de78.1795573222.git.zhiqizhangg@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/sched/sch_dualpi2.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/net/sched/sch_dualpi2.c
+++ b/net/sched/sch_dualpi2.c
@@ -938,6 +938,8 @@ static int dualpi2_change(struct Qdisc *
 			break;
 		}
 	}
+	WRITE_ONCE(q->c_head_ts, head_enqueue_time(sch));
+	WRITE_ONCE(q->l_head_ts, head_enqueue_time(q->l_queue));
 	qdisc_tree_reduce_backlog(sch, old_qlen - qdisc_qlen(sch),
 				  old_backlog - sch->qstats.backlog);
 


