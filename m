Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444575;
	b=M90rmnL8Sg/7iJubtzXIRt56Xvi+dMLt530n1uzHvgIc280HU7eoC758ib4XiTLHA4z+
	 EQhvTMv9QLDYLnNeAq79lO1nmkrPK95CKj9odgQxqkrht2Xzzk9xe5EgQe3ay0VUDq7e+
	 fxR2Q0wjJkzMS1ELk9X/bRW/NneUTati2G6NWJ78ech+FGig9MhD3QEmuCY0/eenIYlZU
	 PhrV779XcSArnq985vEifHkQus3/D3FMFtmQ7f8mv7wIo2Et4kpSfF6kknC56oweNP6Js
	 q6HOhcPIOW5HhoEr5SjswxcN/GoXFy8vKdcE5F+pmleXDNpU3NIvKRSpdQsnasJVh1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444575;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ogWvs2mkPIC2tS5jJyKv9aAu1tc3Q7ZAMLTEM9RyAVs=;
	b=eb8ypRQtQZXTz/us8WmyltD/G35xbW857IpUOEgzyOxWZlEJytAcdRVIuhBNP3kHHour
	 pyeM7AhY0FS4bBMBfAc1EO+9ZhKSUZ3F8f48xvb4l1jLtNc75tsI0+wVqFCphcQTYRrpA
	 +8yw8YysThK4wGNGXQbdkxaL+5EyhKwqILnIS14VT0l5xhWxZ17p+3MWLfaJ281FljUkH
	 du7e5AcImtKqYO8Tns5o712hre1uJy2B3/H/O2VJl2QoSJWvScyd1MRXSDgp+7P7HoP4k
	 +81TzQkHFTzFORczIn8jWXR7UI/1BPWNBnbiucmw5lgcLG3TnyxF/XiObyYufO6VLtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PaqyrczU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896E1606A697;
	Wed, 16 Dec 2026 18:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PaqyrczU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5D01F01566;
	Wed, 16 Dec 2026 18:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444575;
	bh=ogWvs2mkPIC2tS5jJyKv9aAu1tc3Q7ZAMLTEM9RyAVs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PaqyrczUycOamS6FXspBeQrnIis110eekJaiQQ3Nd90cYw8gu7nIkXoBG4B1hnsps
	 EwvET6VsjMwu7ZzHyT7tMI14v2jBXnBfpVFjrF2yKNb1O5OmpR3Hxvxjjd1uBNoDEp
	 JP7lifAhHPEG3vBzHvIOgTr4+nk75KfIu7yLpWFI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 156/540] bpf, sockmap: Write sg.start when recvmsg() faults
Date: Wed, 16 Dec 2026 15:46:53 +0100
Message-ID: <20261216145250.480340706@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit b889ea1f6dbeab953a3b1e752cc1d4fda2c46927 ]

__sk_msg_recvmsg() copies an sk_msg to the user buffer and starts at
sg.start. After a full copy of an element it calls put_page(), unless an
skb owns the page. It handles 0 copied bytes as a fault. It writes the new
sg.start after the loop, but not when copy_page_to_iter() faults.

  element    0: length 0, put_page()   1: fault here   2: not copied
  sg.start   ^ today                   ^ this patch

Each subsequent call copies 0 bytes from element 0 and returns -EFAULT. The
user cannot read the rest of the data. sk_msg_free() starts at sg.start
too. It calls put_page() for element 0 again and can free a page in use.

Write sg.start in the fault path too. The commit in the Fixes tag removed
this write. Do not write it for MSG_PEEK, which changes no element.

Fixes: c9c89dcd872e ("bpf, sockmap: Fix partial copy_page_to_iter so progress can still be made")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-2-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index dd1c254f19012..5d5fa36429697 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -442,6 +442,9 @@ int __sk_msg_recvmsg(struct sock *sk, struct sk_psock *psock, struct msghdr *msg
 			if (copy)
 				copy = copy_page_to_iter(page, sge->offset, copy, iter);
 			if (!copy) {
+				/* The elements in front of i are used up */
+				if (!peek)
+					msg_rx->sg.start = i;
 				copied = copied ? copied : -EFAULT;
 				goto out;
 			}
-- 
2.53.0



