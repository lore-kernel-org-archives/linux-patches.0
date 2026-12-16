Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444653;
	b=2D1ye+CDNrCmJ2pjBUwzEzucPJ9w2qOWWdHOmJWdgYn6ZNUzqmNJaeNTsGdQ2go8wzdM
	 LpOmHmlVWIfxcBX8mrmCF7DHXQoYnCk/QTi0B+FRNcmIMPSN1I2fIlxXmlIXx7rurOafp
	 IYoMgnoPxdvk5W2usxXcAlu8eR0SqPhqYrtpwAA7+VSDQ5LYomO2VXry32ibLsnzeihXO
	 yi3V4ciFi+5dV8UJGGRpMd02AdmUdsMtsNzyZk8Wo9thN+gtlgacrHFYng68HdFNiKb45
	 T1oOeQSrXp/+ge26O3YH1yQgVMoGbvcyKVTB+y06NL19jgaLHFfKCCptbNTW+D30D+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444653;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RXoWa4DdQ2RxBVEu2ayywJz9aAD18yspztJUQs0Q/dk=;
	b=ZkRHDVoY8YgsIrpj6BTErt8vTLwQjB8uid3XBu+3ls/motunXzpxAiMX3UlLZmBsCv5/
	 PLa7rLkjpwErhb/2O32rLTgUP1fOAle7IXnTVfz31OtRrJz3lGgDjBi958v9GqEO1ORt0
	 gWm7T8w2s22cC9L3VskJq9XmMhaWrQ+5DEmkFBYkmB1y5aQM+WhxPX9srJbmu/IyIM6IX
	 I8Vqbrpo7IXVxbUycHyVE0VN49LK2G4Q8pKBMFQYYg8ERTu+7GxR8/+DIG3dYyRRmHTwA
	 gyJ8b+2HaTnj3GsVYJCRU73JNjM3c7vaSUTJqAUyvBJPryW9lCKW1A+/lKQ+LsyfpEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vndOZ8Zi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA60606A329;
	Wed, 16 Dec 2026 18:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vndOZ8Zi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59D001F00936;
	Wed, 16 Dec 2026 18:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444652;
	bh=RXoWa4DdQ2RxBVEu2ayywJz9aAD18yspztJUQs0Q/dk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vndOZ8ZiVr/CR3/zYxK3rHAvNPK5XUEMaUxk5KHypcY+MJfgqGADboTHIJq9aj4/S
	 aSVFnGUXaAYjjXzhZNRRkh8B1YOkD6vLRd570346mJEQeiNceV2zDOLoZ98nkypgMn
	 TFDbdVkvPh2fvVW3OFXdu183IQ+EsickkAbC1tEo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bo Cao <treebacker@foxmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 184/540] bpf, sockmap: Fix ring capacity invariant break in bpf_msg_push_data()
Date: Wed, 16 Dec 2026 15:47:21 +0100
Message-ID: <20261216145251.230718684@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index 8b8da8eefaa45..1660c48247e7c 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2817,6 +2817,10 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	if (start > offset + l)
 		return -EINVAL;
 
+	/* A push at the end of the msg works on the last element */
+	if (i == msg->sg.end && start != offset)
+		sk_msg_iter_var_prev(i);
+
 	space = MAX_MSG_FRAGS - sk_msg_elem_used(msg);
 
 	/* If no space available will fallback to copy, we need at
@@ -2826,7 +2830,7 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	 * offset case because its the common case for inserting a
 	 * header.
 	 */
-	if (!space || (space == 1 && start != offset))
+	if (!space || (space == 1 && start != offset && start < offset + l))
 		copy = msg->sg.data[i].length;
 
 	if (unlikely(copy + len < copy))
@@ -2842,8 +2846,6 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 
 		raw = page_address(page);
 
-		if (i == msg->sg.end)
-			sk_msg_iter_var_prev(i);
 		psge = sk_msg_elem(msg, i);
 		front = start - offset;
 		back = psge->length - front;
@@ -2865,8 +2867,6 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	}
 
 	if (start - offset) {
-		if (i == msg->sg.end)
-			sk_msg_iter_var_prev(i);
 		psge = sk_msg_elem(msg, i);
 		rsge = sk_msg_elem_cpy(msg, i);
 		rsge_copy = test_bit(i, msg->sg.copy);
-- 
2.53.0



