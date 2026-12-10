Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912460;
	b=COlPmQFafu1USmA/EvqxQj1LAAJAX2GBaE7gB7oZMEyUe+NtgkaS1Al3lE93UXz4UVbD
	 rBWzrgkLtLvh3DRQa+yv3Wey8B27fWyidcQbAs36f/sB5pU36ORlNFaa1mPN7elv1M11d
	 PMBFzmSLjJnCTw+Zh+kkDq4vmbdILoDl9hgoVV7mMqR682M7fplFDpqfu59MHbXFHNEHT
	 yFFSwvgq8c3dIRj3jWaG/Z8+22Zes2WfU148VoB82Vx4/L+VvHSghCFextBmfkK0xpGDG
	 d0gbqg5X/FV4WWNdQYsUM3i2ZfqP9UUPQnwBupk4luAbJr+CDf3jTulQJ3N+jwwXh6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912460;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g7+zrqrT7xB0aweZpPHoo91hgY8vDQm268DdL4aIUI4=;
	b=IXEt4/dLAW9uWCzwBNHPfEgs8IhhMj/vy2gcReAww7jjAHO6HPshebSu/eTtj1UGDjAE
	 P1s8feEPNtidxURPi7sAJvuFcKrhS0aN8J4dt+GOHaU0XeFTdwZmVdU6IrhmPPyzAg8YE
	 uHBCMV+tzdTKbwc4LeTSMxy/cIj85aZKi4sxatCw79jBW0dx4bJrUAOJx3IR1urkB4WbX
	 g5VDPyp8i/UvpYypq4c2vpJbdcIztkUjLB8jEJO/rscvC26OzbgVJk+hfwXj2DF6T45HM
	 8wUew5vs8t/TDRodwBFtogzb0V3IMM75Ro9z8wDqG6NHcVu5p6JBvYGlb9uyFBI4vmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ipNp7vTf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED08606A31D;
	Thu, 10 Dec 2026 14:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ipNp7vTf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37181F0092B;
	Thu, 10 Dec 2026 14:20:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912460;
	bh=g7+zrqrT7xB0aweZpPHoo91hgY8vDQm268DdL4aIUI4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ipNp7vTfwMh5DvQUVgqhsWaa9SYy7oNwD/Z0zYKmKizLpADM60QRHxrpxZ3tnPooc
	 G3RIsqxbDRNFgdbRMqpoZ1zjygKbLCe1YFDzYFRsn24YHWbyoQ/qqCwdk73x2neS9c
	 8OtkqLDr9+07ZER6QVSO9hz83sNhgFAMNAB67JME=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 323/588] bpf: Set a dst for test runs of lwt_in progs
Date: Thu, 10 Dec 2026 14:36:35 +0100
Message-ID: <20261210134040.308243653@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit c1ca06e48e8848743fd876a1dc6b0f57bc76d23e ]

When an lwt prog runs on a route, the skb always has a dst. To push an SRH,
bpf_lwt_push_encap() reads the device from this dst. But
bpf_prog_test_run_skb() sets a dst for lwt_xmit progs only. Thus the helper
dereferences a NULL dst in a test run of an lwt_in prog.

Set the same dst, ip6_null_entry, for lwt_in progs. When IPv6 is disabled
or not built, their test run now fails with -EOPNOTSUPP too. An lwt_out
prog cannot call this helper.

Fixes: fe94cc290f53 ("bpf: Add IPv6 Segment Routing helpers")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261101190535.1454146-18-alexei.starovoitov@gmail.com
[ sashal: Kept the tree's existing ipv6_bpf_stub check and warning text as context, and applied only the added lwt_in condition. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bpf/test_run.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
index 6e08eadbb1177..170caf6b2b437 100644
--- a/net/bpf/test_run.c
+++ b/net/bpf/test_run.c
@@ -1159,7 +1159,8 @@ int bpf_prog_test_run_skb(struct bpf_prog *prog, const union bpf_attr *kattr,
 		skb->ip_summed = CHECKSUM_COMPLETE;
 	}
 
-	if (prog->type == BPF_PROG_TYPE_LWT_XMIT) {
+	if (prog->type == BPF_PROG_TYPE_LWT_IN ||
+	    prog->type == BPF_PROG_TYPE_LWT_XMIT) {
 		if (!ipv6_bpf_stub) {
 			pr_warn_once("Please test this program with the IPv6 module loaded\n");
 			ret = -EOPNOTSUPP;
-- 
2.53.0



