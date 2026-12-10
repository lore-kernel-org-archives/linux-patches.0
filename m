Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910814;
	b=3HsGJ+slOp8S7eC1FBQNw5alzSC8M7q0FINK+ojDwGOLTNXIdQTeQA/mn2xyOwSzJpSh
	 nnaqvxTZ37E1ol+iudC5C2HABH/DyDfVHDU7VuwZz4+FT4Ki5fC8zYo38fAMtS3lxn8af
	 QPgdmNVn5C9eQOEJS7w7GBly6ZXOD1CVHOt+BL/pW9Bq9uWY5wlz97mZpecQt/0XABybh
	 Yj8uvE2zvPkKUphorWJX12KmSuFoaDDOlltW8JbGSzCZO75Dzn+iULvthFOJDxq8MW6wP
	 8/fTBWPjrvmOxxRhI4dUKiqBfd7DCRYi6iV80Dbv7NBchcT/3dTOqyirpwalx3w2pHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910814;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VtTfGjS53IUwYP4ND/+BUvqq7tSMcUwvH1EURY2CeUU=;
	b=j9qGsCqDvUk25f2nIiN7xVjo1VVs+eN6e/m6ygGx13muBAjl6cl1LrGACQK1+U50GeUn
	 FAbS/4VSBabfuV25c9FmgLiRDSqwKAvYvaOTc7n1xdhDWd8dr3GaOqaWG2xfOUKhzdUxl
	 P5SZYomBSQIeQN/NP3M4+c8k4hIeYxz1PjGNjvQpcaixp+1AbM5esV8bNYApKVmTIIO0X
	 CwG9ZO2fJBNZOErn7MMDAz+TPGSWmbbEr88fpyfmqY3Z0O4X3zeb2qoJFVb33ovdavFl7
	 vKUYxB1QRZKCvRuoWOSTeb906l06OEMGenLSlsnWZaHP0LDgs3eRgYwkuXHc0Fa4YrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="sWmDY8/R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00CB606A31A;
	Thu, 10 Dec 2026 13:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sWmDY8/R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25D151F00936;
	Thu, 10 Dec 2026 13:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910814;
	bh=VtTfGjS53IUwYP4ND/+BUvqq7tSMcUwvH1EURY2CeUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sWmDY8/ROxAERAm2mWYn5rioFLenfuUYHm0Omu3RKnGjCCDsj6t+YVwSwbRqQzyZo
	 00ZFISZcusBwDIFsz3GuqFwxkm4IujqvP8Ctj0ay10f2WIgxyquQIguw9WJbwTltmF
	 izCptoOX8QiYSJwz2UTgNLWSYRiKC1dqcSmF3PkE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Sandeen <sandeen@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 197/509] xfs: pass proper leaf argument from xfs_rtrefcountbt_broot_realloc()
Date: Thu, 10 Dec 2026 14:35:44 +0100
Message-ID: <20261210134028.593262674@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Eric Sandeen <sandeen@redhat.com>

[ Upstream commit ba7d05f4078051e9b68a08c213eefae0edbc8a0a ]

xfs_rtrefcountbt_maxrecs() takes a third boolean "leaf" argument, but
the caller in xfs_rtrefcountbt_broot_realloc() passes level directly,
rather than "level == 0" as is done correctly in
xfs_rtrefcountbt_get_minrecs and xfs_rtrefcountbt_get_maxrecs.

Fix that.

Fixes: f0415af60f48 ("xfs: wire up a new metafile type for the realtime refcount")
Signed-off-by: Eric Sandeen <sandeen@redhat.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Carlos Maiolino <cem@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/xfs/libxfs/xfs_rtrefcount_btree.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/libxfs/xfs_rtrefcount_btree.c b/fs/xfs/libxfs/xfs_rtrefcount_btree.c
index dcc89b8e149b0..9f32507f727b5 100644
--- a/fs/xfs/libxfs/xfs_rtrefcount_btree.c
+++ b/fs/xfs/libxfs/xfs_rtrefcount_btree.c
@@ -332,7 +332,8 @@ xfs_rtrefcountbt_broot_realloc(
 		 * realloc it and possibly move the node block pointers because
 		 * those are not butted up against the btree block header.
 		 */
-		old_numrecs = xfs_rtrefcountbt_maxrecs(mp, old_size, level);
+		old_numrecs = xfs_rtrefcountbt_maxrecs(mp, old_size,
+					level == 0);
 		broot = xfs_broot_realloc(ifp, new_size);
 		if (level > 0)
 			xfs_rtrefcountbt_move_ptrs(mp, broot, old_size,
-- 
2.53.0



