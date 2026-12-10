Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911258;
	b=eQ2TCpyXHxbRL6bgWdQxBWWOyDvrTSAIViUl/Qx+aXSiL3AWdDLfsyKweu6DNu+iiuLS
	 YB+K/w0Hf5Mq0JgItSsclTNbn/Eh3V5Cgd5QhcH8xFo2IA1arMv2PdcMyLROLbmi5bhRT
	 HuCYByknsZ9c1bF8ykaEmXcFnOtQRI/gdU2nHw7+C1rZArit6VvyfmnZWhIl7tqLYShpj
	 dCcmMRwvO6HXdNIJV5RlpcV0xDQwtBW6xaupFvqzcRsAooyg1jqwnMPOD5ptFCqKI/tsc
	 JuAvxkYZaY6MmFNdt7WKqyz9n1bdp+lOAyG3UA+5F1JczvrztTVJG8LgW1iEJMpA17g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fmOS+Z6OyKIsGukixljwVk9Ro0xDoYJ0ZJJMnZxlDSQ=;
	b=IU1Z+MEugQP+kncLj2Avm2HaawpD5XI2wikRbA7PtKHRptaW1hst2qVa/oMTFLJ3RwkN
	 mv/1Xxopeh/+0KwmvgRpuEapdFRpOHvY6oVI5vuPv0Ur2RrzV57JX6X8JBqGsz9SXnliT
	 LDPc22JjLm9jjvri5xgaway/bFW7wg7tJwpJW+7v7NER/uZJ0AaTxNbCtPTV+W4E3l+pf
	 IqeXq3zy1qH/w7Nqo9SOHY+kv0o+8p75O+vU/7KCDm66rGrtedCFoEagNgvMhOLwpSTb3
	 9ZYk9FkzpFLlTN9ITHQ/Ota73s8vKKtcaCiES15NaIwtyPSX4jmsSaA7KPifED9OtLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="12TW/xdZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68D9606A31D;
	Thu, 10 Dec 2026 14:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=12TW/xdZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC5C51F00936;
	Thu, 10 Dec 2026 14:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911258;
	bh=fmOS+Z6OyKIsGukixljwVk9Ro0xDoYJ0ZJJMnZxlDSQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=12TW/xdZx5i2/8UKMT8hXh3wSdFgWPZjpPbsttNxg49BpiYVLCRFkeJyptzA7LAmo
	 tmju1MxcHYO5Q+ZaHr8kNMFk1ahdL7oWzL9614XzT67lYAvzlAIXBxne0NGrXxjIcZ
	 WK2TXo4snwd0J0UiR0xALHnovea59xDvzuC9LlUc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	yong liu <pkfxxxing@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 7.3 401/509] scsi: target: core: Disable protection processing for zero-block transfers
Date: Thu, 10 Dec 2026 14:39:08 +0100
Message-ID: <20261210134034.006613624@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: yong liu <pkfxxxing@gmail.com>

commit 6b745a4ae88a38871421eef2fd995cd308abce0a upstream.

A READ(10) with its TRANSFER LENGTH field set to zero on a PI-enabled LUN
can select TARGET_PROT_DIN_STRIP while leaving cmd->prot_length at
zero. transport_generic_new_cmd() then allocates an empty protection
scatterlist, causing a target-side Oops, which can also lead to
use-after-free during subsequent iSCSI connection cleanup. A logged-in
iSCSI initiator can trigger this on a FILEIO LUN with protection
information enabled.

After validating PROTECT, reset the protection operation, type and checks
for zero-block commands in sbc_check_prot(). This avoids the empty
allocation and prevents backends and fabrics from selecting PI processing
without a protection payload. Preserve the existing data-length adjustment
for commands carrying PI over the wire.

The issue was discovered and fixed by Qihoo 360's Tulongfeng multi-agent
system.

Fixes: 5835812f13e5 ("target: ensure se_cmd->t_prot_sg is allocated when required")
Cc: stable@vger.kernel.org
Signed-off-by: yong liu <pkfxxxing@gmail.com>
Link: https://patch.msgid.link/20261111030544.1216434-1-pkfxxxing@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/target/target_core_sbc.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -721,6 +721,12 @@ sbc_check_prot(struct se_device *dev, st
 	if (sbc_set_prot_op_checks(protect, fabric_prot, pi_prot_type, is_write, cmd))
 		return TCM_INVALID_CDB_FIELD;
 
+	if (!sectors) {
+		cmd->prot_op = TARGET_PROT_NORMAL;
+		cmd->prot_checks = 0;
+		pi_prot_type = TARGET_DIF_TYPE0_PROT;
+	}
+
 	cmd->prot_type = pi_prot_type;
 	cmd->prot_length = dev->prot_length * sectors;
 


