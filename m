Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379701;
	b=O5XxLQOYlUeW2iLZa+qckH6frFzkEWNr9nNsm1FjTcOCGbCikg4Cq7MreRgXC4lLvLnE
	 PJx+n/t9/GSDJTLRCTH+keobzjtq9cpKh3I53Ifw7p2UvTSH6ZwFLLr94z5fqhnuifXqo
	 AIlxZkDnCybClyLkVdxi9cRAJYBoLSMr13sEUuTe1iGWXAFgjtsT3HwYg+uC8VrhwA7Bc
	 0Wa6AEjo7IRQ6pYdK8cKmDG4UxgiTUZmWTvhoMztRtQXHDgQBi6PfXqaISk8KQ+eQgb+T
	 zfAfvQnhqHrXmGTzUNMfTS838Smh250gLz1dFnO3gUbnqpwLN965pJJuOi2C+STFqsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZnKmAxGINXjP/yyCwYc98kBb3CurFOiSeaBvB5+UJf0=;
	b=zeVaWBU5TyrsLTvSSKXCgWels5d8BLGEeUAlATUmaOMAZ+Y4Jp8nJn98770QnW4+jYIJ
	 6uiWoqBEGsBE+2cMkqvs/mXr+0dPBZUdzGLdxfxulpmEbTvsc9XetySVz7ujcmILGfLTK
	 IehXzkkOkJA9i9exdMle0URQqOL6O9EdoC1SwuUHiC0olOCNLJ0PoKi8/cc3oJ2+B7qha
	 861CpJj91e+xhBJ6r3K1Z1dwbawoMcGHlRahm8grPPUAIj2UTaThE/kxetDXxhGKW5z0f
	 ufLcI9R0Zr3ms+3DJOBM8Qx8U9s5HoTJPL06ly1dc7wAcl5JmPu0V9DGr4HtxuoR9+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B2wBjKFq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD10606A322;
	Fri,  4 Dec 2026 10:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B2wBjKFq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 553BC1F000C2;
	Fri,  4 Dec 2026 10:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379701;
	bh=ZnKmAxGINXjP/yyCwYc98kBb3CurFOiSeaBvB5+UJf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B2wBjKFqnS5arAy5wxKoEOxqjQVRNGjdZdK07K/qsoTRGekk1BvQVd7Hp4J1jenot
	 hRiRXc6f6Ol45n3vlo5sCB9S4HKuf7/e1rLMv8I6mRytR8LUU6WIS1ILYv/H7gzBEn
	 RE9BI6rz9J2dPHIh1/rZwzmNoRdZB0PgZv+15lxY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0051/1167] btrfs: verity: propagate orphan insertion errors when enabling verity
Date: Fri,  4 Dec 2026 18:51:18 +0900
Message-ID: <20261204100703.395735923@linuxfoundation.org>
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

From: guolingxing <guolingxing@tju.edu.cn>

[ Upstream commit 45a686dff6b91c3667cd8188d3a02c69f62f4d00 ]

btrfs_begin_enable_verity() ignores the return value of
btrfs_orphan_add() and unconditionally returns 0. If orphan insertion
fails, btrfs_orphan_add() aborts the transaction, but the generic
fs-verity code still proceeds with Merkle tree construction because
the begin_enable_verity callback reported success.

Return the error so that fs-verity stops immediately instead of
continuing after the initialization failure.

The transaction is already aborted by btrfs_orphan_add() and the
handle is released by btrfs_end_transaction(), so no additional
cleanup is needed.

Fixes: 705242538ff3 ("btrfs: verity metadata orphan items")
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/verity.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
index a02e6664bd5d8..56fe19d063936 100644
--- a/fs/btrfs/verity.c
+++ b/fs/btrfs/verity.c
@@ -605,7 +605,7 @@ static int btrfs_begin_enable_verity(struct file *filp)
 		set_bit(BTRFS_INODE_VERITY_IN_PROGRESS, &inode->runtime_flags);
 	btrfs_end_transaction(trans);
 
-	return 0;
+	return ret;
 }
 
 /*
-- 
2.53.0



