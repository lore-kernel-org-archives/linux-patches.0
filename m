Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441003;
	b=5QcJqBsb2aXmIi7UNxxdH3ETqgU//PrRftKgG6duW9p4WCJJjJzWT/MpZk41J5vvXO5+
	 nqGWdjMfThdnyY53nNmMfRhnEt95MeZF97VJA0T4QJ6qERiLQ0UGOdFZuOgqDgs4PUa2/
	 TSkZnaMfeXicbI3tDDgDG/RA+9qsnLxFysxvDoL06Pew/cusglxFnkwltt0JQJT0atnxY
	 /m63B9NNv2HQSErNzaAlQLMZFP+re2ydNn3ifvwrDeppgsRFjRuga2QL1S3DTyI4NdWMo
	 cUYQOVqw3Bha7O7L7uibP/9cTOjMRIoViRypy+dmApnpQnxEmWqVTqxtILWcq8FR80g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+KnNafmkniRFeduueDbSlUNzvnTpJY3aT7GnvrZ0oXw=;
	b=xSbd4SLbdaNcVPlwfLDg2bk4IEctDiK8StjZouPeN5bE1TMSEmDKD5IyKRraLMWjqmD3
	 GX02mKmuEchWZe6tsfsebEIDMGiqx6npMTogTqbpfm8DdCPpdSSJiNQgO+1+Q0nuwXv/f
	 ilI0M67GbEgUXCP4kqmt/Ns3h5xHGxokjQar+8mtYkpbK8/9ftJoePgmmWVesoEnZtJZ+
	 GWiGXoIKFYVl7TFDMhb9BOGHJ+cGWfvGTgNvwmpK+J5NrFTARk4qbjQRKE3hhm9zpIcNR
	 0y2O5Zq+gJWck8hAJa1QCu54qeoI33lJ49QRCCPZK9rURlvyTg8Vtt51piLaPmreGIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rAAV7eck;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83AB606A31D;
	Wed, 16 Dec 2026 17:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rAAV7eck
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379F61F00936;
	Wed, 16 Dec 2026 17:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441003;
	bh=+KnNafmkniRFeduueDbSlUNzvnTpJY3aT7GnvrZ0oXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rAAV7eckTRW+xIplJJ/Iw+4G7+CuMWOkOc0JhNx5r0ojXq9cnmYStWLYq2LISU9kK
	 fPxxA63wmkUuALyKOhkRiI/IPrWgV0+NKOrCvfp+Q0X3pO/ZpILrAqvRpnMRzuqM9p
	 T+DOIZnJOjGBETVy1Mm7YinpKO3cdebL4hO4tdrw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Hannes Reinecke <hare@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 262/747] nvmet: reject invalid write-protect feature values
Date: Wed, 16 Dec 2026 15:45:32 +0100
Message-ID: <20261216145312.945052318@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

[ Upstream commit 21f0f264962358f3af6e08805b21d32abdd0e35f ]

The Set Features handler for namespace write protection currently
accepts unsupported values. The default case in the write-protect
switch leaves the status unchanged, causing the command to return
success even though no valid setting was applied.

Return NVME_SC_INVALID_FIELD | NVME_STATUS_DNR for unsupported
values. This also prevents issuing a namespace-change notification
for an invalid request.

Fixes: 3a1f7c79ae6d ("nvmet: make nvmet_find_namespace() req based")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/admin-cmd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index 531a977838d96..f58b5df95d987 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -819,6 +819,7 @@ static u16 nvmet_set_feat_write_protect(struct nvmet_req *req)
 		status = 0;
 		break;
 	default:
+		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
 		break;
 	}
 
-- 
2.53.0



