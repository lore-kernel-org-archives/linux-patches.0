Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438040;
	b=K8JijGnkBfmNUeYpwuDroHkcBAe/XSfc8uOpBtiegZG7xDaKaU/3llz4x+38Aq4YyVkl
	 Vd2VbrERBJVluBo0Jn0WoZ1NftfIoWEKZU3QiwAioOUjcK+rUSPxAPlX6wxgPW+qhK+K2
	 0bMLonPx53Y58GAmLP2r4J2tMlFnd0O4neWtszp8hs+PGD34Jv1NdzyOfUx91QEUf98fh
	 RSuO5vSHD4o2GTbsLM1c3jeURcNcF2x8AU89tK6wakAPK0gPPqZNHuDQCKknZNCMuFx0a
	 Z6VbJrCbDJQLKsVvxFR6aWRugHB7L00bpwNDQz+9xTJyVjs2RsBA7XfKdiVG8lWB3Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YLg/yLGfEssO6O3UWEe+rvGVED/zEOwtn/MVgNuv/w4=;
	b=hMLsHzFTWMYmH8GcYtFhypISs4w2ONnrQvCKLB9pND/bhubof2/C0o1Lu2KXXKBQpExA
	 JW6fKtjU527jL7PCTOeYPOKgl1A70nssFlinrNgX587vavoxsnCd25KfsQ5Jhwu6j8B0Z
	 IBQCTlHI9UOoCbnFkWduynaajppmgxglPqUqMgKqjoSy3yvre+PfGNTfbrNCm9wof4jm2
	 20hU1wGSeFDdMjRSjD7re56Wxu/lNcbWUiH8sIUT/C3OiWx0uZJ3Ld9V9zHabc81Ay3q6
	 GkLzlkonWx8mNQ+w4BbMBJfNTXENX3gANh8jiqkHqal7A4m2Fgv/bnX44mqzRiSklBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gWahHpw2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA30606A31D;
	Wed, 16 Dec 2026 16:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gWahHpw2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F5FB1F00936;
	Wed, 16 Dec 2026 16:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438039;
	bh=YLg/yLGfEssO6O3UWEe+rvGVED/zEOwtn/MVgNuv/w4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gWahHpw2CylImkEwzJ02Bf9cf3lUsg5xJrZjOVa30czT8eDmsB0f57WpP3WI98hWm
	 W/4mIyAb3WVHzWPFdLC5ZOQWYRLj0J7nGMV8imIwVHmdJN+pzuQkyyhIDQ7TJaqDik
	 DjJpYWfis2eFywUUcVQh+b7u5VG1yO3lHPyavvJU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 201/986] bpf, sockmap: Subtract all dropped bytes from the return value
Date: Wed, 16 Dec 2026 15:41:00 +0100
Message-ID: <20261216145334.298421972@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit fa84be67b5bc2999c6962e18c5deee2e90483bfb ]

When an sk_msg prog returns SK_DROP, tcp_bpf_send_verdict() frees the full
message. It then subtracts tosend bytes from *copied, the return value of
sendmsg(). But tosend is the number of bytes that the verdict applies to.
After bpf_msg_apply_bytes() tosend can be less than the message size. Then
sendmsg() reports dropped bytes as sent.

Subtract the number of bytes that sk_msg_free() frees. After an error the
SK_PASS branch already does this. The SK_REDIRECT branch does the same if
the message is not the cork. Nothing changes when tosend is equal to the
message size. Otherwise sendmsg() now returns -EACCES if it sends nothing.

Fixes: ca70b8baf2bd ("tcp_bpf: Fix the sk_mem_uncharge logic in tcp_bpf_sendmsg")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: John Fastabend <john.fastabend@gmail.com>
Link: https://patch.msgid.link/20261102072112.4160195-5-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_bpf.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 44094b71b88f9..da9e47bcfe81c 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -523,12 +523,12 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 		break;
 	case __SK_DROP:
 	default:
-		sk_msg_free(sk, msg);
+		/* All of it is thrown away, not only tosend bytes */
+		*copied -= sk_msg_free(sk, msg) + delta;
 		sk_msg_apply_bytes(psock, tosend);
 		/* The verdict holds for apply_bytes, not for ever */
 		if (!psock->apply_bytes)
 			psock->eval = __SK_NONE;
-		*copied -= (tosend + delta);
 		return -EACCES;
 	}
 
-- 
2.53.0



