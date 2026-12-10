Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916175;
	b=S+7v0nKrornTcH8E0Kr/rUW8ADRT3kHem8x5IUAQMWWV9wZlS56ZPafpYAWAHh/kYC/P
	 2D8DE15o6LiqnO6rJYdYMxa8HLJFLpivPtZM+N9LDJjZQtzboFH1jhTY43CDBnZTQ55U0
	 v6Q/Dh9a+DocvyLNTfK8ncNjZrM14S1i+bXRG7/nLBS+MY/f31QDDAJqt7viYARndXpgO
	 FlVyHLMErWkut31CBE3idylbEJncYNheCC/dPxrisTykRS66oWRnTSrW6ubsZc8A1OQ6/
	 Ug0O9/0fe2dHIGklQAyroyLK5TEF39MCBnpE7ZI7Q3ajw9byc7RJ5KZidR+J7aSDoVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916175;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PARNZzTNguehE/q8zi6BaYNqhdKoTSUTN71oOfj05EA=;
	b=2j1jn2MBPO7svd8PbyA3aYZoW3nxYpUisLwvtLn4HE5PP+Ux/Xu6SRN2ORCcwj948Ceb
	 nS1I9QDE04TNj+35kPqXx7PUI98WRsfJgW9BArpZzQhYZSP6f4Q4/c2zJrbcroQ1xIxs8
	 sKBrdyGp/nYZkmE38ViwPx8B/mVJg7Cdfofj9mCMa9zpJoOvNMi9NxBpCic/O2pAMdaZB
	 ybBdXnQqx8qAcovju7dEOZtgMANDcxU4jz3nzpVNu8lm9JVlF+OmTebLl9ZEcJT670aC/
	 VrV1h/L9GZZAXNb8VmIuIALRd9fdNjt+3mPKgXMzP79KY8gh1LC7aa9qVIX+IDB2ycQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xdZX3n3l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461AE606A31A;
	Thu, 10 Dec 2026 15:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xdZX3n3l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DA0E1F00A07;
	Thu, 10 Dec 2026 15:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916175;
	bh=PARNZzTNguehE/q8zi6BaYNqhdKoTSUTN71oOfj05EA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xdZX3n3ljey1cA6pQAjzlO25MDwEws0D/ovoGwPaKqixq4Xp19uBA4uuErcD8kTIy
	 AuugkKAzZbedGIPk14YuscTYoJ0biH6NMzAMmWDUjwYbGwkTFksFz7qVhjUQLDENAo
	 zR8E2NGhXlEIlv8CpZgDbCUNc8KRRbTrqnxqRTT4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chuck Lever <cel@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 286/502] libfs: end offset readdir at positions past DIR_OFFSET_EOD
Date: Thu, 10 Dec 2026 14:37:14 +0100
Message-ID: <20261210134030.756947179@linuxfoundation.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit 45eb9737058fa78a73f17a5da55c8cb482c6d5bb ]

offset_dir_llseek() takes any position up to LONG_MAX but
offset_readdir() only skips the walk for DIR_OFFSET_EOD itself. For a
position past it mas_find_rev() starts the walk at the highest offset
in the directory. So an lseek() past the end makes the next
getdents64() return the whole directory again.

Before commit b9b588f22a0c ("libfs: Use d_children list to iterate
simple_offset directories") the walk went up from the position and
found nothing past the end, and dcache_readdir() returns nothing there
either. So only walk for positions below DIR_OFFSET_EOD.

Fixes: b9b588f22a0c ("libfs: Use d_children list to iterate simple_offset directories")
Link: https://patch.msgid.link/20261101-work-libfs-offset_readdir-v2-3-c621125b56d1@kernel.org
Reviewed-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/libfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/libfs.c b/fs/libfs.c
index f839c70616b06..a6775478881e2 100644
--- a/fs/libfs.c
+++ b/fs/libfs.c
@@ -560,7 +560,7 @@ static int offset_readdir(struct file *file, struct dir_context *ctx)
 
 	if (!dir_emit_dots(file, ctx))
 		return 0;
-	if (ctx->pos != DIR_OFFSET_EOD)
+	if (ctx->pos < DIR_OFFSET_EOD)
 		offset_iterate_dir(file, ctx);
 	return 0;
 }
-- 
2.53.0



