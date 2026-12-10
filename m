Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915173;
	b=l0echNNsYKsVFt2t6EQ0BhZsHhyPIdwL7gTQlZMN2li2nrkac2FQTwktMAOIQbo/VmaQ
	 TAtYXsWEKDKnrYV+aPm5pBipGfEJda3voAWNET8ChKKYEOXAorm/hbmlUjn9RGYnch3Ek
	 CZKAafoywZp+VHuOH+94+H680rOrZBVng1+6DYveJVdUFj64rCngoJr9yGlfNmtEhb+Ki
	 58NDS48KKaR1y+NZfD5paBCGlDQzy9NruIHyALFzafFDNSBbn1EzZ5zgL53D/5bJkKWD5
	 YQ36nyXgRpy6CVCnMcpBLEH6A0gjqRNpzJIKs7MT/jd2esPToOQqVZNS5auPBlhDCAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915173;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S/2d7dRc5jCr0jlmo0lClz9Sy9jEEc7ynshxSBlUem0=;
	b=Z7xvxtfCrNbacokOqNBeEBloBfUw74rw8aVfmFJHwOd5fDneOdfXSZcQl1LKTIFus1lU
	 PtL3BJs9d+ZDVWyWQiBMRQTB2eENuOgWt+NPjKoqttJvawh7LZWx2FZ3HfWgWBxScNPHl
	 eItistyLZX3evkMYJbSOLJIqQmUAHzaAo+789wGEMu0l4KQQCTPXw2vmKe1ElXpT+iyAo
	 ywON0qJUOFS6WLc65ChWUleSagwTsv25AQ9VhcfMErXBeDqd2/KNc3UsZr7nafEuqZWBx
	 G9TCZxZFxN56p1Fi0ZyXmSHPc5CTB5rdKdFSa7NAhIyTc0grJDsYeR+zC2VD++T84kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=caU6aqiO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC886606A31A;
	Thu, 10 Dec 2026 15:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=caU6aqiO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E4D11F0092B;
	Thu, 10 Dec 2026 15:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915173;
	bh=S/2d7dRc5jCr0jlmo0lClz9Sy9jEEc7ynshxSBlUem0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=caU6aqiOUlTpUKM7fuCT43Lf+v/C4JmzahQvYe9GLD0GqdnzxL/oMifeXJqamtyjf
	 a+bcjQu5igYG+kfPKEcl+fmCpI+RwuNx3aKAuOl2Ryz0I86IsGzgy7XevgStEFmYJK
	 WxJWjyhK9cOhuektF+zFTGJVk+D8j3bt36TqzG+4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	yong liu <pkfxxxing@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.12 530/592] scsi: target: core: Disable protection processing for zero-block transfers
Date: Thu, 10 Dec 2026 14:40:01 +0100
Message-ID: <20261210134045.644321579@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
 


