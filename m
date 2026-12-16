Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442838;
	b=OnkJ8+T902r6IddtXiXo1fH5hOZgki0QTz/5JmBg8pT/oMo2Wq4VLUJDoRC0hKBvMKce
	 YpfBdLC+KAhUo5ktmXv8Wi15EXgqZtuGVsEob0FL3vQ68gKvvbDt6gePjH63c5k3NXwzM
	 /YLTJSU4++pKWg/SWVLmhlpr1VTC1+VuL6vO6iXaUrfKw66jRB8awZCCEiV8NsR4zLlAw
	 xF/EkuuUWreOfbCIBCQCZxVTtQGKzTVmH9itg1tqQJuiKq+JyxGT1NXaHjglZTpNDa+sl
	 h2SxaOJuiSvjuUMztuH/fbL8QsTmM99jKrExSLCLPxHBICf/9evrg+uINMAzF8VUidw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442838;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Gk/cpzVTY4UtOWNJquDVc0Spq/4s3Pc4Y8Wj4ZoTN8=;
	b=AhqYQUzLPiTIrUPbmHJ+tVFnSQ57/lBxBSPdCk8AdQ4GoyIrw6eJoapvN40bo60OwcyP
	 Tngf16IVkku1U2zr9oCXRmtfblmRM+ef4jLv7R+hgdzbdJnLyoExY8SXvo9hR0RzfP7LK
	 dhIEzGCrQv9Rft8swpftKmKoh7hnlFeS6WetVgdsv8nDAwwvfqsZt3hwPA+EXe1qGGYCo
	 izgzRUDPxxR7ynZiyu8F/oz085RC+V/K57tJPZYHpA2EMtEw+bGuoPgLygM9Ww2I8VMWw
	 uErMd34AoPSS2XogTFaXy17zyx1iQR0YerQBw85s0FaADuzBRvW9NrhfRqtWaIvGm6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="eCwcP2Z/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D25606A320;
	Wed, 16 Dec 2026 17:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eCwcP2Z/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EBB61F00936;
	Wed, 16 Dec 2026 17:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442837;
	bh=3Gk/cpzVTY4UtOWNJquDVc0Spq/4s3Pc4Y8Wj4ZoTN8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eCwcP2Z/5gFM51AlckZZ8P8dKjzn2IN+LWPtYMqhCsBR4r+5kYXXSXahEO6eQf0Jw
	 9YZ1AjJ8D7E8Qx+uMikkcNCCpa7DMml5lST+XGK756cAeMFO3r1OnM5IBoSs3L7H1I
	 BNOJJhd1h0ODPKLRpGI4oAolXFNE0gyvcgFZF26Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 178/631] bpf, sockmap: Check that the redirected message is the cork
Date: Wed, 16 Dec 2026 15:45:54 +0100
Message-ID: <20261216145258.883887343@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 815cfc482e631f713d18944d4e81c1d41fe91fcb ]

In tcp_bpf_send_verdict(), msg is psock->cork or the sk_msg on the stack of
tcp_bpf_sendmsg(). If psock->cork is not NULL, the SK_REDIRECT branch sets
it to NULL before release_sock() and calls kfree(msg) after the redirect.
Thus the branch assumes that a cork is msg.

This is not true after release_sock(), because a second sender on the same
socket can make a cork. The first sender can run the branch again, and then
psock->cork is not its msg. Nobody sends or frees the cork of the second
sender. kfree() gets the sk_msg on the stack, and the kernel crashes.

Compare psock->cork with msg. Nothing changes for one sender, because
psock->cork is then NULL or msg. The other branches do not change, and a
cork is still not safe for two senders on one socket.

Fixes: 4f738adba30a ("bpf: create tcp_bpf_ulp allowing BPF to monitor socket TX/RX data")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-14-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_bpf.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 585269e2dff91..23e26e5697819 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -515,7 +515,11 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 			psock->eval = __SK_NONE;
 			psock->sk_redir = NULL;
 		}
-		if (psock->cork) {
+		/*
+		 * Another thread can make a cork while this one sends msg
+		 * without the socket lock. Leave that cork alone.
+		 */
+		if (psock->cork == msg) {
 			cork = true;
 			psock->cork = NULL;
 		}
-- 
2.53.0



