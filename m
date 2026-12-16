Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444888;
	b=RQkT/UndlDBTsQtTLtGrj/YCpvyLjd/jvPLF/KF1WaoXT8dt5VzfQLyLGjLv1A/S5403
	 Pqr9NwHJnpIuvln02bKWgNrZROJWyCxHvoEgaBp8Vti0zjRHLSx8t/JYd/vH++NXGcpa+
	 wqft6PANaISFbfNKSE7xurc25EtEdqCSxXQmzwJ9B+8jmPpIcPnLUg3NCqEXDYqKBzhNR
	 J2XUxXzeEPcCEBWnZF5HUwo7UfYCGt8tEinAcguiTceHzx7BhLrtxA9OOHZxtdoG3vHJ2
	 S6K08Rc9WxcPjv/McjaCoIEgXQlV+5K7MkGhAc2b0nsseYnTHf1aaDGY1D97q4xrbQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FgDH7WGZhbExpGfjkbu/zH1wJNk8EyqdLqTpIfd7p40=;
	b=2gQ2njp4DeYJdjOxvt6ryYlE+Q6qd20kEbAvaWyGx8fyOZUCwejMEL9oRs5dB4/Xb/0g
	 JBIOevDtbpeSMbuDgeD1iD7ggK5aiSyeWY0dpydOeVhv0MldO5Q3F1ZAW1NLihL75yMCL
	 RlwxWTMSCyS8D8MRoU8s0VrAf6pPVvqLxUOBcn5NcR2SAjvsO938se+/a6NDx9wAQgQqo
	 sz0dBbmsknMG89HySkIqtEGpX0HSX/2TodiHqfx8b4FZSfS2QLW0UCyf0b4gTZJWdhW5e
	 oBJaoLg3D78WQ5tqxtbb3gF2zhh2Bm4cyvbGZuXSWFLE2+dKNglCmygchr9vhw1aTMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SsxIF5iT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DC4606A327;
	Wed, 16 Dec 2026 18:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SsxIF5iT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54CE71F00936;
	Wed, 16 Dec 2026 18:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444887;
	bh=FgDH7WGZhbExpGfjkbu/zH1wJNk8EyqdLqTpIfd7p40=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SsxIF5iT3A9wt5gxiCktIkiqgPZEXUkgi/YesS71VgKqWeBAzBC+xFJFCJBmF/5p/
	 oAp0kjjL0UUuVmMsn+4tgVAHj982m9aNEmZh/UvuwIgI9Pr51Fo3FyE3Si/Xa7pcXc
	 QWPtkRxrurqsm/mdvw8xEkiSfXet+FdfTxzpUCjc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuanli0131@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.1 249/540] ext4: dont read past the UAPI struct in GROUP_ADD
Date: Wed, 16 Dec 2026 15:48:26 +0100
Message-ID: <20261216145253.115880458@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kaixuan Li <kaixuanli0131@gmail.com>

commit 46b2ccfab37b4040fa27da9d0b0cf068e5875db5 upstream.

EXT4_IOC_GROUP_ADD casts the user pointer to struct ext4_new_group_input,
its UAPI type, but sizes the copy by struct ext4_new_group_data, the
internal type:

	struct ext4_new_group_data input;

	if (copy_from_user(&input, (struct ext4_new_group_input __user *)arg,
			sizeof(input)))

The UAPI struct is 40 bytes, the internal one 48.  A caller that follows
the UAPI and allocates 40 bytes gets 8 bytes read past its object, and the
ioctl returns EFAULT when those bytes are unmapped.  The two structs have
differed in size for as long as I can see back -- v6.12.9, v7.2.4 and
current master all have 40 against 48 -- so the copy has been over-reading
the UAPI object throughout.

The first 40 bytes of the two structs have the same layout, with the UAPI
'unused' in the slot of mdata_blocks, so copying that much fills every
field the UAPI defines.  free_clusters_count, the one field past it, is
overwritten by verify_group_input(), and mdata_blocks is read only on the
ext4_resize_fs() path, which builds its own group_data array.  Copy the
UAPI size into a zero-initialised struct.

Reproducible on v6.12.9 and v7.2.4 by placing a 40-byte struct at the end
of a mapped page whose successor is unmapped: the ioctl returns EFAULT.

Signed-off-by: Kaixuan Li <kaixuanli0131@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261019131655.2583227-1-kaixuanli0131@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/ioctl.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -1382,10 +1382,10 @@ mext_out:
 	}
 
 	case EXT4_IOC_GROUP_ADD: {
-		struct ext4_new_group_data input;
+		struct ext4_new_group_input __user *uinput = (void __user *)arg;
+		struct ext4_new_group_data input = {};
 
-		if (copy_from_user(&input, (struct ext4_new_group_input __user *)arg,
-				sizeof(input)))
+		if (copy_from_user(&input, uinput, sizeof(*uinput)))
 			return -EFAULT;
 
 		return ext4_ioctl_group_add(filp, &input);


