Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433268;
	b=uXESSuL+0Z0sxwoY37pVMOAaZWhjdWBHluchEGrbv5GlcJtwmc728zk0Qpf+eTolrotX
	 pJUlEItKKpPhTtktoAuqHed9z+CpIe+j9OpNedjfr/5X8EWpDv0VmjBDNBYVveSvJ/plx
	 QB7hTF5D/UQInddAKOnsqctrW5uF4Nc7WVevL+lDnmRn9dNYoXtOTq6oeICW5BXQfP5AC
	 n/69zf5DrzvrvTvO7EKaBc1GhNH/MMr288cZLUT0Zckfz9KQ7oss0/4xBzJQmBKtdCiHO
	 I5hMkMWnJ/pn4nCTP+6AwizpQKqOryrTZewqqL32e+Igg5OikeHyLJzsBt+TAMT2Ljw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z9z2aXW3EKpG5fdJsR8x8jbLxsd6bMWmn6QP6hk0Iwo=;
	b=YysNZzuY2P//BKMRNxlt/gbNldLCSVD3rsqyQOIh+AaySwbXm1EZdWl5rOrWoeavRRKA
	 G2qjH4vFL9KypiQUPg9LO/y0UaWwW04UGP4TQcumtP0jIPF5nrxt9BiSuRex1bamg5qiE
	 /YewdI8pkSk4upCYEnD5NjNmL9LfwpE0S/3ALeijbqW2EyUo1/4UHRtJbwGd28ZjBc+pf
	 XhsgFBuzj3b54fCSbpYegq/VVoiEJNWrlfIxVlOuYLbrP2FBvZtoRdqm0zOsEs0RM8KQ+
	 uy0wnn1lkRcKdAys6ecsFFLmbfPftU2/k64cmDAl6rtlLr9FUoD6NxG4+unJHpfuCIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gaXLdrQ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460C0606A31D;
	Wed, 16 Dec 2026 15:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gaXLdrQ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CA611F00936;
	Wed, 16 Dec 2026 15:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433268;
	bh=z9z2aXW3EKpG5fdJsR8x8jbLxsd6bMWmn6QP6hk0Iwo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gaXLdrQ+Wla0f4VmZWWXFDRNjYrg6y5T/cU9zjZIA0Q+r6SFOuzQUIXUJcdEZjx/t
	 YDLXYlB+91cvYTa0Fq1I/TgQYfWV2vioFtHQV3MdoM6Q9eczzlMBfrGjCQwISVylED
	 Ha3fljE9LTEMbKzt1BWqCaRRqn/luQ1gidEn6CJ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0117/1124] netfilter: nf_conntrack_reasm: Implement limits on extension header parsing
Date: Wed, 16 Dec 2026 15:37:38 +0100
Message-ID: <20261216145345.543908610@linuxfoundation.org>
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

From: Pablo Neira Ayuso <pablo@netfilter.org>

[ Upstream commit 1901011103a18bdbc053aed43d82ab725e5fab9e ]

find_prev_fhdr() is modeled after ipv6_skip_exthdr(), implement limit
checks here too. This patch is an extension of commit 3744b0964d52
("ipv6: Implement limits on extension header parsing") that says:

"The loops have no iteration counter, relying solely on the packet length
to bound them. For a crafted packet with 8-byte extension headers
filling a 64KB jumbogram, this means a worst case of up to ~8k
iterations with a skb_header_pointer call each."

This bug has been found by code inspection.

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/netfilter/nf_conntrack_reasm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index f25ff2a12a824..b129cb4b385f4 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -405,6 +405,7 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 	int start = netoff + sizeof(struct ipv6hdr);
 	int len = skb->len - start;
 	u8 prevhdr = NEXTHDR_IPV6;
+	int exthdr_cnt = 0;
 
 	while (nexthdr != NEXTHDR_FRAGMENT) {
 		struct ipv6_opt_hdr hdr;
@@ -417,6 +418,9 @@ find_prev_fhdr(struct sk_buff *skb, u8 *prevhdrp, int *prevhoff, int *fhoff)
 			pr_debug("next header is none\n");
 			return -1;
 		}
+		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
+			return -1;
+
 		if (len < (int)sizeof(struct ipv6_opt_hdr)) {
 			pr_debug("too short\n");
 			return -1;
-- 
2.53.0



