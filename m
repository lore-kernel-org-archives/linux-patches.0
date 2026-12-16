Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441207;
	b=Ad7eCZpoFozuxMkIzCAxwaItxRuIt7pvezeGD7vQobXarp+SgriCyd/D8Z65UjvbM8Pq
	 68T8j8Uixc71JLaqbeJYuNmECa3LKgIgYIoUgtdPe3wz7o5wKSea8xPLbYxPKupmv9J2h
	 dh3Rmy2110qBpTfO76EbpEpMEDTF0f67z4jqCxm2d4GZR1stLCQG5ZX8Y9MbMni+H9Xsd
	 6M1xMX2FlsSkYxsMr25ps5JxT931KLhsHti1n8iWupxE1TOf1851sY4xkj9It3Jp6bro8
	 zKRxAwx7w21DNdumehQm9O/hCeM2PC1tQUfUwm5PzMpq2PoPQZfv3yWzDjGD3fwL28g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441207;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=15/2oaqGqvRZ8VMNXaWg1LIj5Ydcnklux+21FTS3+Dk=;
	b=MVx39rQ1gEDz/DE4myU1Vc3sODNB0SpM8Ra0Ff+9tNMM54ZHpsGXk9aSfIw7xM4Bo+PB
	 0LBpeLoxXYni7us3y4lkYP8SyUyA1OscENsGCCLbnYf32kWIM0PUGzf1JliqLDsQtinab
	 oUrAKY6CpPmKjamdXunKWizWcjHU1rojOcWWxptlnCN1I4qDERGVHk/84EV0yngADcCdI
	 zKoTDXYx/zODtpBSxxMl627jsrsSWOs4HP7fiLSittX1pgJAoJOKhTuvr78zNgnmB5rcN
	 2VLbWT4SursqnIN0fG7kOSVj6XUFHmLAWu6Q+a3GHf4Ny30Xc+3x4J93Gx/HcV8Vtqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ouv+Lbw/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0217606A322;
	Wed, 16 Dec 2026 17:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ouv+Lbw/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20F841F00936;
	Wed, 16 Dec 2026 17:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441207;
	bh=15/2oaqGqvRZ8VMNXaWg1LIj5Ydcnklux+21FTS3+Dk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ouv+Lbw/wam6gPSWNADZLMfX8l/26vtb+KRpKK7tcUN8eBpaxKVOjoiasaeXMwzdU
	 MIxjX7C5wDcsFZJqWr7/zDAy0Uf2v7QXEG1tRDvabiMeDwsuUYH/3ppHFHZHaUPBiz
	 Sq9PL1wq67DNSFbSh+mEyGwJiy1KOVKG7aGh/3KA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 341/747] ext4: dont clobber the migration error in ext4_ext_migrate()
Date: Wed, 16 Dec 2026 15:46:51 +0100
Message-ID: <20261216145315.188709339@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


