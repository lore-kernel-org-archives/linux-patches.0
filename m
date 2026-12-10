Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916664;
	b=Y6k/KIzxV14FWj0joV97teZUK3eMIigvcGgzMmSvhTLU6bLQzOIreN9KCN+52lHCnFnK
	 eKqnMzbuLHZiQencRamkFH1O9yyj+a912ayiyIn8cEPI29ZsP4MGy7KkerfZFpRkB0id+
	 sCBX49yeUFMBnhzZUx7O/nw/SaensRqSvJonXEeYChjR8dDQT++xfFB0etZPqfsSpJ1gF
	 3dkI8I7MAaZiXTfEdNq+pNAyFqYp7wXWHvo+ZxmNi+TUNn3unMOq6K76giCFGI5AYAzcJ
	 i7isNu81hgNVpvkZqc6V5NL0NjDUac/zOlgqpOhxfFBxieBamlXA1PEsODSvnQGL4Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nPURRqkq3gG8j0qKUG2gnscF6euBLmGGZAh/F6GyDcQ=;
	b=TY+pVq1ro1PnRZMkIDV1JTUYltM62LjcmJraCJZcaxZMYldo8DnlDGAE5P2S0EuAtn62
	 iNV9yAqAFK9HHknhIaDkK2OzLzreCk0+o5QK2q7KONxQFh/GVwY/8egsNa53ZdRq0uE9u
	 /t7/3WNigLoc3YdpzaKcpxiq0R0AZx7pCqqafZ2T3wXyad74CDTzTAkm389Bht6NkJQT6
	 JJvVqv63ShjarJOFdOt+2/zDj8/BgscwERc0f8WuKKnMdFwWIRsH/4iGjwA97jpAktNwS
	 TTfe8AD4b0OaHYz+eRpea8ht6LANyoG1O6dxxaHz58YIsDjlyHmzsM342ll93VQ/BiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2wgiOELU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5A3606A327;
	Thu, 10 Dec 2026 15:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2wgiOELU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 550561F00A12;
	Thu, 10 Dec 2026 15:31:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916663;
	bh=nPURRqkq3gG8j0qKUG2gnscF6euBLmGGZAh/F6GyDcQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2wgiOELU39jgqwozc1tFrVOLmEy3jxaexxvwDcBuG9wOURlHkXqhmUvQ6s0apJiU/
	 stFOzL0ShXpAZQvoS+Q1X2CTZ3kGb0UaTz6JgThDGqGaPvQt3niulcPrZ/KQqNGau9
	 bV8rH84WAFTvHajwYkG+KtoUkOtKN0gGua0iGfp4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	yong liu <pkfxxxing@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.6 455/502] scsi: target: core: Disable protection processing for zero-block transfers
Date: Thu, 10 Dec 2026 14:40:03 +0100
Message-ID: <20261210134035.167734296@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
 


