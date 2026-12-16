Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438480;
	b=SD0DNXo9H8kyX+gUmq6YxlbFxr+QBt/RoMxgzkjltLtTrEU7Opiad6Ukmg9JfVh2Yp5M
	 ME1ihtHEPaJB86h+3viUUfxoSrK+9UEeX5ZrZpZXSpHM/v0q9R9ViDCiUFeOAC+3k3a0m
	 c3iHXAohZ6LyD1dlWOqf39sQDxLXjQRV1t6FOzwR9P7cqeSd+TBASoicYM1yFyRHkb+uh
	 17KLeddk68iQb0xxQU/yBY2foUmyDgJXNcA+lzLmDy6BI+JLMgItwgt/7MQny2dj4kjge
	 6PGu+CXtkxyW6SPDLo/EXR2YFv2BDgHliuYMuUsjtQRArKY7a2V+mj55QUHBMUr4lwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438480;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n4LCUDv4lmaMtTVO8fiY8T0xBCGz8VtKO5x60zgpHb0=;
	b=4i6n41KrZMRSr3UXxHuZOSpMUl7XtpToT8SE6/zPSw7oFgM9yoTTqh1Ba1L5dqDUjIDF
	 b+VeQVeciIW+zrd19JcaSAlVccS5CJUcwubR46w+bizASGJAJmIHpGDNXX666AdJuvD4Z
	 RQJ3PH8LN2vrrUxxzid8CYETEJLfEGJd0kGWPI4+iwyKix/es9dLfsPmG3glgDow0wtXO
	 iZlZERYrYEVAJb9fkVMwSJVfFf6Nwg82wE0/8Ap67nM9p2bhPH2n0OfDqbXc6gO32dMnt
	 xouYJeOHPJz0y4f1Sn5MJiC5OXxH23N1DVFNYc2eC3talk3BCxNgRFuaD513dOyqKOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qYRirdfu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CA5606A31D;
	Wed, 16 Dec 2026 16:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qYRirdfu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 389121F01562;
	Wed, 16 Dec 2026 16:28:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438480;
	bh=n4LCUDv4lmaMtTVO8fiY8T0xBCGz8VtKO5x60zgpHb0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qYRirdfueAxDyh7Ajo/aukQUplXrIr8AQaShstHyFRrY11FwbqDu8+zgJ+NkMYDt5
	 mVfC0U4ib6prcaL6I0I87TcqWMS9j6eAFluKrE/oTAizOQLJjrePTC225ja6VwDPXN
	 lPAXP3DwsgaIe+dhJ7fN4+EsLPe1RtWb2tXVL+0o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuanli0131@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 359/986] ext4: dont read past the UAPI struct in GROUP_ADD
Date: Wed, 16 Dec 2026 15:43:38 +0100
Message-ID: <20261216145337.857076713@linuxfoundation.org>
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
@@ -1675,10 +1675,10 @@ group_extend_out:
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


