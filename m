Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917209;
	b=O6ROxIJM6fxStj3D8y4eZ3kyrAFWqocSAjMEiDsUYYQ452M1UmTfEj1w2oeymEaoKLdY
	 ZV2Ttc1TCnu/gHWarApQi1WQFvbmAqSVl0fPxpamSgm1ARzPjHCr1TTvsFhR01YWlghAu
	 EUk5sDxb2i1plWgHAfC5RA5iiTWNV6UTA9q2T3W6piGDFhgsTgP+lXgpU2jPvUVexbbw+
	 sO9GwGzImFWcqMITEfQMx9/uPV1Mmp7N4mAbyH2Sj1/PUP07cAE4KuXhc3w4gQE2AqSE2
	 z/MtzCbH6Zgz9+SJw/i6bp5TWsXaz0oC+1hD5da6FLB2Rxv5FDe7Mdtx1aRBkN89EOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OcFA7ACpBZC5/mFZx6dnnKBDpgY6NjiakTtbIFGjBvc=;
	b=oeMswQnIlCdKf+5+fQcX/H9czdK0EwOkP8XkMyBMCo11kYgFrdejoAh/WkuOMhmNrW5O
	 yr5H9covuHqIfjEZqOcx89ZIXoxx0YWwZ70BQ5jUdY15wKesxD4BbbqK5S7hPLu2uc92i
	 j/aiq64uPI+pKSEbWU0RpDcZl2VZA+U4yOl1CFAMS3lszbShQER6Eq2PK15vGO5vRdd/D
	 4Y1zfcPqGTrOn8RMegXr6iTFOAHRUzQ7hqSuDZL0L2jKzzZae3SqgTkhXcRl7jaRLG9S2
	 F2UwOB4IqF44+f5t6A2/0e/wJupgSKHi2Nk8Qwq/LRfbBuNtO9I8pwbYkD3O1GHlIlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VPIHoqxD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9AB606A329;
	Thu, 10 Dec 2026 15:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VPIHoqxD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AFFD1F0092B;
	Thu, 10 Dec 2026 15:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917209;
	bh=OcFA7ACpBZC5/mFZx6dnnKBDpgY6NjiakTtbIFGjBvc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VPIHoqxDLXK+toq+0tvj+XphRGlSJEe5P2n/HRPaos+anTAhjljoSx5sPSZ0qAOLy
	 7pQUsH9awfSebPWRRZXnzHtEEmqRKOQ7GmEsVYeTrQptfnv3AeeGeMEIxkwODaK6TN
	 Nw6nl4JdYjkpY++Ho22yHL/R12NW+g9JnF1y612E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.1 100/443] net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF
Date: Thu, 10 Dec 2026 14:35:03 +0100
Message-ID: <20261210134022.642733701@linuxfoundation.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

commit 2b63c96c723cad8a69dc01a40789166199c98275 upstream.

SO_LOCK_FILTER lets a process lock the filters on a socket before
handing it to a less privileged one. Once it is set, the existing attach
and detach paths reject changes to the socket's BPF filters with -EPERM,
but SO_DETACH_REUSEPORT_BPF does not check SOCK_FILTER_LOCKED. So an
unprivileged process that receives a locked socket can still remove the
reuseport program, which then changes how packets and connections are
spread over the whole reuseport group.

Return -EPERM from reuseport_detach_prog() when the filter is locked,
like sk_detach_filter() does.

Found with a static analysis tool and checked by hand.

Fixes: 99f3a064bc2e ("bpf: net: Add SO_DETACH_REUSEPORT_BPF")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261122-reuseport-lock-filter-v1-1-a3e5324c8d55@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/sock_reuseport.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/net/core/sock_reuseport.c
+++ b/net/core/sock_reuseport.c
@@ -731,6 +731,9 @@ int reuseport_detach_prog(struct sock *s
 	struct sock_reuseport *reuse;
 	struct bpf_prog *old_prog;
 
+	if (sock_flag(sk, SOCK_FILTER_LOCKED))
+		return -EPERM;
+
 	old_prog = NULL;
 	spin_lock_bh(&reuseport_lock);
 	reuse = rcu_dereference_protected(sk->sk_reuseport_cb,


