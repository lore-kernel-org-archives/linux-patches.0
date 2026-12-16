Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444578;
	b=3DKaGUWLZaelF2+HQRVLIW68zp0ThTqCY61LNrBF7ONnWI9GQ6ERX3/6udkNXvTvhjx6
	 k9m03oUzKrLX9Kubbc0besdjw1WPJD8s9hBYRe3K/fx1TzmS0hpXsBxo1uP/sUt3DUftN
	 YsGq3CYWrFm5AKz/LVbXSOr3F8rDtWZMEEuOaj2dySvkFTccMIeq4Hw8e9i+Tub/A1o+Q
	 2Ag+DDIkIM/YmpCx2edvQBGi3BGo+sc5sIvo0VXdqWaZAIx6wMQKbjUxBCrH6XZuLJHoL
	 cC7E5oQJNMKS8pETBSKokEh0kEBlREyeF7vYA2FllmLpe7Ax7Vdy12TtfaHR6JPD2rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444578;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2D4cIKZvjKhQm+BVK5nAeZZYP8H0NQ95ZO6+ZzEdeeU=;
	b=4zBP1NAJAvCDQJxK9qgQmRgp/MM4s6KOIyOT9LbJaaROcHSEo/IFFcCsE9ExLijrPoSN
	 5NkwCVfhbSubvoUhyJIRdZ7/GfdQsgDPpVl6kjsuxOVIn9ea/WYvvi51wiCRDge9biP4A
	 qx5GzqUw/Lk4/07GRADjj3Bkml3u85hoO7J1uVciom2/6SPqsAyuvePdrg9usMpKsplaV
	 kPwKeMN8f+JOzXrmU9vH9PElKXoKvQ686l+Qcx13xgSSHDS/De8qbtJ374HidKVmGVT9H
	 fjZQ2UqGT4KiEUEt0KF3Itogmd1se3g4KSeTaLXw/YXoKaPi4wLb1Bh5OBIWTGQtP8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r5OFN7LH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CE9606A33E;
	Wed, 16 Dec 2026 18:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r5OFN7LH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A73A21F00936;
	Wed, 16 Dec 2026 18:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444578;
	bh=2D4cIKZvjKhQm+BVK5nAeZZYP8H0NQ95ZO6+ZzEdeeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r5OFN7LH3UfFbi26sW07tvRtX4QqnjA9gFYyMotLcfVcHv08p8SaEIRNpB4jVQ3MZ
	 ssbmMqIF0FzgKjfJ/VksJM3ptwL8sEjxgFamOvo4bTNnDoSewhBhT6jZ923NeDoLN+
	 8MXW3MWkvlYywLqbSsx5dFMSc0QeGUH3e2zOkYRM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 157/540] bpf, sockmap: Dont let an SK_DROP verdict stick
Date: Wed, 16 Dec 2026 15:46:54 +0100
Message-ID: <20261216145250.504756801@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 436c4cfa071e1b48aae94dcd73b69ef6fca2eba3 ]

The verdict of an sk_msg prog is valid for one message, or for the bytes
that bpf_msg_apply_bytes() requests. These bytes can come from many
sendmsg() calls. Thus tcp_bpf_send_verdict() keeps the verdict in
psock->eval and runs the prog only when psock->eval is __SK_NONE. The code
that resets psock->eval is after the switch statement, but the __SK_DROP
branch returns before that code. Then sendmsg() drops all subsequent
messages with -EACCES and does not run the prog.

Reset psock->eval when apply_bytes is 0, as the __SK_REDIRECT branch does.

Fixes: 4f738adba30a ("bpf: create tcp_bpf_ulp allowing BPF to monitor socket TX/RX data")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: John Fastabend <john.fastabend@gmail.com>
Link: https://patch.msgid.link/20261102072112.4160195-3-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_bpf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index f7b07e3572093..b9c7c569abaea 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -478,6 +478,9 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 	default:
 		sk_msg_free(sk, msg);
 		sk_msg_apply_bytes(psock, tosend);
+		/* The verdict holds for apply_bytes, not for ever */
+		if (!psock->apply_bytes)
+			psock->eval = __SK_NONE;
 		*copied -= (tosend + delta);
 		return -EACCES;
 	}
-- 
2.53.0



