Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443113;
	b=GQ2pWwPKYMQBRbmdU83vBGtriqswV6zKeZhSlZjNXycrGap8fLLIUutd1+W2X5SG2BsQ
	 wDioHvojHWYoRINxAlKtnJh2wRZFfm7xNitoFkwlL6evwcUF4BDE/HGqt8a4HboZc0ZB9
	 6Ledl98HKzfluL/6BjijgE8m54wFeibY8x2EtbaZhpcAZriIgkm4n8OjZk09T+UuHOuZv
	 vU/1B3mvjcFihMaQf716M7z4WLQSSQ/ZoqAwn5DYqr0PVlbyUwXX98AyIA1DV2QfyIPdZ
	 rD8Nb4LQqdN8SJfwmW2cZyI5y9rIyMAf6mTJI3PMXTLF6rgaLvfU22G7Gw9H4jI8t+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VP4V66RugwIIHbGWP0HDEjeWXUTP0EepEBCbiXKyVdA=;
	b=Z0iOi7jr9uHNX9reAOJkInFeIxvmGaNKH4ycm1bxQfTm0ye+cTP0mcHg7orA+3zbqFSJ
	 5MaapgZKjdWpYptd/wYw5/1o7YfybNMymhZFqYiAubmB5+16ngvdZL1ysI/s8e2F26jNT
	 6XE/GUkKCA5fIQhhtUrWf1ZxcOqFAf0PjJjhoTuuuSSuxavPjHhR1AwxQROshnOwH1U4o
	 PCJeFk9x58Sc0jTBbcLamMoztyyHSMpbYhL+HOThQkpkjBZcQdNxRV/+iNcTstlmgG2ud
	 p6as3YR8tS/qzjdFS3BhfP35UGy/yXdqJSeRLEvKcinEyq4GwZq8VXRUbrBKJrg4zuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XltM4bSx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D76A606A31D;
	Wed, 16 Dec 2026 17:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XltM4bSx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE1AB1F01562;
	Wed, 16 Dec 2026 17:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443113;
	bh=VP4V66RugwIIHbGWP0HDEjeWXUTP0EepEBCbiXKyVdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XltM4bSx+vlovW0j3OiwQ9E0wbvXX8aNKZjhjMfiXECxHelDBjIqg2TmtqgqXiSWy
	 SWnXaz0N+TNQVwHh/kmmQ+LE2qbxE72hP9ZIQhP3wqvETqfnXPBVQFAsJ9iG9CgHR9
	 ODIRAULCODg7isueB72Lybz/ZJIM1qRdKp6uxNIg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.6 275/631] ext4: dont clobber the migration error in ext4_ext_migrate()
Date: Wed, 16 Dec 2026 15:47:31 +0100
Message-ID: <20261216145301.412437177@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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


