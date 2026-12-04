Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384258;
	b=XDhEJKNXc3fLXU4/12j4mmzSQltxQQEWFtRsFK8uEr+8Lg4VYe1jSTKvWuq9fvCxugDJ
	 IvPNAJ6R5A1eFywfdukJnnCV36t3jf1ZYBYnNG3pQfyOrMSZAnL2eZ5PLbQBGG5VSKd33
	 FvCn6TbAUuLXS1vkGw2x4DQC42FU4OdODOueVG0SisxCavv+LJdufuSEjwBZ+1IvBbPjQ
	 Gw5Co4JETmm8qjEe+25ewOfRfUZnAgvSS4XkkPz2DvdbY/WrT+UII3+Pcm8cEaxLi41Lr
	 6qiGmtUO/NFF0vj9sCzQOkam5bWtUHr9WUH5B8GFqBVblksZsrug455MMjKLsbEAK4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q/vSxL0WHmX6a5YWi6Llu0ewRJJ9dbaCXGhnnJxR9Yw=;
	b=L594P/Suwelyhqc7lyfmSIE6bSaeVEYR1yZFfc8wq/5CLbCEwVKWNYsMtCQy0K4nQj8J
	 R7lLuXOKwFF1UaVJ8R9nwloIbaEiE2IOmQia82IQ2xWtYexwSY71xL/LWDkyB5+Oue1wW
	 +Xct3xogkmxsUeXUf8nftn3sinbdmdOmWZY9SkxHVEz7Kn5Bv5gE4hSQ2YAhctUg1iMdP
	 xPbaQQJ38K2pqwp9dTzZpmd9BljZd9YyI5UPwTiqou9KLTrrMh3rqDhzlHjYf53vGrP7E
	 SL27EjD6mzQZwgcUtkmD5WCKJSjc/cxIgNmRzfyi/LxY26AVp1p9xlrbXIedWT5dPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uycivAht;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934DE606A322;
	Fri,  4 Dec 2026 11:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uycivAht
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 080861F000CE;
	Fri,  4 Dec 2026 11:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384258;
	bh=q/vSxL0WHmX6a5YWi6Llu0ewRJJ9dbaCXGhnnJxR9Yw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uycivAhtc0p8BQ17wF6SytGh6MDr1jLi2jZZXutXfZVryWnvVyrtU9TKhhwAz4eSb
	 qJ7J8fteQS0pIwFjSpLg3+fjEQGny62Bd9S8UTSw013mlU/sVX5q8Va9oNhS0/q9k7
	 zm5qAzfogMgxaOePJMdPVGbI4P4CDd2wNfXbdwOw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0067/1167] bpf: Dont let bpf_skb_adjust_room() raise gso_size to GSO_BY_FRAGS
Date: Fri,  4 Dec 2026 18:51:34 +0900
Message-ID: <20261204100703.827141269@linuxfoundation.org>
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

[ Upstream commit 6d8118937ba477e03fa2e94e9bd9abac7291a2a2 ]

When bpf_skb_adjust_room() shrinks a TCP GSO skb, it adds the number of
removed bytes to gso_size. gso_size has 16 bits, and nothing checks the
sum. Thus gso_size can wrap to 0 or to a small size, or it can be
GSO_BY_FRAGS. GSO_BY_FRAGS is not a size. It tells skb_segment() to read
the length of each segment from the frag_list. If the TCP GSO skb has no
frag_list, skb_segment() dereferences a NULL pointer.

Return -ENOTSUPP and do not change the skb if the sum is GSO_BY_FRAGS or
larger. With BPF_F_ADJ_ROOM_FIXED_GSO the helper does not change gso_size,
so it shrinks the skb as before.

Fixes: 2be7e212d541 ("bpf: add bpf_skb_adjust_room helper")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261101190535.1454146-16-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index 03da8fe9860a8..02419c79b3abb 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3666,6 +3666,14 @@ static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
 			return -ENOTSUPP;
 	}
 
+	/*
+	 * The MSS is raised by len_diff. It has 16 bits, and GSO_BY_FRAGS is
+	 * not a size.
+	 */
+	if (skb_is_gso(skb) && !(flags & BPF_F_ADJ_ROOM_FIXED_GSO) &&
+	    skb_shinfo(skb)->gso_size + len_diff >= GSO_BY_FRAGS)
+		return -ENOTSUPP;
+
 	ret = skb_unclone(skb, GFP_ATOMIC);
 	if (unlikely(ret < 0))
 		return ret;
-- 
2.53.0



