Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382161;
	b=hApLvtGpNUD9uAEWP9QtO9Bi95b3ipowREDRAu3rpHAGd+DFRPdwbuE9E1zJrF6qRTh8
	 wbItwJh4zdQqKcIZ8lxaJu6b1aigfV9cLOCaMzSKWZ0fr/eET1cOJ6m6UQwVa3KTiYQPr
	 cs3yNW1Bm7DZjn10tHVh6YwzmPYXWINuzD6l5fBejgM6oa1n4RkBg+FnwPYPguvCqQqUd
	 jTvqKHUQ/+FcGK5IyLeyNWtciXga6+fain3xYeZbc9rcS8Mf08p4tKgkHC1WmF5IuRcxJ
	 nq7G75gJNn7kAV+Q+LxW2Y7Rxh+BEeNC8C9E/89irdXT4HwTukAucCWNhU760NGRISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382161;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sk3grRYFYJM83pSSWf8uwd1ynrzkIq19jnxDLgPjPjQ=;
	b=s2XSYZhAQvFWB1BhX+XZr3jStZ9EsGYHMJid0hghMG5vwaoKsgZ2dB0xSirjiRykWiER
	 NQpxej+ji4fNxMdOqI2EAaSVZ4frjyBRh/n38sMDuwsjxhaxU9eLB5GmFtP8iJI6Qq3gx
	 AGQ/ltMgdBoeLStXCz5sFEBLfqDvTT4xv/7T3YMqecuzQsWGV9avw4JUbKgjPXR3eADqU
	 ASfcxLN/Y83WMitX5XWrhNRMwTGHWXZChPxjZ/pdLjwqYMVAFRdrAxP8UiVw/YMOSgte4
	 Wd7MvU2zj73m8/i7lNpY1BhOA6TVRt6feuusUdOX215E4HI8OQ9yjn+JG6LVPssMKnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ixn1hNOp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C4A606A32C;
	Fri,  4 Dec 2026 11:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ixn1hNOp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C31311F000C2;
	Fri,  4 Dec 2026 11:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382161;
	bh=sk3grRYFYJM83pSSWf8uwd1ynrzkIq19jnxDLgPjPjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ixn1hNOpcPWWUuYFR+/6bcgnTjod5cJz2rCnk0yePuD5w4M3BXg977t5Z3VnIE3n4
	 P4cD01VDWJUuYmpLRdVBkysJEaVmT9Rm/D7m8tEzV0kZa6weWtT2huD7S/gAns4EKS
	 h7WrDv3TnYDUSLFqkbmN5/RXWBMl/on9IvUQPE30=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 318/703] bpf: Clear family and port of a short address for cgroup sockaddr hooks
Date: Fri,  4 Dec 2026 19:03:37 +0900
Message-ID: <20261204100636.237745468@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 2abc088aae543fa97350df8b2dd5eedf622e380d ]

recvmsg() from a unix socket that has no name leaves the buffer of the
address as it is, and that is on the stack of the kernel. The program
reads user_family and user_port whatever the length is.
bpf_sock_addr_set_sun_path() sends the family to user space.

Clear the bytes from the length up to 4. Write AF_UNIX next to the path
in the kfunc.

Fixes: 859051dd165e ("bpf: Implement cgroup sockaddr hooks for unix sockets")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-42-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/cgroup.c | 4 ++++
 net/core/filter.c   | 1 +
 2 files changed, 5 insertions(+)

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index ab14b8bd17588..ac1f7882cc7d6 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -1791,6 +1791,10 @@ int __cgroup_bpf_run_filter_sock_addr(struct sock *sk,
 		ctx.uaddrlen = 0;
 	} else {
 		ctx.uaddrlen = *uaddrlen;
+		/* Programs read the family and the port also of a short address. */
+		if (ctx.uaddrlen < offsetofend(struct sockaddr_in, sin_port))
+			memset((void *)uaddr + ctx.uaddrlen, 0,
+			       offsetofend(struct sockaddr_in, sin_port) - ctx.uaddrlen);
 	}
 
 	cgrp = sock_cgroup_ptr(&sk->sk_cgrp_data);
diff --git a/net/core/filter.c b/net/core/filter.c
index e0a280cec411d..b65d58fe1d4cb 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -12278,6 +12278,7 @@ __bpf_kfunc int bpf_sock_addr_set_sun_path(struct bpf_sock_addr_kern *sa_kern,
 		return -EINVAL;
 
 	un = (struct sockaddr_un *)sa_kern->uaddr;
+	un->sun_family = AF_UNIX;
 	memcpy(un->sun_path, sun_path, sun_path__sz);
 	sa_kern->uaddrlen = offsetof(struct sockaddr_un, sun_path) + sun_path__sz;
 
-- 
2.53.0



