Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434640;
	b=YC42ygrgdOERQDtN0xHIUSLTrXjQAnlRmNjD6VhpIOOZF/qJMml+kEL6gfo0OauSAip0
	 kfFdxJBmwuOwrGJ6DFyOByt7QxW29uFX5UoK2+/qXXEDO1U6H9pvoo1t2kN+iG9J05FWY
	 /SnP//ms7kEqeUvzQkoAI24fV+9t0Xpb+JHUc4btoIW6cMhoISxXZgsSw9sc/sJZSn55o
	 pqh0Uy3FP3W9S9NV+vIR+mDRKxA4VyhP+CRaMK3EV2mC71ADz5hSI2HNhDSaMWApdZTYx
	 4/+ETOTQ6bwamQbd8+gDZ1hMwvdq2x6V0+zDAv04DngNSI9n4a/hOlV0YO2qi3TNp6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nEtBu4ufNIqHz7H5OyivzNQOk4mdskRJZ6za8eJlYLI=;
	b=ndCaqcfhdslbdmjPmUlbc/4xJBiSpuFY4Vtqc+VcJO8Jl3qvdSUyIlJvFScu4DuQpKxg
	 nkz7gDiBKPC2x3dypdnTIpaGpdTEw2TeaQYjXKpFL0KYy9SSFFwxCYlL/3ZHLdEq75kSy
	 C779TFMtjCQ6ebzygohbKvkgYJtEfLAJSZIAClE75APLFeAhi5dJkW5GzOZNVbxog4KXC
	 YP7OkafYlz/eK79dizG7NOUK1zFkdDGWcQ5kw7N1R5ecnc3AreX8Q36cPMVwrj8v227s1
	 PJEndqUp/vOroP4UtnrEx6M020zCL2Vk2/izeYfgfIpafe6Cj//w+l833BB3PySsusw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WKDhWV0J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60693606A331;
	Wed, 16 Dec 2026 15:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WKDhWV0J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1BD11F01565;
	Wed, 16 Dec 2026 15:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434639;
	bh=nEtBu4ufNIqHz7H5OyivzNQOk4mdskRJZ6za8eJlYLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WKDhWV0JeciA8lONKsqj6J3JRAgJoBABEZy7J3J0yoxv5W9FxeAF/w00oPW0M8U8Z
	 AJc7Cqd1Ax85UpWTNEbIHSQ7xL9rea71hJZ58LNn4oxzXOxmiDuxJABmr7UtPJ35jh
	 DbtHlRkWZEQ0xE6Vbvth36l7XxkDA2W1vlWEhld0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lty <781735889@qq.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0417/1124] ext4: propagate errors from fast commit create replay
Date: Wed, 16 Dec 2026 15:42:38 +0100
Message-ID: <20261216145352.835661917@linuxfoundation.org>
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

From: lty <781735889@qq.com>

commit 489b444770b16cfdde86e10c05766da976a57928 upstream.

During fast-commit replay, ext4_fc_replay_create() can fail while
looking up the parent directory, initializing a new directory, or
dirtying the replayed inode.  The parent lookup error jumps to the
cleanup path while ret is still zero.  Errors from ext4_init_new_dir()
are explicitly converted to zero, and the return value from
ext4_mark_inode_dirty() is ignored.

Consequently, replay can report success and mount the filesystem even
though the directory creation was not completely replayed.  A failed
parent lookup, for example, leaves an unconnected directory inode.

Propagate these errors so journal recovery aborts rather than completing
with inconsistent metadata.

Tested with QEMU fast-commit directory replay and injected failures in
the parent lookup, directory initialization, and inode dirtying paths.
Before the change, recovery completed and e2fsck reported an unconnected
directory inode or inconsistent inode metadata.  With the change, JBD2
reports recovery failure and the mount fails in all three cases.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: lty <781735889@qq.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/tencent_46A95D4281B70962D6EC1D523A85C448DC09@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/fast_commit.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2062,12 +2062,12 @@ static int ext4_fc_replay_create(struct
 		dir = ext4_iget(sb, darg.parent_ino, EXT4_IGET_NORMAL);
 		if (IS_ERR(dir)) {
 			ext4_debug("Dir %d not found.", darg.ino);
+			ret = PTR_ERR(dir);
 			goto out;
 		}
 		ret = ext4_init_new_dir(NULL, dir, inode);
 		iput(dir);
 		if (ret) {
-			ret = 0;
 			goto out;
 		}
 	}
@@ -2075,7 +2075,7 @@ static int ext4_fc_replay_create(struct
 	if (ret)
 		goto out;
 	set_nlink(inode, 1);
-	ext4_mark_inode_dirty(NULL, inode);
+	ret = ext4_mark_inode_dirty(NULL, inode);
 out:
 	iput(inode);
 	return ret;


