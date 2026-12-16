Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441163;
	b=K9ZpaDuev8m0YjlCIoGlHolGzMgMLeXCfPb97Njjc9oSEydrHKwhT1egQbsNkQjFfX+V
	 NE3qdOV0qYd4JOVPHiEtIn8eW2NuD0iivyU67bKDC6omWmo1gV9G5uwClTmCgvwx2pZka
	 XEQBdiSgmQcsm2AJw/gOe/1mOScGHd9KEj3mFS2SVmA18sz4eWVjBylIMSsIdySuGQIvj
	 iBzLoA/hcKWLJ/Ar/WBUvhhgUoKPyn7mvrPQWJb+h9Phw0x0Jj8D6e3ggNWzwuMuqVw/3
	 37rMo2/oqQjuNBIaHdAobPc0CS//GrwbGZZC0mzwc1Z2kZD6RBktwQfW2TllxzFTq6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ur0gGDhC1ehVmyjfGK2tB4891ZmJZLJmx1noboyZITI=;
	b=4VQCNJXGwT6Si6cibw0ofGpd7NvUWrinw4sqjz53+czbYRytvc+NEyWnjzBySat1miba
	 8/zAgSpMo+q8ZG+8uS2T5YaYN81/To3ok9NdX+9I2+ae9mCIYi/KG9Ln0rUflipoQYpuI
	 iBRZb3TeHtQ50PImKCL+/3Xi39dPvz7L6xVsIZTn87AHDA30aOdDaBPi8KLq1Bz7o28UU
	 Tlq8JBjEDbqlUour1XGDV5HuLQCFeQ65Vm8yC2wjGYl1W151UMn38Gx8lV/jB5rGpO1Jb
	 BP5D7/VNuvdIjmCjYl7t5A5/6VOXe7TTxgusxPpIfdOslv2Y4oKmiwjMF664ClsxhGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="2Rg/S+sg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC97D60A5BC1;
	Wed, 16 Dec 2026 17:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Rg/S+sg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A96931F01570;
	Wed, 16 Dec 2026 17:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441163;
	bh=ur0gGDhC1ehVmyjfGK2tB4891ZmJZLJmx1noboyZITI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2Rg/S+sgR2czil8X0+zb1dxv6qQCu1WjJENxM0NVBn2nXlu+dFIxHm+7rBNevCqp8
	 3YT9tfEIRI0Gt1nbf6zXxayx920b1FzJ8SDlRUX8opchJopTFCv5mtp2/wzVKqa6Ga
	 LoEpUgI3fyPUvHMYc5cChjw+EPcBaG5KuyG+3I1Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.12 326/747] ext4: report unwritten extent conversion failures as writeback errors
Date: Wed, 16 Dec 2026 15:46:36 +0100
Message-ID: <20261216145314.760839998@linuxfoundation.org>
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

From: guolingxing <guolingxing@tju.edu.cn>

commit 7b42853f32d97febf8e71e6a07b805b61f7a108c upstream.

When a data writeback bio completes successfully but the subsequent
unwritten extent conversion fails, ext4_end_io_end() does not record
the error in the inode's mapping writeback error state.

Bio failures are already recorded by ext4_end_bio(), but conversion
failures are not. When the conversion is processed asynchronously,
its return value is not propagated to userspace, so fsync() may
return success despite the failed conversion.

Record conversion errors with mapping_set_error() before
ext4_release_io_end() ends folio writeback and wakes waiters. This
allows fsync() to observe the failure.

Cc: stable@vger.kernel.org
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Reviewed-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Link: https://patch.msgid.link/20261101102145.647496-1-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/page-io.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -192,6 +192,8 @@ static int ext4_end_io_end(ext4_io_end_t
 			jbd2_journal_free_reserved(handle);
 	} else {
 		ret = ext4_convert_unwritten_io_end_vec(handle, io_end);
+		if (ret < 0)
+			mapping_set_error(inode->i_mapping, ret);
 	}
 	if (ret < 0 && !ext4_forced_shutdown(inode->i_sb)) {
 		ext4_msg(inode->i_sb, KERN_EMERG,


