Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443024;
	b=tq/lyd4Rwbmm4Fpudxg7+Z9rxRG3f6LTELfKfOHcnZIM9Poia05oFbo6w27+GF/g7mEJ
	 GtItvN1zLdDPA+YUqivHdMDeTOMFa/Jg7QeIXPxKFsyk8V5p3bxkaBIDexeufljq2axhC
	 glJ1vdE1XJiHYprnDPYKnR26IdFCmHWLWoLySYA7XoGmQONGaDCMgDfDVkXUU4nviUUcz
	 oEx88VvEPyPcYdlzcIAPuZe5Rk2i3Mu4rlBpWX4hcmPda8AKxmJqX6ewEduGwA+pqE202
	 jTIa8r5hEMmL7sZvuKRy2k4PXI8k5b+XzgOOvaOGpylZdySua5zq7VFfPhwZiiNzl3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SKFh0PO/YXPDpVlHgPxEXgsBsPb5iz6PcB5dytfm6Hw=;
	b=3ouG+9jJ6CtawX46wigOYbf0DelZ/v5H6wYSZ+ZM48nkvrQSL2yxhAooGEWavYK1s6ey
	 ytluDiI7EAzroJMXCG+fhssRxuQV1GMp0KaLp+8e9TIwXUsWhHG5DBxok212dFBBNj5yF
	 uTOAQz6xovz9ZQnVLoCEyQdO8scIuV0MAN2g3xKL07oh2tO/NV91z1p5792kq4Vzd3qk2
	 TZ/HDiSOgrAbcG/vms7wGOOea1NqYNGGYNCQjiBrKFKUTMcrDh1v9ZED9QS1g0oU3WkR7
	 ZEZSN5CCNJnjzf2Z5guSKWQW4SCIQF6IYfj/nsFHOJI4n+QFBMjwl1rAoCbF4fePwbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kjd73oEA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C43606A31D;
	Wed, 16 Dec 2026 17:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kjd73oEA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 128CD1F00936;
	Wed, 16 Dec 2026 17:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443024;
	bh=SKFh0PO/YXPDpVlHgPxEXgsBsPb5iz6PcB5dytfm6Hw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kjd73oEAA8uTzRi3jU4ZIOLvQARlSC0NDljz3zygzH7p5Jc/2ZDYp5U/FSlG+n5k/
	 2lHCKx9PpzybxEEuP2hM8CZklGZyarlsSX6fQEDuqbmqz9Khpp9PWMeRS1mPZcSXNY
	 /3vZJ3xkOZ77qtdwWRepptynYh3V4fDFMLb6OQtU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bo Cao <treebacker@foxmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 197/631] bpf, sockmap: Fix ring capacity invariant break in bpf_msg_push_data()
Date: Wed, 16 Dec 2026 15:46:13 +0100
Message-ID: <20261216145259.381144180@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index e40806b2c14bf..2052cb58dd2d0 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2843,6 +2843,10 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	if (start > offset + l)
 		return -EINVAL;
 
+	/* A push at the end of the msg works on the last element */
+	if (i == msg->sg.end && start != offset)
+		sk_msg_iter_var_prev(i);
+
 	space = MAX_MSG_FRAGS - sk_msg_elem_used(msg);
 
 	/* If no space available will fallback to copy, we need at
@@ -2852,7 +2856,7 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	 * offset case because its the common case for inserting a
 	 * header.
 	 */
-	if (!space || (space == 1 && start != offset))
+	if (!space || (space == 1 && start != offset && start < offset + l))
 		copy = msg->sg.data[i].length;
 
 	if (unlikely(copy + len < copy))
@@ -2868,8 +2872,6 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 
 		raw = page_address(page);
 
-		if (i == msg->sg.end)
-			sk_msg_iter_var_prev(i);
 		psge = sk_msg_elem(msg, i);
 		front = start - offset;
 		back = psge->length - front;
@@ -2891,8 +2893,6 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	}
 
 	if (start - offset) {
-		if (i == msg->sg.end)
-			sk_msg_iter_var_prev(i);
 		psge = sk_msg_elem(msg, i);
 		rsge = sk_msg_elem_cpy(msg, i);
 		rsge_copy = test_bit(i, msg->sg.copy);
-- 
2.53.0



