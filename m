Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438494;
	b=HQW8AxvyJK9fv4MVkM++J0v1ypYwlUAKOZxDj3OgRbTMgPN8gvaAAWL6a1BFh5TLowvj
	 Ym2ZegRjsxDtzqeLOaHKsrREaabaOZP1q5qLFH6xfCHwAUuRoZdYxnptD0cC+j6tOf54n
	 Yo/JEci2mH4C3y7t1/Rq0VjqcJs99IBO0f52fn8vrELRPFgeNCI8Oypfck1+ZKIefDHOM
	 lCv4zpcwHq0Zn9MSIsO7ZifGVRBoTZ2MARwyetk9yJ2zv63sr/rlkUwLyejqdZRbRDuJd
	 TAD1ZEqWLD+XMLa6Jx84Tlkfga7UdIblL59s8Xpge7AB0uFBvuyrRF7tVHkp6H+yTZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+HbUKNfU29UYjSBKAas3zX4j3l+KcZn7TXX5klCqjFo=;
	b=FeBplZGAn1i3tr4kxQXB3UHDfT1K47hqfhVjsllnSOlW4ULpWvEPlMCwNOR8PwS6hYSP
	 O9DAOehridnZbOLy1QgXFuhf4PzmDnkPIDDKUxaqKrnpqeaQE4+zH42N9CeEjaZu5vAk+
	 yp5br/8JRp7Ex5N0Z/UvTXMs5boK1NsahQ563ai5lLG6h41uATanf2+iQxb0IDpQzV7cI
	 IkyGUpmyd+Al87O7e0r7ekGpWVgfORFEYr87eqN8t/g6/HfkbuDFBW3MujfFX2SxNfCar
	 Kqjsiv56dGodFp8k+qmEY3MVB3MAzbzjgn3CNuKa2i1Hc5j8s6WfseGGmwcw/KThioQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zfWWFMgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83214606A320;
	Wed, 16 Dec 2026 16:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zfWWFMgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D57DB1F00936;
	Wed, 16 Dec 2026 16:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438494;
	bh=+HbUKNfU29UYjSBKAas3zX4j3l+KcZn7TXX5klCqjFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zfWWFMgm2wIDRx+9fQmfqh/4iGZKqbDcOyG+8cDhQuvPc2cPqqc8LuW6XFHvAKtaj
	 5ICcUtemGv1UDJhJ5RyMbOsDQn3wtezgAdZ8/jMxXtstUrfm81mW2OCwFqlBU4/U3H
	 l6JrnXpVSMC3mgNTcjSJ4mw3Y3hvCVUWkPhs6WC8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 364/986] ext4: dont clobber the migration error in ext4_ext_migrate()
Date: Wed, 16 Dec 2026 15:43:43 +0100
Message-ID: <20261216145337.964726426@linuxfoundation.org>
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


