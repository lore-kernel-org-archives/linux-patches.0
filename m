Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917077;
	b=MYhY7CWJVcxqTbe1/Eld6su8nwKlxGMVhAtVOlNs4eTsXPpVgIw2285zSvcFLE3TDNBz
	 14pWc+iSyZFmsLqYmsOkUtG/JtGmwywNnhxKq7W4SnMG0sv5NdvxvOBG/bl9dUnzeiMKS
	 Kb40FOIzF/aGHFz5UUwRp3k5kekF2Far0mCX/BhxAZ31pDVOpvdZXsRoYKaTUcjnIIjSC
	 XprrdoHwcMIL4FJ4TWDhXAWFl/J6+NIhhJkTnQBIttVEhqOERA065YSdeagmGc4LqxoG7
	 RjNoMYga+txPRKVdzjyv8RiFrOqujba4O3/XwJnGmPcQpB5Tm61pIWJFcHacGMPQzSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F+RT3aYnjSeUgRMJHfsB7ndDJGN5DPGn49b61ZdRm4w=;
	b=br4+y75EqL9zNqUWfRMgTM1PWwZjA/glPH85lYWnxRdrwMmdEaq44M8DF90SrE3kgmj8
	 DLxDAWfuUORaHWyR+S6PqAvwfGhxndCBjTEfMqLxBMNXK3yOjS6dbjtIx9qa/YVlE5eI1
	 G2WEen0TyRrabulbz+LuraZAiu4N8QS89t5r4X6LCtIA0Jl3+x+VwTLJ3YzRs85qAYE3q
	 kfXv5YjlVPJzbMtpGFKiTaakWxBiEb4JJX3UsFYuSy85ojzl9nZjJy9s0aNnDQuaPA23J
	 smY/IgdMgihty0FWCSKui2gykDpsacB4JDJdJtJqj7atx/exKD11VcskGhQNz0O/1ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KjzicGCI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89953606A31A;
	Thu, 10 Dec 2026 15:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KjzicGCI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDFFF1F0092B;
	Thu, 10 Dec 2026 15:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917077;
	bh=F+RT3aYnjSeUgRMJHfsB7ndDJGN5DPGn49b61ZdRm4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KjzicGCIBR+H6IOzBnqQiFiX3TnNugsBT47rEcPoQrtZaziX/zZZDCZyz1J1zxq8x
	 iC2yMx3YrQYi9Cqi8+5HzkqOiMD9AogP6SRBVUk96R+34o3zdarYJA9uOvf2UoEApv
	 RupK92NWROORF5dnRERwcaO2TJtbeTQijmH2hldU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Boris Burkov <boris@bur.io>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 064/443] btrfs: fix barrier usage in btrfs_record_root_in_trans()
Date: Thu, 10 Dec 2026 14:34:27 +0100
Message-ID: <20261210134021.614372268@linuxfoundation.org>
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
[ sashal: used READ_ONCE(root->last_trans) in place of the missing btrfs_get_root_last_trans() helper, since this tree has no such helper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/transaction.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
index 245dc18e89470..d0c3202260ace 100644
--- a/fs/btrfs/transaction.c
+++ b/fs/btrfs/transaction.c
@@ -497,10 +497,11 @@ int btrfs_record_root_in_trans(struct btrfs_trans_handle *trans,
 	 * see record_root_in_trans for comments about IN_TRANS_SETUP usage
 	 * and barriers
 	 */
-	smp_rmb();
-	if (root->last_trans == trans->transid &&
-	    !test_bit(BTRFS_ROOT_IN_TRANS_SETUP, &root->state))
-		return 0;
+	if (READ_ONCE(root->last_trans) == trans->transid) {
+		smp_rmb();
+		if (!test_bit(BTRFS_ROOT_IN_TRANS_SETUP, &root->state))
+			return 0;
+	}
 
 	mutex_lock(&fs_info->reloc_mutex);
 	ret = record_root_in_trans(trans, root, 0);
-- 
2.53.0



