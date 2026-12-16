Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438064;
	b=cGTF46XsMW+LkC6AvU+Hdktq/TNUYDDW0UogfPhOpklUeI1JKzEWcBV9/Ao//dqNN7Ez
	 cl0EXH/YNDuJOYXyWX57FcIyPF5T8FjxAXXyhOHcys3GP9fGDPYk7Ib1Sc97kbhFm4OGu
	 zjn11ZBB6SePQs5Mw/uOePt+BfIIxK3ZHmS/Q6TMWA+MLH/jJzUYiTwQgqrevjttazkYr
	 ni0yZYRXVGANplol1bXsTQtNJD+SRDeMy6wNdZub1WWZXpuxHwAQ0JrEgY9vFlmKNKssn
	 i5LoAWi1yVKYrp1eSF+fCdO3qHg+CIVF2z7+Kg2ZkhRlOoau8Jh1aQUQrHvduq0YXuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438064;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NltAAeUZMnKjSpBij9793Tp9NYf3TgMQ9IRr53hz340=;
	b=pEST2ljIMIYPDX98IqvwyXn1EeYBYHgbNes0iYMCxfqWfVJYxvg2a5JV7uEgCh3hQ90T
	 ZXhWeBpJD5VMdUywYvt0yyKdJdxtsKSYByeqk48IOggCzdIv+RRHmI52xXLH2MZWUdASa
	 aougR5qYRINF4M9DMZK4dNH6Ec3YeM6Inb1vvM+SncF8fi0nYIb6pvs/lhNcqCg6EzWCT
	 KV4Hh+dNRLcvNIuG7e2sEtkqyAW7hG20KIJx+aBNnc+xZ2abzMyqnRg1oK1v4NEMs1iFG
	 D1K5gCtnJJ0b3gbIy4BMioCg9UO5b9iyTzb+3B8CnX9LQQO5x0KaSLbBymA/hyHi0Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zm+7KsBa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83AC606A31D;
	Wed, 16 Dec 2026 16:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zm+7KsBa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273C21F00936;
	Wed, 16 Dec 2026 16:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438064;
	bh=NltAAeUZMnKjSpBij9793Tp9NYf3TgMQ9IRr53hz340=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zm+7KsBao7ZWBXex4OJyccZA85HbWjDXELr1SMV1jvd6ccNjlSCMiU65tk2qKx5N6
	 +w4gEDMsLT/1Afm7rg8dlBC6vYzfZ7YgIfRps+lFM9ydi+kR2pV1Y1fZBBJVFEOzB6
	 vepaIxJODeayNTvnvhOQ+0IXqabK0ftBGJFlL6EM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 209/986] bpf, sockmap: Check that the redirected message is the cork
Date: Wed, 16 Dec 2026 15:41:08 +0100
Message-ID: <20261216145334.481081610@linuxfoundation.org>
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
index 9b7771af5fb6f..296c7c41aebb0 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -514,7 +514,11 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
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



