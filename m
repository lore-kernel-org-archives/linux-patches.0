Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917368;
	b=pTFEjsVntjZMFnvSC3H7ASHjhCcauQhjPGakMBC0lDnAfq0auyGkDaW2Ns3jLz//mnGH
	 vchVQBjHaN4bXSlCDzYTHPJ1RmkIffZ3c0VV0sYGQBytmjBgCsPD5llqZ8rgjz2mkY0ms
	 ePCky7Xj4ME+T6BkutWbcZSIs3I/5xUBnMmlWFroFHuGQqj0e2cud/OJkOjL7F8oispAo
	 3OljAMzAxZ9cR9CI2ZzNUVjojMN5ywsrfzERWuY+sYGN1v2BN3FpsfiDBtN1EoaNGHTBf
	 cIRoI1VQGjfPlseIjA9A5l253qhruq2MekPPqflH59oPwhI312mr7NRsbe2RMuz9bTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917368;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nKXgHuByUlWxblG2KvnXfxpvGxIuf+ukB4tmbsiQTqM=;
	b=dPj68OiMKGMYQTBYu7Tn8dTHN806KQmHmFo1HzOFmiDbtA7VaCd5km5hOnf0cedpH7hG
	 5PzevIa7e07lbtbgS198xxln7ouFfP08I0XpjW31PTI5Z5riOk1AIyHU5QD/ZRNW+Swww
	 AYmzUckzX03jHQUuE1kErSZwU8Ti4paHE+2zZ6e9fwGgG7HVnNCv2+HdhMW4WJLBzp9JR
	 ugSGV1Jx0KGMR8vVgFbmYcMMnabQUsLsNeZ+psWpwFlOwo8RR58xrxQlgD33/yEoaR3xR
	 0IRy5jw0MDgFnk/R5UZ+UdDCmzgPxk7sCeEtRI7gI6wBEBfP1BcwD6i/6mJIIEgAILw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a5H8idB0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CD8606A32F;
	Thu, 10 Dec 2026 15:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a5H8idB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D29B11F0092B;
	Thu, 10 Dec 2026 15:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917368;
	bh=nKXgHuByUlWxblG2KvnXfxpvGxIuf+ukB4tmbsiQTqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a5H8idB05guDHexbNlyS+0MdOmXpeVjRnPORtyFw+b6Hxvm1LiXQqFAqHtUroPDW0
	 pCc6SbaTSGsBCu6VyHf9k2WnVCtVbacgC10F+SqqXofHsCetDtaHQlLG/cJcOBQPsd
	 nM23aDDe//rvxdfGJLQevRYGY++I7UnvYz1TlrbA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 205/443] bpf, cgroup: Keep the skb network offset signed
Date: Thu, 10 Dec 2026 14:36:48 +0100
Message-ID: <20261210134025.586158726@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 3f9780d62dd1112ca15b5ae73568d29d42ccc950 ]

cgroup_skb progs see a packet from its network header. While they run,
__cgroup_bpf_run_filter_skb() moves skb->data there. It assumes that the
network header is not after skb->data. It negates skb_network_offset(skb)
and pushes skb->data by this offset. The offset is an unsigned int.

But ip6mr_cache_report() and bpf_lwt_xmit_reroute() can pass an skb that
has data before the network header. Then the offset wraps. On a 64-bit
kernel skb->data is then far below skb->head.

skb->len has 32 bits and wraps to the correct value, thus only skb->data is
wrong. A read of packet data faults or gets other memory.

Keep the offset in an int. Pull skb->data when the network header is after
it. Otherwise push it, as today.

Fixes: 3007098494be ("cgroup: add support for eBPF programs")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261101190535.1454146-15-alexei.starovoitov@gmail.com
[ sashal: Adjusted the conflict on the offset declaration line, where this tree's older skb->data - skb_network_header(skb) spelling was replaced by the fix's signed skb_network_offset(skb). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/cgroup.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index 2d3c7bb369a10..8247031f92141 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -1403,7 +1403,7 @@ int __cgroup_bpf_run_filter_skb(struct sock *sk,
 				struct sk_buff *skb,
 				enum cgroup_bpf_attach_type atype)
 {
-	unsigned int offset = skb->data - skb_network_header(skb);
+	int offset = skb_network_offset(skb);
 	struct sock *save_sk;
 	void *saved_data_end;
 	struct cgroup *cgrp;
@@ -1418,7 +1418,15 @@ int __cgroup_bpf_run_filter_skb(struct sock *sk,
 	cgrp = sock_cgroup_ptr(&sk->sk_cgrp_data);
 	save_sk = skb->sk;
 	skb->sk = sk;
-	__skb_push(skb, offset);
+
+	/*
+	 * The program sees the packet from its network header on, on
+	 * whichever side of skb->data that header lies.
+	 */
+	if (offset > 0)
+		__skb_pull(skb, offset);
+	else
+		__skb_push(skb, -offset);
 
 	/* compute pointers for the bpf prog */
 	bpf_compute_and_save_data_end(skb, &saved_data_end);
@@ -1460,7 +1468,10 @@ int __cgroup_bpf_run_filter_skb(struct sock *sk,
 			ret = -EFAULT;
 	}
 	bpf_restore_data_end(skb, saved_data_end);
-	__skb_pull(skb, offset);
+	if (offset > 0)
+		__skb_push(skb, offset);
+	else
+		__skb_pull(skb, -offset);
 	skb->sk = save_sk;
 
 	return ret;
-- 
2.53.0



