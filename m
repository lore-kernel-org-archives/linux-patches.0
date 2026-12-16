Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443066;
	b=SHJVnzylRRizb0aTpqI3aeILWLPZTZBI2F0gP4lZlq8s0Fp3zvAP0WdGkf7KemwxdeHm
	 r17ATSaHuCiEcVv1dEb+bLlJ1MQ9+Kp5nREBIYAW7QMZFzOwGLF56zXWgcfCaSWU8DLKi
	 n1f3mfgmGdh4IX4D4cT49imBj1KYU6wQr0+W7MYeLjGyBQrOwkt513tZHvnWyEW1m4J6D
	 yDtDfViBF262uWwsAfUW1kSgYr5DbnzZa2l0HQ8NVjbLCCECaEql1RAe6c+VGiG1w71XH
	 8GBGHWHgVb4wcepsX6YyrL75KIVWscGc7tjnRKWwxD8iHtf7JlfceqKKJDWZq8O+NHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443066;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W/gOXVENB0aeyPSNOJJJWdGiGxim32+1GaVGA8ypqSo=;
	b=x/lzFoUnC/CTCa1UUT9DKR4hMS/aV/WVmuRZkYTuIt+fayj5Ei/tyeeujcLiBC1TqsIe
	 8nDvJk+N9x/9AT4IQXafA+BIevlv8qciNXk4eaHNfW2I6gNIkGuebghSm01swYfh7zpFQ
	 TADFCMfCamQGH9OCpHkjTc14D0BiWPAwtBjvOkJl4l6O/wyxPRQzsPxVL6AAkRirNYcNf
	 DKFoMJd72CtIQYmOyDqM0tDCcT0u46VYftllB28q2l+b0cOV+dlc2vIkKEMznT1kpR6u/
	 glYrPpSexURqQjl8lN/ZOL8eAGlAvhy0RCdnwWx1Co/fou+GI73hs3E4l1iTmuV57RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L8JWe+Oe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6008606A31D;
	Wed, 16 Dec 2026 17:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L8JWe+Oe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BA7F1F00936;
	Wed, 16 Dec 2026 17:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443065;
	bh=W/gOXVENB0aeyPSNOJJJWdGiGxim32+1GaVGA8ypqSo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L8JWe+OeR6Mm1CglSbR/b+YqM2hGvvV4bUl47KNv59nkFqrf1Bym5TaR95fsxXFXD
	 uDi31eesLbHgVxL+5j6EyuugunB+LSqt9aG1Y/HidVw9GTQW4AoiKOR7umbSCEko24
	 aQ5qqI9uTlunAefdMSf/Ykc+IrvAR1ShmhV/iFsk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.6 260/631] ext4: report unwritten extent conversion failures as writeback errors
Date: Wed, 16 Dec 2026 15:47:16 +0100
Message-ID: <20261216145301.024881677@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


