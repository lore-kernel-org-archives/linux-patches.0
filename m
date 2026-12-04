Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379675;
	b=lNzWrA64G2FJbiY5usSRvVijFAHDLo5x87QS5X4yph3iO3fwfok1Gco1lBUaZkh1sLvW
	 +aDiBxWXl8Hxdtz5Gi9FN/06dLNNmmFsdSWXYPMrXf3xPgdW+kYjDwPK+pnYP18NWUcv6
	 02z6A9/QNFamgJ6qDO2aH2AvS/TfOMdjupdrp8ErcHWHdKgbmHvbwzl5zjD6xJ8Ersodv
	 x3HEgKZ0V9frwzgHclkwkWU8bvsExaanBLSTWMyi30p2yEe3NeDJUYS3icLVjd8a0On+w
	 eYl6tj90zZGT1oqDzLl2opzDd2zm5RV5h3/rMBKrqkeKfnktL9VBZ2UjeGyEa2yuSCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w2OHTwmNNqy7PvvOH1SrcrbVVDrJQcTT9r8VD9lPqm4=;
	b=oxI7XrXbKUxT5lfiwLp68E49zoNEfbMWFus0HSPf4tTr6foQWVk+UjqPW/4sJau87qTt
	 sUDruJMLqn4klb+BqsNypRuSGCv1W8epq0GJNqorq3BCGKYDueI5HySo/GcHD2p1ILj37
	 Yi2XHFl0y273J3zEKGoLBlVs5d2iDSv+3ALDKdgV9yKilrTDE+/By8ZkenJtz5Eb0hwGS
	 wkokqQkpAUnqtINjrU6VCoVSPnnySZXRx8KSpBl0LwJVQ6GU4+oAdnIkdeMwmUVTA/7Fu
	 Xf7RTANdELEnBzc/za/CfEmqLpLtU4lIxZS0xD8m9hGSgl1/9CrgVl04Ih8j+Fyn6TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="WR/rv6/b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13681606A32C;
	Fri,  4 Dec 2026 10:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WR/rv6/b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 468D31F000CE;
	Fri,  4 Dec 2026 10:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379674;
	bh=w2OHTwmNNqy7PvvOH1SrcrbVVDrJQcTT9r8VD9lPqm4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WR/rv6/beWiIMj+QF4omSNV7+V13BSLEhmzSpKxaouVXcYMbFAsu2heNQBhFfPjz8
	 61fzI4+XErzaokDGLsKhLlnIAgr3/YCcs7Syazj00qGj+RzU4NpeSG/rVg75wczU4+
	 dKsP4yr6YjoPtt7SYD6g2QFiCKrhq7UrVF/V8jy0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jia Jia <physicalmtea@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0043/1059] scsi: target: Validate REGISTER AND MOVE TransportID length
Date: Fri,  4 Dec 2026 18:52:54 +0900
Message-ID: <20261204100645.168282908@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Jia Jia <physicalmtea@gmail.com>

[ Upstream commit 5d5913710c81eed6fa275b6a24773059d9dbfdfa ]

REGISTER AND MOVE has a 24-byte parameter-list header followed by a
TransportID.  A 24-byte parameter list with a zero TransportID length
passes the existing tid_len + 24 check, then the handler reads buf[24] for
the TransportID protocol identifier, one byte past the received parameter
list.

A TransportID is at least 24 bytes.  Reject shorter TransportIDs and
compare the declared length with the bytes following the header before
reading buf[24].

A malformed PR OUT sent through vhost-scsi triggered this read on a KASAN
kernel.  The command is now rejected with INVALID PARAMETER LIST before
buf[24] is accessed.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
Link: https://patch.msgid.link/20261021094334.198599-1-physicalmtea@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/target/target_core_pr.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 742f5b11456fd..2a201841aa943 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -3219,10 +3219,11 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 	transport_kunmap_data_sg(cmd);
 	buf = NULL;
 
-	if ((tid_len + 24) != cmd->data_length) {
-		pr_err("SPC-3 PR: Illegal tid_len: %u + 24 byte header"
-			" does not equal CDB data_length: %u\n", tid_len,
-			cmd->data_length);
+	/* TransportID is at least 24 bytes. buf[24] is its first byte. */
+	if (tid_len < 24 ||
+	    tid_len != cmd->data_length - 24) {
+		pr_err("SPC-3 PR: Illegal tid_len: %u for data_length: %u\n",
+		       tid_len, cmd->data_length);
 		ret = TCM_INVALID_PARAMETER_LIST;
 		goto out_put_pr_reg;
 	}
-- 
2.53.0



