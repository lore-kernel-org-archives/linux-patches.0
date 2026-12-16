Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444717;
	b=bsd1S6C/Ev5nY2OZQ2TCUkch4ejF0rMJ2YD6Wzul6jWr2ZWLXyIMZaOKMwd4M43ORqXC
	 XHCFRD+vJvCqZgop9B9jQrHVvVxyU657Ic15+hz+7vqXwuyK2eJhVNiW8890Pk/6GAQzO
	 YW+Uhvn4CmVJmVov8B9IB0BdCYi9xLf7IpvHoKHEboTCmdJ2Mfahc9QOJTchvOykDAjDe
	 JVrYa51jkJV8VcyQcDVBMnNrjQLtNC1BPt8X2a4ZJeluH75p43KOF/TjP2VCCK+4Ld5k4
	 yCZ0fAs0Y0g10MiViJk52zcprY17DqV+cMlwVj5/lP++PiIkf+AwZskzK269Wr6gHXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444717;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qh484/gn64Bbn5Ju+3U8iMJ6NExzcpxwJu6GXcMlwCU=;
	b=aphXRccpr7Dgf3sGPm5vWB6WHqkokBuOJZy+sIk+agd0Vykr+lIlZCOyJA+kz0yH57WE
	 pCB0X9xlm/bkcWQu4aSppYRuvm6YpjYReAfsqTqr5WAfXzGxw9YKenGsS1TN/fKRaYCUp
	 6xDsWnF3eEPzQb41QMTTe+f2rJkQAxlwYqR8vFLrXzMjf29Guba2/WbHv1G4rOxqD8Yu1
	 lCtPzkviHpb7rnvKDN4BnpUtP7hyYBJHQ59TPXv+MD3KBpIbZ1DDNw38OMZXQ5IBvkRp0
	 BBju7mVW0K5Unfr7dD/uDmuc4YEvuJCHWpuntD8xuQdS+qhBXNGphLOg1luKZJlvO3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uMu97TlP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0576B606A32F;
	Wed, 16 Dec 2026 18:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uMu97TlP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 590B91F00936;
	Wed, 16 Dec 2026 18:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444716;
	bh=qh484/gn64Bbn5Ju+3U8iMJ6NExzcpxwJu6GXcMlwCU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uMu97TlP9wioQUzSNpGP//GdezkKkcPSbuaxJvuwed7KvczcJ2fSNHAXp56F15f5E
	 umqI70kjswP4TDzrAVcHDgsPauJGFsp0yN9PsRdqN3G6TeeD34mzX9r2lbnimpKfiv
	 dH7bAA7vneqMGnefwZBmG6kB+Zob//kUg6S7CHwo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 167/540] bpf, sockmap: Keep the rest of the cork after a redirect
Date: Wed, 16 Dec 2026 15:47:04 +0100
Message-ID: <20261216145250.757791670@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 13c41b87e4a7f587cfec463c7b02bdbb543caa80 ]

After bpf_msg_apply_bytes() a verdict can apply to a part of the message.
Then tcp_bpf_send_verdict() sends this part and goes to more_data, and the
sk_msg prog runs on the rest. The SK_REDIRECT branch does not go there if
the message is the cork. It removes the cork from the psock before it
releases the socket lock. After the redirect it frees the cork together
with the rest. Thus the rest is lost, and sendmsg() reports it as sent.

If bytes remain after the redirect, put the cork back into the psock. Then
the prog runs on the rest, as after SK_PASS. If the new verdict is SK_DROP
or the push fails, sendmsg() now returns a smaller value or the error.

msg->cork_bytes keeps its value, thus the rest can stay in the cork. If the
psock has a new cork after lock_sock(), the kernel still frees the rest. If
the redirect of a cork fails, sendmsg() still returns success and frees it.

Fixes: 4f738adba30a ("bpf: create tcp_bpf_ulp allowing BPF to monitor socket TX/RX data")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-15-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_bpf.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index c904943f06513..6da66a9328bba 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -486,6 +486,14 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 			if (!cork)
 				*copied -= free;
 		}
+		/*
+		 * The verdict was for tosend bytes. The rest goes back, unless
+		 * another thread made a new cork while the lock was released.
+		 */
+		if (cork && msg->sg.size && !psock->cork) {
+			psock->cork = msg;
+			cork = false;
+		}
 		if (cork) {
 			sk_msg_free(sk, msg);
 			kfree(msg);
-- 
2.53.0



