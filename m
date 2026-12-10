Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917262;
	b=KEKtstN9fUMeRGX+IBGsfkrINK6GYDa6AV4s5rRdydHWKHWHFLa1Hqiw87LVBiX3B03l
	 aPNaZ9miBf9ISmokokNCLDYjFDLQkWj1fT3CEXVPvy7mJcgvXgpcwdKO8U00I6Bfi2Jat
	 yMQ1TntIJnSGyLdXxyAvD8cHF1rSxKdHZsSy0KJO40g6eDwp/w1UrqCeunsbXwuNRbBcD
	 jFar0FZ/Uws9tpqCHgxVU8MNycodDoxkAh54FSjrOETrUqwd6qSXx7NLtMNrEUR8pgrH+
	 II65rqBL/5Tfvvf0lV0dgYwHmAWosD9hg4/hzdeGahOWThCdaogj96XkJP18CbeXbhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uO+97ywR0bEn8PpT/XPiyYzAIBLpBAaC1iOQpTAgbSA=;
	b=LeOynXvkM4BiEmUjZs6umoBC72g/CQL2FN8s9pYcHKtmD6XaXv4mfizpkmnskaQV2gW4
	 J8ogkbIhZFjnX1IlvRTAoYJugyyv/t3NA6XLllGGZs7UKKNtKOQIUVzsgtx1FqFHymD6z
	 XM7w6t+akLK+hWdgA8pprWT3QCBHIZ2p/gOqmRhuDCVVxz4r/Utuh8YJIibzfAZPhoXd4
	 jSQO49ITE/QwDTDAhfyLRDMS0n1Cv84Y7Ibyo1zM3ps1/LSRJgvF7qim2I+QZyFq1XL2b
	 9U19U0ZeLGzfPdKfPbY5SR6ussDf1lo00ArOvLMEaFp7UcdAkHydoM3tHAtWTBAAa0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="SHSmJ/lw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D7D606A325;
	Thu, 10 Dec 2026 15:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SHSmJ/lw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3218C1F00936;
	Thu, 10 Dec 2026 15:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917261;
	bh=uO+97ywR0bEn8PpT/XPiyYzAIBLpBAaC1iOQpTAgbSA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SHSmJ/lwALtf8jrEucFCTaxGullRfXJFGl3ymt2GiF7tNJyljZRHQ/vYECSPGup37
	 mMXOQ+jjnhtjKOHboA/1cC5qRxx0OiJ3dQ9o0n3fVZsUljPaDX84wqHQJ7iRmHBkxY
	 JYffM+bJBsMqOnXK6TSsNZ/0RVM/gE9bq0nmHIHg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Peng <benquike@gmail.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Simon Horman <horms@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 167/443] can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()
Date: Thu, 10 Dec 2026 14:36:10 +0100
Message-ID: <20261210134024.509046169@linuxfoundation.org>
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
index 00a4ee90cbaa4..14cb704bba91c 100644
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



