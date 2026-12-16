Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444982;
	b=iyDeSiTA+SGWnC1VVFyoL2DrgIQgjNAqDQBt+XHNa2XVe00Wac4OHZeCc9PdTkZG1LmG
	 z/pVUn0f8Nlw2TOtITHyY6cmD/9xu7VnU5sCVR4bgJdGZcCDUfpE5slrhyb5PJGeaOaBI
	 vKMnctJ+VwaIpOO+bnoH6bRAcz8O9TBEII/3UZ7epo2TVUUvDcCDZZG11QecAiuLtrPnt
	 s+Ri55UWQqhNzKAGFMSQ64i9VoOgmobfisD0fxjBPeaFGvU0/vB6IoPLT1EIAJnwrpaXm
	 9zvEZvHaUoo/FH9nbctlBg/lFBeGIze2eXuxa41qlfGpmTxQGEHlbkTQldAlylaGezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ouLs33ZFc2geny4bxq4m2bicvOf6KqKS2MRk9CH8Z/g=;
	b=LJe9slD9VX4jOjoljqYQTqLdXbOIjjerN8Cb2a2nqOiCyVxWvzg4t1kETHKHtcx6XGSd
	 qqqSwBBuGcPLO17q81P1JipbbEcjrzOZfvemWQKtTUTmsfQAk64hOVu2CDLvuN4kdsVRy
	 qsGUt0I6VC9iLR2TU7Fzg7RR5dZNQSV+rdLFl1ViIz1vZs1LduwVZgRhg2PtuAFUx923K
	 +pPsADXsRZi5FcWEXN6mcvc+oGl1deIMt8GqMjxnV98JFq/5sXMR+h/DkD53yNuH7UcWV
	 pNM9XcxT+RxT3zfxEjRKJw9HmgOzt9zal0r1gw4Ro0XL9uhJVfqVBuE0G6qtn4eiMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rG5beWPo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881AF606A339;
	Wed, 16 Dec 2026 18:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rG5beWPo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97BA41F00936;
	Wed, 16 Dec 2026 18:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444982;
	bh=ouLs33ZFc2geny4bxq4m2bicvOf6KqKS2MRk9CH8Z/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rG5beWPoVGCBCRmgqY4KCAycV1Weha0uGKF7gxS3EDgInH6YgbYKZhJNea65ysaB9
	 VZdfm416SgJ/eDcg3XaVgl0I2W8YV9F7d4dgCU15VLzz+0zFnKVCxWFsLuS73ONIrd
	 oxtBCqsyLGARvugbhbThzCZ0a+Ge8hYjyZFQrels=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.1 252/540] ext4: dont clobber the migration error in ext4_ext_migrate()
Date: Wed, 16 Dec 2026 15:48:29 +0100
Message-ID: <20261216145253.190890962@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Yichong Chen <chenyichong@uniontech.com>

commit 82e2a5743b6ada7c77e072ca67c9ec55e9e18923 upstream.

ext4_ext_migrate() records the failure of the migration in retval, but
ext4_journal_ensure_credits() overwrites it: it returns 0 when the handle
has enough credits or the transaction could be extended, and 1 when the
transaction had to be restarted.  A failed migration is therefore
reported as success, and a restart leaks the internal value 1 to
userspace through EXT4_IOC_MIGRATE and FS_IOC_SETFLAGS.

Fixes: a413036791d0 ("ext4: Provide function to handle transaction restarts")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260910052927.3161092-1-chenyichong@uniontech.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/migrate.c |    9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -418,7 +418,7 @@ static int free_ext_block(handle_t *hand
 int ext4_ext_migrate(struct inode *inode)
 {
 	handle_t *handle;
-	int retval = 0, i;
+	int retval = 0, err, i;
 	__le32 *i_data;
 	struct ext4_inode_info *ei;
 	struct inode *tmp_inode = NULL;
@@ -571,9 +571,12 @@ err_out:
 	}
 
 	/* We mark the tmp_inode dirty via ext4_ext_tree_init. */
-	retval = ext4_journal_ensure_credits(handle, 1, 0);
-	if (retval < 0)
+	err = ext4_journal_ensure_credits(handle, 1, 0);
+	if (err < 0) {
+		if (!retval)
+			retval = err;
 		goto out_stop;
+	}
 	/*
 	 * Mark the tmp_inode as of size zero
 	 */


