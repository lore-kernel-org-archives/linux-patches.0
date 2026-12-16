Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438453;
	b=bjz6B+E2uLgvMqF0bqg9Y6FzWgyMpYYvF1/lnEIn8jpNbqRjosh1BLLESvctXc/MFtXg
	 qYgiVHMkYFRFUEMVC2sxKDd0N0IO9qB8DimEp5EZQ9JdHEhqnxOl+tEZmFrB1pldDTRbn
	 w5dhQsrqjW7SaKdVAeYF/DNRGNhUSEbFCWFbEheITYk+PvEryOmcszTWVfDEUlvforNEk
	 kxYTRaMC2fpbAhhHykl91IVtmM6PEPzVJSpS1ttFumJ/DOCD9EEhFV3bcu+uSWOEl73JR
	 EYuHoMQEqxnQKdcx8MFkOKQg8pB7YoApzuy1Qm1MjKoa7RFkmJ5QyluTnwUDDmuvDiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ikG1ZlgiI8uKBvpp46e5+64AOuhPmGQ1FV/x2g4ezXU=;
	b=MtbvecxXZb09v++MOaWyvhSe6gAqBV7e96XFTfiYU2K3cxeplzfbopMM9/2xqiobg8Jb
	 nMKlmBKTSUJSeYdoT2D0dArnPpO1j9zQ8zqN6Yep+8Qe4+P8EAfv/DYeukrHjjgye3/S0
	 WqsRrplDBcZTuF7ZiPiUhm08nsIod1qLxadXsjqm+vUlO7m4e5kGMja+Y7o6He10+Jn1w
	 efJWdgXcWUFEDVwURiaY9/RZWNs/9/sMHCehnrGKYEQQJWq/6K0hBciVO3YJssamsJtx4
	 xiMvYX6PL1k4AqqyVD4xStkomoqXX/eEwVSQMj73NYqlMrvxnuEzXqQKVkkMlCC5Utw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s6Ehr6qk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E1F606A320;
	Wed, 16 Dec 2026 16:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s6Ehr6qk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CF4A1F01562;
	Wed, 16 Dec 2026 16:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438452;
	bh=ikG1ZlgiI8uKBvpp46e5+64AOuhPmGQ1FV/x2g4ezXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s6Ehr6qkmwyipL1jY+IcFCqGr7uBvZq4y3ZWpXgi7yIm6UVirZMqXolJCfJPPmz/6
	 qzh+O2Wk2TT6S9loILczGOfqkPtWlWuJ+pzuECGBsqB6eD9eToxEdbMFJ/zoxxtgst
	 /q578BzgnDhz52ZB8bU0S2LzRtlLus82RjSX050o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 346/986] ext4: report unwritten extent conversion failures as writeback errors
Date: Wed, 16 Dec 2026 15:43:25 +0100
Message-ID: <20261216145337.575337859@linuxfoundation.org>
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
@@ -197,6 +197,8 @@ static int ext4_end_io_end(ext4_io_end_t
 			jbd2_journal_abort(EXT4_SB(sb)->s_journal, ret);
 	} else {
 		ret = ext4_convert_unwritten_io_end_vec(handle, io_end);
+		if (ret < 0)
+			mapping_set_error(inode->i_mapping, ret);
 	}
 	if (ret < 0 && !ext4_emergency_state(sb) &&
 	    io_end->flag & EXT4_IO_END_UNWRITTEN) {


