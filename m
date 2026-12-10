Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914110;
	b=1BC+svYVszn1XCgLvz9xYSlcVzmwnv7RhMTxTl1ldQ6jPJKA5WvXXrsKSW3rsiV5IbYb
	 8yq2PUD7E0hMzUykXwH9sMps/NUG0hyU/mYSaTlpQ8oJJD4WtGOin6nKOIybCurVLmpmH
	 2EkbV5HQuC29sVK8k+ScTvB8d6KZ6gN/ID35UiT8j5eEQMq38HAKyxy/Y6iTkHtRxrOPw
	 UWUqIRpWISX/vFidJvh8b8L+p6LjWAvODcgC54b9e/q3/xQNmQxo/YQ3JelrBP/9M+fD0
	 VDOfcS1zX0/OtwX9FTPixdjb2l4Vw7dHPwQPitO5voU0Aco49BdkjfHvreVllIRtptA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HsnvgBTaTyCPFbSCZWHLhXYr6O+yxYcDdbF8P32G53I=;
	b=e2uRessgEhOPeNOhKNrh2D1LIML3t6C/oumudLtZ/2xUAk/jjcmV0YBuCjH6/c6+mp1w
	 8VOcve0KHELXwpRE5f7WdBy/OFrFxJvYQkjSJI0Z7EfZr9YLLQLPFBapgfD49S1/OGysc
	 TtK3WIuQC3WXPymno0VR1A+IIhirKss0GmkPZv09v+t99E4Sc6750bwrcu1kfM9+FdE27
	 Gx5oZ9MXBRyWkcFACyofGHq86tsLCEu5tiI5snZ2mY/otbAkHvm3SUWOTkLuj+bYtVdlg
	 nO/dbwjmbtyH85CDBZ5G3Ly0e71yd5j/UpLY2wngsONvO40WatjHWueAupxiPt4Cc2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k3B1du7j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983BA606A31A;
	Thu, 10 Dec 2026 14:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k3B1du7j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C8051F00A06;
	Thu, 10 Dec 2026 14:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914110;
	bh=HsnvgBTaTyCPFbSCZWHLhXYr6O+yxYcDdbF8P32G53I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k3B1du7jZ1AB2vRvaSjOXgCyF1QRG2z6ljVKvEPZtwDrRhJyfUogtD4WmgUzIA2h8
	 bktzWBtIaNyZ4HyAYo8WmSNGOGSZgW++yW9aCeiJNkeeRn31TKKAaHD2M5yJc15eJG
	 6oFa3mDjHL4byKSVhjkTZ0nYSflOvG5GaNQdHfsw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 152/592] net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF
Date: Thu, 10 Dec 2026 14:33:43 +0100
Message-ID: <20261210134036.319006406@linuxfoundation.org>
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


