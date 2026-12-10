Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913943;
	b=AS6cP1z7y5zRMid0+ofnvBJIZL5U7yFeix+3RUjGlHNFPamtP4yAEF+B8eFCux4hHjrF
	 Hmoa+f11qx/UhnGf/b5W1F7lmlxpfjNrPjmcUAORXhWixQiFTF2oo2WjAjReGkBbU1MON
	 SZUmk1klW/n7Ut+7rqccuHMxGjyFA4druPWk8XLlHweHC9x8Rc5sEm6KhmanAu3Gs1QEU
	 7DGXnrt/bn8LsdMGd4pDTwf6EqZpS1TCdgDpEevDMtdDOBNlklSoFVEyx/60ifCPLUTQl
	 4ztVPg+bMOi2Pd4fqgNZlBik64UD+PX9q2B165Suji20t18kCHNeFYIKjuYrbQwR8dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gnF/RU4GS2k2kanR0hw/K82XhQy4mAvwBEiitQ85Sus=;
	b=LlGMkWCn7R2usnom5MMR1JS8gaP86lTM/llvSeczD7Oe70EuBmED99/MaLcvr6dZz5Q6
	 wiTjSg8d9OQ/VeUkXEqJsrNhnziDOwPw+EBEHKqNmRJIqlkE02tcaU+c7k1HcPENY3IY/
	 pGmOWSG0L2Rw/mVfoJ/BexNAXYlS+LhRAROfaWL80nEj8l4NOlS5myWA8YSo/S+y0yEiN
	 HcbEkItAJ1+cc0HwEE7dHwGWttCdVjrcadSYBPJ90XBaRiEcbguVQvZTvFMSrubELO4vj
	 IpxHHtNVh+52EHc1TM5Ixnct0fTmhGWB6ksUn+QGeDKdbiopDNfA6W2iKmlwjdWv4Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oy00WIUP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACE1606A336;
	Thu, 10 Dec 2026 14:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oy00WIUP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F3281F0092B;
	Thu, 10 Dec 2026 14:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913943;
	bh=gnF/RU4GS2k2kanR0hw/K82XhQy4mAvwBEiitQ85Sus=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oy00WIUPiF1Ho7Q7PbS+TEcbxbDD3yHKvySsGbGvGpu8cdWnnMtQb6mr+APDyywjn
	 d3LUE1TSJnPzfOeaOoRa5xajx4DsW7AWV1TVoq+ap0eFPpseTe8u2DAWxa3kg25Hv3
	 qoOyDfd880LhOGqmAcXMiMGSckU/zt859WdvPzOA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Boris Burkov <boris@bur.io>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 090/592] btrfs: fix barrier usage in btrfs_record_root_in_trans()
Date: Thu, 10 Dec 2026 14:32:41 +0100
Message-ID: <20261210134034.686411052@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 1b934cad5c0e025e85f76aafec6edf55795b5252 ]

The barrier usage in btrfs_record_root_in_trans() is wrong, as the writer
side, in record_root_in_trans(), sets BTRFS_ROOT_IN_TRANS_SETUP, does a
write barrier and then sets the root's last transaction. This means the
reader side must check the root's last transaction, issue a read barrier
and then check for BTRFS_ROOT_IN_TRANS_SETUP. However, currently we issue
a read barrier and then check the root's last transaction and the bit
BTRFS_ROOT_IN_TRANS_SETUP, which can be problematic because the CPU is
free to reorder the checks and the following can happen:

1) Before reading the root's last_trans, it checks that
   BTRFS_ROOT_IN_TRANS_SETUP is not set.

2) A writer sets BTRFS_ROOT_IN_TRANS_SETUP, does smp_wmb() and updates
   the root's last_trans.

3) The reader then sees the root's last_trans matches the current
   transaction and falsely concludes the root setup is completes and
   returns without waiting for the writer task to complete the setup
   (calling btrfs_init_reloc_root()).

So fix the reading ordered as previously described: check the root's
last_trans, issue read barrier and then check BTRFS_ROOT_IN_TRANS_SETUP
(the reverse of what the writer side does).

Assisted-by: LLM
Reviewed-by: Boris Burkov <boris@bur.io>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/transaction.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
index 4cf852f531847..ea0382b1a8b31 100644
--- a/fs/btrfs/transaction.c
+++ b/fs/btrfs/transaction.c
@@ -508,10 +508,11 @@ int btrfs_record_root_in_trans(struct btrfs_trans_handle *trans,
 	 * see record_root_in_trans for comments about IN_TRANS_SETUP usage
 	 * and barriers
 	 */
-	smp_rmb();
-	if (btrfs_get_root_last_trans(root) == trans->transid &&
-	    !test_bit(BTRFS_ROOT_IN_TRANS_SETUP, &root->state))
-		return 0;
+	if (btrfs_get_root_last_trans(root) == trans->transid) {
+		smp_rmb();
+		if (!test_bit(BTRFS_ROOT_IN_TRANS_SETUP, &root->state))
+			return 0;
+	}
 
 	mutex_lock(&fs_info->reloc_mutex);
 	ret = record_root_in_trans(trans, root, 0);
-- 
2.53.0



