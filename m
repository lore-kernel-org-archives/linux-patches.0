Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915578;
	b=XxMstTL3Jh4dWka8FwqFJZpKa5LkCMANmYKXWWd7bJuaosodUbZurbVQnCX7fMVyOCxf
	 nU9vKCFqmclcxjBX2269sR9uu3qTZH57GaKBUuMJlHCeAPCFxcOcp7rhRrkQ9VxU3fDj4
	 PQ1Jecrg395NPRQYcytxsFIRFzcRzGEL+Wc2pEBWtnP5vHPTiexFPQL6YRAnues5nvlZi
	 Gfoa8NPrTfjMKNQ4KUJpoA++TMI9SsDAxBbWKDW1XOjJi/gpSTzjafWDNitjsAvrMbFCc
	 VaUJjUa2EF3oQWPeC651NkcYZPgLo9Yn8ZgvEc6kEGLmwpW0/XO2cVkx4kuqE47EfPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915578;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FosD0nFf3yZFTTY+XdikxfeVs6QTWJWF3BlLfZFH6Uo=;
	b=H+pUlJCTbGyIjGLTvD0wvWMDtiir4PXQCcc2uw/DobZ6SvMjgZW4cBOBh9er9PQFSjuh
	 70gnxlMRr+upsGvS+bZtVH5+uSHHj1y6Lh0+oNmf2UfclrBXQ4AWmRu+brsSy+s2sz6Qk
	 9qTJ/kQTQ8KRE7Jn1WoP7gBfMa6BigqpNCnBhcMj+/U1JDRn2jorcFOU+fXLZvLQyUZ0h
	 J9qw4VObbtyegIV+3Jzti+V/I44VxBtvhthkX8vrs/m9RUmb1PxOrimfxMWJlMOEVqpKH
	 y0ZYnTkq6iqCrC6P1jYWsAlfK01n0hP6kAzOmc5YAIsC1ldISrq8w/zC3vADs4BoSkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BTaY0O8c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDE5606A31D;
	Thu, 10 Dec 2026 15:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BTaY0O8c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCF381F0092B;
	Thu, 10 Dec 2026 15:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915578;
	bh=FosD0nFf3yZFTTY+XdikxfeVs6QTWJWF3BlLfZFH6Uo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BTaY0O8cQxykARCCcnXPY7FHU83Zc4K7c3BktQ98TM6KQkML4BMY3kPkNF0/1Wfpb
	 jmsUKPW8NIPc3tMdNILMxINtbTaMJZPX2BBdej9J//zRevUWArjtz+whOMIaFI3m4E
	 Jdtas7oc1Gw4GlaOf/vTwwubUL+NSymqdV0OOhSE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Boris Burkov <boris@bur.io>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 083/502] btrfs: fix barrier usage in btrfs_record_root_in_trans()
Date: Thu, 10 Dec 2026 14:33:51 +0100
Message-ID: <20261210134025.389216240@linuxfoundation.org>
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
[ sashal: Replaced btrfs_get_root_last_trans(root) with a direct root->last_trans read, since this tree lacks that helper, and adjusted the context line's force argument from false to 0. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/transaction.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
index 769dfed15f00e..fef93a5188496 100644
--- a/fs/btrfs/transaction.c
+++ b/fs/btrfs/transaction.c
@@ -511,10 +511,11 @@ int btrfs_record_root_in_trans(struct btrfs_trans_handle *trans,
 	 * see record_root_in_trans for comments about IN_TRANS_SETUP usage
 	 * and barriers
 	 */
-	smp_rmb();
-	if (root->last_trans == trans->transid &&
-	    !test_bit(BTRFS_ROOT_IN_TRANS_SETUP, &root->state))
-		return 0;
+	if (root->last_trans == trans->transid) {
+		smp_rmb();
+		if (!test_bit(BTRFS_ROOT_IN_TRANS_SETUP, &root->state))
+			return 0;
+	}
 
 	mutex_lock(&fs_info->reloc_mutex);
 	ret = record_root_in_trans(trans, root, 0);
-- 
2.53.0



