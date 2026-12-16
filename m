Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434642;
	b=sbc+2MukR7HEoaekTjUxF85t/3vIhuizjc42mZI2ukI3Z279GiiyfmftR0hvQnkJDSQo
	 +jPvUo6orwyy8HqV9iq3zG7DhCruw30qF/o/snr1DJTuBji78Utw5vwMgej1enYn4vKGD
	 GrgDM1B0HP3rHEgtxfb8XegZR60w48cJbvkRt0TuQRnXh5CxM+6vu7O2GvmODfjl9E7kK
	 JFgsHrPzybwVeaJj6oyY8gNFj6Eg3UIt/LlwCoNY+Yzyn0rI9/Mza/nX827oF/l16XPxe
	 2H0Huzn8WCols07wvQxRpVgT8WZ8Ah8NnDJAsbI5popnvCmpvnLfVxlq/lgwY881KHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sSKrsvoi6Ro2XWIEGn0MSZD4GgMfpyP8V2PCZQL4W+M=;
	b=wdM4DzgyvPD3JFJbxMytIV97PXFV53W7eSCSyxdCQGqovbrUy0XqdE2SVV51ImWFuE4j
	 BnrdPiKU3ekCP1Jel3qP8hag2Q0C0O5cPhhnU5r0R2jpf+398BuA/0rL0+tll1XPd9N5t
	 XFjfWLllVNgd1bi2Oqvbu5PlKODKtFzsP44MSk142BPk2h9z1GMxwhdbAIuxzoM8uyXCw
	 SJob0Iee3F2OCRc4ra5LDJ0Gkk4tI1EzQERV7PCoEtcS7kW9g+ZczLiSjiHd8cF3qz8L5
	 XLkBk233GkgS7hL6XQyeKl17WQwkml0E5STfBR0FM4YCF8pMnbaMpI8sCxS/ftxMplQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OGf3ccid;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E5F606A33F;
	Wed, 16 Dec 2026 15:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OGf3ccid
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0E891F00936;
	Wed, 16 Dec 2026 15:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434642;
	bh=sSKrsvoi6Ro2XWIEGn0MSZD4GgMfpyP8V2PCZQL4W+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OGf3ccid6BY4DE5uT2aV02EaulMBz7zj+9qq6FC7QbPm7I2FxZbL2sPF9NZSpAQRE
	 r0se/RPD3hrmNOKVATTGWl169YQcPfEKmJ5IyF+EQX2f0UOkbpBWoSMbtacamcpwY3
	 oxZ3Kn37WIo3Jx+C8CILyyVM6UimQDSlWJmVvYws=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0418/1124] ext4: return an error when a journal block is not mapped
Date: Wed, 16 Dec 2026 15:42:39 +0100
Message-ID: <20261216145352.865248017@linuxfoundation.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

commit 2cfcd9fa8734c1c526de8a17bda00db0a454e276 upstream.

If the internal journal inode contains a hole, ext4_map_blocks() returns
0. ext4_journal_bmap() logs "journal bmap failed" and aborts the
journal, but also returns 0 and leaves *block unchanged.

jbd2_journal_bmap() takes that as success and uses the unchanged logical
journal block number as a physical filesystem block number. Journal I/O
can then overwrite filesystem blocks outside the journal despite the
abort.

Return -EFSCORRUPTED for a hole, matching the error passed to
jbd2_journal_abort(). Keep propagating negative mapping errors.

Fixes: 62913ae96de7 ("ext4, jbd2: add an optimized bmap for the journal inode")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261016103726.98553-1-kmehltretter@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/super.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5990,7 +5990,9 @@ static int ext4_journal_bmap(journal_t *
 		ext4_msg(journal->j_inode->i_sb, KERN_CRIT,
 			 "journal bmap failed: block %llu ret %d\n",
 			 *block, ret);
-		jbd2_journal_abort(journal, ret ? ret : -EFSCORRUPTED);
+		if (!ret)
+			ret = -EFSCORRUPTED;
+		jbd2_journal_abort(journal, ret);
 		return ret;
 	}
 	*block = map.m_pblk;


