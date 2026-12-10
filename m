Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916041;
	b=yLfTK9u5pIkHPOY2FwB2jPukn2DTgCm/gl4ISCmkwezB39RpnXjxChoiDDG/a7VGxYSz
	 ncHwDUAkrvhWd/eeJEVKmy1IJlpxlNKI2v5IBVyq7ugHGnJz2LbyOszh8bt6EbHaFlode
	 wQF8zqOpXKAKWKpYyLcVy/2qlH6nesW8y/Od853NoK/v49SWVBViOz3ePZTkDOQ9SRg1u
	 40ieeBd+DvwctwgacFSm7Sn+NvMyZ58zqcRVtsY5ROddrcolom+EPATUpmV+TslYyPArz
	 RoUwLtTG4rbWqAqfcLwpZnzGnf70Gu9I69s+fKB0FQf8on6fDIq7xg0FciDT6mRF4Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=88SKI2Oe+cBAAkmc95m74BaeE+lZh71rrYC1iFxkPis=;
	b=GiGqw7eCJdV4nWdYs2w3IwQ+gU6vKPR36iDwuXGbOjOruEfEr85VQzuXRDRguUUIoz47
	 BdL2RKRBoqkc4Lhr81GWw5KZ+pVF9pUcJ+oky8BtFtzxcsmfGSq8KoxbCXW9otti5uyUf
	 gz5ACxTejVZQAZrldns94xG+jTbjVVX6TeDXq4nAhMqwSL2BqR1i2+/izoUphJ0/I6IFb
	 T1g1neM5+GJiGdJZewtUj6orm1R/aOPfdYBpnGUMRS8Q05dzVgkY4yE4CZPURj6PyeroD
	 pJ8zdw+GEUyKqxshBqxo+ir68XL9ICJy0etODMWR9obYojMjnYkoyLndsXu9Fe8Hi0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N3MyTTSQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D455606A31D;
	Thu, 10 Dec 2026 15:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N3MyTTSQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFA221F00936;
	Thu, 10 Dec 2026 15:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916041;
	bh=88SKI2Oe+cBAAkmc95m74BaeE+lZh71rrYC1iFxkPis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N3MyTTSQmRPkGfjaMwbxakne5KrRQpaKmKZ2XVV+NFghS/SHvLcXM5W4BLk2OO3EK
	 rC1kR7kMKGgVj7IzJltoK1Ag5eSXD/8MpMwA4QpPNTuVuU3zGI1HbOH7qKQCv4QFco
	 zxsoQlysBz0balJRyjfIQJJwAfUKFRcqp87rxuBM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
	Dominique Martinet <asmadeus@codewreck.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 241/502] 9p: fix kernel-doc warning for enum p9_session_flags
Date: Thu, 10 Dec 2026 14:36:29 +0100
Message-ID: <20261210134029.603949817@linuxfoundation.org>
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

From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>

[ Upstream commit d037e9c1b40c28eb57ea10947141cad3781b91a7 ]

kernel-doc cannot parse enum p9_session_flags, since its documentation
comment is followed by #define lines instead of the enum declaration:

  fs/9p/v9fs.h:31 : error: Cannot parse enum!

Move the three #define lines below the enum whose values they are
derived from, and give V9FS_ACCESS_ANY and V9FS_ACCESS_MASK their own
kernel-doc comments with the descriptions they had in the enum comment.

Also document the four enum members that had no description, using the
corresponding mount option wording from
Documentation/filesystems/9p.rst.

Fixes: 76381a42e4a5 ("fs/9p: Add access = client option to opt in acl evaluation.")
Assisted-by: LLM
Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
Message-ID: <20261002035837.39703-1-emmaonana18@gmail.com>
[Dominique: slight reword, also fixed typo in Doc/ for access=client]
Signed-off-by: Dominique Martinet <asmadeus@codewreck.org>
[ sashal: Adjusted the p9_session_flags documentation context because V9FS_NDENTRY_TIMEOUT_SET is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/filesystems/9p.rst |  2 +-
 fs/9p/v9fs.h                     | 26 ++++++++++++++++++--------
 2 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/Documentation/filesystems/9p.rst b/Documentation/filesystems/9p.rst
index 1e0e0bb6fdf91..de516f7bc1c57 100644
--- a/Documentation/filesystems/9p.rst
+++ b/Documentation/filesystems/9p.rst
@@ -175,7 +175,7 @@ Options
 			any
 				v9fs does single attach and performs all
 				operations as one user
-			clien
+			client
 				 ACL based access check on the 9p client
 			         side for access validation
 
diff --git a/fs/9p/v9fs.h b/fs/9p/v9fs.h
index 698c43dd5dc86..4806b2132d3b4 100644
--- a/fs/9p/v9fs.h
+++ b/fs/9p/v9fs.h
@@ -18,18 +18,14 @@
  * @V9FS_ACCESS_SINGLE: only the mounting user can access the hierarchy
  * @V9FS_ACCESS_USER: a new attach will be issued for every user (default)
  * @V9FS_ACCESS_CLIENT: Just like user, but access check is performed on client.
- * @V9FS_ACCESS_ANY: use a single attach for all users
- * @V9FS_ACCESS_MASK: bit mask of different ACCESS options
  * @V9FS_POSIX_ACL: POSIX ACLs are enforced
+ * @V9FS_NO_XATTR: do not offer xattr functions on this mount
+ * @V9FS_IGNORE_QV: ignore qid.version==0 as a marker to disable data cache
+ * @V9FS_DIRECT_IO: disable data read/write cache
+ * @V9FS_SYNC: disable data write cache
  *
  * Session flags reflect options selected by users at mount time
  */
-#define	V9FS_ACCESS_ANY (V9FS_ACCESS_SINGLE | \
-			 V9FS_ACCESS_USER |   \
-			 V9FS_ACCESS_CLIENT)
-#define V9FS_ACCESS_MASK V9FS_ACCESS_ANY
-#define V9FS_ACL_MASK V9FS_POSIX_ACL
-
 enum p9_session_flags {
 	V9FS_PROTO_2000U    = 0x01,
 	V9FS_PROTO_2000L    = 0x02,
@@ -43,6 +39,20 @@ enum p9_session_flags {
 	V9FS_SYNC           = 0x200
 };
 
+/**
+ * V9FS_ACCESS_ANY - use a single attach for all users
+ */
+#define	V9FS_ACCESS_ANY (V9FS_ACCESS_SINGLE | \
+			 V9FS_ACCESS_USER |   \
+			 V9FS_ACCESS_CLIENT)
+
+/**
+ * V9FS_ACCESS_MASK - bit mask of different ACCESS options
+ */
+#define V9FS_ACCESS_MASK V9FS_ACCESS_ANY
+
+#define V9FS_ACL_MASK V9FS_POSIX_ACL
+
 /**
  * enum p9_cache_shortcuts - human readable cache preferences
  * @CACHE_SC_NONE: disable all caches
-- 
2.53.0



