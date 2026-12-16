Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433465;
	b=M5S+Q1Ou5zeZft5Eb1WmQ9wcq3bRtu2ZYe+IYyQi7+aZXwWvpF5AmBPmlhMJmXTYbyKN
	 z6KQTb2R5Z2a6Jn0DExaWTQAyfsMOg9KNIA7G0aCjdOmlnb6WERd/wFb2oSXwt//h7OzW
	 UtdmdbjgOEFSJzEBlJmnP0KH4uYv7U8jQutruycyaaKeGqf9hBVTTgjYoLz6WSIoDfpJE
	 mKpJtIWawJl52kZvWJq/wV/I40TpaARxyltLyzoLuLFF2lL5apsX82QK8KK0J9aQ6tNqs
	 IT4LGuQw+7YWsSLwNklIR8eceDfuUSHV7bIHb1TRwUtg1d3jFf82fv3nVP4qeCpoHKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7YrFtagjh8H/VNcwcHQ78rjAz6B4Do3pTtbSYD+U+ic=;
	b=Vq+o/Z5VgN2AkXU9idE7bDXfWxAf9KXcCmEJXhTMf5IG4CXuRQLxfwgAmskVr72fLIrR
	 1KgB/Dk4cMbOhWDYSbw6ylTnzQeKk0vCAv3+tmPEqGKIa5JMdGcB5G5Hz/fZxfUMfDSjd
	 T5OFguqGG8uvt7hKSBfQjjJIh+Iq0kxseglRvx5q+7E0HRVReLzT5jQ2QOu0eGkufFVw9
	 OPG04ZkDsSj65SdCJ07K20Z/gUCsqhhHWdReLPZxJdhIZ0eNsbhRMjuOthX2POe9MxcMv
	 NosWF5qE6Es8kmw/7QN237E5q9zWvHiw91H55c4+8BXAaw7WsGMp2Hw9TuthHP09enA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SG3If+S5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF218606A31D;
	Wed, 16 Dec 2026 15:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SG3If+S5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C3081F00936;
	Wed, 16 Dec 2026 15:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433465;
	bh=7YrFtagjh8H/VNcwcHQ78rjAz6B4Do3pTtbSYD+U+ic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SG3If+S5NpzyPP4QC+KR6Kobl+VknPkLq3UlsO8Iy2iuoV3N8qgfcjIi37F5QAcka
	 bkrg5a2z1wegd7yDAfEngZ3EcWWhgxNTya8vjVGQ0t4SKtWyVUBwsZd4aP96Dgxp+U
	 qXDxfB76TRjytpOWkLkZmbmRBrPEEAWgVZcQ0xHk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0215/1124] bpf, sockmap: Check that the redirected message is the cork
Date: Wed, 16 Dec 2026 15:39:16 +0100
Message-ID: <20261216145347.903878270@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index 68002d68afe32..c3aa390a70714 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -519,7 +519,11 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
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



