Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441196;
	b=t0OTBEEQGu3VuKmpoeqk5G+p5YWjVrJ81jrZJmsiuoFkdsmTdh+mubAqAKMVtA6SL39e
	 uxzqieZfgEHJxTjfrJdqYGUezQBjijsmo5/fIqC/n12GZ7fMRNDnwVLtBOdbewj8lKEzG
	 TeY33A7JKM/u7DjGAEfFuutjEhi/NgHvW9ccAUEaoszppewmGEmmlUoq2u5a1oaBc/s/h
	 akkQ0TaC0r+9GYX0C4P+vOcfuVTLchwFQq3P0TyVNG+6AKJ+ZZy67uoCHIwTy3GCh4lvf
	 fFL2N7tAevgP0eEQdcYbadKOgXIGapHcu9RssnQOkcREwEKgDsA9cqbNW0PajEXUozA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441196;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=88p3pqjbCr/343OKpHe3SR4pHt7RNgoAU+FIytGZPio=;
	b=avzT9jZA1ny3zORRhLb8xw+co8fXrknnbnrKrGA9K+Bomo5rvgb3yxmKwqz92/8jv1qj
	 UlPxlOlHHPC9fiX+ASLdGL4RbtQ6oxOlfC0oqDUPFwMJU0fOOt2Ag/DM1c9FN6FGLNGdX
	 aMgTbvMuKzZ7NOFqujfD7qq+j2CTPYjVKabaB8nzlVFfpsHlXBXzXUhQlbJ3H1rvEkzdk
	 0aLQrXI599SjOWw22za7ab20tOcJAT6OeOaaZUYxy8dLqPhZLe2lVuHzF3kr0cL5w66IF
	 +k+9RV2cc01wQczdN/yCzKSsGpqahdd0cLAUB4sRdSUEm8dfb4vzPlGKHfRlNScG3MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YQLCTX6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8D4606A322;
	Wed, 16 Dec 2026 17:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YQLCTX6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C0F31F00936;
	Wed, 16 Dec 2026 17:13:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441196;
	bh=88p3pqjbCr/343OKpHe3SR4pHt7RNgoAU+FIytGZPio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YQLCTX6LRYXiHBGKEZo89xqpjbhWipdSKqXQmCgSiuC8sphpEhJ9tXTCbHDrkVT9b
	 N3UsN/sLLYQ2a3QfHwK3C+e5oH7BMQB/nm6oju8cOsZ6ZdGnbmoMF4KqlKeLjg06hv
	 5WYKlNCD5vjct61+JvIyWhfsAa3GuWnLDpFC3dG0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuanli0131@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 337/747] ext4: dont read past the UAPI struct in GROUP_ADD
Date: Wed, 16 Dec 2026 15:46:47 +0100
Message-ID: <20261216145315.085233601@linuxfoundation.org>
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
@@ -1394,10 +1394,10 @@ mext_out:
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


