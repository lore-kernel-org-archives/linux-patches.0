Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380913;
	b=S24u8O+YdcU+Uh2Ghwtc/1XHaH+xGYatkH6xgnD5eBdbJdrl6uBauBG6h+v8mCnddMis
	 0g1ZVGCa9Lsfptqhf1R85JSbZZmx7gTf1/jiXo+ZCNiTzMk4O3N1zN2iCeQ3D/gQf67dj
	 1K21eg7dGsT5jCDDj73aG7A8Sbsbi/8DBvurG+U1RQiMDEitnA1yoYG8nlhmrkRP10nE6
	 YBSb7KqHHeMqTsIlaEW+sVsVnXLyousf2Ku0Y1GgHZbZ2m7PsGUQPQoaVVsMftcPTx0lO
	 dJvh3z6tGn/jyMe38y9bk7vFviZJIvRKcCw9SeWZ8kobuqc3V4eVN/q8ihj3TcfTZMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380913;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YFit+VagGtgzPHXSMjAM9RnXWu1uzKdnwrqoEOUVaao=;
	b=2uKhfRKTpy/w1GdnTgEe7srLewJ02T3fpgCwQ8M/mvtUFM9++5r93BZVjkRmNH4ipRZa
	 vGbmeBGldQd7fuGw3w280oWh6RUyT9OBSmUA8ccZ8boOFbIEHVnLBs5eIFEMoBS+UqbER
	 jcbWxMeaSUpII49Oo30H1PDvS+qHh5mtJDQ7v/UqwZIH+bl7RRxkyPgmhdDH7PIQhC+OA
	 1c9d9mVWTcInrQaV8bNRNfOdYyAehHmBVUCfFu9bJBMza1MA6FU4XZOC4y8tuIqS+EBZ6
	 38bB8jxZ2lATdaDszWBFGaWRjKOMH97Pkrw7+Vd/lPRAiFpCAJpufM43wVx6Q3yzHXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=osCfH68i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8320606A322;
	Fri,  4 Dec 2026 10:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=osCfH68i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E2521F000C2;
	Fri,  4 Dec 2026 10:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380913;
	bh=YFit+VagGtgzPHXSMjAM9RnXWu1uzKdnwrqoEOUVaao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=osCfH68idMbDqyA8/wxmHfVVRM+jCW0+TXmEB5X9m1nEC9j7RymJt+GwW+wIi5fRS
	 Iwku3KSBdP4pGjBicVc/yo50aCVRrBumDtK1C4Atx7Z+BLlBhlEki8yT+II1dD0/Pb
	 iUMoea0fApRKQ8zg8PrhGMopoUG5PaEe3ILmJlWs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: [PATCH 7.3 477/742] fuse: limit name size in listxattr
Date: Fri,  4 Dec 2026 19:05:41 +0900
Message-ID: <20261204100647.820635423@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
@@ -94,7 +94,7 @@ static int fuse_verify_xattr_list(char *
 	while (size) {
 		size_t thislen = strnlen(list, size);
 
-		if (!thislen || thislen == size)
+		if (!thislen || thislen == size || thislen > XATTR_NAME_MAX)
 			return -EIO;
 
 		size -= thislen + 1;


