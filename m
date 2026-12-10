Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910997;
	b=1u+M3Vla4G7xQlbLCXEnWuNkND0bcH+V75A8quoEhPTeAooSAdsg9JEDFWNHASUmL5/v
	 q8fqc65OGEnCwozCTJLlJNeCckHrt4o9adiuV6jkHvteAclm6ykxlnCo6zwNCC/Y8+iAX
	 rNczSDqeJBJFH8s5qszKfb7jqasHeb+F9iNUDiNFBSjOunyGbmRJcrP+VMMIf98Fg1Mvf
	 q+P+IiPrF5jWEGHJHcVIxS6Lu6y9LWWC+nSJH++pggnIFY0xRsoTOKSzZzrFMy738pyl3
	 9duwBKAl8hzCDiyOcV7lO/YUyHuteMZf+/zx564MyCA5KQT7+6U6HFGvloVDbZXKXdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oa0H9fPPoO5VAYCunBgNVHgwslw253Ku59hA+N6opCI=;
	b=kBFTV+0BLOhOJM4LF0JQJx/FVgOfijqFiLK3u4BkhzADEVbk4L2jVMo6f6EYh77o4k7Z
	 20HYgz+Tj22nSdg001bQJu20Pl28rYmQGJSsopnRePhaW7s29gOdJ2vlKBm3xaGoMLx3o
	 BCsoXxEfMCbF92ACUdosj+aQaSuHxyAANE5dkbrb/ABSJMoSvGM3Q2sBIqSJM+HB01cjt
	 iw6fa1QwpN4e7SmcpEZEdRIyUWKsRxlbxM/aRK1XywsNkNKiyb2uHyWiZnMmNgE2YBZDP
	 4aPmqz0rqhusoBKjKQmp8IIY6D7hEnfD4LgRelP+JvZnRKEFH3smGYmDV/9zbAaTRMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zQ7bTcUi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8426606A31D;
	Thu, 10 Dec 2026 13:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zQ7bTcUi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 397C01F0092B;
	Thu, 10 Dec 2026 13:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910997;
	bh=oa0H9fPPoO5VAYCunBgNVHgwslw253Ku59hA+N6opCI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zQ7bTcUi2qimyiDyDYhYio0+MHKwNsYvFus+INGTi4m/wpYH1bX3L/CtgDJBrraj7
	 grOlhQJZEh07jQqI8nGnwPglhSU/A0YZHog7AXMXB2YmTGD1ia+Vk7Rscga8nEHmcf
	 Tz5OhhovEzcH20kCpdEVO9Nhk6oG260J6nAtTx8g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Peng <benquike@gmail.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Simon Horman <horms@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 284/509] can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()
Date: Thu, 10 Dec 2026 14:37:11 +0100
Message-ID: <20261210134030.871171226@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 50a598ef5fd4a..1d4af472de4a0 100644
--- a/net/can/j1939/socket.c
+++ b/net/can/j1939/socket.c
@@ -688,7 +688,7 @@ static int j1939_sk_setsockopt_flag(struct j1939_sock *jsk, sockptr_t optval,
 	else
 		jsk->state &= ~flag;
 	release_sock(&jsk->sk);
-	return tmp;
+	return 0;
 }
 
 static int j1939_sk_setsockopt(struct socket *sock, int level, int optname,
-- 
2.53.0



