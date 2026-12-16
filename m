Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434752;
	b=iKr8spmwYV+Bz6YXHeUu1wTOlsMBAp2pMx2oJDQXqM261U1sabE7ER7+gse9TKSPcq8o
	 bm3t5nqRs0e3NKjsfXxzO15rI6otvOCC8eep9KmHi1o8Mhkeb0qX1Veg06BpN0TFXST5e
	 LqNQFco1Kx5y7MtktwfgT63AjCMnXPsxwt16Q8dc1ymU/vNtxUKG2Rvvt1jSFz69a0E4g
	 syixams11bGa/HNc8gmn0i8VCj74Q++0Rf91aAW9Gm1ItyfIAF4zVUUO/eKT6S6fdDyE9
	 dTOSKh7xYDHUwoMjXAwjak9J8DEOmJ/S+bYawjDi4cGwQgGOxLfOraFPy0LU6qLpFqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434752;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VsBw9cv5aRtP+pzoDjZXhT+4BomGb/qHZyJCBomeYGI=;
	b=hdGcW28wYLo++W0FyguZIBeDpsjKrgFrvjqkCSYB212KphoqiKw5W6p5XI0bFHxxAnLL
	 C5psS03v6+lkesBgoAsLXMrszji3vtdRk4LIngk25WcgSCr9Sqn0KsEYcP3e5SOrV4RaT
	 UsDD01622WIAF3mDgBKR4JaE9bqnVXPeMJq8wdxdNtuDhmlDegDoFcTqE1hnBL/4KIWJr
	 8UtYtQDikxkB+iYQobMNwMo0MqEeGIEt0JMv0p8g4jWsXhhsMKAGVJiHvrtmKfzDml6Ef
	 Ft/MPKFz5OCeTzmJmbIvqyopQCqB/kNrPiPM00+gmtMUAeW7/OTEW2+njchqz+pXQow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FOxD6GEq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4060B606A31D;
	Wed, 16 Dec 2026 15:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FOxD6GEq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FF8E1F00936;
	Wed, 16 Dec 2026 15:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434752;
	bh=VsBw9cv5aRtP+pzoDjZXhT+4BomGb/qHZyJCBomeYGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FOxD6GEqNF6Dg9Tc0y19HtMtqhALe252cWq/uAFEnhux6is1xuFctrWk2zEuRW6we
	 u9hcGPbooSxVeIdhBQaaZIhMAT9WGnjZFAqy3GPMLuPSIHLCCAi6xZCmUFZjDisKUc
	 gwMNsmM0NX5P+LqFJvuNgNIn9nsKzimwMOUrJGF4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0407/1124] ext4: dont clobber the migration error in ext4_ext_migrate()
Date: Wed, 16 Dec 2026 15:42:28 +0100
Message-ID: <20261216145352.583020885@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -577,9 +577,12 @@ err_out:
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


