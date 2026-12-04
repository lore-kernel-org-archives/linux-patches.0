Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389284;
	b=BUQBnmpKEbEI9PfHXWoXntHpdf5bsq+OXfe4Px7AuMrr0DJ69/1Ejt6A2k+ggNBWGyB7
	 vidd3826LTWqvXrPlR/eLn0AtsfDhg09bN7i9eD1zZCMDO71Y3P4xC+/4g3wOE4RAPk1W
	 PO0RRQsKaMkTbvdQyu3lFYN6S9PLAep+xDstDA1hw0mS0QPGnFwF50zaXCbFSJqaaM6LW
	 1zHDdGRn8rzNATm9lsCW9kzh7wGZW8oDxWrYVmt0a41l3c0VYMSs78nOiQml0hML5J3lw
	 nXSGxeoF5yyA4e/FsO5lefoDqOXQ+7vEFTrc6ILHA0z9+IxH+W84Og6t7UEjGByvrIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d67uUJvp7xAVx9bfkm2wcR+r7pN5wR3baT7UaiQf2LI=;
	b=BfWXdnpGdcGQxbapx7QJZbrFO62Tg8Wbnp03xR3rExStjM6XC4746eg57e9+JQjKQN79
	 ysBo06uI+YWUAYtsrE3o5cppJC7482umEIqTDcJ+of9RjNMygE8FlBJMiVmCYobEzSri+
	 M+cz9pQVd5J6qpylcRGs57YF5zkyNCUbonXZ07n95saKt+OmXgV7CFcYaF8qz9EYmzdiD
	 8uBgCwy6wWCHBqihBzStAy94fMR0ngfLXZKfL1l1pjhoBTnYMPVn3TrFoDXC7Lpmit9kb
	 sqZCm6uiSbabnKE4kD2fBDAX58SB0KwtIEJrKT0MopyJlpvT+Z/PI6AlAjPhwFPnR4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DlRH2t94;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29661606A322;
	Fri,  4 Dec 2026 13:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DlRH2t94
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E419D1F000CE;
	Fri,  4 Dec 2026 13:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389283;
	bh=d67uUJvp7xAVx9bfkm2wcR+r7pN5wR3baT7UaiQf2LI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DlRH2t94hW0N1fWMrlHnbfpvluzliYiAT6O22g8Fl3boto7rzM2feua4dsgbSQrBT
	 oD5g4R2kJL0xXgCpM09M94OF+EPPxQViRzksopfYqm59byQq2R+B0KEhnbCAoVltRJ
	 waMZMjwH2xkpfCtnF7uL89WghdFjwIUf/HE+QNdg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sechang Lim <rhkrqnwk98@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0894/1059] bpf, sockmap: Clear the redirect target after the stream parser runs
Date: Fri,  4 Dec 2026 19:07:05 +0900
Message-ID: <20261204100707.167515709@linuxfoundation.org>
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

From: Sechang Lim <rhkrqnwk98@gmail.com>

[ Upstream commit 14f6b10422d640695803c621687f790f6f3d2401 ]

A stream parser can call bpf_sk_redirect_{map,hash}(), which store the
target socket in skb->_sk_redir. sk_psock_strp_parse() never clears it,
and it shares storage with skb->_skb_refdst, so skb_dst_drop() later
passes the socket to dst_release():

  KASAN: null-ptr-deref in range [0x0000000000000128-0x000000000000012f]
  RIP: 0010:percpu_counter_add_batch+0x24/0x220
  Call Trace:
   dst_release.part.0+0xc9/0x180
   skb_release_head_state+0x1cc/0x2f0
   sk_skb_reason_drop+0xbc/0x420
   strp_done+0xcf/0x150
   sk_psock_destroy+0x85e/0xb10

Drop the dst before the parser runs, as the verdict paths do, and clear
the redirect after it. The parser's redirect was never used.

Fixes: e3526bb92a20 ("skmsg: Move sk_redir from TCP_SKB_CB to skb")
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261126101950.1682160-1-rhkrqnwk98@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 62b4ff8603326..0f109fb720118 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -1151,7 +1151,9 @@ static int sk_psock_strp_parse(struct strparser *strp, struct sk_buff *skb)
 	prog = READ_ONCE(psock->progs.stream_parser);
 	if (likely(prog)) {
 		skb->sk = psock->sk;
+		skb_dst_drop(skb);
 		ret = bpf_prog_run_pin_on_cpu(prog, skb);
+		skb_bpf_redirect_clear(skb);
 		skb->sk = NULL;
 	}
 	rcu_read_unlock();
-- 
2.53.0



