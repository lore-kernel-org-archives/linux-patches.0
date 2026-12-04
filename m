Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384728;
	b=SgRZg3eqYJj/7qJpBbueAhR/UDzHguHPycOl6VKaMkDlWifwyTDE+8JtXdpx4C4zqb8M
	 GFX+imRMs4DLjGfPX/hq/C4M0K21h42umF1TQZhheuY5P40qjGIEnrCczTnb39GiG8YMF
	 mhTdaT61TZcipw+rvfSvhcRXQg5C87Cb/zc/F53n7dmtXtIx5yCh2oW7Eu6u3nrS+Vfit
	 YVtqKLS8NUS00cLZvoha0+tQk2FIwWvg1aA3FwDCQ3/+Rty7x5zpADOUDMIrcvVS+zveQ
	 A5WLsdobOE5uqPuYhet/+Q7/wxKY4ul783xQ6AQDbcF8lTejwxB2I+axUsVPufLYIfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384728;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vbz+XpQFJLe9x5+JVpky4tro8lxJ6qQFSNbnSRBrScI=;
	b=rjFzZJmjpJh/pItScvfuP0SszAWoDo7xB83Ne9tyurtm3kNVyamtgRxQ23tE/h/AxKAI
	 +qrcep3xN0wHcIjNNSwJZNLT1r19mYXA36hxaKCgGBELC7MxybYLCLnfmTzfuCJ04cWRT
	 yhpjdmasAMlezrW25pfz2Ft3ZaimUqzEDkbzmVzN4GQ+6Q7TD1mms77EPDX8pacxoVOIT
	 UZQcpyEKRZ7GxlXWIitO4m/5po/YmLuvCMAwZAS+Y2Y13RwfnLy7LUeAogx/DKyZq2aD6
	 3PlN+tX7JRmhCE8z24Eid3qmMS+/zQarMG751gt+O61hcF+v3+GRIC/Csrv6Wvwz3Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P1ufVBzZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15534606A322;
	Fri,  4 Dec 2026 11:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P1ufVBzZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82E7D1F000C2;
	Fri,  4 Dec 2026 11:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384727;
	bh=vbz+XpQFJLe9x5+JVpky4tro8lxJ6qQFSNbnSRBrScI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P1ufVBzZj3xaRjctPYo8AGw5zWD8zXLljrPsbwAjE8m/E9DEBKeAv4H/4atOs6CNN
	 IvQhcwuORPHU2hvFGX+QhQwr3tDQhBb8Q+hQnxHyD68jZDhwUBiaHwpiYr7Q73I6zI
	 YeMcWffn/aeZG5qX9yXJ3PdqSontlwcWJvZSGi1c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Guixiong Wei <weiguixiong@bytedance.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0267/1167] KEYS: do not let an unmatched key decide the search result
Date: Fri,  4 Dec 2026 18:54:54 +0900
Message-ID: <20261204100709.015044360@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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



