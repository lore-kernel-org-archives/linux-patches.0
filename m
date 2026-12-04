Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386070;
	b=4BC89tLG3YJ2HjReHRor/wceF6VWzLKarJH2ULfYaSu5Zb4SykEZgVwSPj7Fi1Bw6Jlc
	 EmeTbLSzq3v3bi0fitYv6utlgkiqBaqqxNX5VZNSCODVBrAJ3XPMOVz5h/ef47mPZoOGV
	 hdz1+fCTLZ0si0dZlIIRzV3XKAtiQ5F0G74fUWswyXsfHn/kQQIYPeIwKJfSfdJDRG901
	 3CnuV/Bqpn6AvNo0l9CXj94ohoMPgvipmlUWUoIi4Xmwsqx5iHFVta5Ql0jlTv3tGidxL
	 4xRtkJVbH2S1B7Gmt9SFAcmUFTEDq/BU+LcH9vz77QnwAuyPGGZLBVScY5jF7DIyxpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386070;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fwnTOylJQMlqtp4+QpjsE8SMjmZ4kqpnZLYUZYosr+A=;
	b=TSDR2C1M/LDuaJczWbcGICz2b6cifG9a9dfmsGS2M87Ts12e3S7LJrakqYGa9cGq3xUy
	 UyrrWaB1vhnp/koA1Byeqh/f6FfuTlLF1FSh8GCjx6vwumMBiO5iKB+XW1m6IYY28/GgE
	 wGh3JNdaePTf0C1ShU6KxPoQcNNfHKdFHfnmElxogpmMVML1WEqtK9e8lzyD/uYwR/JK5
	 RFWvvvVG78Pn01WksCgxCxgYXNQGz64sZr0K1Jee6b03OiKhoslhjyvxo3N/dqWiYh89F
	 89oQMKuIMHT9O4iBP0f+Drw4qpqeWtUDVtu9+4nnMuvxORx32dABoIdAMh0f2HFxydA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xi9CTuaq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7BA606A680;
	Fri,  4 Dec 2026 12:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xi9CTuaq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 148641F000C2;
	Fri,  4 Dec 2026 12:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386070;
	bh=fwnTOylJQMlqtp4+QpjsE8SMjmZ4kqpnZLYUZYosr+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xi9CTuaqwCQfzEavK++A8Flg7yYtejARfpSlhnCWCxEyx5IfL5oG1TQBAt25TrOBL
	 0YNi/fz9r+2h4SzeOSYZ1JFj6s+aXaM7OlWkHiLTr+AA2YVl5IO0Idc7QWgZ+vOWsX
	 V7FvOT3rHHR+Oq7geHCLPUqjlZgdSYySaYyvxZvs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Goldstein <amir73il@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0815/1167] ovl: fix leak of lowerdata redirect on ovl_get_inode() failure
Date: Fri,  4 Dec 2026 19:04:02 +0900
Message-ID: <20261204100723.354968483@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Amir Goldstein <amir73il@gmail.com>

[ Upstream commit f1b7e5534854043077bb72afc8d87ad1e0b283e0 ]

ovl_lookup_layers() moves d->redirect into oip.lowerdata_redirect and
clears d->redirect before calling ovl_get_inode().  When ovl_get_inode()
fails, it does not free oip.lowerdata_redirect, and ovl_lookup() frees
the already cleared d->redirect, so the lowerdata redirect string is
leaked.

Clear d->redirect only after ovl_get_inode() has succeeded, like
d->upperredirect, so that ovl_lookup() frees it on failure.

Fixes: 2b21da920866 ("ovl: prepare to store lowerdata redirect for lazy lowerdata lookup")
Closes: https://sashiko.dev/#/bug/linux-dabbd363-9c71-4915-af72-e2b5e75fa58e
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
[ sashal: adapted the fix to inline ovl_lookup() code using local variables (d.redirect, ctr, stack) because the ovl_lookup_layers() helper and ovl_lookup_ctx struct don't exist here ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/overlayfs/namei.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
index 71e9816fdde6b..7a4bd6ea8522d 100644
--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -1310,14 +1310,17 @@ struct dentry *ovl_lookup(struct inode *dir, struct dentry *dentry,
 		};
 
 		/* Store lowerdata redirect for lazy lookup */
-		if (ctr > 1 && !d.is_dir && !stack[ctr - 1].dentry) {
+		if (ctr > 1 && !d.is_dir && !stack[ctr - 1].dentry)
 			oip.lowerdata_redirect = d.redirect;
-			d.redirect = NULL;
-		}
+
 		inode = ovl_get_inode(dentry->d_sb, &oip);
 		err = PTR_ERR(inode);
 		if (IS_ERR(inode))
 			goto out_free_oe;
+
+		if (oip.lowerdata_redirect)
+			d.redirect = NULL;
+
 		if (upperdentry && !uppermetacopy)
 			ovl_set_flag(OVL_UPPERDATA, inode);
 
-- 
2.53.0



