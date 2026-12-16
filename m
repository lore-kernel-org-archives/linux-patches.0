Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433463;
	b=BOnv6Zqy4VBZFcPGGjFkg2reiVFOG3WbWm5HEXa5I6slouHC/Bjtqfep9tTC2hUKC4eq
	 F/1nKwN67j8mxG8R8ZGjTDpSaLcPWVU78baOiNqxGos0zpRyEZsFgZX0zHL46/LpYgYMt
	 554Kg028k+CjOpkjdG+tczgRjj3hTNI99hzj7v95sqwE0H7OIA0UYh4zQA0bzAvYLaFgl
	 FUjBQLFZqRL9J3Tckb7IrCHF2UCuNL+L7iUrmfLe77Li03tLD9hDrJ36JCEXUGc68xwXR
	 Q3t32BnFPgzzpAV5I/OCZGnkWrvLI7kGQNiDTBmM+9mBJskqypqLvAEip3ddsfAvVLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=skrGeti6HVZnbgoYQQPzu5tw9cpVOHnoyLDb9l3OD5U=;
	b=rc3rRe8C4QBXHg+UioOadP+AjCO2+z/BvdIqfVKL7NMdWQHu+3CPhu4C5l4oAXj33d6p
	 DMx0yImLhsSeYf1JllEiv+n3uI6reQzFidoObD/Ql7klOG0am5RvzaVt9z/97lgcfYfYc
	 IWdNbadPKemcxdf3Uw60KXVuprS0KFPrLS+WQK8nTJQuEv8blVSRVNpLjNIwIj/a0sj6a
	 iNhHufELGTtnd5cgvggHav7dkp0SmP76Ci6FAsOYJVlSr6DebHmzgiG9/ZrEoGkGXJ4Op
	 CXdxuFoRYuMTtM83XnMiysD54FcOUdxlIGbShIWc4xFTQUaaUQlvuzLphN9X6ehI9Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qi9hNKnh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C9A606A31D;
	Wed, 16 Dec 2026 15:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qi9hNKnh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6841F00936;
	Wed, 16 Dec 2026 15:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433462;
	bh=skrGeti6HVZnbgoYQQPzu5tw9cpVOHnoyLDb9l3OD5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qi9hNKnhLSGn24ipuvTop/SQ5eMcoGg53vpxKc+AE65vJTnBKxwnt5v03B9F66xYp
	 qX4wGc6/Qj2VGcEXO2iwtw1GStYOd4CUrmbp/RgLU7cSl3xxjkYkSxg4zkV7+fxNuq
	 Z8kECJLY4spoC0hBHLx2RzFo7T13/YwMB9gV6dIQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0214/1124] bpf, sockmap: Clear the redirect target before the sk_msg prog runs
Date: Wed, 16 Dec 2026 15:39:15 +0100
Message-ID: <20261216145347.880852498@linuxfoundation.org>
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

[ Upstream commit e4c2fe0b9a6206420cc71e1ba4675238b43cb18f ]

bpf_msg_redirect_{map,hash}() store the target in msg->sk_redir, without a
reference. After the prog has run, sk_psock_msg_verdict() makes SK_PASS a
redirect if this field is set. But tcp_bpf_send_verdict() runs the prog
again on a cork, and on the rest of a partly sent message. Nothing clears
the field between runs. Thus SK_PASS without a new target is a redirect to
the old target. If that sock is already free, this is a use after free.

Clear msg->sk_redir before each run, as the skb verdict paths do with
skb_bpf_redirect_clear(). Only SK_PASS without a target changes. It now
sends the data on psock->sk. Then sendmsg() can return another value. A
redirect that applies to more bytes uses psock->sk_redir, with its own
reference. The counts msg->apply_bytes and msg->cork_bytes stay as today.

Fixes: e5cd3abcb31a ("bpf: sockmap, refactor sockmap routines to work with hashmap")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-13-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 3c655f92de3a1..4089901a95812 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -936,6 +936,13 @@ int sk_psock_msg_verdict(struct sock *sk, struct sk_psock *psock,
 
 	sk_msg_compute_data_pointers(msg);
 	msg->sk = sk;
+	/*
+	 * The prog may have run on this sk_msg before: it is a cork, or the
+	 * rest of a message of which only a part was sent. The target of that
+	 * run is not the target of this run, and the sk_msg holds no reference
+	 * to it.
+	 */
+	msg->sk_redir = NULL;
 	ret = bpf_prog_run_pin_on_cpu(prog, msg);
 	msg->sk = NULL;
 	ret = sk_psock_map_verd(ret, msg->sk_redir);
-- 
2.53.0



