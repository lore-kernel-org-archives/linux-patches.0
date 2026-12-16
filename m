Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433582;
	b=mckckpD4W0yg6j21ncTNyjCH7lKe3ub4Aw93sY/N2mHVNoMHQNeHZ8H4lGyJa0bWV7y3
	 kBGssa5aPVZ5alqIGLcCf+4gCPkq22w+jtMAmSoO+wSOV0z4Rr71baxTzfTOOY1hO18O2
	 gpQrZ1CUrWKK4S3BrBcpwJQFs2oGiYAomTEhNIFcJoRtrZyAnW2wWSf4bpC8YmKH4GYcU
	 Sp9hL8s7yAjcS5M9rFVPLLQBsyPLr5dYESRy6zkdU1fW9m2YRJyoujIfA8V2F6vJVZHav
	 kavLL+O3SMjFrBXKCNRPLiysQQdj52lOzeyPcL3pGxg8MJJPoOXWDGhqcL1JLtnGCGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HHW2Xq0HYt+BAXB+wAsW1zTfUWJA2dEnvmhg1uXj+jc=;
	b=v4EcvLw8tSawtfM7PxVMskgMwFqwS1y4PcZxf7jwpCz0aEgzSTyBvzCpRagDATADOiY/
	 htDIdqfQikwjWbbMCWY5wr7TxVxs/68EywVLiKsu40YcAunvGY3rljLBfTEwkelaWRq4G
	 K+RROain663EPhgG+v6joYdXHH2gcTdsJ/+Jl3lnIt7i0DMSoOXhY8+MsFVyxMC5PufSR
	 +ljE8FEsOUfboX+zFcjx0UNpp5fXY1rFr/D8QBhBSlvI2oqywGfW9HRtu1VNktntSRKB2
	 EMQigcPy7dOCXIqdzVpkvbVpnQP3HqL3P8qXwP95BB4EOQd/3jWaBFAFiA5kEULtufw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=euWGG0CI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68691606A31D;
	Wed, 16 Dec 2026 15:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=euWGG0CI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAA5F1F00936;
	Wed, 16 Dec 2026 15:06:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433582;
	bh=HHW2Xq0HYt+BAXB+wAsW1zTfUWJA2dEnvmhg1uXj+jc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=euWGG0CIm2t8UfuUotkXkvcRu7tBSX0Ikr6Xv87gB8+k75qxDzb7QpuMR+PV783yl
	 jz0mm3+6X11GD5wiOTk6sBzcjPHQJ9O6gGvKn1lF1wJC94u4S1r7JWq1KR0sBM1HW3
	 wRxZ+vvVey8VWgDGBidAwsBI1VprVPnhMxiIcKlM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bo Cao <treebacker@foxmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0257/1124] bpf, sockmap: Fix ring capacity invariant break in bpf_msg_push_data()
Date: Wed, 16 Dec 2026 15:39:58 +0100
Message-ID: <20261216145348.913020935@linuxfoundation.org>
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
index f9e488951fb56..cb5078d6e8d0a 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2890,6 +2890,10 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	if (start > offset + l)
 		return -EINVAL;
 
+	/* A push at the end of the msg works on the last element */
+	if (i == msg->sg.end && start != offset)
+		sk_msg_iter_var_prev(i);
+
 	space = MAX_MSG_FRAGS - sk_msg_elem_used(msg);
 
 	/* If no space available will fallback to copy, we need at
@@ -2899,7 +2903,7 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	 * offset case because its the common case for inserting a
 	 * header.
 	 */
-	if (!space || (space == 1 && start != offset))
+	if (!space || (space == 1 && start != offset && start < offset + l))
 		copy = msg->sg.data[i].length;
 
 	if (unlikely(copy + len < copy))
@@ -2915,8 +2919,6 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 
 		raw = page_address(page);
 
-		if (i == msg->sg.end)
-			sk_msg_iter_var_prev(i);
 		psge = sk_msg_elem(msg, i);
 		front = start - offset;
 		back = psge->length - front;
@@ -2938,8 +2940,6 @@ BPF_CALL_4(bpf_msg_push_data, struct sk_msg *, msg, u32, start,
 	}
 
 	if (start - offset) {
-		if (i == msg->sg.end)
-			sk_msg_iter_var_prev(i);
 		psge = sk_msg_elem(msg, i);
 		rsge = sk_msg_elem_cpy(msg, i);
 		rsge_copy = sk_msg_elem_is_copy(msg, i);
-- 
2.53.0



