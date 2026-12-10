Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916347;
	b=cvuK4PG++f2/mF5zihfB3sv8WA5PxOPSZZps+tyDaYCF3G6H28vLUoKqeMyiyD+16r4N
	 uK1fMr2g/+EyMKFzcgVtx99Icq38adJAka3WDDYXFxwgnwzZO0Fs3l8RbVj8DoigGRfOR
	 ttb6YZ4AF4gPbSmP3HrxZlqBfjog87ztxAT2QzYli0GMDdRGIK6+l1QBGx8yYaKdLqNVE
	 Fj+qsc0wvu/YrqWdta41JSjyOSjr5SIVnwy7ZTTjYWNJKAxL4JhwvOQfQ7aloNT5Ov6tJ
	 t0YO90FfxQNH/0S2Z42iUagbwrkN2nBYe8PsSMSkTAcBu2KSxzpWVtMV3hTjKcNlrUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HAdckPIj/No6bxy8ZGUv9dVQH9rfcF/YPNDZbSgO8ZY=;
	b=DY4dzQazLm+BB6Ewrs/s/DWbcCYsVvabhuVbPJWYxJV9n92bGHxkykaBIdw0C/pF698s
	 La8Nck3XIk6AXdsMdcs5269gGx3IZLSCXD/j6PfuWiLgJ9NZFvUeTTG2d35gnpSH8XmmY
	 iGZqckMs9DA2rXM7MArX01mxZhxSF4a6pWluSoMhwx/GOrG+0tLOW0o+bqXC0mu2G+vwR
	 fzaOvlHVD9D9GY6y9Q3FxzMhPtzfGgwKXiKQ9POAnLWBMOVITrOHcgrhbHHJuCKC7KKnS
	 PN2UF793fDkX18F9BTa6FAHK6H91N3qYzkincVJhI/XABigqaGFA8KQRWCU4arqi3XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kT4uZFjG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D57C606A31D;
	Thu, 10 Dec 2026 15:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kT4uZFjG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B6431F0092B;
	Thu, 10 Dec 2026 15:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916346;
	bh=HAdckPIj/No6bxy8ZGUv9dVQH9rfcF/YPNDZbSgO8ZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kT4uZFjGL6CeUbIgb9OK8LqL4ULZHfih1qFFna6jjQSv6Z7k71tJ/KF/oV4DCnp8I
	 yvdR+b0QxNCU3mlTJh3xKiRQ4h/0Ljh0GCnfGDeRNTn7KJuIDNb+SsrHf/F/wYSIdh
	 z6aZNySJZHTIZyeAXr98M6oW7Xh0LLhWqv9ApqOo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 343/502] s390/cert_store: Fix potential use-after-free in invalidate_keyring_keys()
Date: Thu, 10 Dec 2026 14:38:11 +0100
Message-ID: <20261210134032.266481274@linuxfoundation.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit 69e0c49331475082e0b92cbf320e3e5a1deb889e ]

Drop the refcount of current_key behind all users of current_key which
dereference it, like e.g. error logging.

Fixes a potential use-after-free bug.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 49bc4290bd773..175e38733ca48 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -365,12 +365,12 @@ static int invalidate_keyring_keys(struct key *keyring)
 		pr_dbf_msg("Invalidating key %08x", current_key->serial);
 
 		key_invalidate(current_key);
-		key_put(current_key);
 		rc = key_unlink(keyring, current_key);
-		if (rc) {
+		if (rc)
 			pr_dbf_msg("Couldn't unlink key %08x: %ld", current_key->serial, rc);
+		key_put(current_key);
+		if (rc)
 			break;
-		}
 	}
 out:
 	kfree(key_array);
-- 
2.53.0



