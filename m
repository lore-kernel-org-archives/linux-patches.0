Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440853;
	b=AE0R38vztCjbV18aIbV64XUCScK2AKL5kmpnRKaIpvFamN/GeWC5kcfhl8ZvTKoOOLSx
	 laA/uoX5oocWc/NJI5hGij7BkGaIRQIvK2OMRo2iZZebsO6TLyyKbWWc4u+5bDoe74xE9
	 c2/9NL0pCAXDQhyNtBixtbhoNSrxxS/10+Gydzr5RY87CI1K0pi8AsB7OKwdEhYNzwmzQ
	 I1IeIxt0S4WMw9/qzTG1LtrJw6l1vWtsRFk2SddwzceBt8+Z4rU7nxOry2KoWVDb/iSk0
	 +lmVvQrMaklxmD9sjgMygyUGr/GKg2W2Zgt9J7KmL20vyJndh/WosMUODIhtQLxB66w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g7vIDZ277X8ozRg0/hMED3VQN1EJSOsnDDN7izgIIio=;
	b=FgbXPYyTWMdTUVyk58BBcUtlPoetsVcPwJlSi/IodLYmDtNpkOzkqThHJy95VFTwGr3K
	 8LKGwApCagDCwH7lzZ0TsGlyR7XscdwPh+PY/oCJ9in2rgDP0Yuz+6iRChzTSd3AgjxN5
	 vNtydPQvmI8HrcQfXXCzA1rWEP9BTu/s+YHK4OErO3/9D5TPBapnzxWko9fdZku7QMclf
	 2t99VRozv/eX74LpRu0plIe/Xq0clptuFTBRGY+Bu83f+kE4q/Hiu5ojLAj4qqoZRJR/z
	 tfJgtwSKi4EA/jcBnpuVEV0JYPmKJDQgGSsngtYXjI3oqTE/7qb2l5RnFYmsOmcoGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NKsJrl8m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FE9606A31D;
	Wed, 16 Dec 2026 17:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NKsJrl8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CC501F00936;
	Wed, 16 Dec 2026 17:07:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440853;
	bh=g7vIDZ277X8ozRg0/hMED3VQN1EJSOsnDDN7izgIIio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NKsJrl8mxgbjsagOF6CaRwHMnFG4n9ZWin4zm4fHf6+tOhr5SnbrVzuRWKNw9FIWK
	 R4deKpDyxcKPAGdXatYY+g2rmc+9DQCYb65e9hux1/xwwg6E9Pdo+vNNZNJB3IQFiq
	 riQ3/zuiKgkhyVgINa51E7Q6V4GtxyoA6mYZflhw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 215/747] bpf, sockmap: Dont let an SK_DROP verdict stick
Date: Wed, 16 Dec 2026 15:44:45 +0100
Message-ID: <20261216145311.622595528@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 4d3315ff45227..a76ea6897699d 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -512,6 +512,9 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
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



