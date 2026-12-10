Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914273;
	b=Er/LPdU+nnEehtJoVW/LLCASNwNxYObLqh7hMF+MTFO5UBs68AvUS4TSsoEe91B+ROZ3
	 QxgSDFlT6GYuh0uPY7CwmnuJSrKuZ2JqRmIPnECDHbI+WQrIQh1rWA98kuri0KNvX8zw8
	 hNuQjHL/7kxon+mL1+Q8JwMsmMeRcP5sMiFCmFSKg3o62Oc4GvjXmhRfekcD9QngWx5QV
	 bX53OvaGXmLUYmQp8mwp5E7E/basMjFNAT8/N6AHZppk3L/WHtlNXksCGLugUxPczUn6z
	 xr1ZZAb6XFIUm4PVMDzqZXEQb1ksLsJLB5X1KDBolMXt4YKUBTbK9ahNRbnnD/krr6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vz8/guO6/Y2irfgRzlyMDF5som6P8ki8p4mcYsDvbL8=;
	b=JXBZpo7INBUmlRkzXwMG/tgeXoOIlj1F60dHyaIlwXyf5lDHg2fU2vxomnqlBpsSLshP
	 WnAaVaCPRH1zh88r6Khf4WBqA1c2YGp4VEh9UGBAhzFJuIiZqtC4E25magnxorXK7VSt7
	 y6A/dgENP+zXJbgeANYJRqqn5VlWJE+s+pFf1lb5uCUhmvfwmWxIqqX8cQpsiyHpzOXiw
	 w+NxQEG2iiwjZQEzwo4mWWSQB/A75F9/81xQMbh9XN5IorGyL0AfaHcuxsZGwxPtHgxc+
	 ML0xZrliiQYJvfSbZnjoAusFt5ZpBNr15zh/JR/DR1cscz++0jwbDxvXEfgn+99I4Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Fm/CLOqG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4C5606A329;
	Thu, 10 Dec 2026 14:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fm/CLOqG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10B3F1F0092B;
	Thu, 10 Dec 2026 14:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914273;
	bh=Vz8/guO6/Y2irfgRzlyMDF5som6P8ki8p4mcYsDvbL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fm/CLOqGsiL+ayThSdTtkBLYogqA9s+NuWNwbwBPf+oBr4mcOBsKR+D/rUMJ8un9e
	 yUWqeQm60KpieqSd1EJkwXVY+Etj/7d42RE6MfPUs89UYGdvxrC1JLVpo3xLB1b7I/
	 YrRRF4I8X2Qa+mRgkPCOBpEFPfBiKpK59zaEdY9M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 182/592] xfrm: serialize SA activation with state deletion
Date: Thu, 10 Dec 2026 14:34:13 +0100
Message-ID: <20261210134037.108489391@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit d393ddcdd7e9ee247718bce0e8530759a3b89c54 ]

xfrm_add_sa() publishes a newly constructed state and arms its lifetime
timer before marking it VALID. The final VOID-to-VALID test and store
are not serialized with state deletion. If hard expiry deletes the state
between the test and the store, the store resurrects the unlinked state.

An input lookup which found the state before it was removed can then add
it to the per-CPU cache after deletion has removed the cache entries.
Once the remaining references are dropped, the cache points to freed
memory.

Take x->lock around the conditional transition, with bottom halves
disabled as in xfrm_state_delete(). This preserves DEAD if expiry won
the race. The same protection covers UPDSA when it installs a replacement
for an ACQ state.

Fixes: cc01572e2fb0 ("xfrm: Add SA to hardware at the end of xfrm_state_construct()")
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_user.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
index c1e753d554e75..9acbb9a0b0b75 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -986,8 +986,10 @@ static int xfrm_add_sa(struct sk_buff *skb, struct nlmsghdr *nlh,
 		goto out;
 	}
 
+	spin_lock_bh(&x->lock);
 	if (x->km.state == XFRM_STATE_VOID)
 		x->km.state = XFRM_STATE_VALID;
+	spin_unlock_bh(&x->lock);
 
 	c.seq = nlh->nlmsg_seq;
 	c.portid = nlh->nlmsg_pid;
-- 
2.53.0



