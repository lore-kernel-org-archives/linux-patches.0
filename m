Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438508;
	b=op+cXCgYaqOHSNALDNRhTKChPqeevdHMd24B2WKL9eJcEE8sDNTSNT7HpBBk/fvpUPTz
	 rkW2mIHg8r/Zd4SFGT6oB0gaItLjb2iZwRNAU/JTlFpC/ixEBGK4Hzj8VqxSEjp+PE7fj
	 dAzDU6VsE6NwU38xTdjmLYrFjmhkg3zX3gdzlKePs/abZYhgAnV+h4BMdcrZUqjE+oi4w
	 aPHsmxBO7xPvrWod+gjR82TsSdxnQpgdSS8xvFQcxmwqdfWDmBgjbuAXN/X+ZhbSqRXdE
	 EtnaLXL83rhzmFjZ5mhO08AXbLCUC167rvxo2AePrMvc2yDOo69otUPpHkcAEkvUpNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h1KjpSe1wWj1OWNFLHIMgaLzoFOT2qmMxwAd4tTgzBA=;
	b=aaMT/NZn5Nh+IXpSB77fLd982nWtr7j1pTTiJL3yJRmw4+MJqyEd9RcPagZgmsaK3eMD
	 lWGnTc24UnGGV8S23JIktLHn1oiSv93N4Abx0PdvOq+xWMnEHLOZYEtSiDLEk9z0dBVwj
	 r33NQfrUR+l3TGiSogNRsk3nvd7DOfGoS/OVMlzDKVVks1vWtxWwDxOayZpVovSy/I4dN
	 3X82bVht6QObLMLgvFlsl9F4yBb68vAxLEi37QdU1N9eX732cwFoNshFYsW3Y3BopB3in
	 0LxD2n/giTj8kR3wwynlPQa6t2F8mqD0wjkCHMcxObWbc0qwkoRnSRyp24JFTonJikA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cz2eO+cr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A39D606A336;
	Wed, 16 Dec 2026 16:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cz2eO+cr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3EE11F01567;
	Wed, 16 Dec 2026 16:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438508;
	bh=h1KjpSe1wWj1OWNFLHIMgaLzoFOT2qmMxwAd4tTgzBA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cz2eO+creMNvQp5fP8+EcGosC/1MvIP0I2kMejJxC7xSC6WvOMkVSooitPEUkixRt
	 XLS0P1eWqumkbKn6IMgE7CnTM6acEcf8+nmF0p7fPnmpBQeky3nxm8a4KvkNluDhGT
	 /XhrBAnPpN8CgNZnVJOkUV8ApbnX2iE69WVv7lOI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>,
	Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 368/986] ext4: Fix maximum orphan file size check
Date: Wed, 16 Dec 2026 15:43:47 +0100
Message-ID: <20261216145338.054528468@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Jan Kara <jack@suse.cz>

commit daa099ec5ce3fa863886588fbc8a9af1e351e368 upstream.

Mikulas reported that e2fsprogs 1.47.4 with 1k fs blocksize by default
creates orphan file of the size the kernel rejects. This is because that
version of e2fsprogs creates 2MB file by default regardless of the block
size and with 1k blocks that's more than the limit of 512 fs blocks.
Fix the check to make kernel accept any file upto those 2MB regardless
of the number of blocks.

Fixes: 7c11c56eb32e ("ext4: align max orphan file size with e2fsprogs limit")
CC: stable@vger.kernel.org
Reported-by: Mikulas Patocka <mpatocka@redhat.com>
Link: https://lore.kernel.org/all/e65cdbfe-3ff9-4638-fbd3-4d8f8880966f@redhat.com
Signed-off-by: Jan Kara <jack@suse.cz>
Tested-by: Mikulas Patocka <mpatocka@redhat.com>
Reviewed-by: Mikulas Patocka <mpatocka@redhat.com>
Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261002115040.2783654-2-jack@suse.cz
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/orphan.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/fs/ext4/orphan.c
+++ b/fs/ext4/orphan.c
@@ -577,6 +577,7 @@ int ext4_init_orphan_info(struct super_b
 	int inodes_per_ob = ext4_inodes_per_orphan_block(sb);
 	struct ext4_orphan_block_tail *ot;
 	ino_t orphan_ino = le32_to_cpu(EXT4_SB(sb)->s_es->s_orphan_file_inum);
+	loff_t max_size;
 
 	if (!ext4_has_feature_orphan_file(sb))
 		return 0;
@@ -590,8 +591,13 @@ int ext4_init_orphan_info(struct super_b
 	 * This is just an artificial limit to prevent corrupted fs from
 	 * consuming absurd amounts of memory when pinning blocks of orphan
 	 * file in memory.
+	 *
+	 * e2fsprogs 1.47.4 produces 2MB orphan files by default regardless
+	 * of the number of blocks so that's where the second limit comes from.
 	 */
-	if (inode->i_size > (EXT4_MAX_ORPHAN_FILE_BLOCKS << inode->i_blkbits)) {
+	max_size = max(EXT4_MAX_ORPHAN_FILE_BLOCKS << inode->i_blkbits,
+		       2 << 20);
+	if (inode->i_size > max_size) {
 		ext4_msg(sb, KERN_ERR, "orphan file too big: %llu",
 			 (unsigned long long)inode->i_size);
 		ret = -EFSCORRUPTED;


