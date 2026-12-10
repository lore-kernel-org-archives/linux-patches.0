Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910458;
	b=Bx37aBq4GHcR5nheCEwGFfnEDxDHAN2a/feG/EtKgcYli1FnRhTAQMria5r0Fq0jo5ok
	 28SXga62KpK2cvS7QhJE9lnhiJPfRMgBFoU4LHJKmLsGqpXGpq0Ecd2FnErkqQ4X9L5iz
	 uCIIQxo+7JErnLnTrUIZdOJlIdcC7H4Ku7n0l5nCwBtPiCI8OiwWstuRiTjgQvzJ8zNCa
	 SMVOVvVIdVn+CqtYxahU1r3ngbxeDTOOpwJa9HR2U5nwg8K8rTjouiUe4oueB1MB5pdyH
	 +e7s+6uu6OhR4h/qYMdEDuiLvoTQ/b2nA90ZXDgkIj5pS0spj/W/c/VJ95zuNvq9E4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eacogbazTFXu8lF5oij5FFXgVYLC6uglmrD3GcWCdFU=;
	b=zJXVvnRHjbnR79mgK7laatvm2KYI0rrHY+1CYpQSxJDJcB+r3pUXu3XXVVZk9H2qOVl8
	 0fRDllZt4tdq68zCyLXUHLGAMHhg3DdJcPSdsRJEkIW8siZMphJmEE/XJSEZNek3tkYtP
	 TvGxTq/+yQrxGnVvHh4vhUVsvYbVWU83OIKWtI4PnCo2jxTZb4sGNUjaMG4+scFlqLvTP
	 GynmpOM6Dk38t7ya7J3kXdOe/LMS5fd9sgbxpeOZaq2klVLnPmmkmeE9oJHgAidwsy9ZA
	 btPBQJepRJmb7PictkKkb0WYsX7TUXi4oFphcJdTosJezofozsHdzPS42HKJ4GxQNbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q3UTcYiR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B1B606A31A;
	Thu, 10 Dec 2026 13:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q3UTcYiR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CCF91F00A14;
	Thu, 10 Dec 2026 13:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910458;
	bh=eacogbazTFXu8lF5oij5FFXgVYLC6uglmrD3GcWCdFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q3UTcYiRRUK/Z9pxEUZjqyXeOC6poQlpPP8BcMD2fvIhPfD0HpbJYOl/FMtontZda
	 TrSilbphgUMj/TV0ZWkRlqBe6b9/QzGl5HZd87qF/Cr11AC+rzC3RRNHvTCppo9pTk
	 z3DTO4wRd6tofu1Rh34W2OU5kIiWEsYS0kSo3U2I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 082/509] net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF
Date: Thu, 10 Dec 2026 14:33:49 +0100
Message-ID: <20261210134025.531570111@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -739,6 +739,9 @@ int reuseport_detach_prog(struct sock *s
 	struct sock_reuseport *reuse;
 	struct bpf_prog *old_prog;
 
+	if (sock_flag(sk, SOCK_FILTER_LOCKED))
+		return -EPERM;
+
 	old_prog = NULL;
 	spin_lock_bh(&reuseport_lock);
 	reuse = rcu_dereference_protected(sk->sk_reuseport_cb,


