Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384260;
	b=vTrpDX7+CpUO2j/itvY8lVp9RuBsft7d8QwAKdporDenLwfsOVdk80oxyDBAFK8tsymd
	 tZzKXlkUB1RKSCV+N5OOq21MkLUUZxdAusuyztl8c7XWc2kLVNrN8m+8Qme3t14R5uH91
	 8LBt8AiT4BlMvwT8AIaUgslvMZKKNR016EJWS71N1LcmThSgTICIfLnJjcpEw4wbbUTd1
	 STUzM5biiQZLrphAjELMKm3J3Sidw5ZCMd+2m7kB+G8nfl22xa/hCBUMOHv06/phWjyG8
	 B2uVJBHdTPQKnwnQOAEagTs0ZGxzJ80M7AHIY1pB6GgABn2aUz6n8caLyi/N0rriSXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384260;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IitOOgP+coYB+8M8EPjCZw9W2+IZTQZb0MnP2MsEjsU=;
	b=UvdS300FDcYozLgGrbth2kU1R5z7jStia0z7DOBGSYiwl1kM2vrEicYVsRM6YXOfMHuq
	 OabnhAFSlWOmY0j3gihBl16iqfdpIOcAsNKhY3frfGL/g21FIZLmBQkpnF/1bzGDP8ypA
	 oFh6PMZdGkX0JEoQU0dTm4X4fjKiPqwx1csvg1o8gUSu9rTf4tgwA1bRhdBJukkbgVB4U
	 vTDM4xN7LwYQjftSS+LymfO+UCG9I7cPTWpEXy39iDdCu9CaBJsbgcGHIstRg4DD6qWxI
	 9o/dI0hMEt4d2T+Ubmlq4QotAcmrRedUOFuioVwNxxrQ6AytEcQ87uLghChsaGszl4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L9yk5kTX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF151606A322;
	Fri,  4 Dec 2026 11:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L9yk5kTX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A8381F000C2;
	Fri,  4 Dec 2026 11:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384260;
	bh=IitOOgP+coYB+8M8EPjCZw9W2+IZTQZb0MnP2MsEjsU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L9yk5kTX6oXRuWr0rkug+KSoiWKaR7X7vmVCUWMyC0fknJNS3oPpWGNzymvzcF/Eg
	 UrZ1yGUiyydFLoBRs0/3oNIJcZIgq9JwzosjRcjj9M68avKm6DURE7l2zDcxhoncy0
	 u2HfZg98ueyicZDc3UE1fLcqtDsy14kQSDHmGBL8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0076/1167] bpf: Require BPF_LWT_REROUTE when an lwt_in prog changes the protocol
Date: Fri,  4 Dec 2026 18:51:43 +0900
Message-ID: <20261204100704.059656894@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit d9618a6196953718f7470de5d2e84121bed063f7 ]

When an lwt_in prog returns BPF_OK, bpf_input() calls orig_input(), the
input handler of the route. This handler is for one IP version and needs a
dst of the same family. But BPF_LWT_ENCAP_IP lets the prog push a header of
the other IP version and thus change skb->protocol. Then the handler reads
and changes a header of the other IP version. The push of an SRH also
replaces the dst, because seg6_lookup_nexthop() puts an rt6_info into the
skb. Then ip_forward() uses the rt6_info as a struct rtable.

Drop the skb with -EINVAL when skb->protocol changes, as bpf_xmit() does.
Drop it also when the family of the dst changes, because skb->protocol does
not always show this change. Today no such skb leaves as the prog made it.
A prog works as before if it returns BPF_LWT_REROUTE, or if it pushes an
SRH on an IPv6 route.

The commit in the first Fixes tag lets a prog change skb->protocol. The
commit in the second tag adds the check to bpf_xmit() only.

Fixes: 52f278774e79 ("bpf: implement BPF_LWT_ENCAP_IP mode in bpf_lwt_push_encap")
Fixes: 3bd0b15281af ("bpf: add handling of BPF_LWT_REROUTE to lwt_bpf.c")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261101190535.1454146-24-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/lwt_bpf.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
index fde1b4a2f4aac..87fae6fdeeba8 100644
--- a/net/core/lwt_bpf.c
+++ b/net/core/lwt_bpf.c
@@ -157,6 +157,16 @@ static int bpf_input(struct sk_buff *skb)
 			bpf_lwt_reset_cb(skb, proto);
 		if (ret == BPF_LWT_REROUTE)
 			return bpf_lwt_input_reroute(skb);
+		/*
+		 * orig_input() is for the old protocol only, see bpf_xmit().
+		 * It also needs a dst of the old family. BPF_LWT_ENCAP_SEG6
+		 * puts an IPv6 dst into the skb.
+		 */
+		if (skb->protocol != proto ||
+		    skb_dst(skb)->ops->family != dst->ops->family) {
+			kfree_skb(skb);
+			return -EINVAL;
+		}
 	}
 
 	if (unlikely(!dst->lwtstate->orig_input)) {
-- 
2.53.0



