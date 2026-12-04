Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389084;
	b=C9pcneEjBeBtzFPTmxmDFBeXRzRI1o9/szcLQR6Mvsf7Hu991MYpMRUyZZBBVRQ/x9sC
	 ZSqbv+zXP8nssJ+TyGROHIPz/aAWrwxipnj24xfmCiUzjGN9timhQtb2eaD7nbMUl5AOx
	 Xc1OTQADV8WbNQOjR1ljPICDiU6w9dFghJplAJKBrGyYzXgz+ch2hPaChrSoLq/6inZOn
	 T3eh4K7nRgKxwHsSYcYe+XlVCSzR/uye5qzAStEiErfVWU3q5VDafWDnPJ+9CBPORg0+i
	 TJBgaRaXCSQ9hG4yLcJfOa/VJ1/e30aJ8P7KfS/zc3d8598tFtkcFOMgVcGfR/uAB8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4o9/s2ocfIiTL7MLdNWeH4JQ3qoFw2s59DGDK9KlIA0=;
	b=nrJNtt7O+icwclt6Nx7rwEIuk8WeLveiHbCDBt2JVlYnSIHq5b8R39muu5NXG9gApgqY
	 cpMrRenCC9qr6cvmL3XZQGAPK+rZwMwwM8oBaIQHoV5CKNVCpcuUGFbHKSbovJXBhkIeQ
	 aQ6oSxsEzKR/AGEZdZzBWUPkWKQkBYl9nxtQJeNDfCcV9+C0bZCamtcY/VloxBWiRSerC
	 4IHT8HLCf1JXuaRhuRjlIY6asRSKbu3Qm9MFURzgmC+5mjjZreYXlzUvMOR+Cl453cYgw
	 IeEk46byIe4o3+kba/ddBoaWM3slrcsOunf89u2efNi/ClKCC/FrkDAG1zPilFyEFpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vTEou+e1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A118B606A338;
	Fri,  4 Dec 2026 12:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vTEou+e1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64C91F00A08;
	Fri,  4 Dec 2026 12:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389084;
	bh=4o9/s2ocfIiTL7MLdNWeH4JQ3qoFw2s59DGDK9KlIA0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vTEou+e12gH8lYma79zWEpg4GOq3FCzFx676a9uhpFA8dCIukoFt8yBmXkk0rtm7z
	 gN08bXJuIiPYoYTIpiBX9zZ1jzsp/Q0HBcvNNgKNVhlXHRk8PqpQxyeJ9aZDuXbSxH
	 VeobGa+Pa/K3Z77UDchPAovpKGJmvI4e8FaDODZE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	void0red <void0red@gmail.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0861/1059] btrfs: handle btrfs_del_item errors in __btrfs_update_delayed_inode
Date: Fri,  4 Dec 2026 19:06:32 +0900
Message-ID: <20261204100706.326670864@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: void0red <void0red@gmail.com>

[ Upstream commit c06016a02a6e316d861f7dddd4b70419a47ded2f ]

Even if the slot is already read out, we may still need to re-balance
the tree, thus it can cause error in that btrfs_del_item() call and we
need to handle it properly.

Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: void0red <void0red@gmail.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Stable-dep-of: 3100f46985fd ("btrfs: fix delayed inode count leak after failure to delete inode ref")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/delayed-inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/delayed-inode.c b/fs/btrfs/delayed-inode.c
index 214168868ac08..05a138e96e77a 100644
--- a/fs/btrfs/delayed-inode.c
+++ b/fs/btrfs/delayed-inode.c
@@ -1046,7 +1046,7 @@ static int __btrfs_update_delayed_inode(struct btrfs_trans_handle *trans,
 	 * so there is only one iref. The case that several irefs are
 	 * in the same item doesn't exist.
 	 */
-	btrfs_del_item(trans, root, path);
+	ret = btrfs_del_item(trans, root, path);
 out:
 	btrfs_release_delayed_iref(node);
 	btrfs_release_path(path);
-- 
2.53.0



