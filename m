Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868513;
	b=kxGhVpMxzhrw8w1dl33aZ/9rXsnF67kC4/HxLCtpgh7YN01IhwwvzhSC/LTj1nQV8xe7
	 Ha57gRQh1I1Y63z5qgKTeQgajS73dcPK1im9DahGMAm/70JRM+ENpLmDwHoLybTkFWKz7
	 el9GwgEobaSN+AkkqDSMyjTh1eOvVUuy6+LRELHnLhlS+5GT06iodzMXwhi9aG1HXsFsh
	 iaXfCdwFTHiBau6Df518ALDl47O9Wwutiao+anF4vxQj6CQJ24aUwICXY5/YELD2nRCk1
	 ZMFVoOd2MtVZTaqrtzWa0MFZXhmWoto2YoR+t29R9KXhnJ9pQ1imf/ebizjqodOUR3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CPRR+pG6nIe0qC09vAP4ByIj8+FuKcWkHiP/qlSBXkM=;
	b=DuGiGW4o2GlRpFdwaxgrYuAHnj86WahrzqED4Ly8+N3vtbCVZz9YfvGp+EOQwZlT1lUa
	 LmXamcb2RWo1EBlf+0dL9sIUD/hwgjLoRVotkRdnZSgycJXuiMRUqyi7A/8B/oog1GNl/
	 +AtyqK8ueI/cKJ13MHLdznXoj3/Thpg8KImgKqp5KrV6UQRdHY4EAOSh0AqVlDQ9lZngE
	 GDw+40KjvzwgidScM1tW6uGsv3dzNsl/xLyG3MzJg16pvvWCCB/ODv6wpZ4uCfBGlQysI
	 cdLKGEbBYKdQCKTIBANt9IDez7ndyK9yA0M0EaSn75evV25Nu7YO77OBKwTW5hYpA7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zKs23gfz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA327606A31A;
	Mon, 21 Dec 2026 15:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zKs23gfz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0371F1F000DA;
	Mon, 21 Dec 2026 15:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868513;
	bh=CPRR+pG6nIe0qC09vAP4ByIj8+FuKcWkHiP/qlSBXkM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zKs23gfzFeanAJDzItDH5t2OsCKqx74r16O7CgQP/fMw56G/NsTxqMhgrJcvQCZw9
	 RvIoLqIkRU8cMbXZrEwGbqqSQWBBhzq8Ry5YMEnKVl/aVOJ3Kn5s5WUAYbE8doj6JV
	 r1fEIkEA4HwnWmNvLrqSxfryrAknM45ejNsR39e4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Justin M. Forbes" <jforbes@fedoraproject.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 004/359] crypto: algif_hash - Allow hmac(sha512) for unpriviledged users
Date: Mon, 21 Dec 2026 16:48:24 +0100
Message-ID: <20261221155106.102473993@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Justin M. Forbes <jforbes@fedoraproject.org>

[ Upstream commit 80fb9a85807177d3ca64746d59a68b1c6e8f20a6 ]

By default users cannot run sha512hmac with the current set up. This
is problematic because our kernel builds call this for FIPS compliance.
Rather than have anyone turn off af_alg_restrict all together, let's
allow a common use case.

Signed-off-by: Justin M. Forbes <jforbes@fedoraproject.org>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 crypto/algif_hash.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/algif_hash.c b/crypto/algif_hash.c
index 6e8b5fb82a7f1..0d3ec5760de60 100644
--- a/crypto/algif_hash.c
+++ b/crypto/algif_hash.c
@@ -23,7 +23,7 @@ static const struct af_alg_allowlist_entry hash_allowlist[] = {
 	{ "hmac(sha224)" }, /* iwd */
 	{ "hmac(sha256)" }, /* iwd */
 	{ "hmac(sha384)" }, /* iwd */
-	{ "hmac(sha512)" }, /* iwd, sha512hmac */
+	{ "hmac(sha512)", AF_ALG_UNPRIVILEGED }, /* iwd, sha512hmac */
 	{ "md4" }, /* iwd */
 	{ "md5" }, /* iwd */
 	{ "sha1", AF_ALG_UNPRIVILEGED }, /* iwd, iproute2 < 7.0 */
-- 
2.53.0



