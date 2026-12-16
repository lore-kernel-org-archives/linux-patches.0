Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438588;
	b=F+b7B3yQmn84DNWTVBZ9tReXO1317LsYvFQKlRkhu+n6JHza2xNsGwpSfJGhdqElm+Fq
	 xzYNmt+dPZCrwAysIBL5KdXzEaga0s5o8CBAqg8CyeRgU4caH+cpm7OqD61Zt41yB6h6R
	 zZYiudUbQYLHjUQ+aX91ZmzSkJcJxeq0JAmEB7eMHpF0Sm6NB/VsJD8PsAuHG+QsfGhES
	 6IPrrUhppNiUNzrPdwbHxMUJWC9nogbpqkPoSGuRfykMtae3uM67Ua+UD0uFsZzmPJHTW
	 UwM/uq5UeS6GMiUJS4GEjCDzIw8S75LGi4AyE5zHizWp0DpJ8z1aED51jJsKW8/posg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0N9RCgbGM5KXl3ddilOOkiEeIKpgGzDo7F2fJDNLtYQ=;
	b=lCErUGJ6vmG6ZwPwNyUGj7HaTrushp+3J5UwvO5eLAYLg+aD/LWGXe4Kmp80m8pOiL4v
	 q8qznKqDCbSt2ObACkbFnl8JG0tC6jclJueYoEoWaVVm+VvMbke5aag8CvN4Ih4gz4n8E
	 r9B4fdhzq6rdIGpNavgS3D2gwXeeZOQbA7KRBoGS0pki4FrxBhlGTgFRg1BcPkcg/QDqJ
	 JvJKVXXmEL5Nl8mwvnZfA8DZK16W0i4Wliff1JaUrtdA4ejhnw7y7U0VrcoeAie6VzKVk
	 rZtxx32NzfX0cBLujFxO7DDU7XEME84V5BtxTbevbyeSBf+2T3/pwYEZWu7sV+DZx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vZDhpT1Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5437A606A33B;
	Wed, 16 Dec 2026 16:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vZDhpT1Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 981C21F01569;
	Wed, 16 Dec 2026 16:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438588;
	bh=0N9RCgbGM5KXl3ddilOOkiEeIKpgGzDo7F2fJDNLtYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vZDhpT1QQubS+5k5/5geQu5GG9YObs1vV4Sv/zY0accwwP70WmDMPkAdjLWNJXU6l
	 yEG6TInrXTAEoCdZ8BevbF4qmMtCMRFJjR1XzUZn1VeuY355/f3G0ALj8Uj6Fl4FSc
	 KAdDoN0DCWa5LgbcX7BzIOulJz84AQOISwNL67nk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hengyu Liang <hengyul@cs.unc.edu>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 348/986] ext4: do not report inline conversion allocation failures as fs errors
Date: Wed, 16 Dec 2026 15:43:27 +0100
Message-ID: <20261216145337.621445117@linuxfoundation.org>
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

From: Hengyu Liang <hengyul@cs.unc.edu>

commit bbae5e26222e901ca412927ef8b4662e6586171a upstream.

When truncate grows an inline-data file beyond its inline capacity,
ext4_setattr() first calls ext4_convert_inline_data(). If the conversion
fails, it jumps to err_out and passes the error to ext4_std_error().

Allocating the first block can fail with -ENOSPC or -EDQUOT on a healthy
filesystem. Reporting these as filesystem errors records an error in the
superblock and, with errors=remount-ro, aborts the journal and rejects
subsequent writes with -EROFS.

For example, create a filesystem with inline_data,quota and mount it with
usrquota,errors=remount-ro. Create a small inline file owned by a user with
a 1 MiB block quota, then let that user fill the quota in a second file.
Growing the inline file with ftruncate() returns EDQUOT, after which even
root can no longer create a file.

Return conversion errors directly, as other callers of
ext4_convert_inline_data() do. The conversion helper handles its own
cleanup, and lower layers report metadata and journal errors.

Fixes: ed9356a30e59 ("ext4: convert inline data to extents when truncate exceeds inline size")
Cc: stable@vger.kernel.org
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Link: https://patch.msgid.link/20261030025730.3965245-1-hengyul@cs.unc.edu
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inode.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -6001,7 +6001,7 @@ int ext4_setattr(struct mnt_idmap *idmap
 		    attr->ia_size > EXT4_I(inode)->i_inline_size) {
 			error = ext4_convert_inline_data(inode);
 			if (error)
-				goto err_out;
+				return error;
 		}
 
 		if (shrink) {


