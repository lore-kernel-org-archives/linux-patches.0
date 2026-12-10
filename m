Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912273;
	b=tszi5ub/n0bt7B380RBwPfD8TeXXEDt0yAz/N5+zpX6d/ISuOFyoOPIXrzHPz1hkjfYh
	 0JfrYFBKNKnjZQiYP3xSy7maN8eNqod8WiWkwBmi3utbnaIcsQwjpwUQWYrI4nCnox4sg
	 iQC/TG0h3O42b/pDGrcxch/MgtrpmjkyoUjc8MvyQFXjBt7dPiKCsx3bs9skcCPdOPkz2
	 tC2kAFqkvpCEehI+OAjWIOIxQXD2Cdjc027Lbq1jh99oynBgDgWkC8SlCed1UY8b7b5cg
	 PXDD7oz30k0/HgiGILUqG68Ly4WqRDDbYHvjR9uQ/t2+E2X+KUQXpzFN6al81ra1rQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+oZ15lN2Xp9/W6Hkl7f6ld/fhIEghjLwDRf4hGfrsis=;
	b=2duQm/H/W4NneSocczv2+st4RnXGCQvY79yGjrNW4npgzk9mNlMz2dbHVa7k17nlyHEu
	 zeAjDy4/vM8LSAY4/NPkt+hOn8f+5+Bb3h5CfpTeO86NhEr8g6iIyoh7VeJUexx4dn2BV
	 CNDCB4hvfyj7QrsawE2rAxjqDQXRD9wKT8BTh0myJuTCYXzjoyzeuEDuo+thYxdZssg6l
	 5gSu1BR+drazG83U2oSqa/jvrS/1WCCRNXcPpohCzFwoD+17m3ys64DvV71MZZzt9LDyi
	 M5w/AjBO3AW1fPe8lP3TRoRd/CezxRk5hzSJZZLcTztYWD7IVdhJeLHIb/FyIrHbBww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GneCy7li;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AAE606A31A;
	Thu, 10 Dec 2026 14:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GneCy7li
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4EC11F0092B;
	Thu, 10 Dec 2026 14:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912273;
	bh=+oZ15lN2Xp9/W6Hkl7f6ld/fhIEghjLwDRf4hGfrsis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GneCy7liLqbcjYaWSfmHJbskPdq7sdy5t8ifLOHFzuCMAy71brrxMTEbGEjUih1AM
	 7q2BI8YhM0N/gJk+366fQ0n5q2gCJAF2ekkGELArd/jJS8mWO6XZv0HICPcsg6QZdY
	 i3FZz/Imuivx0lEwU/RMw26hbxsajNpXokYNIJZM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Peng <benquike@gmail.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Simon Horman <horms@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 255/588] can: j1939: return 0 instead of user value in j1939_sk_setsockopt_flag()
Date: Thu, 10 Dec 2026 14:35:27 +0100
Message-ID: <20261210134038.645544736@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index f550c1fffef60..3672bfaa80866 100644
--- a/net/can/j1939/socket.c
+++ b/net/can/j1939/socket.c
@@ -687,7 +687,7 @@ static int j1939_sk_setsockopt_flag(struct j1939_sock *jsk, sockptr_t optval,
 	else
 		jsk->state &= ~flag;
 	release_sock(&jsk->sk);
-	return tmp;
+	return 0;
 }
 
 static int j1939_sk_setsockopt(struct socket *sock, int level, int optname,
-- 
2.53.0



