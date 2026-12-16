Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438167;
	b=QMSjLy8WDbJF39mjlqBEIr/rppYoIqjrRFaJXmiAxhFCDuGcHSckpqJuSh6nA28DFT+o
	 jdgL1Dl88BqkBRmmtKzaZZI4MfGb2lHTvP31S0IZ95sLwpYXlx4v1izm0bVlmiz8G9mDk
	 4Guze1tnjnfQpvV9dO0YKJuyMIHB4KgXE7NCPHoo9zR+LKvBIu81nJIqnn1j6fDWUzp5/
	 Z7gYBtydpg6Zqk8QYDtspSzFU7FLhqfmnJvBSxcRdhGAhf4XQt8PICjPdcHVMB/QTREJ6
	 +/AgzNFEiTZspmf22NRaQPNcqsEAG+T68dyNL0Hkkrx7FhTrfFrXq/gWLxAgllJlOpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9UQkZPCD9l71eycaFSJOPJuOYPBJ4ZLhpL1q+DTFBYU=;
	b=34T1rPe/KZgphBDe6SXJ+gUF3VHRfkDkgAiO2G75PF6xtN7wh1JgcOXLq784pZmDp/dX
	 D6FRez43fSvmkZLpIX2alJAcsTkr+6oIsHuFVGiB/hm3A7yxndwUcg7IYaDX3ZfXly7FD
	 y88WPKXASM3CZJrNJG9SccA1JSddtNOZYfqxNUogrZbLa0WknCmt9RuFfCZrAeGRm70Hk
	 3uZ1iZrb6q8Hx/UoVTrsnF8UIczGgVREkIH0BqhOq/rcC4qotr8f3Ypa3jd7+8/saZCmG
	 opEUkpwzk5J6nRs5jrBrLjL2C8b4TCrfvCsqC49yh+OLmfSwO/Cj72ZA1XpoEOQeD0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jV1XpamZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9A9606A31D;
	Wed, 16 Dec 2026 16:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jV1XpamZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8682E1F00936;
	Wed, 16 Dec 2026 16:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438167;
	bh=9UQkZPCD9l71eycaFSJOPJuOYPBJ4ZLhpL1q+DTFBYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jV1XpamZpxWODmZKWJZoDwKmUjOiJLueAeN79cy1j8GwPau4O+n8Fq6y2xMGBG8X/
	 Mh4dCBsfFycOVI8Wxr/krvhW5ylPT0NpKLKRmUy/H/bQ7cfEUkNrSXs5Ao1TTgJNLD
	 fFY1aUFAFZD8dnKC+5iIKwRLJ3Wf4xBRiDE4VUeY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bo Cao <treebacker@foxmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 246/986] bpf, sockmap: Fix ring capacity invariant break in bpf_msg_push_data()
Date: Wed, 16 Dec 2026 15:41:45 +0100
Message-ID: <20261216145335.312980714@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 97c190ee0f83c..de0efafe87cfa 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2859,6 +2859,10 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	if (start > offset + l)
 		return -EINVAL;
 
+	/* A push at the end of the msg works on the last element */
+	if (i == msg->sg.end && start != offset)
+		sk_msg_iter_var_prev(i);
+
 	space = MAX_MSG_FRAGS - sk_msg_elem_used(msg);
 
 	/* If no space available will fallback to copy, we need at
@@ -2868,7 +2872,7 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	 * offset case because its the common case for inserting a
 	 * header.
 	 */
-	if (!space || (space == 1 && start != offset))
+	if (!space || (space == 1 && start != offset && start < offset + l))
 		copy = msg->sg.data[i].length;
 
 	if (unlikely(copy + len < copy))
@@ -2884,8 +2888,6 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 
 		raw = page_address(page);
 
-		if (i == msg->sg.end)
-			sk_msg_iter_var_prev(i);
 		psge = sk_msg_elem(msg, i);
 		front = start - offset;
 		back = psge->length - front;
@@ -2907,8 +2909,6 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	}
 
 	if (start - offset) {
-		if (i == msg->sg.end)
-			sk_msg_iter_var_prev(i);
 		psge = sk_msg_elem(msg, i);
 		rsge = sk_msg_elem_cpy(msg, i);
 		rsge_copy = test_bit(i, msg->sg.copy);
-- 
2.53.0



