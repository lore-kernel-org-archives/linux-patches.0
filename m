Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440951;
	b=rNVtxFJaCW3/dVio8uzF6qMdyIOzi2agLFuS6L2fTV+2Q/wnjGR57cykyTp5McIPSUob
	 5TjWjTpFnIn/Ay74YIEpqQ6OqJTdgP91VnxoC7uBJV4MDHLdIh10/S0px8SBJDFc2k5Gt
	 xhaK5CXYXm0tQL9zT+4Zy05SRhTIesw9DzHhQVuEwmOhoQcScJ1gdm9Y29BD3a3kPANKL
	 JGGCC4MoIBhfVAJgL9ylp5BfrgcXuh01iesi14RF/YTime/mkx0xFGVzaOqokw95rg+Yt
	 ojKIE/wews1aJSGQ5PqT/rSuNJD1phLUEj4W6Bc1fZU0iRKj/z31GkuJRFDZn6RstJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuUJOCg2+CHLJ+uGXsFtQZg9Z8MVeATaMu5YPTpr4+0=;
	b=FETDBkg/VPl0A4VUSUizspHCeMORnrEz8nbOr2uuy67P/OAnMbRssXNI68YcCA59ncLM
	 ewkwhd07FtzxB4tDfFuiRu+UD2q3l47DfkSGjFeoBRbsAuU+nxrT0mHA7gxYXGe94WQQW
	 imBIireTNptndJRnUl4mDgwrZEywjSQhySLzNNJU8q2IKmhaM8pJpw2tNLRph9OYuXeI6
	 nFY9vJv/nCViVU8B3QH+UntndYkrNVwQiqEQFNgEnnadvyzPRBv3YzNWMYuRLXgGDz/Yc
	 6AYFj7ZBXaAXWWQvdXn2sjeKp8BgoWhJvCNa1seTvC0/Jql8P4vdJAF36sDJOY7FAlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="lr7Gm/hL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E90606A31D;
	Wed, 16 Dec 2026 17:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lr7Gm/hL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 236B51F00936;
	Wed, 16 Dec 2026 17:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440951;
	bh=SuUJOCg2+CHLJ+uGXsFtQZg9Z8MVeATaMu5YPTpr4+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lr7Gm/hL9IEN3fvdg6eJ16nHERQzGrYyu1a5k6tRzhSya3n1FDcbY6UgfevhBjsc2
	 mZk3+t8HcBx5hHgc17EYyLlMi6ax8TzZKhjHihfg0ERIpS3h2s+gEerQWyPz+npT+C
	 TUPa1+k6ZimGCfZto5qgcMPCUPfp5hWUwr3DiodI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bo Cao <treebacker@foxmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 250/747] bpf, sockmap: Fix ring capacity invariant break in bpf_msg_push_data()
Date: Wed, 16 Dec 2026 15:45:20 +0100
Message-ID: <20261216145312.620515246@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Bo Cao <treebacker@foxmail.com>

[ Upstream commit f6562cd116a013a5a9b549e51d79ba658f9f8981 ]

A push at msg->size on a full ring reads the length of the free slot.
It is 0, so nothing is copied and sg.end moves onto sg.start.
The ring looks empty and the next push overwrites live elements.
The prog needs CAP_BPF and CAP_NET_ADMIN.

Fixes: 15ab0548e310 ("bpf, sockmap: Several fixes to bpf_msg_push_data")
Signed-off-by: Bo Cao <treebacker@foxmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/tencent_F9A4094B6B79A77230BD540754D65D17BD0A@qq.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index a24b0dc05f892..8d82e68b49bc3 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2867,6 +2867,10 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	if (start > offset + l)
 		return -EINVAL;
 
+	/* A push at the end of the msg works on the last element */
+	if (i == msg->sg.end && start != offset)
+		sk_msg_iter_var_prev(i);
+
 	space = MAX_MSG_FRAGS - sk_msg_elem_used(msg);
 
 	/* If no space available will fallback to copy, we need at
@@ -2876,7 +2880,7 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	 * offset case because its the common case for inserting a
 	 * header.
 	 */
-	if (!space || (space == 1 && start != offset))
+	if (!space || (space == 1 && start != offset && start < offset + l))
 		copy = msg->sg.data[i].length;
 
 	if (unlikely(copy + len < copy))
@@ -2892,8 +2896,6 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 
 		raw = page_address(page);
 
-		if (i == msg->sg.end)
-			sk_msg_iter_var_prev(i);
 		psge = sk_msg_elem(msg, i);
 		front = start - offset;
 		back = psge->length - front;
@@ -2915,8 +2917,6 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	}
 
 	if (start - offset) {
-		if (i == msg->sg.end)
-			sk_msg_iter_var_prev(i);
 		psge = sk_msg_elem(msg, i);
 		rsge = sk_msg_elem_cpy(msg, i);
 		rsge_copy = test_bit(i, msg->sg.copy);
-- 
2.53.0



