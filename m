Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383822;
	b=y3AXGGpCyQfErhFno0xAwJOGpaApqqtrJog3NZ9U8R82KHRY+nye7fhe2FGrKJsSe8E5
	 zceIhu66eGsZ1Awu5ZMeC2hXmA4CPU0eZA7Tp4Jdrlq7elqg5rEFLUjvy5L8eAQTZo1lD
	 s4/WvPgylWOJwCkipXF5Frn3YqG7uLpJeJNW8DB3cSZuaolauE/PzxdHz8r/Ee2WzzNs8
	 BBDR0wQOMEr3QQhBokuH9tmU5NXzBupQW/LdS/01K4+hcr0flhWv8TDy9o+uPtXUmAYMF
	 42TDNVH9sNBjTrioXDfvzLyY2P+BfDaApMvguaYQB1JJ7naT1+JrF81tzdVwbO8Glrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dLxl1aJzhC7lGs13i6EiEs1wn2hSWaCFSyiJ5CSzX04=;
	b=GIR7qsfYzOgx2I9KEdR7GGQikDrZgit9SN097arz+F+cCklCDNjISoqjP3k/1Gal7pLt
	 5EaFB5AvCtltuOd7jtbDJrgsgsVo6OC4zyLO83kRboB1duu241gh4bwptjNMKYeHI/nLY
	 YFGmq9zMq1pzVQ+Jbw2wsgclogO4iAfGxExrJP/uu76jWF2X2KQCzl72kplygN8jOWU9K
	 e5Y36swL+I0Mp/t62hdB+3N62GTvOI+++fm5bKFYeIkD7LfD1jkqUsPmh9Rh5wVV3gCVG
	 iPxsYPHdLahN6SOgcjMemzPNMMc7OyeOjY+xaxa6nF5DLMu1cpOHdd4Aqr+jLg2U4WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I9IDHZG2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F25606A32F;
	Fri,  4 Dec 2026 11:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I9IDHZG2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31C301F000C2;
	Fri,  4 Dec 2026 11:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383822;
	bh=dLxl1aJzhC7lGs13i6EiEs1wn2hSWaCFSyiJ5CSzX04=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I9IDHZG2GBK6BrxTeXiEzlZgTFP9lpXCH9LrNwRap/2VGLAcaRICTlbygPO3vp3qU
	 Z0yTHkWWUpEhf4qoJoRoy9Uyag0rQBP4UZVuWpMAlfUfSbaSmKUXeNS544FgK4HXir
	 eEOMrPp3sZ41tg0JyTyUCCTGlA0jZ26UvsGIlHaY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: [PATCH 6.12 383/555] fuse: limit name size in listxattr
Date: Fri,  4 Dec 2026 19:07:06 +0900
Message-ID: <20261204100624.386360688@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Miklos Szeredi <mszeredi@redhat.com>

commit 7f7b822d09c5590defcc61a37ffbd5a3533ed518 upstream.

Limit the size of names to XATTR_NAME_MAX.  Return -EIO to the listxattr()
caller if the server exceeds this limit.

Fixes: 92a8780e1136 ("[PATCH] FUSE - extended attribute operations")
Cc: stable@vger.kernel.org
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fuse/xattr.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/fuse/xattr.c
+++ b/fs/fuse/xattr.c
@@ -96,7 +96,7 @@ static int fuse_verify_xattr_list(char *
 	while (size) {
 		size_t thislen = strnlen(list, size);
 
-		if (!thislen || thislen == size)
+		if (!thislen || thislen == size || thislen > XATTR_NAME_MAX)
 			return -EIO;
 
 		size -= thislen + 1;


