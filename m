Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383633;
	b=Fsl5b/kYEERqmKT6nZ01/TViKBNI4nAeKf04MCWyNDeM89YW9mwBLMsjraA+cksxTN43
	 WlVsKde5CR89DvHHggt+bbEKqO2+0QGtmHOnm8niIYfQxRtIj8DRnhqEJ/QtJczuTw7rA
	 l9UiMgLiY/9RJtihrlnAwd3qLxVUFS6T1yuyUSCkC6FFGhbvaDj+IdrgF7XycG0oTDOJx
	 ZwSzkR/Ko2RfCqoKNDTWH6hAsCE6yIXQ/g6Pzh8jIwhyFjwsQchd1rForS+Xdi/X3nZvV
	 eKluoOo9uw4Ynvt46ler+xVC8tULk0U3omQJlHEaHsxTjMOoVGtp2HTLwORS8DZqa/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JVUAdrlud4fxQ2wUO9D0kvJ5eLFjgAI+8TZ3aPLlpLU=;
	b=CgsazILSMLwSClVYIc4cjDSCUfe+RTjdf5oqr9upkto3JUeparfRzM8VPhanIlpFt/Yd
	 B/LwA2ggAR2GtPoUB4FyLJO8Cfdib0+ghNHzG/SdNFppciFLQyv2xz9ZBkJODheyRb4Th
	 hzn7bjHJt/kaijzTEVl0/dqci87nGSqT0GpeA5XoGMp35uTaXBViS2f4Ko4VCvIW2MsxK
	 IedrT89mRCiK1aCoLbRJgDGnggn9tfAfgj8oYIPBON/9f0F5HUhVepFhRARa1OyqOFu8e
	 SvOada49G3HIDmsZmKG/QrU0/vY6SVx3IDjfLIiLtyfkDlbNr3242Nd0HKJpIwoQTYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ue3Bn581;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262D3606A322;
	Fri,  4 Dec 2026 11:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ue3Bn581
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91AD51F000CE;
	Fri,  4 Dec 2026 11:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383633;
	bh=JVUAdrlud4fxQ2wUO9D0kvJ5eLFjgAI+8TZ3aPLlpLU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ue3Bn581U11GWtqm2npq9Ey4Xw+4AuuukPhw1I3w3DL/1Yo24OSJTbZyQqe81CqT2
	 hDXEYCvzBI3cCxbFomqweSvFyDGnzUPMXxwZWmv8byYStayJ84J/3fk9CgtaZd9hXl
	 H61wW/nAZ2P0zVQzjM/mJl2vofntAbSdMuQX/5cI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 305/555] bpf: Clear family and port of a short address for cgroup sockaddr hooks
Date: Fri,  4 Dec 2026 19:05:48 +0900
Message-ID: <20261204100621.021068687@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index 03e31f1371715..4439957fe8827 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -1719,6 +1719,10 @@ int __cgroup_bpf_run_filter_sock_addr(struct sock *sk,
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
index 1575424d4ca65..4efe10a2fea6b 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -12170,6 +12170,7 @@ __bpf_kfunc int bpf_sock_addr_set_sun_path(struct bpf_sock_addr_kern *sa_kern,
 		return -EINVAL;
 
 	un = (struct sockaddr_un *)sa_kern->uaddr;
+	un->sun_family = AF_UNIX;
 	memcpy(un->sun_path, sun_path, sun_path__sz);
 	sa_kern->uaddrlen = offsetof(struct sockaddr_un, sun_path) + sun_path__sz;
 
-- 
2.53.0



