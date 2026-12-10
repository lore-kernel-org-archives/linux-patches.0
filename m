Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915942;
	b=GUztDQcaGZSQucNEZ8qMxW6cCzoj0Dtbb9p69RfYPfSBz7bLWWZvq3mt6vdGqjFDUlCj
	 sGrevr28qseG4c5bwW57WgYNISTLUEwx0ss1Q8+teNUnLKYL89mkSGtYSEecN7Ur82HlE
	 bg09nlSopLA1ohRO17scjYLUVWx3GcZ8s5euAFdH7bKRjXac0NkUA+WcRyxQzl8X0Zwte
	 BoGAGmkeD9K49TYwrYbn83kmobf8yqqkFqQ9EEbVM+Y1xkaLlJDnSXpOovMN+MT+J+tsd
	 /cRqOEXaFMjcEVuNacurvUAFrYFjzNQIgKD75cq8q9ILzgATpg/0/pljtUyvaFjHSyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915942;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YPMvamalCoF4LLdxDYCzzGXFrSQPhxygx77YvqXyySQ=;
	b=OhmHlzEcnOhJLQDgl1n2KWKeK7VsdI+ngfMSNxBiXqQiDEhmAHtr2uLuMFOeGYImj6Zn
	 DFR/aEWrsPaHxtRToAuba1y73x60ks3dVCQ3n+jEffxR4xJNsSSidEAGY1+Dv0kKq8G3O
	 Ie81rouqpA34VLbAZ2gffG5V4N83RT9dg5mVSaedRwkyFfLDLC2+nFBAiLWHSkRadaHOj
	 TYOSiuO5ErtmNOkaKBbvu+10M4sbgny7V9XS15BOu5h7P3PmmzDz2bJo6IPSerWOCqa4o
	 kgtOIWUAzjbxDvIrVVICKkBeaM/bSg3dQrdX3OZIS5FzferICSZZ8/PHNTE8EVvQUEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VdPHFQCU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABC0606A327;
	Thu, 10 Dec 2026 15:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VdPHFQCU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C043B1F00A1A;
	Thu, 10 Dec 2026 15:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915942;
	bh=YPMvamalCoF4LLdxDYCzzGXFrSQPhxygx77YvqXyySQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VdPHFQCUIHnYqCaN+tjQ/ovwpyFkc+3JOomCYX3fiIPfdZN6n8lOx5/2vp+TN1tdK
	 U/LodjuMyShcG6uZACvwzacztnYeXKLW7WcOElTrzOOh+DvOYyTxBRpsAFnKKyjoGj
	 h+U/tf8A65EQQ70/mmXKE4KbpQOn/gxBDe3YgAkU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Peng <benquike@gmail.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Simon Horman <horms@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 207/502] can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()
Date: Thu, 10 Dec 2026 14:35:55 +0100
Message-ID: <20261210134028.702503775@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Hui Peng <benquike@gmail.com>

[ Upstream commit f8308e0e371505b0fee91e114aa4b6d2cf3481c6 ]

In `j1939_sk_setsockopt_flag()`, after copying the integer option value
`tmp` from userspace and updating `jsk->state`, the function returns
`tmp` instead of `0`.

If a caller passes a negative integer (e.g., `-1`) to enable
`SO_J1939_BROADCAST` or `SO_J1939_PROMISC`, `if (tmp)` sets `jsk->state
|= flag` and then returns the negative value as an error code from
`setsockopt()`. If a caller passes a positive non-zero integer (e.g.,
`1`), `setsockopt()` violates POSIX by returning `1` instead of `0`.

Return `0` on success in `j1939_sk_setsockopt_flag()`.

The author prepared this patch with the help of an LLM.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Signed-off-by: Hui Peng <benquike@gmail.com>
[o.rempel: replaced the Assisted-by tag with a sentence in the message]
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Simon Horman <horms@kernel.org>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
Link: https://patch.msgid.link/20261201-ore-j1939-fixes-2026-11-30-v1-2-a40cb7bf9569@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/can/j1939/socket.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
index e1d6d57c921b6..79fcc3b03a6cb 100644
--- a/net/can/j1939/socket.c
+++ b/net/can/j1939/socket.c
@@ -684,7 +684,7 @@ static int j1939_sk_setsockopt_flag(struct j1939_sock *jsk, sockptr_t optval,
 	else
 		jsk->state &= ~flag;
 	release_sock(&jsk->sk);
-	return tmp;
+	return 0;
 }
 
 static int j1939_sk_setsockopt(struct socket *sock, int level, int optname,
-- 
2.53.0



