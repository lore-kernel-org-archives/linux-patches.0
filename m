Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913505;
	b=gPEGGTviznbYUYknYzTXQnK+Yi7VZeKVLzHuW8X3vqyHMiLcO3CRQjLYt9IavmfyBGWi
	 /H0UMxr6DhLFpG1jnHRwzebun/VL4XgMTTfkWvEmG8qCeGbU1XKiNKRCyu3/B95/V1cnV
	 eTjKzk9qgV0plCgX6CtcGsBzf5C4XI4ZGA6SYCFs9FJT9qkkhljnn2Hw+UjkN90L94ZM3
	 egBYqdBcKOrfsO4pwdToYVrZxCnDPkMbrdqjsGxEGTf2A+S9x+molm0BB1S/rquIAvkY+
	 ukaN9ZZrAnzdc9d9awv9PlE0/dVQL8+e3h6ofBzxQFgMGICdCybMpizk54NlxXmZeTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ix+mBSR22JYrneKb3vERgCUzxgHf3v7DQpvY9cn9u6c=;
	b=dNKpKF3yXKCCB7nXM4kDcihJAxB9iKm3L2ItWLdRz+EHZowmXie0o1PQPijhXv69kko4
	 X6y+UEs3FG2/8aMGts/77XW046OvmqU3mvdAuUpx2qfyEGHXtJj80wl/FSQXVhv1gT1iD
	 cYnxcdj2iUFO7zU5pAnMtIrHYesv0Uxkzz9iRR8dgfkdnIvFLq2+UDDnxyyQReKa9x8tf
	 IkZaASFdb0E9Q4E3llUPrA0teMPsn3QSSQAgvUSxmHPYJtHkHSpuli8Hz8Dj2IzASlUxC
	 Ea1vg/wR9/SANtCNiy9HrDcB1yTPpKcT5vdCskwionhIgtDPkJ03FwUyT8kzhH+L5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qBT+evNh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D606606A33B;
	Thu, 10 Dec 2026 14:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qBT+evNh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F16A1F00A04;
	Thu, 10 Dec 2026 14:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913505;
	bh=Ix+mBSR22JYrneKb3vERgCUzxgHf3v7DQpvY9cn9u6c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qBT+evNhzitZmuAOVhPZhSDqElcsR2O5GROMRalurPevy5mgRUFV7ByN9FEUOKCNR
	 cEc7qfLT19dxibGbqadoTgD75H2nAfluohUrreNoPJffdQlXRRh2MvN0tGEJw4TijG
	 ARagC9b/052kCdluhOcI+W6Xm9+5vskYT/Rg70PI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	yong liu <pkfxxxing@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.18 482/588] scsi: target: core: Disable protection processing for zero-block transfers
Date: Thu, 10 Dec 2026 14:39:14 +0100
Message-ID: <20261210134044.178778618@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
 


