Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917800;
	b=Nlg1pVIiuiSqWpcmKhdf2kdIoUmfqgTu6hUb/FYRnx+pkVD+ikSFdZ5SU4zTrpeIJW8/
	 b4ef7fH7PmHjYKcWK8+VkY5MqmcmMK2/TCdjKWDXRf+F6+u8iufpQK+3kqQ5MThqM7yC/
	 vs4DFstXj5ha+HQceeC5PMw8dY9zHoX8zja5a9AVpwkZlcVzWbDrWuByhhcqxWSCS0SIz
	 DJrZKAUi0tthAaOgEkrpQQ5jMaSFXobtMMDPet0NklyGBr+RD2HMKM1GZqDnEia/28+hg
	 Tiw1EE0STlRQPqU6tNgNfiWZT3t2r+3i+onhaPNJeCwZYOEPXhXnnvNg+0wv+C4pjzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917800;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bm5u8XfRyhV9CkfROyOLERlPC3ZmdXDELJVVEzkaKYY=;
	b=0I1SnfyT23si5hLiEgUsop/DroR9d8noxtzA/OdwvYgNvX73D4HngPcqCVZRBxSZqO8o
	 w4ffFGWT2bI5AYyWnVEO/yQdBijpqTMd88lKCaG5ebBywhKm45ah9+CpHsZR3iobbp/YF
	 q66BbcDpgjjzu2/Vw4IZzqepYxIIpJXF/mFjb5XiDuzHAy1u0rB/TYoYkWKZNuEW41yNa
	 r0XvvYezwrTCUCACKAOX8ZZZcWxSAPUz56hd9AwJNkm0ZAoCbdUlVP2cLaHXdqPajnuet
	 AFPRHIMr5s7Q6Orz4mS5E/qA0VnfJGOizkpRszYcC4BqxbegcgGQVixZqwyo++9bDuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="X1ZI0K/5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19290606A31A;
	Thu, 10 Dec 2026 15:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X1ZI0K/5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F571F00936;
	Thu, 10 Dec 2026 15:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917799;
	bh=Bm5u8XfRyhV9CkfROyOLERlPC3ZmdXDELJVVEzkaKYY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X1ZI0K/5TtOixD71Rk4Dkwks2W4U3fXNzKQ/oqduGQnc4FplyA4I5VO1BiOpTyRcT
	 t/VatYb5moYgFtLDpkwhD6cGIbg2gQqDb8AfRg0yVWjPNMMu5rYXcmaDUeHHFsZbbC
	 +NMoZFTnkKjy/csUL/Ct/ul2X4Q2tHDAE0rEzj+0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 319/443] ipv4: fix conntrack defrag forwarding after ip_frag_reinit()
Date: Thu, 10 Dec 2026 14:38:42 +0100
Message-ID: <20261210134028.590363786@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Jiayuan Chen <jiayuan.chen@linux.dev>

[ Upstream commit 3ab5aae0eb60079d17378af5aab0db84ba946e0e ]

q.max_size and max_df_size are used by ip_frag_reasm() to set
IPCB(skb)->frag_max_size and the DF bit of the reassembled packet.

ip_frag_reinit() reuses the queue for a new datagram but does not
reset them, so the new datagram inherits them from the old one.

On a router with conntrack defrag, if the largest fragment of the old
datagram had DF set and was larger than the egress MTU, a new datagram
without DF gets DF set after reassembly and is rejected with
ICMP_FRAG_NEEDED, even though all its fragments fit.

Reset both fields.

Fixes: 5f2d04f1f9b5 ("ipv4: fix path MTU discovery with connection tracking")
Fixes: d6b915e29f4a ("ip_fragment: don't forward defragmented DF packet")
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261120094700.46500-1-jiayuan.chen@linux.dev
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Adjusted context: the two reset lines are inserted after meat = 0 rather than before iif, since this tree still has extra reset lines (rb_fragments, fragments_tail, last_run_head, truesize) in between. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/ip_fragment.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/ip_fragment.c b/net/ipv4/ip_fragment.c
index b862c6eeedd9b..32f3e322b54b8 100644
--- a/net/ipv4/ip_fragment.c
+++ b/net/ipv4/ip_fragment.c
@@ -265,6 +265,8 @@ static int ip_frag_reinit(struct ipq *qp)
 	qp->q.flags = 0;
 	qp->q.len = 0;
 	qp->q.meat = 0;
+	qp->q.max_size = 0;
+	qp->max_df_size = 0;
 	qp->q.rb_fragments = RB_ROOT;
 	qp->q.fragments_tail = NULL;
 	qp->q.last_run_head = NULL;
-- 
2.53.0



