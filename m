Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379729;
	b=nCn41lzUVmBS84NK9UPxNZho1indiUoFjGbYFniZgklwWJkVrmsCd8/Mbdmk/kKgSr+W
	 +zpvPyIFim+fk93CRTaDowgSWpk6qewIaAhgJ1txKn8Qy5OaYPvWSBGLGwqvf0ofDWqwm
	 GM/hjSUjiQEwMm9UOfqD2QAv0JSFiA/d5oubEFULA/wLMZTEgKUKkO0+XF+dmSWDRUvN8
	 9eTFYHXWTiTf7d+HpV+2meuip5A5f+NaC5QlLcnc+3QumXqeTKkiIZkAoll7/wlPNLuJF
	 YQCrUM9aEx3ECHIm39xlhqp1BzkflbU1B6VephLYLJ8T8JCfAzMEXyRsBmhRj5bFiQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c2WBgpcIToZbYY2ZQyCJhLsWxc6KHNjYrMS93pALp08=;
	b=eMKVzWb/NWG5dNr/+PXkauY7AymhV64wyfOkSb+ghZu+9O3VqKlYx4Gkkn4dhha/awlc
	 9cxXJrOubBAsQJeEX1PWUhh93l1ZOmwjsa66+O9CEIWFYGky+GMHnwYMTQ0GKNyP9+O4R
	 ZsgqLw5MaZIJTNnY4zoEuN4WeG0gnYJ1Kc2TufjGli1vg6zwfie2E2hAlVTpqw09yS1Bs
	 ++vIGceoEFmW1zyHKqUG+tOn9PoAmsy0oYxc7y1qaMl5jw91MIRvAGf8kd4HPi1Ne9N0a
	 Byd7UR0fX6dZmes9Yf5Nik0RZWekwjCtbgGB2qe72LshwIl4KqH53Xv30mVCDFOePPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aRHX4IeG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A064606A322;
	Fri,  4 Dec 2026 10:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aRHX4IeG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4A551F000C2;
	Fri,  4 Dec 2026 10:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379729;
	bh=c2WBgpcIToZbYY2ZQyCJhLsWxc6KHNjYrMS93pALp08=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aRHX4IeGUsN2yRzMIZpQDAcbVUDABYpCgyJSMW7idFJ1P5q+BdvSsAdVEbpYMqnc7
	 vkTPjJ1i13sSUtFsYOvNjwLqz4eQdkNi4HfYgp50j+YXtQ+vUsjSPy/PmHrVywqPE0
	 ih+i/1hFJPsVzzZaD6hE7ga4548JiYCUU+7mnczA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jia Jia <physicalmtea@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0062/1167] scsi: target: Validate REGISTER AND MOVE TransportID length
Date: Fri,  4 Dec 2026 18:51:29 +0900
Message-ID: <20261204100703.697888165@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
index 1e2dea10f5bb4..4402b650fbe1f 100644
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



