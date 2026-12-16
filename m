Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443110;
	b=EV1Hzhm1rkIT+27hZGAIofJsynd8WB6JB51E3+4g6uv7RL9mIRe+0R/wxZXDNLnArTxj
	 vusZg3uw9m2sEAUUz3jif+Ec9NcMO1MRLXIhGHNg7VMjsuYITeQZpcjv7wxV+vNbQJPaR
	 II85TE1EVF/HImzpoXZgWx7jw3bCdEwS8y+TtzJQ41DMbXkolZ4PdawjwDouUEaHpRXIh
	 QOutNX4abKwgShi45mj+umWuo8km5KBVPtSnOPe75dHO/Ajh99UMMcz5MtAXd0DXbp0UU
	 JyT+vGr+KsU/2X9l337sKcKPLhiDmtCfMV7z8A4kITuGFCKGblNvxOwaObXkkFMs72Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dsABWp8VuiITcsr7iIqIOJDEUNWNl0lGHOevS6q6+K0=;
	b=r/HhzdixWPptIKk6YElZbD/eKBJDpKRT417YVMNzpICXl9JnsYXRV8kSc1rZQRwM1F4v
	 ACbeaI5FM9rRMg0JjG3/ZUuGiEu1U1ugo2ocL4TE87UrwHMGU5O1GHWw9H15FUQ6oH5C6
	 BnHidiIE0kaMO1x3U4SVe+F9Cq/iH1K+UowYxnwxIgX4guoawUQVwZlySgLM8VNBXJJg+
	 ZHhlzg0ojW5Ke47ClASq9asvMdgG3CkMuKKH6Pkkj9HF+T5a4l7w9GH32Bhm1Jza6lsqB
	 M22PdHcotBFjE9ztoNB2tRkgS3PJtNuWiLsM/l2GUElygx54pdQvCpghfDLqBd6BTkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fzomT9ur;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E026606A31D;
	Wed, 16 Dec 2026 17:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fzomT9ur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E69EA1F00936;
	Wed, 16 Dec 2026 17:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443110;
	bh=dsABWp8VuiITcsr7iIqIOJDEUNWNl0lGHOevS6q6+K0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fzomT9urX5anv2+ppkXJJ+J1cUwkSAc8GVpAKFvswpTv/oMEBBrXv4syPIcb+s7TU
	 TEDc5THVmMn5OshaoXBRF7G3RHFNYfTZAj/DCN46LCwYGActr+MDDtudwoxtp5jhxD
	 EaEzAx1VjLqhXDchfaap0qKWTA6rcjiLzP7zoBmY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.6 274/631] ext4: clear journal restart indication after inserting extent
Date: Wed, 16 Dec 2026 15:47:30 +0100
Message-ID: <20261216145301.386639626@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Yichong Chen <chenyichong@uniontech.com>

commit 3b6aee59883c3056bb0a5e7491f9dc995bbac964 upstream.

ext4_datasem_ensure_credits() returns 1 when it successfully restarts
the transaction. finish_range() leaves that value in retval when the
subsequent ext4_ext_insert_extent() succeeds. Its callers interpret any
nonzero return as a migration failure, so they stop building the extent
tree and take the cleanup path instead of completing the migration.

Before ext4_ext_insert_extent() was changed to return a path, its integer
return value overwrote the restart indication. Restore that behavior with
PTR_ERR_OR_ZERO(), preserving insertion errors and returning zero on
success.

Fixes: f7d1331f16a8 ("ext4: get rid of ppath in ext4_ext_insert_extent()")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260909033542.3087876-1-chenyichong@uniontech.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/migrate.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -53,8 +53,7 @@ static int finish_range(handle_t *handle
 	if (retval < 0)
 		goto err_out;
 	path = ext4_ext_insert_extent(handle, inode, path, &newext, 0);
-	if (IS_ERR(path))
-		retval = PTR_ERR(path);
+	retval = PTR_ERR_OR_ZERO(path);
 err_out:
 	up_write((&EXT4_I(inode)->i_data_sem));
 	ext4_free_ext_path(path);


