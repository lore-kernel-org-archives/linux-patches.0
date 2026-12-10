Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916287;
	b=MY6FLaRbF+Qr76cxXGy4Ur0GzCScJ42kKm4xQ6n1zFfF/oVlLJSAhmSmUOt1j/hvqfVc
	 ibCKG/Ffn1+EqUXCoe0fIjmlmg4Tg/8vt28YV1/6xoBD5z5alDQQgTCV832OUMWUP9hkV
	 cNO4kutodjDppJ3PL2BSR97wnEoB+oWD7vn8XtvE7J9CB+ywAfnB9tnpKWvC3msRFMysT
	 0Q8od7jUC3tG/2RyZGQuscJwxWx/ijZP8OlqdloKFxbM0AWPVVpoEN9Y5T/rjA1WTLZd1
	 PoBe06Rv6H4nqxd3ZJfefXRlR6Y9naeWOA0nC3m2qWKqVBm2H+clT5myzWXxZX3ekgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yORgz+WALuBI6terxPET3w9YLCGXqriEiy9FMO9v9ps=;
	b=scnXJ/G0nAt9vF2yiEV4p+pvgvlTWIjaeHyJlHYFOk7ZuFvMPtaraga+p0rQBh1doXa3
	 3dtPlxu4r0usLCDLX1dlaSOdrabfUCWsAfK5lwD3KQ+5+SmF13sKX4dYfVa9psP/miiG1
	 l4Vqww71t7JdqHsdJIni4OF05BSqNcl0uef/jNA6Gx8h7QWCz11HxV1BGIRDUu3ngS9lp
	 Xcoboq6VornrGx3EH4z06kkt2OjFz6yPLqcbu4Tin+hFFj51PPLpoZii3RAC2FyOnzet3
	 T32qxULZWlzFGur615mUosJGta5eT9lA4arbX7mVmKxWTI7RKF84MZgqgTKhWoPopUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uCWf8j5m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E4F606A31A;
	Thu, 10 Dec 2026 15:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uCWf8j5m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 927F91F00A11;
	Thu, 10 Dec 2026 15:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916287;
	bh=yORgz+WALuBI6terxPET3w9YLCGXqriEiy9FMO9v9ps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uCWf8j5mnnL6pBEoOTT2CczBhTm0YnZd+4IFo3mKWL35h3V0hcxYGa5ZeD09T5uSz
	 qsrZby6n5B6kALXK00gKwF9OVvBk3GR5IAJGzHeIHir/PVVyQSoaMwBucS4+MbdhnG
	 Th1GTg49MTMySxcnUVO1duwcUJ8lW0TrtSz3G3K0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Kyle Zeng <kylebot@openai.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 325/502] net: gro: avoid parsing headers from shared fragments
Date: Thu, 10 Dec 2026 14:37:53 +0100
Message-ID: <20261210134031.798808438@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit 44818c9a826d766dc0e21179dc76f229334f1dda ]

When an skb has an empty linear head, skb_gro_reset_offset() can expose
the first page fragment directly to GRO header parsers. For an
SKBFL_SHARED_FRAG skb, those bytes may still be writable through a file
mapping. Headers validated during receive can therefore differ from the
headers later copied into the linear head and used during completion.

For example, changing an IPv6 destination-options length between the
short and full header fetches in ipv6_gro_pull_exthdrs() can make
ipv6_gro_complete() pass an out-of-bounds offset to udp6_gro_complete().
A userspace reproducer triggered a KASAN slab-out-of-bounds read there
on an unmodified kernel as UID 1000. The same completion path can write
the UDP checksum and length through the invalid offset. The packet has
trusted TCP GSO metadata and spliced file data, so it reaches completion
without an skb zerocopy destructor or a second GRO packet.

Disable the direct-fragment fast path for skbs with externally writable
fragments. With an empty linear head, frag0_len remains zero, so
skb_gro_header_slow() pulls each required header into the linear head
before it is inspected. Subsequent pulls preserve the validated prefix.
This covers both gro_receive_skb() and napi_gro_frags(), including other
protocols using the same helpers. Linear headers and private fragments
retain their existing fast paths.

Codex assisted with review of the supplied report, reproducer and draft
fix, related-path analysis, and this changelog. The patched
net/core/gro.o builds with W=1 using the supplied x86-64 configuration,
allyesconfig and allmodconfig. The fix was checked by code-path analysis;
the reproducer and kernel selftests have not been run on a booted
patched kernel.

The issue was found by an LLM.

Fixes: dff0b0161ad5 ("net: gro: parse ipv6 ext headers without frag0 invalidation")
Cc: stable@kernel.org
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Link: https://patch.msgid.link/20261031050752.31869-1-kylebot@openai.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Inverted the upstream early-return check to use !skb_has_shared_frag(skb) in the existing condition that sets frag0. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/gro.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/gro.c b/net/core/gro.c
index 4a5822591a7de..b5017d3387657 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -423,7 +423,9 @@ static inline void skb_gro_reset_offset(struct sk_buff *skb, u32 nhoff)
 	NAPI_GRO_CB(skb)->frag0 = NULL;
 	NAPI_GRO_CB(skb)->frag0_len = 0;
 
+	/* Shared fragments must be pulled into the linear head before parsing. */
 	if (!skb_headlen(skb) && pinfo->nr_frags &&
+	    !skb_has_shared_frag(skb) &&
 	    !PageHighMem(skb_frag_page(frag0)) &&
 	    (!NET_IP_ALIGN || !((skb_frag_off(frag0) + nhoff) & 3))) {
 		NAPI_GRO_CB(skb)->frag0 = skb_frag_address(frag0);
-- 
2.53.0



