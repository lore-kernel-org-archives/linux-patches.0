Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911706;
	b=hxFfPT1TzmawDZj5PZjPninQ2EzFgc5WBqBHlAigTVjMz+G1IJ1az/9L2olCNsmOvMXp
	 699wihvBqhg8ZOQnSdMJiif9ziqXdhKVrd9rzHpyWU0/UDhUwLrzHtkUxBA3QY4QfjkZS
	 DvLkB5x1Eo+S0j2n265QemdYwvsjtGPw6aBuGow4VNldS3elUewT+Rb7wjDef3Wv505iT
	 jKsaFU55GLYeOq/hPYrtzYznnyvXb3wyoewbstXOvMFD0ADmH/7q065jG74d8gQ5z2OR/
	 OipRQ+/nqJXHH/sapYFA88De/zGjCtmnAP6BNm7Xqso0xdL2huBIkuxxT5g2FFauLUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911706;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7NSWueZoVSOoiRSB3QfCklS0fWrMdJf4Z7fN+nOWYVk=;
	b=0Br8G3kfFvZfFtFF1g4QIFUCKQXsfb3i6OqDPDsUN2TmSMa7v1y2aqMfzgsS8CyEHPL3
	 kmrgjz8oSJin+gQe43AgNCjRoejr2FJ8G/4GlL5qeH0vwxCdkUgjoa+wRbp+2UJ1dBlqF
	 bWe5XbrOz5FevNQaC9GE749sSG1p37DzYTR63XaKj9LelRt3fFzB9izefXNFbFFs3J30i
	 lk+o/8T/Ykp8tKNsw6h0+4Oq0M4p5vDPkl4oZCgkY36LZXlS+krFz+bHHFdC54Mr15CzC
	 1Wna/VomLZhB1SGlgT0oPULi6PwrdX2UIBMX9CljUuqFPGcqbM0tzaKHjPwmXRaPdIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jfzyPCfJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1A0606A339;
	Thu, 10 Dec 2026 14:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jfzyPCfJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28C171F00A12;
	Thu, 10 Dec 2026 14:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911705;
	bh=7NSWueZoVSOoiRSB3QfCklS0fWrMdJf4Z7fN+nOWYVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jfzyPCfJORNnDOraTRZ77J0MizSHedrFt91Or4qwBg/vxBEmSsD19SmSv++h+uclu
	 05q4NdTCn9DhYvNr/wIt15cc/4JfuNXHFvaQI0KrxdqhrIzDYer2QtHLuIdZhpVG47
	 DjMIsGdW+H2cKJTp8CMDtihmtmOH3S1sSZHjCC44=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Boris Burkov <boris@bur.io>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 053/588] btrfs: fix barrier usage in btrfs_record_root_in_trans()
Date: Thu, 10 Dec 2026 14:32:05 +0100
Message-ID: <20261210134033.394418382@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 32835d0271be9..2c7ee2451f45a 100644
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



