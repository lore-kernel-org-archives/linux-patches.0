Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917394;
	b=ki+TUzW89YTg01B6mdpttls0bBgq9sXuxESqaVf0IkFxF5POYzpffgptnVTq8dbpkj+J
	 U8CITMtS1qjiM5unY1XyygHZJ8wJxNvGxV1KYR9QFRZsuAR2QzIemrctTZQBX0m/ctl9m
	 TzQkJLYk4zXYgkjuAXMDwO9SvVz+q4d5mR8Uydqh6vRhzE4m4tdrw9AWCbpeV1EbPsO6X
	 uzN/OAPV66t6Qk8bmnnrXy51VQ/iNjmVIN34EGriQ78B3ZgyaHuy7T093egvpEuYuPhyQ
	 sl8RgtKEhwArcp4Vz2XRlnpcZedcOYW6ZuROnp7DzxwpzscuKQyvBopYiqA3qc+9d7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917394;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k2lC6XODRBqloFT8ImmR9FlLqwKTfMc6vIRliifrh+Y=;
	b=pR4ODBGiWoJ3wKOVpQg+XBeFihQDWaKgN7TdbsPFaHwkhr6F6M72xB8t7VrY2sI5ObcG
	 hSPhYn9QPl2NAdotG9w0B7fINZEVAeMq6I0GFuuAO04NEwGhxZVIxlBy7s+PYcYpD0wET
	 Rf99FgetTLsdoYMoerUUMGYqR0el8QCu82vdi62aFxW431deE0iAh+HSbrPu+/MN8Dvt5
	 J0Evvde50RUQtfZjgm7Nl2d/zkH/2DAqcdltKnk0fSavjtLfjFB04nlmpsnqYKUIQkQpU
	 ypF5e8hNukIpy3FdTdVVIz3usFeYCj0p4xrFJUM/oXrdNQPcjdbJffFrNqUPBzBdn6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xQeiKtWa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EB9606A31A;
	Thu, 10 Dec 2026 15:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xQeiKtWa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650B31F0092B;
	Thu, 10 Dec 2026 15:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917393;
	bh=k2lC6XODRBqloFT8ImmR9FlLqwKTfMc6vIRliifrh+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xQeiKtWa+C0rBqIqsTDzYALNjrr3vkug9curJpkPJIG4tVwePGYQfH707hmD30DBd
	 AiUTlJP7Sqw3g191hFp92i1YEZyhPZAAjI8b52T0GgJDhtkgp3jlIrGvZxGLVkKVZr
	 nNCR+RKNTZplbJuQKWjqzqmy86w22kbe/7C5X44o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 187/443] tcp: fix spurious RST when SYN_RECV race is lost
Date: Thu, 10 Dec 2026 14:36:30 +0100
Message-ID: <20261210134025.082392329@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Jiayuan Chen <jiayuan.chen@linux.dev>

[ Upstream commit 7e11cfaed2bd4eb2784b2ac43a9d054db64e9bdb ]

When the last ACK of 3WHS and the first data packet are processed on
different cpus, both can find the same req. The winner creates the
child and adds it to the accept queue. If this makes the accept queue
full, syn_recv_sock() fails for the loser and tcp_check_req() sends a
RST when tcp_abort_on_overflow is set. Only after that it finds the
req was stolen, and the packet is fed to the child.

The client gets a RST for a connection the server has accepted, and
the server application can even read the data.

Drop the req first, and do not send the RST if another cpu already
took it.

Fixes: 079096f103fa ("tcp/dccp: install syn_recv requests into ehash table")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261125124653.289409-1-jiayuan.chen@linux.dev
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_minisocks.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
index 0b0e40c3b9f9e..fc2e4f6506699 100644
--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -819,6 +819,13 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
 	}
 
 embryonic_reset:
+	if (!fastopen) {
+		if (!inet_csk_reqsk_queue_drop(req->rsk_listener, req)) {
+			*req_stolen = true;
+			return NULL;
+		}
+		__NET_INC_STATS(sock_net(sk), LINUX_MIB_EMBRYONICRSTS);
+	}
 	if (!(flg & TCP_FLAG_RST)) {
 		/* Received a bad SYN pkt - for TFO We try not to reset
 		 * the local connection unless it's really necessary to
@@ -830,13 +837,6 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
 		reqsk_fastopen_remove(sk, req, true);
 		tcp_reset(sk, skb);
 	}
-	if (!fastopen) {
-		bool unlinked = inet_csk_reqsk_queue_drop(req->rsk_listener, req);
-
-		if (unlinked)
-			__NET_INC_STATS(sock_net(sk), LINUX_MIB_EMBRYONICRSTS);
-		*req_stolen = !unlinked;
-	}
 	return NULL;
 }
 EXPORT_SYMBOL(tcp_check_req);
-- 
2.53.0



