Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442840;
	b=ngw2tBtfHfpeDTTw8hAyzh7755pKSeFVihNtrbwIFWDmHejpTqs1R+Bnx5PmkPJSxI9t
	 lYSxbhg1UaL5LCvFYkiAZd1lb21NYCtN3P1P6B4qtUuLnDUElC37gqSMSFn8i0ExisMNO
	 OjQCNvmhFSAZWwzxZHSKi3tHaFpdLJFmFPT0LbSJfTvw9995XnM0Bti4IBKaVV/m3SKVP
	 TPKSeqelQsb6OoAtSUlY9Kz2Q0dpcv7hpVPMbaN3/V3dmxXodilfDtTWW1O8nOijNo+LJ
	 zQYeE+GT2NxHgfC3W/g7te9QOGfIf17HVBExzkQN3lDBcueGW/rkkp8ztS+VHXvPa4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442840;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OozgQFq6T1YKSjnk5WuamW8/pMVeJIP72bbadS4+FeU=;
	b=frm+h477Py4gi1GsJqMDJewxjVMJSeFykM8MXoW1AmX9jkqPbIWmHIpCI7zIQKzXcBTf
	 Sv76na7xmiVnrjgN/3ZCGVh3UVrMbSPbRJSVr1B1mffOxhPhXE+Dnj2IWk3GyMTQpol9M
	 vbBj9FkC0Suue1Mqz9IAvtVLHX/LNyijq6tdY80kPrA5Z/YX+HC0YV6iCk823oNSC1hlD
	 /GsnKG5pQ5ieln4KrGfce/RfQf4S7WEIQI5J+pOpBuHGroMRJlYAFWMU6euLGwzewqEh2
	 VKRhOK48296RKL+qbMqJrw4ClSbe7zXJc70yFpbkNjBb7+AAB/vh37E+9jqV1Ht+t4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iZsrow8M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEAD606A32C;
	Wed, 16 Dec 2026 17:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iZsrow8M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28E791F01565;
	Wed, 16 Dec 2026 17:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442840;
	bh=OozgQFq6T1YKSjnk5WuamW8/pMVeJIP72bbadS4+FeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iZsrow8MG3dmfQpbfjJgX3M8tl9pQDVq2a1xds7UllfXPiOeDjBxxs00AMs6oYyGn
	 1eoQ8Tmb9DB2OYpBavC5ncTKBUxQJtdLEbyPQlvYnrAMGs93T7Vm/xG7Uc9Vk0tL5N
	 UqTM5+I1i4QsXENrpdHfe45tjFPhx0p2S/MsvNg4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 179/631] bpf, sockmap: Keep the rest of the cork after a redirect
Date: Wed, 16 Dec 2026 15:45:55 +0100
Message-ID: <20261216145258.913933277@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 23e26e5697819..341c3d3f20089 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -542,6 +542,14 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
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



