Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916465;
	b=Y2pE8vVNygPG0Z11xxxww5PhvpsWcG9a+3DsNu5cWzCT9b1L+GO85/q5xJmhahdYsIxN
	 wOhaML6cNDhhKRit7XCCDKhJb0BAg+0diMBzIlBlViJOrINHReJNSTyxu4etEa9PwdCAH
	 NxqinyXM5KQk2McT2MGhWIlDqd31F/d9xEOrij4yvljQjPvIAUL7I2uRChJ6QpiAN0RDm
	 R0EM4jEhLOL/MKzagrLBivjK7yQZ4WCJKb3w3dyhnCoWu8SGza/tMcbgCh4wp2M5GpHg5
	 OCqNlYAEAVOdkEUHWb/VL+R842cNcU/aFIvhHFW7zVG0GCX9BzlOt6pgVWn/r6p7Wvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ztKhgq7Yc3aLYElqKXkSw6S8f7W9AmTTK0bXLqk82LU=;
	b=4uEEowlpSpBrD6OhU5YFrl/qGEiZGRKOtq18sZnttJRDG35gm2uyiW9kp1izBSsY7zWi
	 0gOl94/LfT5FmDT4s3jR/RpOTsys0l8QjPJBYvJY/iI/3Ew+sVO6XUHOIFzRyi2iXWzu9
	 79JwlC0gO6zrhjE/HWKc0BiZsanpZ+gop0oX9oz+pQXLLrINBdindni3c4NoyzQaJVFCS
	 ioc9vGzUsX49hjRZ+1yWu3RJn6y0cQOzgF9sGuF8ktnEfQQeEIelzYQFHi0cLoZm2CoYS
	 tcxxcjih2Y6rXD/oXwmWhzYdX70fhLBzcJZks2pNDfzTn1YXmSbAGW/5U60F7fY++mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cty5HAFT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860D8606A327;
	Thu, 10 Dec 2026 15:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cty5HAFT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D77DD1F00936;
	Thu, 10 Dec 2026 15:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916465;
	bh=ztKhgq7Yc3aLYElqKXkSw6S8f7W9AmTTK0bXLqk82LU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cty5HAFTwIBjYiw4NqMzAtWTSnQN/jp10hEwxaNDLQaHz527By31c0j/XVrhOzEhC
	 ZLL7nK8byyx0yRCBrX/mjAJ4/JCgA/u1TV/3yhmV68qwRrkXePzrOPCgxReEaifwcy
	 FpekiQqQbXJlZAdoBFN3fGVDi7Adu343a6qmTcrc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 384/502] bpf, sockmap: Keep the parser and sk_data_ready in sync
Date: Thu, 10 Dec 2026 14:38:52 +0100
Message-ID: <20261210134033.347102837@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

[ Upstream commit b3a433f20f0a247cb2c4664b6e1400253287da63 ]

sk_psock_strp_data_ready() takes the psock that the socket has at the
call. An update from a program does not wait for the owner of the
socket, so that is not always the psock that has set the callback, and
it may have no parser. strp_data_ready() dereferences a NULL strp->sk
then. Look at SK_PSOCK_RX_STRP_ENABLED, it is set under
sk_callback_lock. The event is dropped, as it is when the socket has no
psock.

A socket can be in a map with a verdict program and not have it, the
program was attached after the update. Another map can start the parser
then. The delete from the first map restores sk_data_ready and nobody
stops the parser:

  WARNING: net/strparser/strparser.c:451 at strp_done+0xef/0x130

Stop the parser when its callback goes away. The psock can outlive the
stop, and a later update must not run strp_init() on works that are
still pending. Start the stopped parser again instead.

Fixes: 0126240f448d ("bpf: sockmap: Allow update from BPF")
Fixes: ef5659280eb1 ("bpf, sockmap: Allow skipping sk_skb parser program")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-45-alexei.starovoitov@gmail.com
[ sashal: Adapted parser checks to the existing callback locks, preserving the separate TLS receive path and rechecking saved_data_ready under the write lock with a READ_ONCE() load of the parser pointer. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c    | 12 +++++++++---
 net/core/sock_map.c |  4 +++-
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 68e6ae176174c..eb0dc9e7aa976 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -1178,7 +1178,9 @@ static void sk_psock_strp_data_ready(struct sock *sk)
 			psock->saved_data_ready(sk);
 		} else {
 			read_lock_bh(&sk->sk_callback_lock);
-			strp_data_ready(&psock->strp);
+			/* This psock may be not the one that has set the callback */
+			if (likely(sk_psock_test_state(psock, SK_PSOCK_RX_STRP_ENABLED)))
+				strp_data_ready(&psock->strp);
 			read_unlock_bh(&sk->sk_callback_lock);
 		}
 	}
@@ -1187,7 +1189,7 @@ static void sk_psock_strp_data_ready(struct sock *sk)
 
 int sk_psock_init_strp(struct sock *sk, struct sk_psock *psock)
 {
-	int ret;
+	int ret = 0;
 
 	static const struct strp_callbacks cb = {
 		.rcv_msg	= sk_psock_strp_read,
@@ -1195,7 +1197,11 @@ int sk_psock_init_strp(struct sock *sk, struct sk_psock *psock)
 		.parse_msg	= sk_psock_strp_parse,
 	};
 
-	ret = strp_init(&psock->strp, sk, &cb);
+	/* A stopped parser keeps its works and its skb until strp_done() */
+	if (sk_psock_test_state(psock, SK_PSOCK_RX_STRP_ENABLED))
+		psock->strp.stopped = 0;
+	else
+		ret = strp_init(&psock->strp, sk, &cb);
 	if (!ret)
 		sk_psock_set_state(psock, SK_PSOCK_RX_STRP_ENABLED);
 
diff --git a/net/core/sock_map.c b/net/core/sock_map.c
index 7aaa2b8f4aff2..a2bf71df274dc 100644
--- a/net/core/sock_map.c
+++ b/net/core/sock_map.c
@@ -163,7 +163,9 @@ static void sock_map_del_link(struct sock *sk,
 	spin_unlock_bh(&psock->link_lock);
 	if (strp_stop || verdict_stop) {
 		write_lock_bh(&sk->sk_callback_lock);
-		if (strp_stop)
+		/* The parser can be from another map, it loses sk_data_ready too */
+		if (strp_stop || (psock->saved_data_ready &&
+				  READ_ONCE(psock->progs.stream_parser)))
 			sk_psock_stop_strp(sk, psock);
 		if (verdict_stop)
 			sk_psock_stop_verdict(sk, psock);
-- 
2.53.0



