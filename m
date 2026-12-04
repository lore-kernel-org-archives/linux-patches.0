Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389208;
	b=cpn9+P5sqkwGK3IOa9xICj0o7YHwvzVMMWBiMNLnXW4LQeiIoAIMfhMHRkABRlroFhac
	 6swMIqb12TXN/9E7nfr/XgLj9NqzgKQime8W5m9e0N5iLs+ZlXtjaQt+pxqdfZgbUyNhq
	 JVZCC0ZneYv7EwgfSOlRdxgeMCotACP+c/qvNqfI2QVEWcMPaYCqDxPcsEZg7oUThbeSR
	 hfmeYX/deW7lwfDfw0/avXF0LqVzU2nY+OQiTWDmVb6t/FPU1Fxlb5jS2Uokq11axXycS
	 6+g+x7PWUPkhNM4yYANLILRvKN6WhPkSGbQlbYtDa/47RsET+npFM69Sy3QQrwftCxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hY9Z62/df9et2sVD6Ng8e7XEw0jw0Ey3hvozfKxEw6A=;
	b=yGBUR1YL16FKXl70BXL//KbBXO+jTlhBJX3T+UeRk1Ox6HQ/kppAVSNFjn6pAybW0w3/
	 7tqvQbspn7OYUV2gjdbu+Ja1G9oQsdJezD6ZQYIuLu8vgrG2K/bElEo5JgFGcqPh+l3f5
	 HV9x9qCv2ycbJay8ANQT9c4NbprILAxr0x2uOB+9PRsWWRvLlo6NlyWATF42pv9dwvWOj
	 y44hW8g2XbLxNa+l2zT/gX0Ynk2dWqXROO/I5eC0qbM21HEtVNQRYp1D3Qx4e2B0jozIG
	 h9LeCdH/3gDVifAvsbdNSVkkN/MR6w1n5LGBq7YuSagFuJBeTV19HmoTHN3Fv65FfyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zx4arflH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64EC606A32F;
	Fri,  4 Dec 2026 13:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zx4arflH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CA581F000CE;
	Fri,  4 Dec 2026 13:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389208;
	bh=hY9Z62/df9et2sVD6Ng8e7XEw0jw0Ey3hvozfKxEw6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zx4arflHPEcyppRAJLANGeTPzAhckFARsDP5muORKl1Rxoiie+h1609UIe03qRWGJ
	 3PPnnRrrQLPAJnvtPM3Hmzg/r0qM4DN8n+owiboBRC6GhslZLvy3PBdaQLiBVXqdZV
	 LK2sM2Femxlh5wiK1o6jgbIFc1x1XpBUe5XRngrw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0888/1059] bpf, sockmap: Hold the psock of the work in sk_psock_backlog()
Date: Fri,  4 Dec 2026 19:06:59 +0900
Message-ID: <20261204100707.013409636@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

[ Upstream commit 9abfa0ad4f7606619586187152a0479efd306b13 ]

The socket can leave its map and come back after the test of
SK_PSOCK_TX_ENABLED. sk_psock_get() takes a reference to the new psock
then, and the work puts the old one that has none left. The new one and
its socket are never freed.

Take the reference that is put.

Fixes: 8259eb0e06d8 ("bpf, sockmap: Avoid using sk_socket after free when sending")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-46-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 02d3f2ddd25d0..62b4ff8603326 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -688,7 +688,7 @@ static void sk_psock_backlog(struct work_struct *work)
 	 * before sk_socket freed. If refcnt increment fails, it indicates
 	 * sock_map_close() completed with sk_socket potentially already freed.
 	 */
-	if (!sk_psock_get(psock->sk))
+	if (!refcount_inc_not_zero(&psock->refcnt))
 		return;
 	mutex_lock(&psock->work_mutex);
 	while ((skb = skb_peek(&psock->ingress_skb))) {
-- 
2.53.0



