Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911827;
	b=HaMjzdcmZHOJFlp7pGg+f01HiAkBvb132hu76SaMXM/z2l7F/9iYBj/ONmhYquJRQ3V7
	 7RCbMbmQ0exw6bIjw6xeZ8LkUYqXTBMIrBTpRfCZOney7XvK13VMu2VbzZ5Nw5JbIhv+1
	 RlN0hclXJgey3mcXhTCqfQvPNU8ogxdKwSeiJz/WXQsZJpx5jRqv6M8s7S/Mk4zsCcRHW
	 JspTuCQ62ujmK+QKNHDIEUmexeeIhMMTyxQykYzXRrCDHodvcPBLYu1ASCr+bMq9MS+zx
	 VXJx4HcPwE3U0iVNhyyn3dMKPCa/0TsYXdprt9eqkszHP8FdLUqAfYCt7j+BEMphDRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vOeUSfhsQnqOZRmYubmj0r6Ej/S0tdxxdCCz9GGwzSE=;
	b=Tjky6wkwnKCe2bD6E45okQOIgeJDlZRsTnfOmvIl3WcpsDsUx4qnvfKt/6K5lCA9M0OQ
	 NPMqNYv5Np27sfKMxFO/ogvxL0DJ4KKxNYzlL84CdSg7nC+JczFE+PLb8pKuSA4BLPue4
	 qj2y8gKs+98QicSUecg66PU/Lls69W0ImXgm9yH/EIMTUNziVWGE8apwl5FT1IjehY4oT
	 c8oae8IbpGQhku7kVSeId2dTwjPetvrbRLTc2CoaKbe9TDvqNInzGQOG9HAj3voQqMIu6
	 QvfVtLCA8KgtVqmqO+UziH9wRL9l0Lc7EbNhaZ+P/sBeBxVDGAAGkXHKQHfFs/L+woQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W4KWTPIp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC9A606A31D;
	Thu, 10 Dec 2026 14:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W4KWTPIp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7E71F00936;
	Thu, 10 Dec 2026 14:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911827;
	bh=vOeUSfhsQnqOZRmYubmj0r6Ej/S0tdxxdCCz9GGwzSE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W4KWTPIplRiz/OZO+icPhEybFjDPqMg+qGIDcWt7bNlDPNPVU94N70dMcy72vkMru
	 7GbDSTU+jsKPqG5//mPrXUcMo9sWIqCb5QElChIoKrcMZwN9UmTyRFvFYdIbusWlkA
	 bZvdAhvSklY12VHJKIq7uw4rkhEOPY4Ds77Z2Mmo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 096/588] net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF
Date: Thu, 10 Dec 2026 14:32:48 +0100
Message-ID: <20261210134034.548574773@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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


