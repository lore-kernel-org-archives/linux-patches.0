Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911914;
	b=oebmncopzgmxMq9kSP9UY4pc/KW8Sr57GWf2BDpnvOF97eaa7DXpyYzbauWhCw0B3fxC
	 zS5gOYU/ZMm0FlSacleqP2zw+faeny1iVNKsZT1qgsKhXbNhevKu6pqfydyZF37GfwBUP
	 JwOuCSB/KQLVX5lyF3zbCKeVlQEY5MT7vELoX8wqDYBigST0Jm1EXKJRg6j8jxOJlu2MD
	 EAnRi0CulhhStHHx+ajqb4Hn5vyw5+6GgkYN27rcc5sAa+hL0UYaS2x/UF0PtJ0x6127x
	 MHiHSXVZJzN13HImdVvIQI5bjPmmppyyNXoy7LPe3RbmAZw8U+uMaFgMhYHJ8W4sYPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911914;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=19GxYT2hdi2wrrp00HGQurAf/I2PPKHkPwu8PPTM6CU=;
	b=0de/uqCQm64XRikw/VygU3G2U2bZW/9nR11LibiccOHj8SiZ6ZvBQ9eiEvUi5QlClMCq
	 JHBp7LahTyTDCcHsihngwNKjPcXUQk7hYcs7kLEdDy9578WRsayi/OJ4PluQFLy20MEjs
	 oWbBMy/kjqQWSpNYNZ5Zai+w0gNYGnQdYg3tltxjUHByvxZUs9iyvqxgUSBcogi9TWjks
	 +q1OL3CZu5PVG5gIt/mtKFdLA6OyvT0G3HN26/UZsVyJNCBJiPv5dgeuRHcFEhICf+PeD
	 Ca/yqoUglRuMYFkrFQbbk4thKdcVsupi+8++tSpOdj9CIj7qR6Vgn57JLWyDQib0q1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hRkvdmEN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60887606A32D;
	Thu, 10 Dec 2026 14:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hRkvdmEN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B446A1F0092B;
	Thu, 10 Dec 2026 14:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911914;
	bh=19GxYT2hdi2wrrp00HGQurAf/I2PPKHkPwu8PPTM6CU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hRkvdmENo6SZEQddJfTbxqwmcKEl2yuVFVjiyLWDnVkP6Bk2yD7Qwlv9mVzIQL5O7
	 ZZjero5KcYDiFLkJHR+m4MRMEwuwxye+hqgNrKCg8A2f2lOR9041xwF+4tMgB156rc
	 8LI87Bd6qAORkcbYq+Tm6knMTH3xUJohC8k8O1Vs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 101/588] net/sched: dualpi2: refresh head timestamps after trimming
Date: Thu, 10 Dec 2026 14:32:53 +0100
Message-ID: <20261210134034.673930764@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -941,6 +941,8 @@ static int dualpi2_change(struct Qdisc *
 			break;
 		}
 	}
+	WRITE_ONCE(q->c_head_ts, head_enqueue_time(sch));
+	WRITE_ONCE(q->l_head_ts, head_enqueue_time(q->l_queue));
 	qdisc_tree_reduce_backlog(sch, old_qlen - qdisc_qlen(sch),
 				  old_backlog - sch->qstats.backlog);
 


