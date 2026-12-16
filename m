Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438031;
	b=S95DYLfVOWmdsPMq7TlZrSenry8F72nEqtW0F3sp/dzVUA80AL6n8Tu8rQ6EVCGYVjmM
	 4hjyDwx+F252gcSvPUKP3FMsBSCJe2McYMQag4Ds1E/Ew4BA4MoGIInGzQ8kSU7B8Zukr
	 KSmUTY6nQWWxphK3gVMR/75ZGs8xInY6W8q40T9kzwv9HYBdaj6+FHu+5cqSH8/9URRnH
	 ddq52SZoL6s2aBeIyHUX9Vksh+sS50Ftlz0E/DSWlKWejNJfjEtiKtNnCS2BMoHkMVGva
	 7Lmrsygus9Un6lRsGXVh4080qR5yWnNEa0PswkO052zeush2urMw2v3+Ol6W9hdLiaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aF6Kl2P6R89MeOZ629B/j03V69blFv0YOF3736/W3mg=;
	b=UufC43/0BxQD7LNGWd47gYYA1STk6hI85+KFQz927ocC3lEkaQMWeGZCH6LjBJCP/6pm
	 V76I8WJYtH+2ho8Tm8+QLGPGkX9/C3vDQSEfr8XkhpNpEVU4SeSMZcUHtX9bEXgRIu/7l
	 KwzcRpiFVnU9+st9aCfPTEe6byvGl9BsOJlFMEu6UpcmvcLN82vzBFNNSpbgWPGuGPlEQ
	 dJCXZmnkV5mcV3aELXEAxE89ylPGXCvBNRscT7WlGMJqtk/g/kP72T566P3S+UIUHEGB8
	 EhlNUVpPKac4VvzLW8pk2CHCfp9Oni8Af4wIUs26Gir4PFXRuO5vH+8jRV5Vz/0WmTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="0GY/bsLK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F96606A327;
	Wed, 16 Dec 2026 16:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0GY/bsLK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0D51F01568;
	Wed, 16 Dec 2026 16:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438031;
	bh=aF6Kl2P6R89MeOZ629B/j03V69blFv0YOF3736/W3mg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0GY/bsLKUcISmvzAj3FPw4oV98Qcfve+itTl4nMnbgPiG4PdMZKv35iud/B0SxATn
	 yPfJ5XS/oVMA2oSD9z06fCWboZjHrG7dmFwi5kAHbZ79Vu4OIFWoR15Uy2IF6HgCEa
	 VjM5QUnzojUOWRogh/Y9TTOpgupkkYNDK7u55qlQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 198/986] bpf, sockmap: Write sg.start when recvmsg() faults
Date: Wed, 16 Dec 2026 15:40:57 +0100
Message-ID: <20261216145334.227410823@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 5a978dd68520d..f2fecfbf68ec5 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -444,6 +444,9 @@ int __sk_msg_recvmsg(struct sock *sk, struct sk_psock *psock, struct msghdr *msg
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



