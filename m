Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910583;
	b=NDOPVTjfaDcy/fOTgwESg037j1GaEnYBwWD2TGZ0c8Rjs1726TOoLo6DZw5X893mNbIy
	 hV+3wLw3SWROIKwbaUSkNque4tP70vVz7wSW/M1gygsvOm2kZ08oMlGMFaX6Q0K/cxbYg
	 10UIKD+kQmZRa7rLRSC5MzYUwjppuxIYj7i4+EvhLX+Hp4Z/XwcTUxSO/YKHFUr8MpwS1
	 B/74J8GpxLjs/F0QeeAn6uLI0c1daHcXRwjVX2MCEGd293GnW3q33Iwb9shzJUhv/Qxsh
	 aNEwN8gnnuPRniUw27h6IM4hIMj64ZATFwT6VQRucnfXT6z2DabZBmZhHVmdSuyYyIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=laOtw31qWKP6+I0UqMVcK4npdZixLUO9n2FneFJTJN8=;
	b=ODXg7/LcY9xewPSqhrhQHxIM4XeZjaUyImBAvE+bA/essQIkZUmhL91Ps1tt1aOArw7v
	 q7Ntju9wa/5/O3pbRTOC4G2l37YP/XA8FJWxdOclkAOmY75hbi0+8ZsbitlS8hwFCn/wX
	 IM90F1zbv+FI6/0tEKhqX09eCHyw9I2orTWsyPth94aTpy77R73bYZCF3DpZq+fDWbcoJ
	 bNVcItBxnc7DhStEQcfoNEVSJWeyd3uRlVXyIb9pbtQnLDfC4Qnj3e8ofBJAIP5aLTPc7
	 RdhXdG4O8az3tguYb44BgJ30vGsPjpaWPKwEIC8BdPCxog+XcfHBeKVZEyhO790ZV6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mykTqdLG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E29606A31D;
	Thu, 10 Dec 2026 13:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mykTqdLG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB7A51F0092B;
	Thu, 10 Dec 2026 13:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910583;
	bh=laOtw31qWKP6+I0UqMVcK4npdZixLUO9n2FneFJTJN8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mykTqdLG7HDPhEmqEUeT9kGNf0XpF29HDnuuIiDMkoxkoPn60P/ZrwU2YWNlxPRk0
	 NDrZRX+KDvgdr53GvRPckjq6KVvFTeNl5iGsvbIs2/gXImBtnSKAZk7zi0oWjel7pa
	 Ct3kKNGDcDR5tIr1WhUasfGep9YeuGtSRRnUIOMg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 165/509] xfrm: espintcp: read the socket error queue for MSG_ERRQUEUE
Date: Thu, 10 Dec 2026 14:35:12 +0100
Message-ID: <20261210134027.735236335@linuxfoundation.org>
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

From: Baek Kyu, Kim <pocj8ur4in@gmail.com>

[ Upstream commit d60bd31718cd22e24c1deb9666adaef3343bdb9f ]

An ESP-in-TCP socket can have a TX timestamp queued and report POLLERR,
but recvmsg(MSG_ERRQUEUE) returns EAGAIN because espintcp_recvmsg()
reads the IKE queue instead. If an IKE message is pending, the same call
consumes that message as though it were an error-queue result.

Handle MSG_ERRQUEUE through inet_recv_error() before reading the IKE
queue. This exposes queued error metadata and leaves IKE messages for
normal receive calls.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/espintcp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index 4052ae5bbb2ea..3e23900d6446b 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -148,6 +148,9 @@ static int espintcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 	int copied;
 	int off = 0;
 
+	if (unlikely(flags & MSG_ERRQUEUE))
+		return inet_recv_error(sk, msg, len);
+
 	skb = __skb_recv_datagram(sk, &ctx->ike_queue, flags, &off, &err);
 	if (!skb) {
 		if (err == -EAGAIN && sk->sk_shutdown & RCV_SHUTDOWN)
-- 
2.53.0



