Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381998;
	b=IRnIh4Nk1CBeCYJvM2afNW9Gjcy+eEnFM/VI2vyxijYa05zxRk1HWL7NZHUyEPCAhjvV
	 foGmigamCybedi7JVAtPuQR+3FCFKB5oGRMNkfCi3f4BOjBvQJiF7YKwUHjMf9BXOM4de
	 6aokDoBGAgwBCkzuT/sHOcJBi5F5yRHTg6HWJXt/xHiBwlpYCfekJufrVyrrf5s55WPcR
	 O6TsaLXyKLimhV6wOWtxrNMtRty5atemOJ/IFS3t2SdCQxTGQ+b2wu4ZROgLdKqZ+AiGV
	 wSPNu2AL3u1iZu09dciw65DKWSOjlEw6gwWJFqch9zQ8XNnVKETmoT/CPzwUt45er9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381998;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=86dUaoEhcblRjoDuvV6ZLrtarWDUxRGXtzoC5cUhfBY=;
	b=5SHVIEloptdPveBW5RuMJYNPSaxRZ/rZuodo54FXORVMDra3GLcCqGmW6mGvjYL5IEcl
	 Va7YX2og8CzgwC/JeyQCsPlzDB3xQabw8CsUnwoxA13Jgm6tVkSnIz76cdpP26qlZsBAo
	 +FWmVo+VaGri0DtS21YG1OU+7jEsiqmn0STM5FOJsvqXe1Wyuu6fmJKRU2qS9zeN/LTuU
	 UGxkClpk4RxhKQ1dtxcbtIKDOJ98SNjZNNQSTNO3hV1a9AcgyEZGttv0vmuXZVAOnEaWZ
	 DdF8jMUqskMvQ2VIqZhe4/kleltUQE8X44OwdHs1tpC+KPSrROwVu7ljZ+k112XjkMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="xdmZu5/9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11229606A322;
	Fri,  4 Dec 2026 10:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xdmZu5/9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78BB31F0093A;
	Fri,  4 Dec 2026 10:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381997;
	bh=86dUaoEhcblRjoDuvV6ZLrtarWDUxRGXtzoC5cUhfBY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xdmZu5/9AvADCXhZs2FOjZoViukOkF18YMUyDMP2vvrE5ZNTHHLaGGUDBYevIwDZR
	 1h+yDsnzVgapemEn+FxMEyj9Cns09QEuXYN9Gdpv7ZzMsulKQRhH8z5PPXi8e0gwDz
	 7WHfVvWsGw3z6d1cT8lmtoUEYRgWx8z3cTiDfEgI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 263/703] btrfs: fix delayed inode count leak after failure to delete inode ref
Date: Fri,  4 Dec 2026 19:02:42 +0900
Message-ID: <20261204100634.784320176@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 3100f46985fd14148e79a0e79912180934ef7231 ]

When updating a delayed inode, if we have an inode ref to delete (the flag
BTRFS_DELAYED_NODE_DEL_IREF is set) and we fail the deletion of the inode
ref item (if it's in another leaf), we abort the transaction and then
never release the delayed count for the inode ref deletion (by calling
btrfs_release_delayed_iref()), resulting in a permanent leak of the
delayed inode.

Fix this by jumping to the 'out' label instead and removing the now no
longer necessary 'err_out' label.

Fixes: 67de11769bd5 ("Btrfs: introduce the delayed inode ref deletion for the single link inode")
Link: https://sashiko.dev/#/bug/linux-3520c6eb-7928-477d-b369-9caff2b98d10
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/delayed-inode.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/btrfs/delayed-inode.c b/fs/btrfs/delayed-inode.c
index 382ad94badefa..c339e95fc09e3 100644
--- a/fs/btrfs/delayed-inode.c
+++ b/fs/btrfs/delayed-inode.c
@@ -1067,7 +1067,7 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 		ret = btrfs_search_slot(trans, root, &key, path, -1, 1);
 		if (unlikely(ret < 0)) {
 			btrfs_abort_transaction(trans, ret);
-			goto err_out;
+			goto out;
 		}
 		ASSERT(ret > 0);
 		ASSERT(path->slots[0] > 0);
@@ -1095,7 +1095,6 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 out:
 	btrfs_release_delayed_iref(node);
 	btrfs_release_path(path);
-err_out:
 	btrfs_delayed_inode_release_metadata(fs_info, node, (ret < 0));
 	btrfs_release_delayed_inode(node);
 	return ret;
-- 
2.53.0



