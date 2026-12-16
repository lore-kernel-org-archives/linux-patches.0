Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443493;
	b=1pk3ROSawL8/ZQUDeoHxplEVYlJc+Bt+xfsZl26TxPG67jTccn61oag5y8o3LMRM94m/
	 JKxkQeEdKfRDatbJj9sVr6/o7pAECb/uTViS9nnFM5k8Qw7grxTmwkDyupG3S7H6uHkit
	 zPGi/3vdHtJE5+UMtdRw36sFa0PlznY08aZZrKerCFM1UG5/2fuyGxMVAM/vH6HbpK1cc
	 BueFSiogU7z0AxBavPYeVSVaje5MPzrlVlYDV1zGneRa3kFdRpBEglT2RT66iFr3mNxtP
	 FJUgSEwtUqBxv8PwWKI3kTIeiyLbC+i8uk50qcPitNXFXMtQyYBtybMJXhIaEyp+Btg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+irYebbl/a9LVG5bXM14EqpQLtRXD4V74t092eC5x9I=;
	b=u+VEqA19dAu2d4/8bTnWXAuXH8lGrIC4n1lkHlhhupnxMX4n2RkOcNjTH9B4KyZtwByO
	 X9j+ptKR0BiR9AZ+yGZ02kO7kynSDBA4pMjYGXb1gOl71MUDxjML323y00P00OSuQ20fG
	 qDm36MeVeHWhQ2Cch5dWYXHRnCKH9ngBhord0HqcPuAeBQ+8vjbESlSt06FljF77kmpuF
	 OeV00BydxBSKoCMHQi6bWUf6vhD7fgmfoM9575zdBTrdvU16cBhygkh/rUn/aQtW/XOoo
	 8/XaePUEu92WefLnGgj81TkmqdtyUxEQblM83Rn6HQjauDvNI4ThJLd9zD9Gqe+px8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tvGe59su;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7655C606A31D;
	Wed, 16 Dec 2026 17:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tvGe59su
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA18B1F00936;
	Wed, 16 Dec 2026 17:51:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443493;
	bh=+irYebbl/a9LVG5bXM14EqpQLtRXD4V74t092eC5x9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tvGe59suhcOg+A6bK1OdLjirNvzg7DWitMVKOrSLrTHbHheZglJRJcOdAa4nRFeDK
	 mH6CgP+MC/TNV/YCsPwdirVFMpzWnQepFkDOT6F3WgevwgRqOVJjV4qfbnxLhrtsIE
	 rKv80dneB1/bMLCInu9QecURQ/qBtp4fV+cRoGD0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Igor Pylypiv <ipylypiv@google.com>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 367/631] ata: libata: Change ata_dev_knobble() to return a bool
Date: Wed, 16 Dec 2026 15:49:03 +0100
Message-ID: <20261216145303.820936214@linuxfoundation.org>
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

From: Damien Le Moal <dlemoal@kernel.org>

[ Upstream commit f8f26f743ccfa882620f39a8fbca6d5d138d2e46 ]

Change the function ata_dev_knobble() to return a boolean instead of a
u8.

Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
Reviewed-by: Igor Pylypiv <ipylypiv@google.com>
Reviewed-by: Niklas Cassel <cassel@kernel.org>
Stable-dep-of: eca06bf59235 ("ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index 104db96667e6f..3035411e0f192 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -2244,12 +2244,12 @@ static int ata_do_link_spd_horkage(struct ata_device *dev)
 	return 0;
 }
 
-static inline u8 ata_dev_knobble(struct ata_device *dev)
+static inline bool ata_dev_knobble(struct ata_device *dev)
 {
 	struct ata_port *ap = dev->link->ap;
 
 	if (ata_dev_blacklisted(dev) & ATA_HORKAGE_BRIDGE_OK)
-		return 0;
+		return false;
 
 	return ((ap->cbl == ATA_CBL_SATA) && (!ata_id_is_sata(dev->id)));
 }
-- 
2.53.0



