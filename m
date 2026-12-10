Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917936;
	b=ivBszw1I+WOgyC07AfGkgzvNkatlfX4ZBRezID2OMf27GyoGnYRpTIXhk5GeGnqq7Gj7
	 fuNfxLW0IPLp/uIPsd5HJzPSuzHA+CT5jMvMsipdcbGAbcs6pddijfeeEt/OUHLD2FZs+
	 bIR75pR9Ll4J6fPVLj4kEH+16p2bFo4FysJQJ5uaZg5VY/SUmuxbYNa6wPWJoxMBOPzSg
	 YgyWRXouMemUH1IxogLC+Y0rZ33ngo0zR2ZTT+qZKqj4mNKIoAOhqGKZWP8wUJahGiiNH
	 REGfiymZPry8xVgT3xxCSF4APLd7avT9dtIcZIMuL0gFCGxsh3Jc+Mg1/UDL7oqCjyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1lSRm6n1vqkxjb79NJ+d8bwk2gHWslEZ0VAmKQa4TdA=;
	b=VXw6vch/6wmCAWL5sKzYIoaSrW3mFJODTtL5FKFn0t+DkcnTLG8Z6A/Owrkk200zvfYk
	 yKyHHXCPf5nWXR0nQ4+Bvawy2MVjGFEgjaHopftYFDPrLlepW8qRerSFhxmOJq3wgo33f
	 50J+YLenOi9h3HSmS7NW25THVxh0JabQGbT5kC8Pxky7LkDilrLgXttETuQo0NMpgMBo9
	 PottWBR9SKsjnNsooOHwZel8XWims74ek40kgBntXNjRLeVhtzVWD1dYbBL+SWFJ9nFMK
	 P+4yBHZb5fef76LrG80/BUzYZBDTEPTyhCZpjKnCd7UENMyzqvcgut+F+ndHMlnouwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="eAKLr/sH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0CC606A31D;
	Thu, 10 Dec 2026 15:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eAKLr/sH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1CE1F0092B;
	Thu, 10 Dec 2026 15:52:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917935;
	bh=1lSRm6n1vqkxjb79NJ+d8bwk2gHWslEZ0VAmKQa4TdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eAKLr/sHS6EFauwr7MD6sj4zpDtUrjTGKul/+RWYZoIPRa+s8JuLe6ytm1vCa0L6/
	 l3dP6kcrNLnnEfEUczIYvBdNmPKf3EgcKX2T0c+tBNHSGTnJ8NorVyceUg0Q4cogZp
	 v6Mpg3M1rGozh0bY/a6cmvjiKoUP6h4fL7HHAzQM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	yong liu <pkfxxxing@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.1 407/443] scsi: target: core: Disable protection processing for zero-block transfers
Date: Thu, 10 Dec 2026 14:40:10 +0100
Message-ID: <20261210134030.880434188@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
@@ -718,6 +718,12 @@ sbc_check_prot(struct se_device *dev, st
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
 


