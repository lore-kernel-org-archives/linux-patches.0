Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387339;
	b=zUkkxO2IgClq4TH3mTgxTXUaRnGv4hS5jaMtAABRsr6O+1L7TkYhJbri0BnzFToK0x2T
	 bqBUH7VyFGIvDmFjewBGZb9zW2F4yJZe0vNTFlwma9REhWvZcliLDDmAL1feBA8JY3V7j
	 mRU256BqAXXq9ooQNb62yySAp1jF24vtqHEySbLP1/inIgcMXj/sK96f2iOXK0+IElBp1
	 cojAdpZCCyrmTUBYS04k+hE2epz4khMsaP1yiF5g6xGUtPiQJAbiGnvyA6PjX0IMnK6Ip
	 mnWUb23N91UMTzBGxwvMp0VGznbgNSa780CCacPLm8vIwusQKQM6rzMlwqm/TsvOxsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8JRFUphBQbpDtzSKCFhP5fkyLsytO5Jer1gPDSW1whE=;
	b=RcxiVEpXHtXI/zp6aa925M+P5XHuLLVj/h4iKtNPWJLbAgQY6Yo1nidTje1AajqeCzGU
	 PmhcrGWeUr1AdshOhUnp3HUDGyOglSuHYYSFS1RXXHm+tuuVegNeWTyK1iJ7+0txqpJrm
	 SVNu+8L3xvgVTD6RB7/V9RdH+xopfz++ffTMn52+bAUBFRw2VINByNND8bxbbjrPCmdA6
	 laKgYk7ee7tIpJvalEvtoJltju6Ja+4TJXBMR4Amej4M+G5yuj0IkYEVSe7SoYc9BVsoV
	 yIMQC3nP+yWjVPvHaJ+mgbF0wKCxfzRJbCCFT3tqDDVq/3dcGywfwnheWUXLMkJ+MDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zadgcZgP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB46B606A330;
	Fri,  4 Dec 2026 12:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zadgcZgP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526901F000CE;
	Fri,  4 Dec 2026 12:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387339;
	bh=8JRFUphBQbpDtzSKCFhP5fkyLsytO5Jer1gPDSW1whE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zadgcZgPRirY2bGlbvnWzHaGMuu/Vel71ZWguFJ0Nlb8fv8wj2+EdLTuPCeDy+sSE
	 6ADfYHsuqrA6qXuK1nZka0FgZ7xHLGhlc+8vr0uaS7oxLpYHwtYbj6smxSFMwQTg8O
	 zjU2bOD5qhCgaFmWGIg/PqjfJf5y1BmLzJMPq2iI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Guixiong Wei <weiguixiong@bytedance.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0205/1059] KEYS: do not let an unmatched key decide the search result
Date: Fri,  4 Dec 2026 18:55:36 +0900
Message-ID: <20261204100649.589418469@linuxfoundation.org>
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

From: Guixiong Wei <weiguixiong@bytedance.com>

[ Upstream commit 143fe160178c73e43575bff4890d23f84e37146d ]

With the dns_resolver key type available, put a key named "foo" in a
fresh session keyring, revoke it, and search for "bar":

  keyctl new_session >/dev/null
  A=$(printf '127.0.0.1\0' | keyctl padd dns_resolver foo @s)
  keyctl revoke "$A"
  keyctl search @s dns_resolver bar

Results:

  keyctl_search: Key has been revoked

The search returns -EKEYREVOKED even though there is no key named "bar".
It should return -ENOKEY.

A dns_resolver search walks the keys in the keyring and uses
dns_resolver_cmp() to compare their descriptions with the requested
name. When keyring_search_iterator() sees the revoked "foo" key, it
records -EKEYREVOKED in ctx->result and skips the key before comparing
its description. The search continues, but without a match it returns
the error recorded for "foo".

Call the match callback before checking for invalidated, revoked or
expired keys. A nonmatching key then leaves ctx->result alone.

Fixes: b2a4df200d57 ("KEYS: Expand the capacity of a keyring")
Reported-by: Jarkko Sakkinen <jarkko@kernel.org>
Closes: https://lore.kernel.org/lkml/avDG8G-Jl1YsmfCs@kernel.org/
Signed-off-by: Guixiong Wei <weiguixiong@bytedance.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Link: https://lore.kernel.org/r/20261109032931.80406-2-weiguixiong@bytedance.com
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/keys/keyring.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/security/keys/keyring.c b/security/keys/keyring.c
index 74ed1372d22cf..c339b4073ea02 100644
--- a/security/keys/keyring.c
+++ b/security/keys/keyring.c
@@ -598,6 +598,12 @@ static int keyring_search_iterator(const void *object, void *iterator_data)
 		return 0;
 	}
 
+	/* A key the caller did not ask for must not decide the result. */
+	if (!ctx->match_data.cmp(key, &ctx->match_data)) {
+		kleave(" = 0 [!match]");
+		return 0;
+	}
+
 	/* skip invalidated, revoked and expired keys */
 	if (ctx->flags & KEYRING_SEARCH_DO_STATE_CHECK) {
 		time64_t expiry = READ_ONCE(key->expiry);
@@ -617,12 +623,6 @@ static int keyring_search_iterator(const void *object, void *iterator_data)
 		}
 	}
 
-	/* keys that don't match */
-	if (!ctx->match_data.cmp(key, &ctx->match_data)) {
-		kleave(" = 0 [!match]");
-		return 0;
-	}
-
 	/* key must have search permissions */
 	if (!(ctx->flags & KEYRING_SEARCH_NO_CHECK_PERM) &&
 	    key_task_permission(make_key_ref(key, ctx->possessed),
-- 
2.53.0



