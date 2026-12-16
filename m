Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433937;
	b=TnGC7/Fedf6PBtpbGF1Rk65KCWKIM/t/kVjAc0STMBV+/b9VG5QlPXMqcBDXBJTNxAdF
	 rB3Cqv+SYt6H4JHO0bdq6pvyQ4yGIyy606GsfP+RN8Pt1m8gbU+hs2n+c212FMD5HyJ6p
	 8p+ARc4BLcpV0UUVnfUbvp82C7PH+OrPXDCk5m0QzVaoZhqtxePvdciY+saMddBeCWcVz
	 27yP6qpPq0Sf4gMXxo8iISG7GCRiYBt7/Ytlih2QbHWy44K9Db72N+U/BgeU4nKr8G0qw
	 JOB/Y1PVCwVXjuR0nKWiCsNn3KA5ImsCladK5o15fAySACAgm7q1HOcXq7HHRd1xdZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1BzNTtbZugKdHhAaLJNinDl9F9h03TidsHZMBgtGBNM=;
	b=AB1w6dYP+ho/3BIuSPCt+DxcnWWx0sHAzbPX1Kg4WAfw+RXy1w5cnuVSy3rGpuGGKC+L
	 nWaN5kj0OAcjrxqluRstXEX7iUbRhmRM7dJYSVIeLcszUuw7zSa3woJ2YadkDFgaGMD6u
	 uXa3/8qkSq3rklRLoyRRqreUs3v+1QJr1CpfLh7TaYRKD1552unEM+7VGjiKg5ZzmWfsS
	 Z5Wscxfz74OIbmXEIOtigQaskPsj64Gj1If5RY9Y6Ifjdw2Rm8CIfsEubGMZMBDanmWv0
	 9+KHjVlBdjgxp2M7QJ4ZBZADCVB4y8rpuLc14Zh8NunJPbjgLHsLpp/4nL7LW51y9dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="OAqJI7/D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45873606A31D;
	Wed, 16 Dec 2026 15:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OAqJI7/D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B92E1F00936;
	Wed, 16 Dec 2026 15:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433937;
	bh=1BzNTtbZugKdHhAaLJNinDl9F9h03TidsHZMBgtGBNM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OAqJI7/DISRMzb9/ZTElTsZUarTfAcmuIQFPimAZNjJSkSC2sx2n46bK7TeDBQ29g
	 m7xNxWARj3jMwbMkoV0VEW4CEAl/K43jiKZ4Vnl5bqAkOF/GzgX/7CJYzop7mvkFNO
	 NFGVt/WEDIh6XYW9qhcd7wNaKpxPsJ3YsPu+bpVI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0383/1124] ext4: report unwritten extent conversion failures as writeback errors
Date: Wed, 16 Dec 2026 15:42:04 +0100
Message-ID: <20261216145351.999342171@linuxfoundation.org>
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
@@ -189,6 +189,8 @@ static int ext4_end_io_end(ext4_io_end_t
 			jbd2_journal_abort(EXT4_SB(sb)->s_journal, ret);
 	} else {
 		ret = ext4_convert_unwritten_io_end_vec(handle, io_end);
+		if (ret < 0)
+			mapping_set_error(inode->i_mapping, ret);
 	}
 	if (ret < 0 && !ext4_emergency_state(sb) &&
 	    io_end->flag & EXT4_IO_END_UNWRITTEN) {


