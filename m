Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384340;
	b=qKfaT8g9G62t17IhaGmn9Yyg7qB65Ot26WEHsM4nFzMwYgpLmxps0WOVjOzw6UEBcsez
	 Shc7wUWmDhb0oUMXju303E0HqOwPysh5/F8cwXixrM7AksjXkQjSDfz/u6SMONrVeuVGl
	 e1HzEbcIDD6OdlKmGUzYL2Tgi2QJkK8AaRn6oPVFhrZBnZwLIki3ZXdud6wZ4V3rT/ck7
	 vsfVghFepo7yynraClDR3oqQNn9stNp+qVDJq5/72a8YQlH+UZsb+KS5ubO+iFFYohk2f
	 ScriETDbyPJWkHZz4+m8Yt0C8CG8TRDSyHASrRnomENOug2quI165X5hLp/GKRxp6Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QIt5rvjEMfdamVZfaqUCw8tOxUVVqITInAKVh7HwWgQ=;
	b=nrJu6j8cbGf6Mj2alZCTjDPSGXVWxniBLG7agwEOlU+o1Z4ldnHn+6wPg2AY69F19oY0
	 zG3KqRUxG8JYFBalZOtZKwF1NQ433wVySUbyZhjZN/K/AUXuiOqvFgVCr7mLHzhUU1hoi
	 sOrYSLLgbeMEyNDvCmopOQ91cOmSuNx3lIYMiAggYu3ztrNskflAH1GMS46V7PdRz+JQM
	 xthboNAk4rZ5IFWDQ2mU08EFmhGJPKhs4omyYZ/toi6QoHXtXsRlOR7zUozLEhHopOsR0
	 zx9igDW86CQem7N3OspM+We6lpEdZYJJ6PYRNBs3oTjSZzfgvL/vivsHgFLWm10SfVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kPsFPqTa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FDD606A335;
	Fri,  4 Dec 2026 11:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kPsFPqTa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2B011F00A02;
	Fri,  4 Dec 2026 11:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384340;
	bh=QIt5rvjEMfdamVZfaqUCw8tOxUVVqITInAKVh7HwWgQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kPsFPqTavY0Bjd2k1C71EOSHPyWSjw6kO9CLy2rcQ1/N8O5dn446nF2XJMGF8gUzb
	 jtj41uZ1cgq11h6msV9BHbTk94kkRRQZl/tWs9S7sYWIytC59C2QMv+dd3uW0KT9z4
	 L9Vwt78lKOm7ENFoBc06AcArdxzFGwQDmC6rKHjI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0066/1167] bpf, cgroup: Keep the skb network offset signed
Date: Fri,  4 Dec 2026 18:51:33 +0900
Message-ID: <20261204100703.801758673@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/cgroup.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index 1fb1831d102ac..0e2e64ce2a630 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -1438,7 +1438,7 @@ int __cgroup_bpf_run_filter_skb(struct sock *sk,
 				struct sk_buff *skb,
 				enum cgroup_bpf_attach_type atype)
 {
-	unsigned int offset = -skb_network_offset(skb);
+	int offset = skb_network_offset(skb);
 	struct sock *save_sk;
 	void *saved_data_end;
 	struct cgroup *cgrp;
@@ -1453,7 +1453,15 @@ int __cgroup_bpf_run_filter_skb(struct sock *sk,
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
@@ -1495,7 +1503,10 @@ int __cgroup_bpf_run_filter_skb(struct sock *sk,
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



