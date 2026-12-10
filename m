Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910486;
	b=2g9vrpRJEkIhCBppHzbHnEPYGvVRvfM12qUrj0oBdCWCaa54r3wOuSE/ZqPdFW/CkVZ9
	 niwYlaAEIu1ncsOmw9QApdCHirB6siVRlDVLIR8Cy8kWRas16p5cz0pZaxrHjd1NvKZyq
	 lMro7avM6UHg33iEdVgI2FUe18Q/Y35RdLBOazEpZ766oKpac25S8r7FbcJ9Yg6QXLpL9
	 VuSVwpQDH4VGAE2ABfJuWcN2ChvP+VOoJeLQ2BKxNM3VWpXhsbxChK/UZJ2OmzTk84gcq
	 0b0UGFRg21HSb7w2XagJLCQflhWrD4tHiRlIXxgsqIMHvs5xtMuDm5Ej+dZN/Bfwelw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910486;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pmCXhHbu5pJwyAA8p5B23Zk0bZKbcOum/lgzNv/jadU=;
	b=XuBHIHcmi9V7LNA85yrTVnAiQQlCnUIlX4Bp9p8y6YbzTzAgEth7VI9qK/7/A+4P1iqB
	 dxC0JY6hMD4k70fElafd0miNDUB8eN75JvY9aQcdYwaILGLKnoHK9H5i/5Fs5DUPCuqV0
	 Q6ur10aCeYgPuQSOb0lXk2icWOj1wBk6txukgwGFGWEy0yXT3cippAi3bTHycA1a+uPk+
	 MZGWTj7fyIlqxO3SLz4T/wWZHAFci9CH910iguMdCBFtwseO3GHJ1xJ3Hge/wwQTc/CIj
	 4UiaDlQdfg98RiDdoB1cOtwcNG5VYfp4y0kgl5jNxN8c5oF4TJsQaap9E6eBNjpKEkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RBBseBwN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F18606A31D;
	Thu, 10 Dec 2026 13:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RBBseBwN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B53391F00A04;
	Thu, 10 Dec 2026 13:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910486;
	bh=pmCXhHbu5pJwyAA8p5B23Zk0bZKbcOum/lgzNv/jadU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RBBseBwNuDkWNnfM+Z3bfhmotugG1ZVoKMB4igYGh60mMl7SpgcCWya2QLSp44S6T
	 pMMJtcGMTVl+th22lKfWX39WfEoKNw2kcwjHbN8TVcPLExZzmjjxntiwDiWox333N8
	 24dZdykdg4S46VHQxkivt1kNyN0yb0ujFCxXTE/o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Wentao Guan <guanwentao@uniontech.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 131/509] inet: reject unhashed sockets during timewait purge
Date: Thu, 10 Dec 2026 14:34:38 +0100
Message-ID: <20261210134026.837861355@linuxfoundation.org>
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

From: Wentao Guan <guanwentao@uniontech.com>

commit 780a1d2de86a923b0dd6fb8e1fdf4ab3fcf7b0ea upstream.

A shared ehash can retain a stale pointer that is recycled as an
unhashed SYN-cookie request from another dead namespace. The namespace
recheck alone accepts that request, and
inet_csk_reqsk_queue_drop_and_put() can then operate on an uninitialized
timer.

This is the inet_twsk_purge() counterpart of the validation added for
established lookups. Recheck the nulls node after taking the reference.
If it is unhashed, drop the reference and restart the purge instead of
operating on the recycled request.

This was found by review
commit 4e2b3ef19e0e ("inet: reject unhashed sockets during established lookups")

Fixes: 740ea3c4a0b2 ("tcp: Clean up kernel listener's reqsk in inet_twsk_purge()")
Cc: stable@vger.kernel.org
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
Link: https://patch.msgid.link/F92442AF3AAD7C83+20261125023123.4185642-2-guanwentao@uniontech.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/inet_timewait_sock.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -333,7 +333,8 @@ restart:
 			if (unlikely(!refcount_inc_not_zero_acquire(&sk->sk_refcnt)))
 				continue;
 
-			if (check_net(sock_net(sk))) {
+			if (unlikely(hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
+				     check_net(sock_net(sk)))) {
 				sock_gen_put(sk);
 				goto restart;
 			}


