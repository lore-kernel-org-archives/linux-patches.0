Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438067;
	b=spH44CidYXDmRD0yM4qNk1Fs7HemPHO3LYj9m+vNaB4S2vIU+ZxLKufWIMxci7kVN00S
	 X2CsAQBQiTja+vbOKj5mu3I4lO/vrw7d0xkqsXaklTe9a30zfOv3fUPoEPn9sTCTIyJGv
	 qq+qUr3GRFlyZtoGR8z6lzUBQxteXN2qutCv0hKtNhYZNZec0FeCjiYKZpTzrPWA2Nq73
	 xFmDbZ1tTS8/unNPpwJIw3hlukyqyXSFB3h/EaKNfN462im1Z2n6KfDZ2BTMaWW7VGy6K
	 8uAV9eMNXq/ctqQNC5xSMNyQ2Ec26Ll/m8ndUIEM2lGkvEsky8Sb+iCSIl4yul+bqxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438067;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ijKuxE2gj/fqSMXW42OUgatMiqzeqfxUipOcmlGZLMg=;
	b=vHLbMgUu2xaxTjui1VQ0BPt7E4FKwSEeeOmj5aroLX7PKpn9arwptyIXxvDTnbOw7uZA
	 R3zZ7psyw39iM4fuGtkPh4plvRZ7zXVQKzOfnPIniGb29m8SzyeN+ANSn7B+zMsN+XZ62
	 0tdWRF7/wWITjNKNNcTbRetkLzUk+xRb/pYlgGAm2OX3KcxewCArqt/QCvqv0F1dVQ+rA
	 ATsu+KTo8fLRwtr+v0r2VKUy5ijSI3ywyfPaUzsHHjDvQKhg0aVoLAV7nL0FlIhxoQO0p
	 b4LD84MeGjAiaIhn4raN59KVgMV4+uiTCBPFCq8IlzltB9uaBZ9okXCAoFFCbPkdySw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wfSdOsL5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B59606A31D;
	Wed, 16 Dec 2026 16:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wfSdOsL5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56941F00936;
	Wed, 16 Dec 2026 16:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438067;
	bh=ijKuxE2gj/fqSMXW42OUgatMiqzeqfxUipOcmlGZLMg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wfSdOsL55gl5bWduOHyGxzEkh0EEBRjSreCeqP1Hn+pjfxLwFDTgudKCT082aT6kr
	 XYIV57l45q0Ie+pyC/IrQuD2s1LYjDMf0eyJrcIDDFCI4oNOUUw26zmdhST8qcUXS3
	 cSIYlfIKc/LqHMjeKR3NKYg3GPfFhk3rPP0o5BaA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 210/986] bpf, sockmap: Keep the rest of the cork after a redirect
Date: Wed, 16 Dec 2026 15:41:09 +0100
Message-ID: <20261216145334.503902206@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 296c7c41aebb0..21a26aa9ef504 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -541,6 +541,14 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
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



