Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379584;
	b=khzfd6BmgElzFyt8dQs3UlBHBpzIu32XlGxLeN5UBDDScDk22HRtpUruqXBbtchGcN0/
	 F4K7kzN8SQfyNVyo2R5bi8v4X47fcZGoV4huUDt1Euazvk3V7NdbB00haicb5gXUdvjlT
	 burgf37ZhxB5YFdcKesSryvX+LQl6GU05g8Ycfs84Bkp+1fBOHE01Hnq0/gxwd9at5P91
	 IMcw94axBmjYGRjL18YFp9Zd5/FRwZ+uL43xVDEXhgEMlcIb23ETOMQqlVeP1wk1u/2ZO
	 1HRemrOlh2ROoceZrHBf8LucwsR1AgvlJJrsuIrMVIiwrSwrjolsMsyqAt8bO2yEjjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379584;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a1HfYNWPb1cSC5njlWsD9BpYUKut78Pk/jGD1T4fLRM=;
	b=o6mCgWvmr8ik0LNJP61Nw1y9caD6fT/LkrAepQJ3Wq3JNtjdsJwEGgS1vPHmbL6/J6FZ
	 yLUug1hIHWFObhTeDi7Tyocmr03pa9Jn64VK+EzO8sxo2RyBf08bnDLPI8xYD6mQ4g8op
	 nMiWrjWiB82mPABX58ENSYSO49Rjc2EPBQ+BqhkPfHYtOW8SRoUrOCzWYX+ols20ZT0eM
	 0EtV3VH8jAa79rnf+Yu1KT7MmJvSo65OyWGTQwvRunE33CN9AUsAcBjHWTK7RNCDxO81g
	 FvU0VA32yW6eMAxDXMCcjK4m9UMUHOGG2FEAwdG/Ebo1cL9NHGQnBoZ2HTvec7s3gyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d2Sxn1q6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5D6606A322;
	Fri,  4 Dec 2026 10:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d2Sxn1q6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 785011F000CE;
	Fri,  4 Dec 2026 10:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379583;
	bh=a1HfYNWPb1cSC5njlWsD9BpYUKut78Pk/jGD1T4fLRM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d2Sxn1q6c+L1Isq/IoL/aEbLbR9NwBh3FQIWXXKSIP1rMPMt18EwHGmN+2A/9QpRO
	 wIIXzafZ4cksmlQ7qzyFbdzpU3OpNuz7GxivMtfId9tRBl3Aj1q8dOVhPG7YNUHyxu
	 fIFvKSA5ldOpQ8DWm443A4+02hVprq+cF+Ohru94=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0010/1059] Revert "SUNRPC: svcauth_gss: enforce krb5 token minimum length"
Date: Fri,  4 Dec 2026 18:52:21 +0900
Message-ID: <20261204100644.278065783@linuxfoundation.org>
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

This reverts commit 2188232509f1559cb8fcb0c9a4b1e04317fa0f15.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/sunrpc/auth_gss/svcauth_gss.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index 5ae15e3b40094..3d417548dc508 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -1009,8 +1009,6 @@ svcauth_gss_unwrap_priv(struct svc_rqst *rqstp, u32 seq, struct gss_ctx *ctx)
 	}
 	if (len > xdr_stream_remaining(xdr))
 		goto unwrap_failed;
-	if (len <= GSS_KRB5_TOK_HDR_LEN)
-		goto unwrap_failed;
 	offset = xdr_stream_pos(xdr);
 
 	saved_len = buf->len;
-- 
2.53.0



