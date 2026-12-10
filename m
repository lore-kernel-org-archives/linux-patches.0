Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917346;
	b=J7QKu4FrNpnNSE+VDGIRMcwj1A79wwLPkPDpzaZlS/skkXDVCXnJUPLcltETlKaeA76K
	 y1rvsdifPT+O5SD0xJ2EZlHT6zjlF7ARt3srJ/Xths5m61FB1ZwzRUTvSoEvzQdtqhDMm
	 t41tN0qzRD/PkelIXWarkIBUNbLGYFjfTX1B9HnUzAEOerY95u1kf0MTKmml2wa7eepwb
	 b+c7au8PhpUDgCiF1uCcVlx/Fwjo/BLhbhlJ+ypKFZcM8f6N6hVT/9rIiRWUNu86bxrdV
	 awOeH5Zma4p5D2UkNzD+V7hkBKk7+XFGx9gIVINh7Ejsj3mvKss6h4PwXcSrqZMhIFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ofZReTfcjuuFROcIGrtt46qi4W1OLzJfada6/JPSeBs=;
	b=TXYL7D/wlNOkeXRJjV1L2ZVsbNWJX7nIan3xelTTvZ8wv80OcyjV0KZ+nkRa38cSf3JP
	 PgnRNsdwZVGCckicVEajonAZNKF+kcHpksPbsn64KQZZP1iwJ8qaipWR/TTPi3Nq5YZw2
	 XLOpnjmA4OMkEWpd0KjLtupNFXGjUeEnDqsPvXMYx5SRhRXDpxba410i6Z49+mioGg7z9
	 WWRgBn/9xYEj4UYUFxKrcIrAR7LP+HaytnljqhFCU1ZB+a6vdZtxphghFiVsxk6axW/G1
	 dP3jCLXu5uH0B2VsnbHv7jpnuOD+NG2t31SR3/9Gx2yCgWdDr4OzsOTBfyqAy5zOtxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dwblGxs8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154EA606A31A;
	Thu, 10 Dec 2026 15:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dwblGxs8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636F11F0092B;
	Thu, 10 Dec 2026 15:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917345;
	bh=ofZReTfcjuuFROcIGrtt46qi4W1OLzJfada6/JPSeBs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dwblGxs8uqiiaDAUpK77ks3LESpXJrsyArE5dzoc1JL9Q+MHZSePI5zglr1B4Ie+k
	 LIcEUlrDtNoy+lD4ThCvGWy172rlB+HnTS6XFmQhGPujh1rjt0jLKl8tIIOWF242AQ
	 9sOdHQxsfmXEd3TLlzQUIhMelw4NJEl6Sf7W6+IA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
	Dominique Martinet <asmadeus@codewreck.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 198/443] 9p: fix kernel-doc warning for enum p9_session_flags
Date: Thu, 10 Dec 2026 14:36:41 +0100
Message-ID: <20261210134025.391958394@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
[ sashal: Dropped the kernel-doc entries for five enum flags that don't exist in this tree, and adapted the enum and cache-enum context lines, otherwise the same move of the defines and typo fix. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/filesystems/9p.rst |  2 +-
 fs/9p/v9fs.h                     | 22 ++++++++++++++--------
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/Documentation/filesystems/9p.rst b/Documentation/filesystems/9p.rst
index 7b5964bc88652..bc063ab9ad8d3 100644
--- a/Documentation/filesystems/9p.rst
+++ b/Documentation/filesystems/9p.rst
@@ -149,7 +149,7 @@ Options
 			any
 				v9fs does single attach and performs all
 				operations as one user
-			clien
+			client
 				 ACL based access check on the 9p client
 			         side for access validation
 
diff --git a/fs/9p/v9fs.h b/fs/9p/v9fs.h
index 6acabc2e7dc9d..61ca8d74af3ad 100644
--- a/fs/9p/v9fs.h
+++ b/fs/9p/v9fs.h
@@ -18,18 +18,10 @@
  * @V9FS_ACCESS_SINGLE: only the mounting user can access the hierarchy
  * @V9FS_ACCESS_USER: a new attach will be issued for every user (default)
  * @V9FS_ACCESS_CLIENT: Just like user, but access check is performed on client.
- * @V9FS_ACCESS_ANY: use a single attach for all users
- * @V9FS_ACCESS_MASK: bit mask of different ACCESS options
  * @V9FS_POSIX_ACL: POSIX ACLs are enforced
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
 	V9FS_PROTO_2000U	= 0x01,
 	V9FS_PROTO_2000L	= 0x02,
@@ -39,6 +31,20 @@ enum p9_session_flags {
 	V9FS_POSIX_ACL		= 0x20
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
 /* possible values of ->cache */
 /**
  * enum p9_cache_modes - user specified cache preferences
-- 
2.53.0



