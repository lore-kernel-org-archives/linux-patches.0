Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441205;
	b=OOT5d7gQmmNkkBv2CUcexJisqhLEnB4S1uZONVwCkSLlqlL9+IwZRT+pKz/A5Nri9Bzz
	 GGf7rrg2EtOikmnU7/mM2cIZr0kQ5HxVzMR6XFU5J0pQTPdXb2Xxxic3dn05hj7U/dIZV
	 3zvFejz3VlqAyPz19oNzmUjg4WBSrVnoUobOmwZptiGb8XGzJ49d9J9gaZs4L5CLYdDCd
	 fAOzfATsRxdnlIj4r+J1JO9X7us1oXI3wb60y3u9XbH06SfC6KBYIgaYVDRQR1Wtcj9TN
	 Va5iUdHMDL4HjNyRhOr9gTB/h3xxXFnkNqw4kkpTJrBnmfM3kdFM+0NGZEtViE/96/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z2c2fYM05uHYFCcUO6xs5RJnJ0sWmmEohkO1Ik4on3o=;
	b=eZnkYBMfeJVpPwIFseN3rFyaObIDHl3JaKcSDqQYET5csO0kDO9oXCNsQncGqDMeQ2sO
	 Yw9udOBWzWSCfth0uPKdIeir33MSwwmsiNu0mfUqJsNkYZVfXyrdYSPjUeWa6YfaTly+s
	 HimsdwqYLbZxzQRrqkMjmXI2g/yHSB8T0zb/a+Iyr+KultBQvMiycOMj8Y8OerfMtzWq1
	 dv4DRMBRNt626lMuS3GZzETPfiQrRgGSIIEyRA9zc+3cEY9L/oCVdbA0sILuU/v3NYKUr
	 L2uzOfmproWJ6gf1oDBEy8qXKZCdpMhaK+9krCEwC4Nn/1NCTVzLUco9DV5NW4fj/sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sNwlWUIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2CF606A334;
	Wed, 16 Dec 2026 17:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sNwlWUIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5706A1F00936;
	Wed, 16 Dec 2026 17:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441204;
	bh=Z2c2fYM05uHYFCcUO6xs5RJnJ0sWmmEohkO1Ik4on3o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sNwlWUIAO53lfmik1zDbOH2oqqKRqZNiEDKJ88GWLfYu4bTtKlH5MmvIUnA2Ipt21
	 aUNXgK2aTw51bwNdmmJLIbzaaT+z0KK8D0HfAPGVZ6WAnUWxi6r5V8ogVlFa6KTJeY
	 qb5M2Q72bUkV8aq44aZsHej4ptW3bNbuIpfViFu4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yichong Chen <chenyichong@uniontech.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 340/747] ext4: clear journal restart indication after inserting extent
Date: Wed, 16 Dec 2026 15:46:50 +0100
Message-ID: <20261216145315.162636221@linuxfoundation.org>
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

commit 3b6aee59883c3056bb0a5e7491f9dc995bbac964 upstream.

ext4_datasem_ensure_credits() returns 1 when it successfully restarts
the transaction. finish_range() leaves that value in retval when the
subsequent ext4_ext_insert_extent() succeeds. Its callers interpret any
nonzero return as a migration failure, so they stop building the extent
tree and take the cleanup path instead of completing the migration.

Before ext4_ext_insert_extent() was changed to return a path, its integer
return value overwrote the restart indication. Restore that behavior with
PTR_ERR_OR_ZERO(), preserving insertion errors and returning zero on
success.

Fixes: f7d1331f16a8 ("ext4: get rid of ppath in ext4_ext_insert_extent()")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260909033542.3087876-1-chenyichong@uniontech.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/migrate.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -53,8 +53,7 @@ static int finish_range(handle_t *handle
 	if (retval < 0)
 		goto err_out;
 	path = ext4_ext_insert_extent(handle, inode, path, &newext, 0);
-	if (IS_ERR(path))
-		retval = PTR_ERR(path);
+	retval = PTR_ERR_OR_ZERO(path);
 err_out:
 	up_write((&EXT4_I(inode)->i_data_sem));
 	ext4_free_ext_path(path);


