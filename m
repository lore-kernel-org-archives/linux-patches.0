Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441326;
	b=LHTUlz1nMNMhAHf4abSxXj5XGxI09dlVfU1vw7Ak1W1fpsZhYl+dJUVQhASpYLnRvAp3
	 accblUJddxMKPT+1XKo5QJZWHaSf30cYNrfUGwJshMpmH046pyWsmjjY912H2WCSwFt8s
	 oyrn76VKxOxDy3YQP1kxEJ8pH0dQ4zrwM4CuuzkISyUcLWQ14tXhHYgN6roJ90Ymz1DCG
	 BYm4E0YfIO9KXBMogVeSQXakmoK0sLdXRdGJUEhONvoJMj5rOrL03+Dsw1xAJnGifSiYo
	 oriFBJIZ+wos3eljSrsNluhg3eIS5hYCix+ci5rXNDUd+MzxPdheOLfblXvg097Hrxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rAqgwTaF/SR4zTvOWs6HMDlNGrwiZeARukad00BQox4=;
	b=1MGRntcENrRy6KXx96u0zz82fe7nPN6z72bw3MGYofJYS9bp+BsDHCLaxXVQMcVaMBHE
	 KecydQbJ8oiHQCFBduXZUKLx/ztT8eIjjz2PZv5gdtIysbwIUiUYcUp6X7W9DIQNs3qf6
	 Ke7d/bQCxF12Pz7f5ypvO9jkjcO5cWXqt50+bNAT7iNuboNmFW9v9/+2r72qh0TPRehny
	 4s5caZnqi/jyBpPZBMWx7NR9oIZB86yduQwzhwE9Y3pO6iAc9gQhLAfJFRrJ0HOWskNnn
	 YqolrUkMmPk8kvlhDXjVJVlPnWKxSHnR7J+wpjOMe2wuIbObZv3c0tghfH1uE5u03+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OJ3SkCyv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7670606A31D;
	Wed, 16 Dec 2026 17:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OJ3SkCyv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 234E91F00936;
	Wed, 16 Dec 2026 17:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441326;
	bh=rAqgwTaF/SR4zTvOWs6HMDlNGrwiZeARukad00BQox4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OJ3SkCyv5T+Dw1117J1kAAIae7Z4yb/WjdWSwU8oENX6Kyb08lH5k8SpGOhNu1uT+
	 7jEwBJsMU+Db4SwacfIFftFwDW21P9dgbeDBGFl7N2iqRoy8fbQz9hyg6xobiZV2+i
	 npMKTlyfWxNW/E8A+ihzDIHWrGBzt/wKi9caWJPM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lty <781735889@qq.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.12 347/747] ext4: propagate errors from fast commit create replay
Date: Wed, 16 Dec 2026 15:46:57 +0100
Message-ID: <20261216145315.357619186@linuxfoundation.org>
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
@@ -1683,12 +1683,12 @@ static int ext4_fc_replay_create(struct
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
@@ -1696,7 +1696,7 @@ static int ext4_fc_replay_create(struct
 	if (ret)
 		goto out;
 	set_nlink(inode, 1);
-	ext4_mark_inode_dirty(NULL, inode);
+	ret = ext4_mark_inode_dirty(NULL, inode);
 out:
 	iput(inode);
 	return ret;


