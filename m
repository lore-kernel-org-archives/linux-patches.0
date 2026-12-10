Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917371;
	b=kBd4b+ihksZhg7W5DeYinB5N/S4xI5AQ5Jgur2AossrplGaH5EFxxg2+Vs3bKDnOmBoA
	 llNkZc7mXsZOyXr2+95YKOVHr2EBn9FZlO5w5VXKzAAORGmcpyxx0SXgDIPZ4HxKzcLO3
	 neY+7o7nEQtPCQXPlyLZZ7nBDnUIW1cepHYWFYLKLfMjdLxipf2rjDY6kfZsD7fLJ/Lbg
	 ozFyvFry3LS5pdQF5N21HfgOlWfKX5aIRJjlmC0ROFn0y6cDVk19+RoRPOxU2U00SLZPn
	 3H6KDPxYJjjCoFLdamxio6UmTiRvkfrAbyNAXK13UPxRzaaeHoMJAb9C39x3ZB547hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wkpX0xgs/dSuqWTdCvaEpkV8UgQmM+YbGiQLzmxSS30=;
	b=CopVOc9wj4VpSlvQAkb8v8QIyoYnHy3p89j96zplro9U5wg4CNLgdKwLkOUSy3CnHIxZ
	 /ggbzz0gbyGNW94I9eAjbrg02MGIbUeqvCb35Aln40bikCUYzEtpTO9Ib9VndfRjqnvIn
	 5pbnJISkDZGie8tWtjEqLLf7QVoPXFCWyxMo/Lqrzgk3RAnRs/gc5GNZwu30hOeCETzpG
	 aqam3gZ7bpEqO7X1Z5qXhMJda7Tmzk9ygqf1hEw2ZkGeADrjDKm63dbJi16S4R79k9VpP
	 hg/eRUbpv2xi/4z3rytzfOlnTJGqEPgwcEz/0+xwOZKWkZ2LjURxTcpsS79SzzLUKlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YU9c33TB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C83606A32D;
	Thu, 10 Dec 2026 15:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YU9c33TB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A36791F00A04;
	Thu, 10 Dec 2026 15:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917371;
	bh=wkpX0xgs/dSuqWTdCvaEpkV8UgQmM+YbGiQLzmxSS30=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YU9c33TB6UGchohlg6V6hGMzLnW55u8XMbsMuGzDIp2EW4gDRPQcmYABaSNaII5Ca
	 gSQezgttphlbAiHRzQdDQz5EIo3IvoF+Arb1xEFzqycukKHx0iSEnCqjY/kDiu/3+o
	 jBaluw5CTT89tEEI4HDttwB1mBdUtlx7ipaS+h1c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 206/443] bpf: Set a dst for test runs of lwt_in progs
Date: Thu, 10 Dec 2026 14:36:49 +0100
Message-ID: <20261210134025.616444461@linuxfoundation.org>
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
[ sashal: Kept this tree's existing ipv6_bpf_stub check and its warning text as context instead of upstream's ipv6_mod_enabled(), and applied only the LWT_IN || LWT_XMIT condition change. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bpf/test_run.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
index 9a08795bbf9d3..f001ba6893ec1 100644
--- a/net/bpf/test_run.c
+++ b/net/bpf/test_run.c
@@ -1204,7 +1204,8 @@ int bpf_prog_test_run_skb(struct bpf_prog *prog, const union bpf_attr *kattr,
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



