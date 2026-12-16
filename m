Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438475;
	b=NjXcXL1DQpTU9CMsFXLcNO2rJH8Tb/vzrLKDqJKJkw4T5Wa3N7YSTpn1l/bLB4LWTPun
	 +zCt/iOFEzP06QQHJZHMa5D3LS8bxgZ5ZZRovdFeiYwQkwDH7VmowesDFqfTsSZFS4rcM
	 q6/S2QOR7jfYj4Q+Fh5uAPcs4o7FVXsVaQOi0mxu4bi3NSQi9K/9qnjZ4WNihUmPODAXU
	 mDOp2pwTlA1ymOTebQdPmDxO6hS4wA2KvDlZtSCI/mguygZWzw/YRclPbas2Pm9d1VVAM
	 GeZwRvrP/55f6fZot+rhrV/z8LAf97hJF/RrutU+QAoVkmj9f6rnNYx68YIgXCEtM9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZYx4CoKoNcb2Hj69ti7z1juf8G9MvkAxJlmzeoY//Fk=;
	b=N5kJtBnti4IZcrn+g4F6U14EX5u8Q/+ydcL4E0bVgQCVhkoTAAf8KI5k7An9iWWi8gGg
	 OQODtxaLr/xdOUyfjS5uIH9YoXXEBXKwEtz+edHsB9KowyG+0/uY5jwmAofatQ90ciYn1
	 OWgjhfCzSdqu4y+tFUt2ooInnq7mIXDnt6anO371HjGWFMkOuRPC4cnaG4FRlXjN7azCc
	 CRmGz/2VEwM+nx9XRSxVVjJ5R2xQihXrSX3fAg8wEjbUc8+Y0UspKlIhkFmzs4K366jiJ
	 MxWsDIyiodycagavg375+EVdTJ+rebWXtJP6ZEf0k6TYWr8cgu3HtzIJ4gnBm+3s+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0U6obzBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE14606A31D;
	Wed, 16 Dec 2026 16:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0U6obzBs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9438F1F01562;
	Wed, 16 Dec 2026 16:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438475;
	bh=ZYx4CoKoNcb2Hj69ti7z1juf8G9MvkAxJlmzeoY//Fk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0U6obzBsAUcZxbgKVmMf+C1jNvoOGV1Q35Z0Ax0PAqLJr0hUq71BsaUKIESzMRhKu
	 D6MwarbrRnkOpfIrCIgDM1vlVtT+obyMvSsSra/65zuwvQ8yg9dmtT+s5hrU4sQkll
	 ylM6MjwxBJKRp6BPJdq9ZgZYolt5SKMHLI4nXRrY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 349/986] ext4: preserve force-fsck requests across unmount
Date: Wed, 16 Dec 2026 15:43:28 +0100
Message-ID: <20261216145337.643814995@linuxfoundation.org>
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

From: Hungyu Lin <dennylin0707@gmail.com>

commit cdecc68d94a7f35284e36ea80bc7a09bd7cb42b8 upstream.

EXT4_TUNE_FL_FORCE_FSCK sets EXT4_ERROR_FS in the on-disk superblock
but leaves s_mount_state unchanged. On a normal read-write unmount,
ext4_put_super() restores s_state from s_mount_state, clearing the
requested flag.

As a result, a successful EXT4_IOC_SET_TUNE_SB_PARAM call can be lost
before e2fsck runs: after unmount it treats the filesystem as clean
and skips the requested check.

Set EXT4_ERROR_FS in s_mount_state as well, matching the state handling
in ext4_clear_journal_err(), so later superblock updates retain the
request.

Fixes: 04a91570ac67 ("ext4: implemet new ioctls to set and get superblock parameters")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Link: https://patch.msgid.link/20261027035857.72265-1-dennylin0707@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/ioctl.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -1382,8 +1382,10 @@ static void ext4_sb_setparams(struct ext
 		    EXT4_FEATURE_INCOMPAT_CSUM_SEED)
 			es->s_checksum_seed = cpu_to_le32(sbi->s_csum_seed);
 	}
-	if (params->set_flags & EXT4_TUNE_FL_FORCE_FSCK)
+	if (params->set_flags & EXT4_TUNE_FL_FORCE_FSCK) {
+		sbi->s_mount_state |= EXT4_ERROR_FS;
 		es->s_state |= cpu_to_le16(EXT4_ERROR_FS);
+	}
 }
 
 static int ext4_ioctl_set_tune_sb(struct file *filp,


