Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914427;
	b=zDhkxAoKpIYwSZYDc+8lDqWc9+DzPM0qF0Vn86/iS/n+rtky2ehQOyZMz5c/kidC4WKM
	 /t3YxIKR9UsQDp6xayM/9+l2SLIkNNBFUKhHyhp0NJ06UKkAlnaDJTVkhl76QSVWs0Es+
	 WgAxUP3KqQwOxtGw8Wo8HcdS7yhGBZZiVd2lwDFEwELNV9jQ3hZKidM4Z/Sb58ZmeZJla
	 702zLS+1fC/+4AY8+0R2JlopjYyLUp/TUk2ked1UOq2ueRd0iRyDkYvSKi666kahfiDzJ
	 pa0sI+WS2ivuRoOt3cUcjLHGfIWcVxP94r0pBLji+g6aYRGTcA53moiqwQ7m+IlKL5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vfCKV/1h3CCZg9uiMdgZH37H7FjZBD6sKcDVlJIHZzA=;
	b=RsEnHoMyFlUQgTlrOM7374c8pZTaGYyois5/ZSkOyKSQbvDxksH3OzE0wHH3Tb3uaJYC
	 iwWQ02Ilip4rTgyXQNsYkdZxggXgle0jqss1ucAj6y5b6DSeFs2jvDFvuiHwxdJgjwiC0
	 NHN2Kz8FaNXxB29WNgm5x08jovVp3hbWzD5KlnME2hY4LjphyvNXm8RasIrZCCnAC8IdD
	 j0eig5ZvEKSXPcVRTiCbot94SBV6Qs9uSEsplLUcNyeXaNsEdFKtugWCAwmxPykkTfev0
	 h7HR2byFnz6pwY7Iwv5E+/UooLRbAP6SFYjbj0Vp+KcG3N8qAEtar61+nySM3uCizSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mK7bosCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E346606A31D;
	Thu, 10 Dec 2026 14:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mK7bosCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91F941F00A12;
	Thu, 10 Dec 2026 14:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914427;
	bh=vfCKV/1h3CCZg9uiMdgZH37H7FjZBD6sKcDVlJIHZzA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mK7bosCbnhWNowvyOsdIO8H1JtwmZ0HSSdWgP2BJ3xBxkd8BkMFkOSklX1Gevsv/O
	 G5dBy+RyhOSpeDozjMIzIkQd4skpkOh9n/iWayvkdDmZ/+zzkAxMuEdAXMsUumFjOP
	 caVvHeZg89JFDmZVWRuK0E5PwLLZwhXFBzu8CmcQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Peng <benquike@gmail.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Simon Horman <horms@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 262/592] can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()
Date: Thu, 10 Dec 2026 14:35:33 +0100
Message-ID: <20261210134039.139576787@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 6341747fb0249..7f4ae83d8d090 100644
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



