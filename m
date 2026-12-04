Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382237;
	b=D8c+y/ecO7777rl9ibwDAE29dlsavsJ/Uk9mBNcVeh4q38+JRkXIbe7WJbJSGp0EZ9e5
	 zqpATjWOcDtWC3oBkicr49U142eV0bg54lcedgUBXtRWi+WDF+Ewga2/oHdcxhlguk4zL
	 OgdP2VJOJ8Woy87XS+7A2CmsEfrYnw5Vp4jxhenEuCEmW6D+CMszs+Ligp8R2W+tGaHnO
	 v5h+8XePU8HEUXslekGDN/u8PzD3w8bRCtt+ZAPaGBylVK/juxf1cYxDFleaAjrPQUmid
	 7FoLhb3XaKDe0RqbbEx9zgHSOqoJVekIY8zg+92tSjI5C8ZzwEfmmOBA6Jcm5l8NOYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ARB9EryUESjtDldX43+xa5OAZAPYUn3EeCo/a0TiOA0=;
	b=u5Udcdb9sNasR69AcRWr+zgwKjGn66mdZRCTzXGR3FCaXnVV7OzPz5Ws2EgJO4qSUIhb
	 f7NNhrQcoMFk2bKbA2aUGaNxdqb9WNxhDehXchXToVKMhZumboLfQaVMdDBYh34GUG6gq
	 5qDAXI3B83jeggk3/lj+4Lsb973CcB5e0OijPLOtn12Y8owRlWvbRjmNvVrArtWzIwq8u
	 4cQZ7O/dv9LuJL4EINlStwojimhQS4QZkfPrqRCuJj/uADTp1KwvLbYJHUo0nGgYH8A/p
	 ceW5hqKdaz888bNF/wDx+GLaJyUfBFCkKkv3iS2vqoZ+Jk+7IrE66j1Z0JRjfY+AA9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1WoPD493;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0041D606A322;
	Fri,  4 Dec 2026 11:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1WoPD493
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A93D1F000C2;
	Fri,  4 Dec 2026 11:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382236;
	bh=ARB9EryUESjtDldX43+xa5OAZAPYUn3EeCo/a0TiOA0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1WoPD493EAVouYghVL/ANXLrLpUis35UAingL4HHUKGAPbcGGf6X7nSMac1V0U3Ms
	 x8QXZ7xEvKsDqOUOy+GAnB7qn/PDY05YfBhVYs2a6nTyByZKmmbV+j4Tv9cSW6TCad
	 2jUz0p5KUVTs2s3UH+JvILjoM74zzcDPoAmsygks=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 316/703] bpf: Clear the data that bpf_msg_push_data() adds
Date: Fri,  4 Dec 2026 19:03:35 +0900
Message-ID: <20261204100636.185672807@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

[ Upstream commit 401fce9f48b1d684b92dbc08389d7c20bd036280 ]

The helper puts a new page into the message as the allocator gave it.
Bytes that the program does not write can be read by it, and are sent
to the peer. Allocate zeroed memory.

Fixes: 6fff607e2f14 ("bpf: sk_msg program helper bpf_msg_push_data")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-39-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index b06d7c2515651..3f5a9831e7ca4 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2867,7 +2867,7 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	if (unlikely(copy + len < copy))
 		return -EINVAL;
 
-	page = alloc_pages(__GFP_NOWARN | GFP_ATOMIC | __GFP_COMP,
+	page = alloc_pages(__GFP_NOWARN | GFP_ATOMIC | __GFP_COMP | __GFP_ZERO,
 			   get_order(copy + len));
 	if (unlikely(!page))
 		return -ENOMEM;
-- 
2.53.0



