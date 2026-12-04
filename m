Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388031;
	b=tXHCtGMciGtWzKS5h2XkH2gaLQDBqJ7zv7AwaWu3R6dBXPU/e6TaizVQAvdkeZsR6Oe+
	 fzO81lUaOckO32rveKGiwG39Zq/sZK+/3OlnUSIXgISfXYgcpnhnMCYPMK9FJturubNJV
	 pQ8UKkAYS5wjDhdwirIXqIN0oRevK1Jqdp5lFm92Aqi/xh2iqt6XIjRg3b7HysReRvUZ7
	 CKWXcRHRglWnEPeE9djQ26tG5yzfIjxce3aI/Ci28GitcMVNh1r0MWgzXn6KTvlh4B/1R
	 MB7M3WmZ0F+tbhh6afiAJbKUrpCAr1g6q3eOWbt4TSseiHIz+dDUMs6H9o54HouBNJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OHtJJsbzWP6bljTiGWvX/caFEwk7B1Etg4PxMFWnv6g=;
	b=xE2dMJUsucytZKDtXVzgKEnL78YB3toa27AGH2glUqO6yTJnqHo1pV+uZ1WMk4IsADLE
	 4K7Sw+eu7j/tA3vmlSP0JQNcpZ6PlVvYnvGomShG0WdcS/5Fp+wtoG6GyyYe/Hp2wpJdA
	 vKzxTXdqpsQ/TLMUMU0Ns0Iv8rYOaG3X2+1UMURTScs9qV6zkCpa81NdAJT4ShDdFpkon
	 U2XYZglE+HKV6Q+1/UL6HPmKc0qzbRAumIn5jzzqBhO2jU//PDrqLzj2we2sEbz2gWcPH
	 RMvk6JiSlS8h/++i9RDePH5A29Y5lInyZ/uduYa5WxxLO5Y/D2+3cxrF90aJyv2PaKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LbbnCSxS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE46E606A32D;
	Fri,  4 Dec 2026 12:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LbbnCSxS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C26871F000C2;
	Fri,  4 Dec 2026 12:40:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388031;
	bh=OHtJJsbzWP6bljTiGWvX/caFEwk7B1Etg4PxMFWnv6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LbbnCSxSdKjL7NLs9Oqc/WXiHlwbH3gmv2iM/7fl3RYAQawYh80fnX9L2wbV9BEMJ
	 IcNfF7iOxX2Se98U46yYmz/HJxzBCvhFplU8mquJkq0aBLoIH4BMv9ENLTsklBSSmH
	 klLySVG+CsNcGpI4I8SPembtcHRlCLoe5/8Vi7vs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0459/1059] tcp: avoid double destroy in tcp_abort() of an unaccepted child
Date: Fri,  4 Dec 2026 18:59:50 +0900
Message-ID: <20261204100656.165050808@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit dbd62ad55a4c898f5a4c9edb20c0c062afb799df ]

tcp_abort() checks for TCP_CLOSE while only owning the socket lock,
then grabs the BH lock before calling tcp_done_with_error().

For a child still sitting in a listener accept queue (which can be
reached via SOCK_DESTROY or bpf_sock_destroy()), inet_csk_listen_stop()
can run in this window: it only holds the child BH lock, and calls
inet_child_forget(), which disconnects, orphans and destroys the child.

tcp_abort() then calls tcp_done_with_error() -> tcp_done(), which sees
SOCK_DEAD and calls inet_csk_destroy_sock() a second time, leading to
a double sock_put() and a use-after-free.

Recheck TCP_CLOSE after acquiring the BH lock, unless we just closed
a listener ourselves, in which case tcp_done_with_error() must still
run to report the error.

Note that the WARN_ON(sock_owned_by_user(child)) in
inet_csk_listen_stop() can still trigger in this window.

Fixes: bac76cf89816 ("tcp: fix forever orphan socket caused by tcp_abort")
Signed-off-by: Kyle Zeng <kylebot@openai.com>
[edumazet: recheck TCP_CLOSE under the BH lock instead of moving the test, smaller diff]
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261028160847.2170959-1-edumazet@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Kept the unconditional release_sock() and returned ret at the end of tcp_abort(), since the has_current_bpf_ctx() guard is not in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 0d0cf7848d83b..19359e35bb8d2 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -4744,6 +4744,8 @@ EXPORT_SYMBOL_GPL(tcp_done);
 int tcp_abort(struct sock *sk, int err)
 {
 	int state = inet_sk_state_load(sk);
+	bool listener = false;
+	int ret = 0;
 
 	if (state == TCP_NEW_SYN_RECV) {
 		struct request_sock *req = inet_reqsk(sk);
@@ -4775,20 +4777,30 @@ int tcp_abort(struct sock *sk, int err)
 	if (sk->sk_state == TCP_LISTEN) {
 		tcp_set_state(sk, TCP_CLOSE);
 		inet_csk_listen_stop(sk);
+		listener = true;
 	}
 
 	/* Don't race with BH socket closes such as inet_csk_listen_stop. */
 	local_bh_disable();
 	bh_lock_sock(sk);
 
+	/* An unaccepted child might have been closed by
+	 * inet_csk_listen_stop() while we were not holding its BH lock.
+	 */
+	if (!listener && sk->sk_state == TCP_CLOSE) {
+		ret = -ENOENT;
+		goto out;
+	}
+
 	if (tcp_need_reset(sk->sk_state))
 		tcp_send_active_reset(sk, GFP_ATOMIC);
 	tcp_done_with_error(sk, err);
 
+out:
 	bh_unlock_sock(sk);
 	local_bh_enable();
 	release_sock(sk);
-	return 0;
+	return ret;
 }
 EXPORT_SYMBOL_GPL(tcp_abort);
 
-- 
2.53.0



